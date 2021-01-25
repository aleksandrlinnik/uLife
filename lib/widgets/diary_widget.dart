import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:u_life/models/food_diary.dart';
import 'package:u_life/widgets/search_widget.dart';

import '../main.dart';
import '../token.dart';
import 'edit_diary_widget.dart';
import 'product_widget_edit.dart';

Map<String, String> months = {
  '01': 'января',
  '02': 'февраля',
  '03': 'марта',
  '04': 'апреля',
  '05': 'мая',
  '06': 'июня',
  '07': 'июля',
  '08': 'августа',
  '09': 'сентября',
  '10': 'октября',
  '11': 'ноября',
  '12': 'декабря'
};

class Diary_Widget extends StatefulWidget {
  @override
  _Diary_WidgetState createState() => _Diary_WidgetState();
}

class _Diary_WidgetState extends State<Diary_Widget> {
  List<FoodDiary> foodDiary = new List<FoodDiary>();
  DateTime dateTime;
  int breakfastCount = 0;
  int firstSnacksCount = 0;
  int lunchCount = 0;
  int secondSnacksCount = 0;
  int dinnerCount = 0;
  int additivesCount = 0;

  double breakfastProteins = 0;
  double firstSnacksProteins = 0;
  double lunchProteins = 0;
  double secondSnacksProteins = 0;
  double dinnerProteins = 0;

  double breakfastFats = 0;
  double firstSnacksFats = 0;
  double lunchFats = 0;
  double secondSnacksFats = 0;
  double dinnerFats = 0;

  double breakfastCarbohydrates = 0;
  double firstSnacksCarbohydrates = 0;
  double lunchCarbohydrates = 0;
  double secondSnacksCarbohydrates = 0;
  double dinnerCarbohydrates = 0;

  double breakfastKcal = 0;
  double firstSnacksKcal = 0;
  double lunchKcal = 0;
  double secondSnackstKcal = 0;
  double dinnerKcal = 0;

  double breakfastAlimentaryFiber = 0;
  double firstSnacksAlimentaryFiber = 0;
  double lunchAlimentaryFiber = 0;
  double secondSnackstAlimentaryFiber = 0;
  double dinnerAlimentaryFiber = 0;

  double breakfastSaccharide = 0;
  double firstSnacksSaccharide = 0;
  double lunchSaccharide = 0;
  double secondSnackstSaccharide = 0;
  double dinnerSaccharide = 0;

  double breakfastCholesterol = 0;
  double firstSnacksCholesterol = 0;
  double lunchCholesterol = 0;
  double secondSnackstCholesterol = 0;
  double dinnerCholesterol = 0;

  double breakfastMono = 0;
  double firstSnacksMono = 0;
  double lunchMono = 0;
  double secondSnackstMono = 0;
  double dinnerMono = 0;

  double breakfastPoly = 0;
  double firstSnacksPoly = 0;
  double lunchPoly = 0;
  double secondSnackstPoly = 0;
  double dinnerPoly = 0;

  double breakfastIron = 0;
  double firstSnacksIron = 0;
  double lunchIron = 0;
  double secondSnackstIron = 0;
  double dinnerIron = 0;

  double breakfastPotassium = 0;
  double firstSnacksPotassium = 0;
  double lunchPotassium = 0;
  double secondSnackstPotassium = 0;
  double dinnerPotassium = 0;

  double breakfastCalcium = 0;
  double firstSnacksCalcium = 0;
  double lunchCalcium = 0;
  double secondSnackstCalcium = 0;
  double dinnerCalcium = 0;

  double breakfastMagnesium = 0;
  double firstSnacksMagnesium = 0;
  double lunchMagnesium = 0;
  double secondSnackstMagnesium = 0;
  double dinnerMagnesium = 0;

  double breakfastZinc = 0;
  double firstSnacksZinc = 0;
  double lunchZinc = 0;
  double secondSnackstZinc = 0;
  double dinnerZinc = 0;

  double breakfastA = 0;
  double firstSnacksA = 0;
  double lunchA = 0;
  double secondSnackstA = 0;
  double dinnerA = 0;

  double breakfastB = 0;
  double firstSnacksB = 0;
  double lunchB = 0;
  double secondSnackstB = 0;
  double dinnerB = 0;

  double breakfastB1 = 0;
  double firstSnacksB1 = 0;
  double lunchB1 = 0;
  double secondSnackstB1 = 0;
  double dinnerB1 = 0;

  double breakfastB11 = 0;
  double firstSnacksB11 = 0;
  double lunchB11 = 0;
  double secondSnackstB11 = 0;
  double dinnerB11 = 0;

  double breakfastB12 = 0;
  double firstSnacksB12 = 0;
  double lunchB12 = 0;
  double secondSnackstB12 = 0;
  double dinnerB12 = 0;

  double breakfastB2 = 0;
  double firstSnacksB2 = 0;
  double lunchB2 = 0;
  double secondSnackstB2 = 0;
  double dinnerB2 = 0;

  double breakfastB3 = 0;
  double firstSnacksB3 = 0;
  double lunchB3 = 0;
  double secondSnackstB3 = 0;
  double dinnerB3 = 0;

  double breakfastB4 = 0;
  double firstSnacksB4 = 0;
  double lunchB4 = 0;
  double secondSnackstB4 = 0;
  double dinnerB4 = 0;

  double breakfastB5 = 0;
  double firstSnacksB5 = 0;
  double lunchB5 = 0;
  double secondSnackstB5 = 0;
  double dinnerB5 = 0;

  double breakfastB6 = 0;
  double firstSnacksB6 = 0;
  double lunchB6 = 0;
  double secondSnackstB6 = 0;
  double dinnerB6 = 0;

  double breakfastB7 = 0;
  double firstSnacksB7 = 0;
  double lunchB7 = 0;
  double secondSnackstB7 = 0;
  double dinnerB7 = 0;

  double breakfastC = 0;
  double firstSnacksC = 0;
  double lunchC = 0;
  double secondSnackstC = 0;
  double dinnerC = 0;

  double breakfastD = 0;
  double firstSnacksD = 0;
  double lunchD = 0;
  double secondSnackstD = 0;
  double dinnerD = 0;

  double breakfastE = 0;
  double firstSnacksE = 0;
  double lunchE = 0;
  double secondSnackstE = 0;
  double dinnerE = 0;

