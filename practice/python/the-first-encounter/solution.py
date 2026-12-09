def string_to_number_mapping(s: str) -> dict:
  result = {}
  for i in range(len(s)):
    if s[i] not in result:
      result[s[i]] = i    
  return result
