import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../models/category_model.dart';
import '../models/question_model.dart';
import '../question_bank/ciencia_questions.dart';
import '../question_bank/geografia_questions.dart';
import '../question_bank/peliculas_questions.dart';
import '../question_bank/videojuegos_questions.dart';

class QuestionRepository {
  const QuestionRepository();

  List<CategoryModel> getCategories() {
    return const [
      CategoryModel(
        id: 'ciencia',
        name: 'Ciencia',
        description: 'Conceptos, descubrimientos y datos científicos.',
        icon: Icons.science_outlined,
        accentColor: Color(0xFF8FA3B8),
      ),
      CategoryModel(
        id: 'geografia',
        name: 'Geografía',
        description: 'Países, capitales, mapas y ubicación mundial.',
        icon: Icons.public_outlined,
        accentColor: Color(0xFF9A7B4F),
      ),
      CategoryModel(
        id: 'peliculas',
        name: 'Películas',
        description: 'Cine, personajes, directores y franquicias.',
        icon: Icons.movie_creation_outlined,
        accentColor: Color(0xFF8C7A72),
      ),
      CategoryModel(
        id: 'videojuegos',
        name: 'Videojuegos',
        description: 'Consolas, sagas, personajes y estudios.',
        icon: Icons.sports_esports_outlined,
        accentColor: AppColors.accentGold,
      ),
    ];
  }

  List<QuestionModel> getQuestionsByCategory(String categoryId) {
    switch (categoryId) {
      case 'ciencia':
        return List<QuestionModel>.from(cienciaQuestions);
      case 'geografia':
        return List<QuestionModel>.from(geografiaQuestions);
      case 'peliculas':
        return List<QuestionModel>.from(peliculasQuestions);
      case 'videojuegos':
        return List<QuestionModel>.from(videojuegosQuestions);
      default:
        return [];
    }
  }

  List<QuestionModel> getAllQuestions() {
    return [
      ...cienciaQuestions,
      ...geografiaQuestions,
      ...peliculasQuestions,
      ...videojuegosQuestions,
    ];
  }
}
