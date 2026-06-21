package com.exam.util;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

public class DateUtil {
    
    private static final String[] DATE_FORMATS = {
        "yyyy-MM-dd HH:mm:ss",
        "yyyy-MM-dd HH:mm",
        "yyyy-MM-dd'T'HH:mm:ss",
        "yyyy-MM-dd'T'HH:mm",
        "yyyy/MM/dd HH:mm:ss",
        "yyyy/MM/dd HH:mm"
    };
    
    private static final SimpleDateFormat DEFAULT_FORMAT = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
    
    public static Date parseDateTimeLocal(String dateStr) throws ParseException {
        if (dateStr == null || dateStr.trim().isEmpty()) {
            throw new IllegalArgumentException("日期字符串不能为空");
        }
        
        String trimmed = dateStr.trim();
        
        // 尝试多种格式解析
        for (String format : DATE_FORMATS) {
            try {
                SimpleDateFormat sdf = new SimpleDateFormat(format);
                sdf.setLenient(false);
                return sdf.parse(trimmed);
            } catch (ParseException e) {
                // 继续尝试下一种格式
            }
        }
        
        throw new ParseException("无法解析日期格式: " + dateStr, 0);
    }
    
    public static boolean isAfter(Date date1, Date date2) {
        if (date1 == null || date2 == null) {
            return false;
        }
        return date1.after(date2);
    }
    
    public static boolean isBefore(Date date1, Date date2) {
        if (date1 == null || date2 == null) {
            return false;
        }
        return date1.before(date2);
    }
    
    public static String format(Date date) {
        if (date == null) {
            return "";
        }
        return DEFAULT_FORMAT.format(date);
    }
    
    public static String format(Date date, String pattern) {
        if (date == null) {
            return "";
        }
        SimpleDateFormat sdf = new SimpleDateFormat(pattern);
        return sdf.format(date);
    }
    
    public static Date addMinutes(Date date, int minutes) {
        if (date == null) {
            return null;
        }
        return new Date(date.getTime() + (long) minutes * 60 * 1000);
    }
    
    public static Date addHours(Date date, int hours) {
        if (date == null) {
            return null;
        }
        return new Date(date.getTime() + (long) hours * 60 * 60 * 1000);
    }
    
    public static long getMinutesBetween(Date start, Date end) {
        if (start == null || end == null) {
            return 0;
        }
        return (end.getTime() - start.getTime()) / (60 * 1000);
    }
    
    public static boolean isSameDay(Date date1, Date date2) {
        if (date1 == null || date2 == null) {
            return false;
        }
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMdd");
        return sdf.format(date1).equals(sdf.format(date2));
    }
}