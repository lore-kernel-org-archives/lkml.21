Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043370;
	b=JdXtquaP2RfNP1KYt3VMIliLnYgorWJyKWLUUD31o8gjF4Mp7ptUh48nfcRwkHjMjZC4
	 1bXJxsf1zDQk9x5Qwm121W5TfiQlzIaYhsDYIp6VYVA9BUntNSTR2Bx+cER6t+RWdhK6+
	 EIVfME/5veMYCsnt2+bwtg1j0njm9EcdsF1hvj2KeY7cdT5UiXmLgyYyVtwqhvhJZE2o7
	 7PQPmjz8HlAsgx5ovKUK8PTzxtgRlmhmxd0N1LOxptS7kQAISpxPGz4f794Sxt0MzWjpq
	 j4b8wHL7FKtoEYeCuGZ81oMPQGR0UNyQVvmLCT+4HHVXk70pCVOBbclgDD6n6OrMCNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=z49MEnSEMTTPulUvnX3mC1j6+RjZ98X7wWOuw2hUt64=;
	b=iCI2iMhJhVDkr6C4LCPwVmU95MrQ0FrjlM2p6g7uBpMLEczaF7L/Lbd//bLLQNbvXKa0
	 31DYZfI5YK3OKs2xfw2++ua5Ee0Lhp8kW7fkKT2BvmRdatQDRrfrX307ha2L/SB8mu1o8
	 3BuzUGrU1zauTT4FcGWQG8Goj4qnwoPyP3oXE7kFI6Lqlzch+0OH5IlmrZJ1/3DLQ/6iO
	 SOFg59J2Fh5d6VDYVMdNRIkfUc6TRwTofkiMX5qWf8VpEEf0wJ81uE6IPVk7ep6/0nK4G
	 7IBuoP9TVhhGx4DSVAdKj/xvOjzRmb9XukYw7k76KWEoOQh8BFIu1X/CQOQd+bOflqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uY2QxzZ1;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87181606A6B3
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87181606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uY2QxzZ1
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so85373975e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043369; x=1796648169; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z49MEnSEMTTPulUvnX3mC1j6+RjZ98X7wWOuw2hUt64=;
        b=uY2QxzZ1L8p37ItaHH+AEhiWbU1yuAtYTOqo+hpGVlOoRg66zjoMP389gJMcKaCnM2
         xEEPR1+Nwlzpmcj05/V83zcfEkdLKSvSDnePrc9Z0eIBU3zQpRWztRGGbcuM91bIFp3H
         o+6+8MN48Ua2Uu3KVgTJ/GJd8XQ5kZRQQSuyHz0qZHku/gRybBtRQBOYNZC5sCzlx/pE
         CZ7jko3FZxayAvELDzoAz7dTUOnTGpxbXoJZQFpZBH7hFjvHLn+09aoHRD5NhvCucohW
         IzTPE17fFyLPBnxMWm1c0+sISGsXQk879+IkcIfTfUDAst3T+6A6y0Tr3ksnYRoznlfX
         Xy3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043369; x=1796648169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z49MEnSEMTTPulUvnX3mC1j6+RjZ98X7wWOuw2hUt64=;
        b=jk9aP434Z96QNox9szKge6fVKSZ3wzx9NIj2Z8M7KOkvHIzbNDx4J7SlgT5beyBqQ8
         tyF0+xqf1QCszvJdYcsxfA0OGR+2/IgChxYjwhb89kgE6NGBBWSoTs5K+wkKAXB3ZLW3
         G5oMjHFWOJDaZrBoN7M4v4EmhUSnB1iIMlPP1XP0Jr8PcB+oR20p3rI+mzErM3Syd2N2
         NBDI9YbTbeCNtcEolB6oaURmKH9C9+IQWhSAQV9w4c/5okvqkCI3jg3AnwsW/vSmwuIr
         WLuy/TF86gi7nIzX9WvByFOhbOldTWyRFvlAN2h1Sj0l+d8lOQqqtungq48gNh/T0pLk
         E5FQ==
