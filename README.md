# ivy_influencer

A new Flutter project.

## Getting Started

Flutter version : 3.13.1


Loading Global use context.read<LoadingCubit>().makeLoading() to make loading and context.read<LoadingCubit>().makeNoneLoading() to cancel loading() max loading is 2 second from last time query loading


Error Global use context.read<ErrorCubit>().showDialog(widgetShow: Widget) to show error widget , the Widget is custom widget to show . Just pop to unShow dialog