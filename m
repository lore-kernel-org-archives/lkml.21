Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796086;
	b=5ZPUWMU9SMligeIeAggb8eI2Me5zt0g/paR7gOugGg651/QKLkVNz4Nc4Pxvm4Z1Co2z
	 F8kUljDq5XTqisrSe6RRdVIXPj3MkWTvNq1FsqpZYFeyRQqRj94pecRJsvqdHlPFYGEiR
	 Q9ngvPlnEaqV9nY8BRxK2y/ealuA43PeL6Xv0Mrvan+l8L6bS5jd3cSJLtjUANXSkY2Q7
	 YpRWhMoroGRpGSYKoFyFYwpHLLrTSBZjK+mq7Ti5I0fOgD/90JbqYdokf3fBTUYICLnrf
	 2ItRlWL62q0hLY1n6MjJSedk+fD3EzAYLd9OyADPDRPOcak4odFEUN6/oaLQxH4NClw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TNdwbs4Ek2CLtsm2OGskgD4j7bzpfE5WATrC1zykrFs=;
	b=YBiZXXwd4NFoOnEV20uNsr8TGAvaE798uUy6D3Tz1/ltGQmf1m8iL09d20UwxMErFeL0
	 86kiJrwEkBnh1tOfL9rPEVNr6Zkz8CBnH3qpie8BbygWhY7y/yRuAvtTuT22GVVM9eF3M
	 mJtSLvagifnODl/Sm/EQGEVues2cNYSNIsZebZ/uzMyEx82y0+HTzGkgHC89NPiRk5Q57
	 Ar3qQI8FJtQXX239GVqmEVkwTrTIOO2M0nW4DX0ukjY8wyJNcKaivQJd+JCXwvOTvqUSD
	 RuoG4Kewwv/x8GpPZswR2CNghnlIZEYCTbTRW8d8oxEQIHdSBm9Yt9pqSOYgQ1nxF5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZssNoGT;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E775606A689
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 09:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E775606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZssNoGT
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa699ce1cso14861081eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 01:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796085; x=1799400885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNdwbs4Ek2CLtsm2OGskgD4j7bzpfE5WATrC1zykrFs=;
        b=KZssNoGTfLzH8Brq3jkfeHBol2yLqU7fHfwz5GpRMGKx1CNOmZJQpQCsPjdt2m926Z
         qsgvPr2EuJlyf+uZxtnsluN0xWw9cX3tE9wzKBinfGr5I3JiTCjcgyMXX8z/flKBsfVb
         GTm/XsvUcB2HngbCLRilnUcjYe1dwbZQi+4p/rFWF18diM1Ns0kR8ZL+lnadxudGzQhM
         xA1zf1eFGjuUYVN7xfBkLeqkvezi5GXWVjyt9Y6uimRVLIU5vl5OGt0gpGn7qTxP1P0K
         vLMNrWw64kpp8tQC1A6Bv6OmyCxF4i6ebyT21b8XRE5zw9Gfw499UEApOQHFZgLVdC+F
         jgEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796085; x=1799400885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TNdwbs4Ek2CLtsm2OGskgD4j7bzpfE5WATrC1zykrFs=;
        b=mNA3NN8fJxcEenEPc6cwGmdBMr3JDVzUSrn6i2OVG68FFUvJr6Lfcj3kWE8Y2Saki+
         N6bh1zWkjUS23A2qrH9b6+snIfDYbWmcAj4xw5bZ30P91lTzjkrWikQWsigYKrau6OuM
         s0vzW/gF1Y3D+2fbjMVtYJIWutQFblUFHdPmQFUZLzDZgbqEFJAhA7t4INMd0+44Yyby
         dAOXCohIGIoRyy4zzz3/Ea8pa9tLKliF1H5sFWGc+bD/h4FKV60+dIXcfZcY4jJgJGbt
         NlIRcGF4utuZcLDgexxjIm+lCqZf13l0dj0XwwYPBB6KAP1YqiHBAalC1s0pPMPfi7zS
         h+ZQ==
X-Forwarded-Encrypted: i=1; AL+hErFhlm/bYArGUPcKVGUB6eUn7Ojxd8r7bgIo9HFAeWW7nl4vbxlsCsGFMm1gnmdCsjoJ37ipS05G8ZswpNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7IlJ7ZN0Ugsr4loJK1FgqQMj/3Ph+i0SIvlQe3u/TS8zGLBsV
	SwpYN6OFf8TCyMV1SQqP2DvzN4Li2YIHC8AobucnjGuI8RHxwIoZyGvg