X-Forwarded-Encrypted: i=1; AL+hErECH1/0yHBWbEglKopEZghCorOJaN3rlwDvKH/5ReOEJLO05jLPsF6jPBWEOEq+oUAKsMiMH2igMYIpaZc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9etXsg/eceteosxLg3W4lkivdyaPE7bXE2iwMe1nqZmavt5TD6
	7lcfSuZg0VtikLxZY3aM9pdfrhsYIk8ZYzkkL7Vu38aWUJ6abOUKPxlvAVRIrt7pgX8=
X-Gm-Gg: AZFdTZctno1+wvm0mTGTW2KN18d6tLyVvgxyF32GjniSpYIdDOBahG+qMGfR16t3VjX
	IvQpsdCjsJ4XmcUid7daQNwzrxcI7A8R2cSTqyDJBPvuIZ6l5aNDNcFRGlTOhETNK5FSZbespBV
	5D/28ee6ncCOJgtZkRWuCjz/gP8PZjLNG+eXiD6am3jhNIa+OTSz+/Df20k9xDdxIP0QJ7J8Ghj
	FagCVeU+UMQH+t//nQeMhUTnZAKWwpxE23VqN1KeNxiTRNu9/7utQu/6bBd/muAeN8b7PnqWnbg
	8Mey3JA/+V3eVehLkqwMbPvWJZ+nsjzJD2DQv+bRnVCGLDXArK5a2seQww+WWX1CdCeswq1LRc4
	MhP+EoRzAwF8TgLvp8xkO5dvHZ+mBQ6w2Ro1oSfuAeNBzQCXxxbKMcSpXdVQidM/St2a1F3BU96
	9OLEH1hEKXubnRfjJYz+8Hcr9ylX1k0Kr91Fx8eCq8NHfUpYAbvRPGhJuZvFfvNxh694JqFegk0
	3Uybvu6qCzCq6tZyhOlb1qN6pjkaIgrRdj+7v+sVjVK4whBf4bRR8KVlK1OS1/lFfEiqqwNrBRM
	AOh9tHOKiivXtAOK27aQ7IKWtEbFHsh9
X-Received: by 2002:a05:600c:4e48:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bbc5073e19mr55964535e9.30.1796043368828;
        Mon, 30 Nov 2026 04:56:08 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:08 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:20 +0000
Subject: [PATCH v5 08/19] perf cs-etm: Use instruction length in
 disassembly script
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-8-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

The disassembly script adds four bytes to each branch sample's IP to
include the final instruction in the range. For an exception sample
whose IP identifies a faulting or interrupted instruction, this
incorrectly includes an instruction that did not execute.

Use the decoder-supplied insn_len to calculate the exclusive end
address. This preserves zero-length exception entries, includes executed
syscall instructions and also uses the decoded size for Thumb
instructions.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index 5a7daf927bea..7cf0af5d2780 100755
--- a/tools/perf/python/arm-cs-trace-disasm.py
+++ b/tools/perf/python/arm-cs-trace-disasm.py
@@ -315,11 +315,12 @@ class TraceDisasm:
         #     [ sample_prev::addr .. sample_next::ip ]
         #
         # sample_prev::addr is stored into cpu_data and read back as
-        # 'start_addr' when the new packet arrives, and sample_next::ip + 4 is
-        # used for 'stop_addr' so objdump includes the branch instruction at
-        # sample_next::ip.
+        # 'start_addr' when the new packet arrives. Add sample_next::insn_len
+        # to sample_next::ip so objdump includes the last executed instruction.
+        # The decoder supplies a zero length for an unexecuted instruction at
+        # an exception entry, excluding it from the range.
         start_addr = self.cpu_data[str(cpu) + 'addr']
-        stop_addr  = ip + 4
+        stop_addr = ip + sample.insn_len
 
         # Record for previous sample packet
         self.cpu_data[str(cpu) + 'addr'] = addr

-- 
2.43.0

