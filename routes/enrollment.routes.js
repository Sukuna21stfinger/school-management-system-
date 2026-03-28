const express = require('express');
const {
  getEnrollments,
  getEnrollment,
  createEnrollment,
  updateEnrollment,
  deleteEnrollment,
  getStudentEnrollments,
  getCourseEnrollments
} = require('../controllers/enrollment.controller');

const { protect, authorize } = require('../middleware/auth');

const router = express.Router();

router
  .route('/')
  .get(protect, authorize('admin', 'teacher'), getEnrollments)
  .post(protect, authorize('admin'), createEnrollment);

router
  .route('/:id')
  .get(protect, getEnrollment)
  .put(protect, authorize('admin', 'teacher'), updateEnrollment)
  .delete(protect, authorize('admin'), deleteEnrollment);

// Get enrollments by student
router.get('/student/:studentId', protect, getStudentEnrollments);

// Get enrollments by course
router.get('/course/:courseId', protect, authorize('admin', 'teacher'), getCourseEnrollments);

module.exports = router;