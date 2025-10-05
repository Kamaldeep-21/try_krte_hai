class RecipeModel
{
  late String applabel;
  late String appimgUrl;
  late double appid;
  late String appurl;

  RecipeModel({this.applabel = "LABEL",this.appid = 0.000 ,this.appimgUrl = "IMAGE",this.appurl = "URL"});
  factory RecipeModel.fromMap(Map recipe)
  {
    return RecipeModel(
      applabel: recipe["title"] ?? '',
      appid: recipe["id"]?.toDouble() ?? 0.0,
      appimgUrl: recipe["image"] ?? '',
      appurl: recipe["url"],
    );
  }
}