X-Gm-Gg: AZFdTZc/GV9ueHLc1/XW7GtdjMax60w3RdobtiKx7+SSKp1bo8AVgP3EiEAM7Stl5Q/
	hTUTKyhAtzqzzGiNwJWyltv4+Jo9aCcux6hG2GBwNion00ENLD9dcutdowzsqu+5iQr7YCcBcUI
	bR1zmQN3dFrbU2kweYXhc8pFSi9zgQ5vJQ6QTluP+ML/pI7p1J1k4kxfvk7igdWpjaVdYEW0csr
	qGjKCRg5jCAXxE8JLYMavOl/j6+QjWmNk6AMYSViZGTXDEnJkfUY1p41CpYdI/9p4TTb3Ulh0UT
	O5isjkFLjgT2IkqExn95g/D5k7RQqIFlWGfPzah00IQJkwzpKFxQKRcNgHrm3V2HJNlqMfczsgC
	idY+Ukt16/n66Ct1+12tym/Fp6UnsFpW80H4QiX3/cj20TuT91TkvwSKtmKxN/5ueby+5hLHD4e
	73NCsm2OSIcTSMLxO6BObqscYKcEqZegtpSmM12siJD08PQHP9wFmhJN+/+ckyNBlaweuELQF7Y
	LnjrNnKL/PiJwYNUZ3oj7a2Av/TYMQ5hVeNVEhmePxAPgW94jnFSzSZwu4MoO45Yo4xIQFV4anO
	CF2WDfHzf8XkdIQcZeQvk8YNlkl58JwE+rhnNWHa44yYlw==
X-Received: by 2002:a05:7300:6da4:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38b2783baf8mr40886786eec.6.1798796084629;
        Fri, 01 Jan 2027 01:34:44 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:44 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Seokwoo Chung <seokwoo.chung130@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 4/5] docs: tracing/fprobe: Document list filters and :entry/:exit
Date: Fri,  1 Jan 2027 16:34:21 +0700
Message-Id: <20270101093422.1854878-5-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101093422.1854878-1-congnt264@gmail.com>
References: <20270101093422.1854878-1-congnt264@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: "Seokwoo Chung (Ryan)" <seokwoo.chung130@gmail.com>

Update fprobe event documentation to describe comma-separated symbol
lists, wildcard patterns, exclusions, and explicit :entry/:exit
suffixes.

Signed-off-by: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 Documentation/trace/fprobetrace.rst | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/Documentation/trace/fprobetrace.rst b/Documentation/trace/fprobetrace.rst
index 3439bc9bd351..96e62eaec53f 100644
--- a/Documentation/trace/fprobetrace.rst
+++ b/Documentation/trace/fprobetrace.rst
@@ -25,14 +25,17 @@ Synopsis of fprobe-events
 -------------------------
 ::
 
-  f[:[GRP1/][EVENT1]] SYM [FETCHARGS]                       : Probe on function entry
-  f[MAXACTIVE][:[GRP1/][EVENT1]] SYM%return [FETCHARGS]     : Probe on function exit
+  f[:[GRP1/][EVENT1]] (SYM|PATTERN)[%return] [FETCHARGS]    : Single target
+  f:[GRP1/]EVENT1 SYM[,[!]SYM[,...]][:entry|:exit] [FETCHARGS] : Multiple function
   t[:[GRP2/][EVENT2]] TRACEPOINT [FETCHARGS]                : Probe on tracepoint
 
  GRP1           : Group name for fprobe. If omitted, use "fprobes" for it.
  GRP2           : Group name for tprobe. If omitted, use "tracepoints" for it.
- EVENT1         : Event name for fprobe. If omitted, the event name is
-                  "SYM__entry" or "SYM__exit".
+ EVENT1         : Event name for fprobe.
+                  - For a single literal symbol, if omitted, the event name is
+                    "SYM__entry" or "SYM__exit".
+                  - For a list or any wildcard, an explicit EVENT1 is required
+                    (group name can be omitted); otherwise the parser rejects it.
  EVENT2         : Event name for tprobe. If omitted, the event name is
                   the same as "TRACEPOINT", but if the "TRACEPOINT" starts
                   with a digit character, "_TRACEPOINT" is used.
@@ -40,6 +43,12 @@ Synopsis of fprobe-events
                   can be probed simultaneously, or 0 for the default value
                   as defined in Documentation/trace/fprobe.rst
 
+ SYM            : Function name (or entry in a comma-separated list).
+                  - Entries prefixed with "!" are exclusions.
+                  - ":entry" suffix probes entry of given symbols (default).
+                  - ":exit" suffix probes exit of given symbols.
+                  - "%return" suffix probes exit of a single symbol.
+ PATTERN        : Function name pattern with wildcards (You can use "*" or "?").
  FETCHARGS      : Arguments. Each probe can have up to 128 args.
   ARG           : Fetch "ARG" function argument using BTF (only for function
                   entry or tracepoint.) (\*1)
-- 
2.25.1

