Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260556;
	b=0i2JudX60putBJJtSpCzNH4daYercPEeTTzBIb82L7hqGLeXA7CSm8waXtWo/709KzXy
	 TSl1doyXm3A3GkOSzgZtl7nw2/SNv4angO6wLfNq6vpydtuDYxqarh7DnXXOmDbKej5G7
	 7WUFisQ5grQiEChNfjVlexQ1fy6kIzr2KGvSKNf0hPCR7zTMcLHAggLR4pSduam3khWhO
	 Zgxi82VaI3QpsICaL2oVApPqUE+Q5xlUbrH/6vVHcOF1MivxUxMCmt+YBfZPTY/PN6Bju
	 unoM3+0ad3IWEkpsso4PWbwamsfpYJtROh4VCL9pIr0rjHO1qeOyJslcWLw9jIeqZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7MInQe36JGHwGLde7w882mklZjcgCZAnBEKPRtZfhf8=;
	b=j7ICvKOFbevJkzAwB+VSI/HMRxQmgasVo+SjpS2/92Fsd1hdDl5ayxNKUg4QjGrGqE7X
	 ayttt1RAzXumVRByZVkmcat224FtHOtsKDB35d4QNkVUMitifHY/4w4FCZCPeBJ41PwlV
	 eBmnNLJfMzfvK/zJD5wKPi3umABfLqzRoZbxa2i+Ch50wf72w7zJPg4thtPk1yAubRPRD
	 qmfF8uhPqJjg9Bz5fLkuk4pW34OK8kQ9SomVO6IHYCufJtQJkk73mKhrjsIMPFcf8OqYj
	 3tRCVwREhTedgQDUxUZbVrAJhKYMSGLcAaYRbdzdzn1MmD/TLGBlEFGHPGQDaLxJ5Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pMGAwQZB;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B89606C5ED
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B89606C5ED
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pMGAwQZB
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1932388f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260555; x=1797865355; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7MInQe36JGHwGLde7w882mklZjcgCZAnBEKPRtZfhf8=;
        b=pMGAwQZBdSeS7LRwMBNyDmjCDVa4M2dr5rolV/fGmVq3psYgUvNuoFScr+zykj+W4L
         kFVPuaBF3xCmN381AtYpVm01CMk9XCUO7OGnW3wf43BApMcavrK0xsPPMa8JzEjtThZi
         ncz42hgXCtMWhbv8ns999qU7TMu5NIFbSyQSQqf+3eBui3jc4RtmGOGQXyertPqUbrTB
         vTfRZl7dKvJTGlqUpfPhxzXrjy84EDgfolqsKByP/Qk+czO09XyhEf/s91vgMgsSB/SL
         EO0WWnJJ68beZhzGkjafJ4Fw122ywnUrlmrcNLt2aziyjpmM1FekB7tAuHFQDgF21A7U
         Gm/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260555; x=1797865355;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7MInQe36JGHwGLde7w882mklZjcgCZAnBEKPRtZfhf8=;
        b=alWEXyHjdM/+f0V3j4EGKjHjrt52ut6mFx5ri8e0RME9PR3NiBi07cX97fa5HArY2x
         sg8dblaP/9N1v2eLG85j28XtamyD3kHFyNIrN/I4mrGdR404xmZ6+RVPB7VA0ciUNWGi
         rBvEgNjc3s1NbU3unbqZjm935JTteMy8zVfKGi202MKU9DG0PIz9VyNaXz76j9iRdE8D
         21jEWe6p2Pu0nYWVgrwZzOjo15bbj4oSqY2xS4oSQEGKhOmmvtaziFJaBIEgDDkWjZ0r
         u3jYapbiOePBkOxdoXiwvOo9bfEFHY9AMakjZfDUCMv7V9Pq4t4GQlT3CwWsxsVfCYRz
         L/wg==