  double breakfastK = 0;
  double firstSnacksK = 0;
  double lunchK = 0;
  double secondSnackstK = 0;
  double dinnerK = 0;

  String formattedDateD;
  String formattedDateM;
  String formattedDateY;

  Future<void> getData() async {
    String token = await read_storage('token');
    var response = await new Dio().get(MyApp.URL + '/users/food_diary/by_date',
        queryParameters: <String, dynamic>{
          "date": this.dateTime.toUtc().toIso8601String()
        },
        options: Options(
          headers: <String, dynamic>{"user_token": token},
          validateStatus: (status) {
            if (status > 399) {
              print("капут");
              return false;
            }
            return true;
          },
        ));

    this.foodDiary.clear();
    this.breakfastCount = 0;
    this.firstSnacksCount = 0;
    this.lunchCount = 0;
    this.secondSnacksCount = 0;
    this.dinnerCount = 0;
    this.additivesCount = 0;

    this.breakfastProteins = 0;
    this.firstSnacksProteins = 0;
    this.lunchProteins = 0;
    this.secondSnacksProteins = 0;
    this.dinnerProteins = 0;

    this.breakfastFats = 0;
    this.firstSnacksFats = 0;
    this.lunchFats = 0;
    this.secondSnacksFats = 0;
    this.dinnerFats = 0;

    this.breakfastCarbohydrates = 0;
    this.firstSnacksCarbohydrates = 0;
    this.lunchCarbohydrates = 0;
    this.secondSnacksCarbohydrates = 0;
    this.dinnerCarbohydrates = 0;

    this.breakfastKcal = 0;
    this.firstSnacksKcal = 0;
    this.lunchKcal = 0;
    this.secondSnackstKcal = 0;
    this.dinnerKcal = 0;

    this.breakfastAlimentaryFiber = 0;
    this.firstSnacksAlimentaryFiber = 0;
    this.lunchAlimentaryFiber = 0;
    this.secondSnackstAlimentaryFiber = 0;
    this.dinnerAlimentaryFiber = 0;

    this.breakfastSaccharide = 0;
    this.firstSnacksSaccharide = 0;
    this.lunchSaccharide = 0;
    this.secondSnackstSaccharide = 0;
    this.dinnerSaccharide = 0;

    this.breakfastCholesterol = 0;
    this.firstSnacksCholesterol = 0;
    this.lunchCholesterol = 0;
    this.secondSnackstCholesterol = 0;
    this.dinnerCholesterol = 0;

    this.breakfastMono = 0;
    this.firstSnacksMono = 0;
    this.lunchMono = 0;
    this.secondSnackstMono = 0;
    this.dinnerMono = 0;

    this.breakfastPoly = 0;
    this.firstSnacksPoly = 0;
    this.lunchPoly = 0;
    this.secondSnackstPoly = 0;
    this.dinnerPoly = 0;

    this.breakfastIron = 0;
    this.firstSnacksIron = 0;
    this.lunchIron = 0;
    this.secondSnackstIron = 0;
    this.dinnerIron = 0;

    this.breakfastPotassium = 0;
    this.firstSnacksPotassium = 0;
    this.lunchPotassium = 0;
    this.secondSnackstPotassium = 0;
    this.dinnerPotassium = 0;

    this.breakfastCalcium = 0;
    this.firstSnacksCalcium = 0;
    this.lunchCalcium = 0;
    this.secondSnackstCalcium = 0;
    this.dinnerCalcium = 0;

    this.breakfastMagnesium = 0;
    this.firstSnacksMagnesium = 0;
    this.lunchMagnesium = 0;
    this.secondSnackstMagnesium = 0;
    this.dinnerMagnesium = 0;

    this.breakfastZinc = 0;
    this.firstSnacksZinc = 0;
    this.lunchZinc = 0;
    this.secondSnackstZinc = 0;
    this.dinnerZinc = 0;

    this.breakfastA = 0;
    this.firstSnacksA = 0;
    this.lunchA = 0;
    this.secondSnackstA = 0;
    this.dinnerA = 0;

    this.breakfastB = 0;
    this.firstSnacksB = 0;
    this.lunchB = 0;
    this.secondSnackstB = 0;
    this.dinnerB = 0;

    this.breakfastB1 = 0;
    this.firstSnacksB1 = 0;
    this.lunchB1 = 0;
    this.secondSnackstB1 = 0;
    this.dinnerB1 = 0;

    this.breakfastB11 = 0;
    this.firstSnacksB11 = 0;
    this.lunchB11 = 0;
    this.secondSnackstB11 = 0;
    this.dinnerB11 = 0;

    this.breakfastB12 = 0;
    this.firstSnacksB12 = 0;
    this.lunchB12 = 0;
    this.secondSnackstB12 = 0;
    this.dinnerB12 = 0;

    this.breakfastB2 = 0;
    this.firstSnacksB2 = 0;
    this.lunchB2 = 0;
    this.secondSnackstB2 = 0;
    this.dinnerB2 = 0;

    this.breakfastB3 = 0;
    this.firstSnacksB3 = 0;
    this.lunchB3 = 0;
    this.secondSnackstB3 = 0;
    this.dinnerB3 = 0;

    this.breakfastB4 = 0;
    this.firstSnacksB4 = 0;
    this.lunchB4 = 0;
    this.secondSnackstB4 = 0;
    this.dinnerB4 = 0;

    this.breakfastB5 = 0;
    this.firstSnacksB5 = 0;
    this.lunchB5 = 0;
    this.secondSnackstB5 = 0;
    this.dinnerB5 = 0;

    this.breakfastB6 = 0;
    this.firstSnacksB6 = 0;
    this.lunchB6 = 0;
    this.secondSnackstB6 = 0;
    this.dinnerB6 = 0;

    this.breakfastB7 = 0;
    this.firstSnacksB7 = 0;
    this.lunchB7 = 0;
    this.secondSnackstB7 = 0;
    this.dinnerB7 = 0;

    this.breakfastC = 0;
    this.firstSnacksC = 0;
    this.lunchC = 0;
    this.secondSnackstC = 0;
    this.dinnerC = 0;

    this.breakfastD = 0;
    this.firstSnacksD = 0;
    this.lunchD = 0;
    this.secondSnackstD = 0;
    this.dinnerD = 0;

    this.breakfastE = 0;
    this.firstSnacksE = 0;
    this.lunchE = 0;
    this.secondSnackstE = 0;
    this.dinnerE = 0;

    this.breakfastK = 0;
    this.firstSnacksK = 0;
    this.lunchK = 0;
    this.secondSnackstK = 0;
    this.dinnerK = 0;

    // print();

    // var str =
    //     '[{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"breakfast"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"},';
    // str +=
    //     '{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"first_snacks"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"},';
    // str +=
    //     '{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"breakfast"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"},';
    // str +=
    //     '{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"lunch"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"},';
    // str +=
    //     '{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"second_snacks"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"},';
    // str +=
    //     '{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"dinner"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"},';
    // str +=
    //     '{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"dinner"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"},';
    // str +=
    //     '{"uuid":"dc96e8fa-3027-11eb-b41d-978a5786b26e","food_type":{"uuid":"c6a91cbc-3026-11eb-b41d-eb74779b88bf","name":"additives"},"value":{"uuid":"c768e164-2a77-11eb-8fa7-634c1c241190","user":{"uuid":"edf4a95e-28eb-11eb-86b1-23a49a225707","name":"ulife","user_info":{"uuid":"2494e960-28ec-11eb-86b1-5715fe76f81a","first_name":"ulife","last_name":"ulife","avatar_url":"http://default"},"creation_date":"2020-11-17T15:45:34Z","updated_date":"2020-11-17T15:45:34Z"},"title":"Гречка","verified":false,"content":{"kcal":343,"proteins":13.25,"fats":3.4,"mono":1.04,"poly":1.039,"saturated":0,"carbohydrates":71.5,"saccharide":0,"alimentary_fiber":0},"other":{"cellulose":10,"cholesterol":0,"alcohol":0,"water":0,"salt":0,"sodium":1},"minerals":{"Fe":0,"K":460,"Ca":0,"Mg":0,"Zn":0},"vitamins":{"A":0,"B":0,"B1":0,"B11":0,"B12":0,"B2":0,"B3":0,"B4":0,"B5":0,"B6":0,"B7":0,"C":0,"D":0,"E":0,"K":0},"serving_sizes":null,"is_helpful":false,"standard":100,"equivalent":"г.","creation_date":"2020-11-19T14:59:10Z","updated_date":"2020-11-19T15:06:38Z"},"creation_date":"2020-11-27T00:04:09Z"}]';
    this.foodDiary = foodsDiaryFromJson(json.encoder.convert(response.data));

    for (var item in this.foodDiary) {
      if (item.foodType.name == "breakfast") {
        this.breakfastCount++;
        this.breakfastProteins += item.value.content.proteins;
        this.breakfastFats += item.value.content.fats;
        this.breakfastCarbohydrates += item.value.content.carbohydrates;
        this.breakfastKcal += item.value.content.kcal;
        this.breakfastAlimentaryFiber += item.value.content.alimentaryFiber;
        this.breakfastSaccharide += item.value.content.saccharide;
        this.breakfastCholesterol += item.value.other.cholesterol;
        this.breakfastMono += item.value.content.mono;
        this.breakfastPoly += item.value.content.poly;
        this.breakfastIron += item.value.minerals.iron;
        this.breakfastPotassium += item.value.minerals.potassium;
        this.breakfastCalcium += item.value.minerals.calcium;
        this.breakfastMagnesium += item.value.minerals.magnesium;
        this.breakfastZinc += item.value.minerals.zinc;
        this.breakfastA += item.value.vitamins.a;
        this.breakfastB += item.value.vitamins.b;
        this.breakfastB1 += item.value.vitamins.b1;
        this.breakfastB11 += item.value.vitamins.b11;
        this.breakfastB12 += item.value.vitamins.b12;
        this.breakfastB2 += item.value.vitamins.b2;
        this.breakfastB3 += item.value.vitamins.b3;
        this.breakfastB4 += item.value.vitamins.b4;
        this.breakfastB5 += item.value.vitamins.b5;
        this.breakfastB6 += item.value.vitamins.b6;
        this.breakfastB7 += item.value.vitamins.b7;
        this.breakfastC += item.value.vitamins.c;
        this.breakfastD += item.value.vitamins.d;
        this.breakfastE += item.value.vitamins.e;
        this.breakfastK += item.value.vitamins.k;
      }
      if (item.foodType.name == "first_snacks") {
        this.firstSnacksCount++;
        this.firstSnacksProteins += item.value.content.proteins;
        this.firstSnacksFats += item.value.content.fats;
        this.firstSnacksCarbohydrates += item.value.content.carbohydrates;
        this.firstSnacksKcal += item.value.content.kcal;
        this.firstSnacksAlimentaryFiber += item.value.content.alimentaryFiber;
        this.firstSnacksSaccharide += item.value.content.saccharide;
        this.firstSnacksCholesterol += item.value.other.cholesterol;
        this.firstSnacksMono += item.value.content.mono;
        this.firstSnacksPoly += item.value.content.poly;
        this.firstSnacksIron += item.value.minerals.iron;
        this.firstSnacksPotassium += item.value.minerals.potassium;
        this.firstSnacksCalcium += item.value.minerals.calcium;
        this.firstSnacksMagnesium += item.value.minerals.magnesium;
        this.firstSnacksZinc += item.value.minerals.zinc;
        this.firstSnacksA += item.value.vitamins.a;
        this.firstSnacksB += item.value.vitamins.b;
        this.firstSnacksB1 += item.value.vitamins.b1;
        this.firstSnacksB11 += item.value.vitamins.b11;
        this.firstSnacksB12 += item.value.vitamins.b12;
        this.firstSnacksB2 += item.value.vitamins.b2;
        this.firstSnacksB3 += item.value.vitamins.b3;
        this.firstSnacksB4 += item.value.vitamins.b4;
        this.firstSnacksB5 += item.value.vitamins.b5;
        this.firstSnacksB6 += item.value.vitamins.b6;
        this.firstSnacksB7 += item.value.vitamins.b7;
        this.firstSnacksC += item.value.vitamins.c;
        this.firstSnacksD += item.value.vitamins.d;
        this.firstSnacksE += item.value.vitamins.e;
        this.firstSnacksK += item.value.vitamins.k;
      }
      if (item.foodType.name == "lunch") {
        this.lunchCount++;
        this.lunchProteins += item.value.content.proteins;
        this.lunchFats += item.value.content.fats;
        this.lunchCarbohydrates += item.value.content.carbohydrates;
        this.lunchKcal += item.value.content.kcal;
        this.lunchAlimentaryFiber += item.value.content.alimentaryFiber;
        this.lunchSaccharide += item.value.content.saccharide;
        this.lunchCholesterol += item.value.other.cholesterol;
        this.lunchMono += item.value.content.mono;
        this.lunchPoly += item.value.content.poly;
        this.lunchIron += item.value.minerals.iron;
        this.lunchPotassium += item.value.minerals.potassium;
        this.lunchCalcium += item.value.minerals.calcium;
        this.lunchMagnesium += item.value.minerals.magnesium;
        this.lunchZinc += item.value.minerals.zinc;
        this.lunchA += item.value.vitamins.a;
        this.lunchB += item.value.vitamins.b;
        this.lunchB1 += item.value.vitamins.b1;
        this.lunchB11 += item.value.vitamins.b11;
        this.lunchB12 += item.value.vitamins.b12;
        this.lunchB2 += item.value.vitamins.b2;
        this.lunchB3 += item.value.vitamins.b3;
        this.lunchB4 += item.value.vitamins.b4;
        this.lunchB5 += item.value.vitamins.b5;
        this.lunchB6 += item.value.vitamins.b6;
        this.lunchB7 += item.value.vitamins.b7;
        this.lunchC += item.value.vitamins.c;
        this.lunchD += item.value.vitamins.d;
        this.lunchE += item.value.vitamins.e;
        this.lunchK += item.value.vitamins.k;
      }
      if (item.foodType.name == "second_snacks") {
        this.secondSnacksCount++;
        this.secondSnacksProteins += item.value.content.proteins;
        this.secondSnacksFats += item.value.content.fats;
        this.secondSnacksCarbohydrates += item.value.content.carbohydrates;
        this.secondSnackstKcal += item.value.content.kcal;
        this.secondSnackstAlimentaryFiber += item.value.content.alimentaryFiber;
        this.secondSnackstSaccharide += item.value.content.saccharide;
        this.secondSnackstCholesterol += item.value.other.cholesterol;
        this.secondSnackstMono += item.value.content.mono;
        this.secondSnackstPoly += item.value.content.poly;
        this.secondSnackstIron += item.value.minerals.iron;
        this.secondSnackstPotassium += item.value.minerals.potassium;
        this.secondSnackstCalcium += item.value.minerals.calcium;
        this.secondSnackstMagnesium += item.value.minerals.magnesium;
        this.secondSnackstZinc += item.value.minerals.zinc;
        this.secondSnackstA += item.value.vitamins.a;
        this.secondSnackstB += item.value.vitamins.b;
        this.secondSnackstB1 += item.value.vitamins.b1;
        this.secondSnackstB11 += item.value.vitamins.b11;
        this.secondSnackstB12 += item.value.vitamins.b12;
        this.secondSnackstB2 += item.value.vitamins.b2;
        this.secondSnackstB3 += item.value.vitamins.b3;
        this.secondSnackstB4 += item.value.vitamins.b4;
        this.secondSnackstB5 += item.value.vitamins.b5;
        this.secondSnackstB6 += item.value.vitamins.b6;
        this.secondSnackstB7 += item.value.vitamins.b7;
        this.secondSnackstC += item.value.vitamins.c;
        this.secondSnackstD += item.value.vitamins.d;
        this.secondSnackstE += item.value.vitamins.e;
        this.secondSnackstK += item.value.vitamins.k;
      }
      if (item.foodType.name == "dinner") {
        this.dinnerCount++;
        this.dinnerProteins += item.value.content.proteins;
        this.dinnerFats += item.value.content.fats;
        this.dinnerCarbohydrates += item.value.content.carbohydrates;
        this.dinnerKcal += item.value.content.kcal;
        this.dinnerAlimentaryFiber += item.value.content.alimentaryFiber;
        this.dinnerSaccharide += item.value.content.saccharide;
        this.dinnerCholesterol += item.value.other.cholesterol;
        this.dinnerMono += item.value.content.mono;
        this.dinnerPoly += item.value.content.poly;
        this.dinnerIron += item.value.minerals.iron;
        this.dinnerPotassium += item.value.minerals.potassium;
        this.dinnerCalcium += item.value.minerals.calcium;
        this.dinnerMagnesium += item.value.minerals.magnesium;
        this.dinnerZinc += item.value.minerals.zinc;
        this.dinnerA += item.value.vitamins.a;
        this.dinnerB += item.value.vitamins.b;
        this.dinnerB1 += item.value.vitamins.b1;
        this.dinnerB11 += item.value.vitamins.b11;
        this.dinnerB12 += item.value.vitamins.b12;
        this.dinnerB2 += item.value.vitamins.b2;
        this.dinnerB3 += item.value.vitamins.b3;
        this.dinnerB4 += item.value.vitamins.b4;
        this.dinnerB5 += item.value.vitamins.b5;
        this.dinnerB6 += item.value.vitamins.b6;
        this.dinnerB7 += item.value.vitamins.b7;
        this.dinnerC += item.value.vitamins.c;
        this.dinnerD += item.value.vitamins.d;
        this.dinnerE += item.value.vitamins.e;
        this.dinnerK += item.value.vitamins.k;
      }
      if (item.foodType.name == "additives") {
        this.additivesCount++;
      }
    }
    setState(() {});
  }

