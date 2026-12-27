Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351039;
	b=KQOF3jYnd8xfHzg1vU/AFO7SSf2TsEkJHkrSaCHuUTU4RfH5LyAyu2kzO6bsC/LxQlfT
	 XoBLWAdFaCt+gUNgf+3fPvlPAySNtDQen0O6oVgQl2rr8P6+1N9Zbk3fhvszcr8eMTzwu
	 Fke3OtroCUo7KXT9pNId05KKtpA1P3jNseRDRLUp+kWkcbYXp3vVIls7K+veIcbwL3/i2
	 +dITxjXPYGu0D5y4XrIz2rttYB/WduArWYe5iONH9GEiOnlp6FxyrPmhDzFp/8+rbyw17
	 rPBtK1bWpiPSEd/HAIY2OGhQFxV0bxWY8IBUaRyPXyTlS/05sIqceV4wrvAB1++7v3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t5nj0ZBbjTrbW0kDxTvDyYaKaD3ER5kYumKJf2pZIQA=;
	b=1H0OfnOx940g0Rd3aIU0jrM+qLzG7kogN6BKf+wWs7xXhhKQHdvZ4knQZHKrKFvWDAxB
	 dSqW9caNQRGPnhGlPmxbOXssBBbijUIRajW3S0M8yskDGGgsMrAo5Q0lMgwSnFfBrnmzl
	 3qiamEq9RBEA3makWTBdUIDeFTWpc13S7NXNNio6v9zqhQawn44FngzSYWwtsATCtlWZ7
	 iytmyDQm0YyaRQbMEaqdMzpNcvuNZXnmJPfAF1751gUEcv1eh9UtdlcFaVUcDOuMxhSM/
	 LkLtaz8Vt/DRBelFd0BvMNCf676i4r2AYjNX8IUUvt/wv3rYwChwylOPZeGkvzYi1cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqHGYMFD;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3896606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3896606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqHGYMFD
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f77259413aso22359105ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351038; x=1798955838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t5nj0ZBbjTrbW0kDxTvDyYaKaD3ER5kYumKJf2pZIQA=;
        b=rqHGYMFDn45tDTlfGvs8XFLKFtnLnQaVDBZYvZbCpzPZx1SfCdfCYONyAIIIkD5u0Z
         eyuHGf95kmviw0WMpqcrNwAGdINzkUCOcpSZ1MsuC/Uo+lPZgQbJ0ONkxG5CPwwdnR0u
         UEltPotgaPmVyxkFEYqqEVkrxlJH5Ye8J3xYT0YarpwYtRz2+dwYVnN7drBCSK/KZg00
         L1Usay0yLD36Ae1MXZ8NcvCbya3MTt8C8KJMoNqt2MWCu1JjXO/zSwYhNqN6ltFqLQ1n
         tfrvZEAJGF2/YvSfy7s9M+wcDAwUUBqOUr5onIk1Lno70z4MU5iG4QvQ5KJX7UI/KPmK
         4YHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351038; x=1798955838;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t5nj0ZBbjTrbW0kDxTvDyYaKaD3ER5kYumKJf2pZIQA=;
        b=cZ2iaCsr3Y2yoGN61O1ZQ5VO7XLdwbuKXWTS1JyA64+249x49HVyOqxm4IG204i5OL
         RhYje1m34mzGGfbezseGTIDmkEKua/z7h81dVJZ2R+hQGy5dXjZOl7p6NWW1FxO4K7W8
         JJZjrwG2k9cx4H8wum3jYchKHFFeVWrbNpz3Za28Mbs6RfQtXI4C2HtBaBpBt8QuhlpS
         YwNm37MqEWVDwHGYtPtwQMHxEXOKvmWAq91o8lqNCD+o9RfswLYD773yyOz48WhmYVfT
         SCydCtsmggQGBrjptWgzCqEOZaBNw8shtjtVfB9lL0qY43JDl32IUUdx9sVaDA/IwjRT
         b00Q==
X-Forwarded-Encrypted: i=1; AL+hErFcNy8eEL6Yxn9ITwYXVZiXUwpbCkhshNLqK+oC57KLW7y2Z2KX03lQu5zUd0+bAkTQunvNsmPVLqIvYnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBWR9Y33wowlQ9xV8tmeXFGsDY5qgfiVAAoTmqPUimAHRvK0SY
	tifEUmGNNTwH6x2g5n/u7wAX89K7aoCarDGI0gWfCydIWQh/qhOQ/UwB
