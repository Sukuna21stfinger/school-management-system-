const express = require('express');
const {
  getAttendances,
  getAttendance,
  createAttendance,
  updateAttendance,
  deleteAttendance
} = require('../controllers/attendance.controller');

const { protect, authorize } = require('../middleware/auth');

const router = express.Router();

router
  .route('/')
  .get(protect, authorize('admin', 'teacher'), getAttendances)
  .post(protect, authorize('admin', 'teacher'), createAttendance);

router
  .route('/:id')
  .get(protect, getAttendance)
  .put(protect, authorize('admin', 'teacher'), updateAttendance)
  .delete(protect, authorize('admin'), deleteAttendance);

module.exports = router;