  _Diary_WidgetState() {
    this.dateTime = DateTime.now();
    this.formattedDateD = DateFormat('dd').format(this.dateTime);
    this.formattedDateM = DateFormat('MM').format(this.dateTime);
    formattedDateM = months[formattedDateM];
    this.formattedDateY = DateFormat('yyyy').format(this.dateTime);
    getData();
  }

  var size;
  var breakfast = MyApp.size_list;
  var lunch = MyApp.size_list;
  var supper = MyApp.size_list;
  var snack1 = MyApp.size_list;
  var snack2 = MyApp.size_list;
  var additives = MyApp.size_list;
  double water = 0;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _viewData(),
        _viewFoodAllInfo(),
        _viewFood(),
        _viewWater(),
        _viewSleep(),
        _viewWeight(),
        _viewResults(),
        FlatButton(
          child: Text('Управление элементами главного экрана',
              style: TextStyle(color: MyApp.Color_text60)),
          onPressed: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => EditDiary()));
          },
        ),
      ],
    );
  }

  _viewData() {
    if (MyApp.viewData == 1 || MyApp.viewData == null) {
      return Container(
        margin: EdgeInsets.all(10.0),
        padding: EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: MyApp.Color_block,
        ),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: FlatButton(
                  child: Icon(
                    Icons.chevron_left,
                    color: MyApp.Color_text,
                  ),
                  padding: const EdgeInsets.all(0),
                  onPressed: () {
                    this.dateTime = this.dateTime.subtract(Duration(days: 1));
                    this.formattedDateD =
                        DateFormat('dd').format(this.dateTime);
                    this.formattedDateM =
                        DateFormat('MM').format(this.dateTime);
                    formattedDateM = months[formattedDateM];
                    this.formattedDateY =
                        DateFormat('yyyy').format(this.dateTime);
                    getData();
                  }),
            ),
            Expanded(
              flex: 5,
              child: Text(
                '$formattedDateD $formattedDateM $formattedDateY г.',
                style: TextStyle(
                    color: MyApp.Color_text, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              flex: 1,
              child: FlatButton(
                  child: Icon(
                    Icons.chevron_right,
                    color: MyApp.Color_text,
                  ),
                  padding: const EdgeInsets.all(0),
                  onPressed: () {
                    this.dateTime = this.dateTime.add(Duration(days: 1));
                    this.formattedDateD =
                        DateFormat('dd').format(this.dateTime);
                    this.formattedDateM =
                        DateFormat('MM').format(this.dateTime);
                    formattedDateM = months[formattedDateM];
                    this.formattedDateY =
                        DateFormat('yyyy').format(this.dateTime);
                    getData();
                  }),
            ),
          ],
        ),
      );
    } else {
      return Container();
    }
  }

  _viewFoodAllInfo() {
    if (MyApp.viewFoodAllInfo == 1 || MyApp.viewFoodAllInfo == null) {
      return Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: Column(
            children: [
              Container(
                width: 200,
                height: 200,
                margin: const EdgeInsets.fromLTRB(0, 0, 0, 30),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10000),
                  color: MyApp.Color_block,
                  border: Border.all(color: MyApp.Color_accent, width: 7.0),
                ),
                child: Center(
                  child: Text(
                    '1500\nКАЛОРИЙ ОСТАЛОСЬ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: MyApp.Color_text,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          'ОСТАЛОСЬ\nБЕЛКОВ',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_text,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          'ОСТАЛОСЬ\nЖИРОВ',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_text,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          'ОСТАЛОСЬ\nУГЛЕВОДОВ',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_text,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          '-',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_accent,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          '-',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_accent,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          '-',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_accent,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          '20 гр.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_text,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          '10 гр.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_text,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          '50 гр.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MyApp.Color_text,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ],
          ));
    } else {
      return Container();
    }
  }

  _viewFood() {
    if (MyApp.viewFood == 1 || MyApp.viewFood == null) {
      return Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Icon(
                      Icons.fastfood,
                      color: MyApp.Color_accent,
                    ),
                  ),
                  Text(
                    'Еда',
                    style: TextStyle(
                        fontSize: 21,
                        color: MyApp.Color_text,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
              //начало описание таблицы
              Container(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                decoration: BoxDecoration(
                  border: Border(
                      bottom:
                          BorderSide(color: MyApp.Color_text60, width: 1.0)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Кол-во',
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(fontSize: 12, color: MyApp.Color_text60),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Белки',
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(fontSize: 12, color: MyApp.Color_text60),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Жиры',
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(fontSize: 12, color: MyApp.Color_text60),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'Углеводы',
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(fontSize: 12, color: MyApp.Color_text60),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'ККалл',
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(fontSize: 12, color: MyApp.Color_text60),
                      ),
                    ),
                  ],
                ),
              ),
              //Конец описания таблицы
              //Начало завтрака
              Container(
                  margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text, width: 2.0)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: FlatButton(
                              padding: const EdgeInsets.all(0),
                              child: Container(
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.expand_more,
                                      color: MyApp.Color_text,
                                    ),
                                    Text(
                                      'Завтрак (с 8:00)',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: MyApp.Color_text,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  if (breakfast == "max") {
                                    breakfast = "min";
                                  } else {
                                    breakfast = "max";
                                  }
                                });
                              },
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: RaisedButton(
                                color: MyApp.Color_accent,
                                textColor: MyApp.Color_text_button,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0),
                                child: Text(
                                  'Добавить',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18.0)),
                                onPressed: () {
                                  Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              Search("breakfast", dateTime)),
                                      ModalRoute.withName("/Home"));
                                }),
                          )
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(
                                  color: MyApp.Color_text, width: 1.0)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                        .breakfastCount
                                        .toStringAsFixed(0)
                                        .toString() +
                                    ' ед.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .breakfastProteins
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .breakfastFats
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .breakfastCarbohydrates
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .breakfastKcal
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: this.foodDiary?.length ?? 0,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    if (this.foodDiary[index].foodType.name == "breakfast") {
                      return printDiaryFood(this.foodDiary[index], breakfast);
                    }
                    return Container();
                  }),
              //Конец завтрака
              //Начало перекуса 1
              Container(
                  margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text, width: 2.0)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: FlatButton(
                              padding: const EdgeInsets.all(0),
                              child: Container(
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.expand_more,
                                      color: MyApp.Color_text,
                                    ),
                                    Text(
                                      'Первый перекус (с 10:30)',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: MyApp.Color_text,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  if (snack1 == "max") {
                                    snack1 = "min";
                                  } else {
                                    snack1 = "max";
                                  }
                                });
                              },
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: RaisedButton(
                                color: MyApp.Color_accent,
                                textColor: MyApp.Color_text_button,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0),
                                child: Text(
                                  'Добавить',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18.0)),
                                onPressed: () {
                                  Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              Search("first_snacks", dateTime)),
                                      ModalRoute.withName("/Home"));
                                }),
                          )
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(
                                  color: MyApp.Color_text, width: 1.0)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                        .firstSnacksCount
                                        .toStringAsFixed(0)
                                        .toString() +
                                    ' ед.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .firstSnacksProteins
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .firstSnacksFats
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .firstSnacksCarbohydrates
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .firstSnacksKcal
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: this.foodDiary?.length ?? 0,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    if (this.foodDiary[index].foodType.name == "first_snacks") {
                      return printDiaryFood(this.foodDiary[index], snack1);
                    }
                    return Container();
                  }),
              // food(snack1),
              //Конец перекуса 1
              //Начало обеда
              Container(
                  margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text, width: 2.0)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: FlatButton(
                              padding: const EdgeInsets.all(0),
                              child: Container(
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.expand_more,
                                      color: MyApp.Color_text,
                                    ),
                                    Text(
                                      'Обед (с 13:00)',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: MyApp.Color_text,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  if (lunch == "max") {
                                    lunch = "min";
                                  } else {
                                    lunch = "max";
                                  }
                                });
                              },
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: RaisedButton(
                                color: MyApp.Color_accent,
                                textColor: MyApp.Color_text_button,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0),
                                child: Text(
                                  'Добавить',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18.0)),
                                onPressed: () {
                                  Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              Search("lunch", dateTime)),
                                      ModalRoute.withName("/Home"));
                                }),
                          )
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(
                                  color: MyApp.Color_text, width: 1.0)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                this.lunchCount.toStringAsFixed(0).toString() +
                                    ' ед.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .lunchProteins
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this.lunchFats.toStringAsFixed(2).toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .lunchCarbohydrates
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this.lunchKcal.toStringAsFixed(2).toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: this.foodDiary?.length ?? 0,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    if (this.foodDiary[index].foodType.name == "lunch") {
                      return printDiaryFood(this.foodDiary[index], lunch);
                    }
                    return Container();
                  }),
              // //Конец о��еда
              //Начало перекуса 2
              Container(
                  margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text, width: 2.0)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: FlatButton(
                              padding: const EdgeInsets.all(0),
                              child: Container(
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.expand_more,
                                      color: MyApp.Color_text,
                                    ),
                                    Text(
                                      'Второй перекус (с 15:30)',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: MyApp.Color_text,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  if (snack2 == "max") {
                                    snack2 = "min";
                                  } else {
                                    snack2 = "max";
                                  }
                                });
                              },
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: RaisedButton(
                                color: MyApp.Color_accent,
                                textColor: MyApp.Color_text_button,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0),
                                child: Text(
                                  'Добавить',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18.0)),
                                onPressed: () {
                                  Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Search(
                                              "second_snacks", dateTime)),
                                      ModalRoute.withName("/Home"));
                                }),
                          )
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(
                                  color: MyApp.Color_text, width: 1.0)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                        .secondSnacksCount
                                        .toStringAsFixed(0)
                                        .toString() +
                                    ' ед.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .secondSnacksProteins
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .secondSnacksFats
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .secondSnacksCarbohydrates
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .secondSnackstKcal
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: this.foodDiary?.length ?? 0,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    if (this.foodDiary[index].foodType.name ==
                        "second_snacks") {
                      return printDiaryFood(this.foodDiary[index], snack2);
                    }
                    return Container();
                  }),
              // food(snack2),
              //Конец перекуса 2
              //Начало ужина
              Container(
                  margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text, width: 2.0)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: FlatButton(
                              padding: const EdgeInsets.all(0),
                              child: Container(
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.expand_more,
                                      color: MyApp.Color_text,
                                    ),
                                    Text(
                                      'Ужин (с 18:00)',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: MyApp.Color_text,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  if (supper == "max") {
                                    supper = "min";
                                  } else {
                                    supper = "max";
                                  }
                                });
                              },
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: RaisedButton(
                                color: MyApp.Color_accent,
                                textColor: MyApp.Color_text_button,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0),
                                child: Text(
                                  'Добавить',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18.0)),
                                onPressed: () {
                                  Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              Search("dinner", dateTime)),
                                      ModalRoute.withName("/Home"));
                                }),
                          )
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(
                                  color: MyApp.Color_text, width: 1.0)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                this.dinnerCount.toStringAsFixed(0).toString() +
                                    ' ед.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .dinnerProteins
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this.dinnerFats.toStringAsFixed(2).toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                    .dinnerCarbohydrates
                                    .toStringAsFixed(2)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                this.dinnerKcal.toStringAsFixed(2).toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: this.foodDiary?.length ?? 0,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    if (this.foodDiary[index].foodType.name == "dinner") {
                      return printDiaryFood(this.foodDiary[index], supper);
                    }
                    return Container();
                  }),
              // //за день
              // food(supper),
              // food(supper),
              // food(supper),
              // food(supper),
              //Конец ужина
              //Начало перекуса 1
              Container(
                  margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text, width: 2.0)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: FlatButton(
                              padding: const EdgeInsets.all(0),
                              child: Container(
                                width: double.infinity,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.expand_more,
                                      color: MyApp.Color_text,
                                    ),
                                    Text(
                                      'Пищевые добавки',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: MyApp.Color_text,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  if (additives == "max") {
                                    additives = "min";
                                  } else {
                                    additives = "max";
                                  }
                                });
                              },
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: RaisedButton(
                                color: MyApp.Color_accent,
                                textColor: MyApp.Color_text_button,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0),
                                child: Text(
                                  'Добавить',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18.0)),
                                onPressed: () {
                                  Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              Search("additives", dateTime)),
                                      ModalRoute.withName("/Home"));
                                }),
                          )
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                        decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(
                                  color: MyApp.Color_text, width: 1.0)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                this
                                        .additivesCount
                                        .toStringAsFixed(0)
                                        .toString() +
                                    ' ед.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            /*Expanded(
                              flex: 1,
                              child: Text(
                                '2.7',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '0.1',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '2.1',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                '36',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),*/
                          ],
                        ),
                      ),
                    ],
                  )),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: this.foodDiary?.length ?? 0,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    if (this.foodDiary[index].foodType.name == "additives") {
                      return printAdditives(this.foodDiary[index], additives);
                    }
                    return Container();
                  }),
            ],
          ));
    } else {
      return Container();
    }
  }

  _viewWater() {
    if (MyApp.viewWater == 1 || MyApp.viewWater == null) {
      return Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Icon(
                      Icons.free_breakfast,
                      color: MyApp.Color_accent,
                    ),
                  ),
                  Text(
                    'Вода',
                    style: TextStyle(
                        fontSize: 21,
                        color: MyApp.Color_text,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        '$water л.',
                        style: TextStyle(fontSize: 18, color: MyApp.Color_text),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: MyApp.Color_accent,
                        ),
                        child: FlatButton(
                          child: Icon(
                            Icons.remove,
                            color: MyApp.Color_text_button,
                          ),
                          onPressed: () {
                            setState(() {
                              if (water <= 0) {
                                _showErrorDialog('Внимание',
                                    'Минимальное допустимое значение 0 литров за день.');
                              } else {
                                water -= 0.250;
                              }
                            });
                          },
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: MyApp.Color_accent,
                        ),
                        child: FlatButton(
                          child: Icon(
                            Icons.add,
                            color: MyApp.Color_text_button,
                          ),
                          onPressed: () {
                            setState(() {
                              water += 0.250;
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ));
    } else {
      return Container();
    }
  }

  _viewSleep() {
    if (MyApp.viewSleep == 1 || MyApp.viewSleep == null) {
      return Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Icon(
                      Icons.airline_seat_individual_suite,
                      color: MyApp.Color_accent,
                    ),
                  ),
                  Text(
                    'Сон',
                    style: TextStyle(
                        fontSize: 21,
                        color: MyApp.Color_text,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Как спалось?',
                        style: TextStyle(fontSize: 18, color: MyApp.Color_text),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        //margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: MyApp.Color_accent,
                        ),
                        child: FlatButton(
                          child: Text(
                            'Записать',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: MyApp.Color_text_button),
                          ),
                          onPressed: () {
                            _showErrorDialog('ОЙ...',
                                'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ));
    } else {
      return Container();
    }
  }

  _viewWeight() {
    if (MyApp.viewWeight == 1 || MyApp.viewWeight == null) {
      return Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Icon(
                      Icons.fitness_center,
                      color: MyApp.Color_accent,
                    ),
                  ),
                  Text(
                    'Вес',
                    style: TextStyle(
                        fontSize: 21,
                        color: MyApp.Color_text,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        '-- кг',
                        style: TextStyle(fontSize: 18, color: MyApp.Color_text),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        //margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: MyApp.Color_accent,
                        ),
                        child: FlatButton(
                          child: Text(
                            'Записать',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: MyApp.Color_text_button),
                          ),
                          onPressed: () {
                            _showErrorDialog('ОЙ...',
                                'К сожалению эта функция еще недоступна. Мы делаем всё, что бы она появилась в близжайшее время.');
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ));
    } else {
      return Container();
    }
  }

  _viewResults() {
    if (MyApp.viewResults == 1 || MyApp.viewResults == null) {
      return Container(
          margin: EdgeInsets.all(10.0),
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: MyApp.Color_block,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Icon(
                      Icons.donut_small,
                      color: MyApp.Color_accent,
                    ),
                  ),
                  Text(
                    'Итоги дня',
                    style: TextStyle(
                        fontSize: 21,
                        color: MyApp.Color_text,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Container(
                  margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Калории',
                              style: TextStyle(
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastKcal +
                                            this.firstSnacksKcal +
                                            this.lunchKcal +
                                            this.secondSnackstKcal +
                                            this.dinnerKcal)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' ККал',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Container(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Белки',
                              style: TextStyle(
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastProteins +
                                            this.firstSnacksProteins +
                                            this.lunchProteins +
                                            this.secondSnacksProteins +
                                            this.dinnerProteins)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Container(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Углеводы',
                              style: TextStyle(
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastCarbohydrates +
                                            this.firstSnacksCarbohydrates +
                                            this.lunchCarbohydrates +
                                            this.secondSnacksCarbohydrates +
                                            this.dinnerCarbohydrates)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Пищевые волокна',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastAlimentaryFiber +
                                            this.firstSnacksAlimentaryFiber +
                                            this.lunchAlimentaryFiber +
                                            this.secondSnackstAlimentaryFiber +
                                            this.dinnerAlimentaryFiber)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Сахара',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastSaccharide +
                                            this.firstSnacksSaccharide +
                                            this.lunchSaccharide +
                                            this.secondSnackstSaccharide +
                                            this.dinnerSaccharide)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Container(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Жиры',
                              style: TextStyle(
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastFats +
                                            this.firstSnacksFats +
                                            this.lunchFats +
                                            this.secondSnacksFats +
                                            this.dinnerFats)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Насыщенные жиры',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastCholesterol +
                                            this.firstSnacksCholesterol +
                                            this.lunchCholesterol +
                                            this.secondSnackstCholesterol +
                                            this.dinnerCholesterol)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Мононенасыщенные жиры',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastMono +
                                            this.firstSnacksMono +
                                            this.lunchMono +
                                            this.secondSnackstMono +
                                            this.dinnerMono)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Полиненасыщенные жиры',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastPoly +
                                            this.firstSnacksPoly +
                                            this.lunchPoly +
                                            this.secondSnackstPoly +
                                            this.dinnerPoly)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Container(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Минеральные вещества',
                              style: TextStyle(
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(flex: 1, child: Container()),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Железо (Fe)',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastIron +
                                            this.firstSnacksIron +
                                            this.lunchIron +
                                            this.secondSnackstIron +
                                            this.dinnerIron)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Калий (K)',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastPotassium +
                                            this.firstSnacksPotassium +
                                            this.lunchPotassium +
                                            this.secondSnackstPotassium +
                                            this.dinnerPotassium)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Кальций (Ca)',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastCalcium +
                                            this.firstSnacksCalcium +
                                            this.lunchCalcium +
                                            this.secondSnackstCalcium +
                                            this.dinnerCalcium)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Магний (Mg)',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastMagnesium +
                                            this.firstSnacksMagnesium +
                                            this.lunchMagnesium +
                                            this.secondSnackstMagnesium +
                                            this.dinnerMagnesium)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Цинк (Zn)',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastZinc +
                                            this.firstSnacksZinc +
                                            this.lunchZinc +
                                            this.secondSnackstZinc +
                                            this.dinnerZinc)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Container(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамины',
                              style: TextStyle(
                                  color: MyApp.Color_text,
                                  fontWeight: FontWeight.bold),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(flex: 1, child: Container()),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин A',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastA +
                                            this.firstSnacksA +
                                            this.lunchA +
                                            this.secondSnackstA +
                                            this.dinnerA)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastB +
                                            this.firstSnacksB +
                                            this.lunchB +
                                            this.secondSnackstB +
                                            this.dinnerB)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В1',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastB1 +
                                            this.firstSnacksB1 +
                                            this.lunchB1 +
                                            this.secondSnackstB1 +
                                            this.dinnerB1)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В11',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastB11 +
                                            this.firstSnacksB11 +
                                            this.lunchB11 +
                                            this.secondSnackstB11 +
                                            this.dinnerB11)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В12',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastB12 +
                                            this.firstSnacksB12 +
                                            this.lunchB12 +
                                            this.secondSnackstB12 +
                                            this.dinnerB12)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В2',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastB2 +
                                            this.firstSnacksB2 +
                                            this.lunchB2 +
                                            this.secondSnackstB2 +
                                            this.dinnerB2)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В3',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastB3 +
                                            this.firstSnacksB3 +
                                            this.lunchB3 +
                                            this.secondSnackstB3 +
                                            this.dinnerB3)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В4',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastB4 +
                                            this.firstSnacksB4 +
                                            this.lunchB4 +
                                            this.secondSnackstB4 +
                                            this.dinnerB4)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В5',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastB5 +
                                            this.firstSnacksB5 +
                                            this.lunchB5 +
                                            this.secondSnackstB5 +
                                            this.dinnerB5)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В6',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastB6 +
                                            this.firstSnacksB6 +
                                            this.lunchB6 +
                                            this.secondSnackstB6 +
                                            this.dinnerB6)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин В7',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastB7 +
                                            this.firstSnacksB7 +
                                            this.lunchB7 +
                                            this.secondSnackstB7 +
                                            this.dinnerB7)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин С',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastC +
                                            this.firstSnacksC +
                                            this.lunchC +
                                            this.secondSnackstC +
                                            this.dinnerC)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин D',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastD +
                                            this.firstSnacksD +
                                            this.lunchD +
                                            this.secondSnackstD +
                                            this.dinnerD)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин Е',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastE +
                                            this.firstSnacksE +
                                            this.lunchE +
                                            this.secondSnackstE +
                                            this.dinnerE)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Витамин К',
                              style: TextStyle(color: MyApp.Color_text),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                (this.breakfastK +
                                            this.firstSnacksK +
                                            this.lunchK +
                                            this.secondSnackstK +
                                            this.dinnerK)
                                        .toStringAsFixed(2)
                                        .toString() +
                                    ' г.',
                                style: TextStyle(color: MyApp.Color_text),
                                textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                    ],
                  )),
            ],
          ));
    } else {
      return Container();
    }
  }

  Widget printDiaryFood(FoodDiary fd, String size) {
    if (size == "max" || size == null) {
      return Container(
        padding: const EdgeInsets.fromLTRB(0, 0, 0, 10),
        decoration: BoxDecoration(
          border:
              Border(bottom: BorderSide(color: MyApp.Color_text, width: 1.0)),
        ),
        child: GestureDetector(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                  decoration: BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: MyApp.Color_text60, width: 1.0)),
                  ),
                  child: Text(
                    fd.value.title,
                    style: TextStyle(color: MyApp.Color_text),
                    textAlign: TextAlign.left,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(
                          fd.value.standard.toStringAsFixed(2) +
                              " " +
                              fd.value.equivalent,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 12, color: MyApp.Color_text60),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          fd.value.content.proteins.toStringAsFixed(2),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 12, color: MyApp.Color_text60),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          fd.value.content.fats.toStringAsFixed(2),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 12, color: MyApp.Color_text60),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          fd.value.content.carbohydrates.toStringAsFixed(2),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 12, color: MyApp.Color_text60),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          fd.value.content.kcal.toStringAsFixed(2),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 12, color: MyApp.Color_text60),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Product_Page_Edit(fd)),
              );

              /*showDialog<void>(
                context: context,
                barrierDismissible: false, // user must tap button!
                builder: (BuildContext context) {
                  return AlertDialog(
                    backgroundColor: MyApp.Color_background,
                    title: Text(
                      fd.value.title,
                      style: TextStyle(
                          color: MyApp.Color_text, fontWeight: FontWeight.bold),
                    ),
                    actions: <Widget>[
                      FlatButton(
                        textColor: MyApp.Color_accent,
                        onPressed: () {
                          Navigator.of(context, rootNavigator: true)
                              .pop('dialog');
                        },
                        child: Text('Изменить'),
                      ),
                      FlatButton(
                        textColor: MyApp.Color_accent,
                        onPressed: () async {
                          String token = await read_storage('token');
                          var result = await new Dio().delete(
                              MyApp.URL + "/users/food_diary/delete",
                              data: <String, dynamic>{"uuid": fd.uuid},
                              options: Options(
                                headers: <String, dynamic>{"user_token": token},
                              ));

                          if (result.statusCode == 200) {
                            setState(() {
                              getData();
                            });
                          }
                          Navigator.of(context, rootNavigator: true)
                              .pop('dialog');
                        },
                        child: Text('Удалить'),
                      ),
                      FlatButton(
                        textColor: MyApp.Color_accent,
                        onPressed: () {
                          Navigator.of(context, rootNavigator: true)
                              .pop('dialog');
                        },
                        child: Text('Закрыть'),
                      ),
                    ],
                  );
                },
              );*/
            }),
      );
    } else {
      return Container();
    }
  }

  Widget printAdditives(FoodDiary fd, String size) {
    if (size == "max" || size == null) {
      return Container(
        //padding: const EdgeInsets.fromLTRB(0, 0, 0, 10),
        decoration: BoxDecoration(
          border:
              Border(bottom: BorderSide(color: MyApp.Color_text, width: 1.0)),
        ),
        child: Column(
          children: [
            Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                decoration: BoxDecoration(),
                child: Text(
                  'Гречка',
                  style: TextStyle(color: MyApp.Color_text),
                  textAlign: TextAlign.left,
                ))
          ],
        ),
      );
    } else {
      return Container();
    }
  }

  Future<void> _showErrorDialog(String title, String text) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: MyApp.Color_block,
          title: Text(
            title,
            style:
                TextStyle(color: MyApp.Color_text, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(text, style: TextStyle(color: MyApp.Color_text)),
              ],
            ),
          ),
          actions: <Widget>[
            FlatButton(
              textColor: MyApp.Color_accent,
              onPressed: () {
                Navigator.of(context, rootNavigator: true).pop('dialog');
              },
              child: Text('Закрыть'),
            ),
          ],
        );
      },
    );
  }
}
