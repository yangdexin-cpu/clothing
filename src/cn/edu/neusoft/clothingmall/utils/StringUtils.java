package cn.edu.neusoft.clothingmall.utils;



public class StringUtils {
	  public static boolean hasText( String str) {
	        return str != null && !str.isEmpty() && containsText(str);
	    }

	    private static boolean containsText(CharSequence str) {
	        int strLen = str.length();

	        for(int i = 0; i < strLen; ++i) {
	            if (!Character.isWhitespace(str.charAt(i))) {
	                return true;
	            }
	        }

	        return false;
	    }

	public static boolean isEmpty(CharSequence cs) {
		return cs == null || cs.length() == 0;
	}
}
