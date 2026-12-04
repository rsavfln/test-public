FROM alpine:3.20

ARG CACHEBUST
ARG P_SPACE
ARG P_QUOTE
ARG P_DOLLAR
ARG P_BSLASH
ARG P_EQ
ARG P_LEAD
ARG P_NL
ARG P_UTF
ARG P_BRACE

RUN echo "PROBE CACHEBUST=$CACHEBUST"
RUN echo "PROBE P_SPACE=$(printf %s "$P_SPACE" | od -An -tx1 | tr -d ' \n')"
RUN echo "PROBE P_QUOTE=$(printf %s "$P_QUOTE" | od -An -tx1 | tr -d ' \n')"
RUN echo "PROBE P_DOLLAR=$(printf %s "$P_DOLLAR" | od -An -tx1 | tr -d ' \n')"
RUN echo "PROBE P_BSLASH=$(printf %s "$P_BSLASH" | od -An -tx1 | tr -d ' \n')"
RUN echo "PROBE P_EQ=$(printf %s "$P_EQ" | od -An -tx1 | tr -d ' \n')"
RUN echo "PROBE P_LEAD=$(printf %s "$P_LEAD" | od -An -tx1 | tr -d ' \n')"
RUN echo "PROBE P_NL=$(printf %s "$P_NL" | od -An -tx1 | tr -d ' \n')"
RUN echo "PROBE P_UTF=$(printf %s "$P_UTF" | od -An -tx1 | tr -d ' \n')"
RUN echo "PROBE P_BRACE=$(printf %s "$P_BRACE" | od -An -tx1 | tr -d ' \n')"

CMD ["sleep", "3600"]
