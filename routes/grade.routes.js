const express = require('express');
const {
  getGrades,
  getGrade,
  createGrade,
  updateGrade,
  deleteGrade
} = require('../controllers/grade.controller');

const { protect, authorize } = require('../middleware/auth');

const router = express.Router();

router
  .route('/')
  .get(protect, authorize('admin', 'teacher'), getGrades)
  .post(protect, authorize('admin', 'teacher'), createGrade);

router
  .route('/:id')
  .get(protect, getGrade)
  .put(protect, authorize('admin', 'teacher'), updateGrade)
  .delete(protect, authorize('admin'), deleteGrade);

module.exports = router;