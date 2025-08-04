import 'package:get/get.dart';

class HomeCollectionListState {
  HomeCollectionListState() {
    ///Initialize variables
  }

  var tabs = ["最近更新","精选推荐","最热影片","观看最多"];
  var vertical = false.obs;
  List<String> list1= ["最多观看","近期上传","销量最高"];
  List<String> list2= ["全部", "长篇小说", "短片小说"];
  int index1=0;
  int index2=0;

}