X-Gm-Gg: AZFdTZdsJno2eEnNk2xR59m+jU8ZL4w2Jxk73u6Q7uollGGpxtzs3NieiAPPpowPJqN
	YitK3idZaFfNsmxRepCPzk/WS8Tpek//JIBO3cUmbFHGOy6PtZo7UROAt+XHWhOcEbLxVhjaZCH
	L+1GaGtxh1euwahlZ4JgvUtSAU0yQz8rxVmCwsrMITyVwHK61CODUoGmHarbBAmoQTLOugDQCHZ
	eWSd0EozFeb5iDqiKS6/4+GihoiFSI8JQ4wBIgukCdJ1xfVa+5Q9Or3PmAqKZtOs9RYtvW0NpcB
	oUg+u+TNLhGxCrPXXMwoy7nJ12C34MQ9EtwbYIo0ns8xJuhg9OEkITjAhH7gYrkok9/j5Dl5N7m
	fo3TnHCrUgWJMtX09u56JnYkedo1Z20DTjHdPsVwBpgx9eGGcVKsqC74RijDxB/IBqZ1kLmw/Z5
	b/LcsRkkcVaFLWGJFlx/9S1oNQ8uyHyKxNuQCL5L0/9yBHqDn0FxdLX4JrqnWFYmuf/QzV1IOUj
	MjbaCP1nJJyTFRfTxrIga93XzuoeLqGP0ke+2s8I/7TenZhm5G0dcS9E2IAFoemPmzCD7CVvsF0
	BsOtAMJELEjVAhiCkpLCdgOss1A/4XMxoEu5W33NQ5Pkmxt5qcgadBJLK8iLcrA=
X-Received: by 2002:a17:902:ec8a:b0:2ed:790:b8f8 with SMTP id d9443c01a7336-2f77210c0f9mr149790555ad.2.1798351037838;
        Sat, 26 Dec 2026 21:57:17 -0800 (PST)
Received: from [127.0.1.1] ([61.173.158.134])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm159524435ad.19.2026.12.26.21.57.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:57:16 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/3] rtla/tests: verify tracefs instance cleanup
Date: Sun, 27 Dec 2026 13:55:57 +0800
Message-ID: <cover.1798350957.git.chaosheng.qu.linux@gmail.com>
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
Content-Transfer-Encoding: 8bit

This is v6 of the rtla cleanup tests, based on current master
(a79543c10b20).  The two code fixes are already in, so this series only
contains tests.

v4 replaced the separate cleanup.t and helper script with a cleanup
check in check(): every test case now verifies that no tracefs instance
created by rtla remains.  Patch 1 also makes reset_osnoise() remove all
instances rtla can create, including osnoise_trace and timerlat_aa.

Patch 2 adds explicit tests for the -d/--duration option to osnoise,
timerlat and hwnoise.  Patch 3 adds set_timeout_signal() and tests that
SIGTERM (timeout's default signal) and SIGINT stop osnoise and timerlat
and remove their instances.  The SIGTERM cases fail without the handler
that is in master.

v6: pass --preserve-status to timeout and expect exit code 0, and match
timeout's "sending signal" line.  Without --preserve-status, timeout
returns 124 for any exit after the signal, so a failure to shut down
cleanly would be masked.

v5: https://lore.kernel.org/linux-trace-kernel/cover.1797661487.git.chaosheng.qu.linux@gmail.com/

Testing: v5 passed on a 7.3-rc7 4 vCPU QEMU guest: the cleanup check,
the -d tests in top mode, trace-output and failed-action cleanup, and
the SIGTERM/SIGINT tests for osnoise and timerlat, including the
negative case with an older rtla.  v6 only changes the timeout
invocation; I did not re-run the guest for it.  I checked the
--preserve-status behaviour with a small signal-handling script, and all
four test scripts pass bash -n.

Chaosheng Qu (3):
  rtla/tests: Verify instance cleanup in check()
  rtla/tests: Test the -d/--duration option
  rtla/tests: Test cleanup on SIGINT and SIGTERM

 tools/tracing/rtla/tests/engine.sh  | 19 ++++++++++++++++++-
 tools/tracing/rtla/tests/hwnoise.t  |  7 +++++++
 tools/tracing/rtla/tests/osnoise.t  | 16 ++++++++++++++++
 tools/tracing/rtla/tests/timerlat.t | 16 ++++++++++++++++
 4 files changed, 57 insertions(+), 1 deletion(-)