X-Forwarded-Encrypted: i=1; AL+hErECFIIR0soSaO545pEPjlFV7NOOQoQxTGENARvhZmC78Tgmjy7F4QyHigv0KIWaiHaLzo0ypivrLSHskcE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hlWujRlLDMFR7CjBEMPQH14ol/4dEk4TD2XYZew4O5IbosCvU
	3PlEUYNAUzzQn6Op25FSITqx1NZHJSsQVbmH3MhjBGZcKIxPoy/5Rs+P4lbKWY4duag=
X-Gm-Gg: AZFdTZcbx+clLpkNrvao/Sbt0NImAvO58nbzxYamNOB9Hqs6PYS/wbEInx5/O/Eig91
	Y6l5nB1SKMj4S3dfGVNmjC4DVz285xmVr0KIQW8hwY5HeAxAdE/DgfBaieM7kPsi1cjL5pUMhsn
	2ihbN4eFx6BQgjUtiEtvRHY9hCxPDKATMCzTPl2rhHXMykN5NEkjDCfWJL2pkmP9S/mO5A+V4s2
	H4+jaNlsvz4GPKadxweVgENSW3tr/FOYHhgVBghqg/pj6NKbbupd5TDE1w1xveVyvvAnyoKCFLS
	43bv2jVcLpgQYuYM9HyjqxQNZ10gxCOjCy/tJbYhGurBksekN8+wO/Wgo5QYHJ4OrvSz6SBI0DH
	wj2x46IAoOKa2LV5HmA/hSFqydpfgStMEcchYbnT/C00gdv9Jh/X+TDXFGo7ylPhHDGbO2SSKFG
	1SevyMgEo3PP6C7SluIK5nUnwYM6kj8EVc7PHGh/2c2ZOOgk9hbkHGUNdiv4s9ujkOer5II9PSU
	ObB92yS4HTzDQCxR0vF05VkjXFXARMpZ0xKTdTxJLk6Z6IZ9gso9lRs9yy6X6t5W8XOg4gVfE9R
	3vWQrpHZUXGe+T3S+M6taYQy/qu/GabX
X-Received: by 2002:a05:600c:8b85:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bd813f5866mr59648145e9.6.1797260554748;
        Mon, 14 Dec 2026 07:02:34 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:34 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:33 +0000
Subject: [PATCH v3 28/36] perf cs-etm: Require OpenCSD 1.9.0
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
Message-Id: <20261214-james-coresight-jit-v3-28-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

The new version has the ETM4_OPFLG_PKTDEC_CONTEXT_TS option which
re-orders timestamps to come before context packets. This is needed in
Perf because the context must be processed after the Perf events for
that process.

There is also the new API to clear the program image cache which we will
use in a later commit.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/build/feature/test-libopencsd.c | 4 ++--
 tools/perf/Makefile.config            | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/build/feature/test-libopencsd.c b/tools/build/feature/test-libopencsd.c
index 4cfcef9da3e4..cf4f086960f3 100644
--- a/tools/build/feature/test-libopencsd.c
+++ b/tools/build/feature/test-libopencsd.c
@@ -4,9 +4,9 @@
 /*
  * Check OpenCSD library version is sufficient to provide required features
  */
-#define OCSD_MIN_VER ((1 << 16) | (2 << 8) | (1))
+#define OCSD_MIN_VER ((1 << 16) | (9 << 8) | (0))
 #if !defined(OCSD_VER_NUM) || (OCSD_VER_NUM < OCSD_MIN_VER)
-#error "OpenCSD >= 1.2.1 is required"
+#error "OpenCSD >= 1.9.0 is required"
 #endif
 
 int main(void)
diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
index 576afb8ebfb6..45f6d54197b5 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -534,7 +534,7 @@ ifdef CORESIGHT
       endif
     endif
   else
-    $(error Error: No libopencsd library found or the version is not up-to-date. Please install recent libopencsd to build with CORESIGHT=1)
+    $(error Error: No libopencsd library found or the version is not up-to-date. Please install libopencsd >= 1.9.0 to build with CORESIGHT=1)
   endif
 endif
 

-- 
2.43.0

