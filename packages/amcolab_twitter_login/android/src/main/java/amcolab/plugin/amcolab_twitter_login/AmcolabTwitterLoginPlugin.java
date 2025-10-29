package amcolab.plugin.amcolab_twitter_login;

import android.content.Intent;
import android.webkit.CookieManager;
import android.webkit.CookieSyncManager;

import com.twitter.sdk.android.core.Callback;
import com.twitter.sdk.android.core.Twitter;
import com.twitter.sdk.android.core.TwitterAuthConfig;
import com.twitter.sdk.android.core.TwitterConfig;
import com.twitter.sdk.android.core.TwitterCore;
import com.twitter.sdk.android.core.TwitterException;
import com.twitter.sdk.android.core.TwitterSession;
import com.twitter.sdk.android.core.identity.TwitterAuthClient;

import java.util.HashMap;
import androidx.annotation.NonNull;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;
import io.flutter.plugin.common.PluginRegistry;
import io.flutter.plugin.common.PluginRegistry.Registrar;

/** AmcolabTwitterLoginPlugin */
public class AmcolabTwitterLoginPlugin extends Callback<TwitterSession> implements FlutterPlugin, MethodCallHandler, PluginRegistry.ActivityResultListener, ActivityAware {
  private static final String CHANNEL_NAME = "amcolab.plugin/flutter_twitter_login";

  private static final String METHOD_AUTHORIZE = "authorize";

  private ActivityPluginBinding _activityPluginBinding;

  private TwitterAuthClient authClientInstance;
  private Result pendingResult;
  private MethodChannel channel;

  @Override
  public void onAttachedToEngine(@NonNull FlutterPluginBinding flutterPluginBinding) {
    channel = new MethodChannel(flutterPluginBinding.getBinaryMessenger(), CHANNEL_NAME);
    channel.setMethodCallHandler(this);
  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
    switch (call.method) {
      case METHOD_AUTHORIZE:
          authorize(result, call);
          break;
      default:
          result.notImplemented();
          break;
    }
  }

  private void setPendingResult(String methodName, MethodChannel.Result result) {
    if (pendingResult != null) {
        result.error(
                "TWITTER_LOGIN_IN_PROGRESS",
                methodName + " called while another Twitter " +
                        "login operation was in progress.",
                null
        );
    }

    pendingResult = result;
  }

  public AmcolabTwitterLoginPlugin() {

  }

  private void authorize(Result result, MethodCall call) {
    setPendingResult("authorize", result);
    initializeAuthClient(call).authorize(_activityPluginBinding.getActivity(), this);
  }

  private TwitterAuthClient initializeAuthClient(MethodCall call) {
      if (authClientInstance == null) {
          String consumerKey = call.argument("consumerKey");
          String consumerSecret = call.argument("consumerSecret");

          authClientInstance = configureClient(consumerKey, consumerSecret);
      }

      return authClientInstance;
  }

  private TwitterAuthClient configureClient(String consumerKey, String consumerSecret) {
      TwitterAuthConfig authConfig = new TwitterAuthConfig(consumerKey, consumerSecret);
      TwitterConfig config = new TwitterConfig.Builder(_activityPluginBinding.getActivity().getBaseContext())
              .twitterAuthConfig(authConfig)
              .build();
      Twitter.initialize(config);

      return new TwitterAuthClient();
  }


  @Override
  public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
    channel.setMethodCallHandler(null);
    _activityPluginBinding = null;
  }

  private HashMap<String, Object> sessionToMap(final TwitterSession session) {
    if (session == null) {
        return null;
    }

    return new HashMap<String, Object>() {{
        put("secret", session.getAuthToken().secret);
        put("token", session.getAuthToken().token);
        put("userId", String.valueOf(session.getUserId()));
        put("username", session.getUserName());
    }};
}

  @Override
  public void success(final com.twitter.sdk.android.core.Result<TwitterSession> result) {
      if (pendingResult != null) {
          final HashMap<String, Object> sessionMap = sessionToMap(result.data);
          final HashMap<String, Object> resultMap = new HashMap<String, Object>() {{
              put("status", "loggedIn");
              put("session", sessionMap);
          }};

          pendingResult.success(resultMap);
          pendingResult = null;
      }
  }

  @Override
  public void failure(final TwitterException exception) {
      if (pendingResult != null) {
          final HashMap<String, Object> resultMap = new HashMap<String, Object>() {{
              put("status", "error");
              put("errorMessage", exception.getMessage());
          }};

          pendingResult.success(resultMap);
          pendingResult = null;
      }
  }

  @Override
  public boolean onActivityResult(int requestCode, int resultCode, Intent data) {
      if (authClientInstance != null) {
          authClientInstance.onActivityResult(requestCode, resultCode, data);
      }

      return false;
  }

    @Override
    public void onAttachedToActivity(@NonNull ActivityPluginBinding activityPluginBinding) {
        _setActivity(activityPluginBinding);
    }

    @Override
    public void onDetachedFromActivityForConfigChanges() {
        _resetActivity();
    }

    @Override
    public void onReattachedToActivityForConfigChanges(@NonNull ActivityPluginBinding activityPluginBinding) {
        _setActivity(activityPluginBinding);
    }

    @Override
    public void onDetachedFromActivity() {
        _resetActivity();
    }

    private void _setActivity(ActivityPluginBinding activityPluginBinding) {
        _activityPluginBinding = activityPluginBinding;
        activityPluginBinding.addActivityResultListener(this);
    }

    private void _resetActivity() {
        if (_activityPluginBinding != null) {
            _activityPluginBinding.removeActivityResultListener(this);
            _activityPluginBinding = null;
        }
    }
}
