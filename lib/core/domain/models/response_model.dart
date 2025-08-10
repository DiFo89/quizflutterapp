class ResponseModel<T> {
  int statusCode;
  List<String>? errors;
  String? errorMessage;
  T? data;

  bool get isBadStatus => statusCode > 201 || statusCode < 200;

  ResponseModel(
      {this.data, this.statusCode = 0, this.errorMessage, this.errors});

  ResponseModel<M> clone<M>(
      {M? data,
      int? newStatusCode,
      List<String>? newErrors,
      String? newErrorMessage}) {
    return ResponseModel<M>(
        data: data,
        statusCode: newStatusCode ?? statusCode,
        errorMessage: newErrorMessage ?? errorMessage,
        errors: newErrors ?? errors);
  }
}
