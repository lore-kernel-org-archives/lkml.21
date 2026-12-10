Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919987;
	b=0OvImoLGzBht5qBuzV1+d6uNq/8Fkdg459ijn+QmZVyY3YLVc+pchUa/0fsWyTw1OZUr
	 H5U42LNQKJe/OKMsV7tRVWIsTfjJcd1J5W//5gSXMQ99hYXKKyNqVLKUsrd9PjaBPGyYf
	 tvMNYD0SBHneFzo7XgkeSu6juIVe7OsFAI1YzIthSxMeuZcSIu2Uy+Ts5VU+y6lg+v3m2
	 wIUPL3kbcC5ajf0IibniindEojK/LXS0mkIKEJlomVFuetqtHZkHUSdddArCmipVgf1sV
	 uyLLYx65tTDcZBRpkE/U2OqbupGOVacz8OfpNA7VFD4vYaF1DkSL9gTpMUarTDaSXnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Zl5SwP51vv6AOEtStHFe/Jp4nF7FDn7R4O0DX+49ZcA=;
	b=dOB2pjJc6FOmzb44qqjnfq5Q57AIEvcwor3aGlWb+I+gnGGpRkgsgxF53WZnifEerj0j
	 HfpWduuDxkPNzmE2XzNIls09ar7TELXvlqlZvvkdagmUSkLHHggLk6ODX5/X9rOXJ19JN
	 jip7AllHypa5erZF0rNWQSMPt+A0XnHnzDxaKJG7f5oaCl6zEBqKUtqXb4P5/ezYO57co
	 c7n0BqyyYLs5SUuJYLebALLnnCGJDKk3coFX62RRDIjtJEbaMWgp+uMTvDPtYR89V2H/5
	 jowhXzV0qi7DFMLyepaLlZCzYxf1GLj+72TkRylsoq84wjjFArAxlYR68gcVfrz/fkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mUD89lNL;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF27606A692
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FF27606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mUD89lNL
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so624574f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919986; x=1797524786; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zl5SwP51vv6AOEtStHFe/Jp4nF7FDn7R4O0DX+49ZcA=;
        b=mUD89lNLC5hTFuRgN79/De98AQC7cq8cxzaj5Jsu3sHnFBmgWsf/VQSSXvvS5Msh4A
         /UQyMMt9mmgbuxroqs9Hk2SVsLviBczMIwpPvtsRZX2nSSIdTAtV479BbVDdmg6Cu94O
         LToQ1lXs1N2cdXQjpZZoR+D3DLW3R91sybMXF9FU8ZHymmbg6tXMS5oPebKlp8jNjaLR
         YRhL8XfWtp8+d3uo6PhXs+2w5eACYbQnqO1HJ4smdxBOKuypr3kW3GKNE8kXUtymI2/N
         tsWOh68GB7j5TAqO/roW1LZLLE1XISrfOBe18nL9x/2zw3eh79080t81OQmN9kJ45joG
         c2+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919986; x=1797524786;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zl5SwP51vv6AOEtStHFe/Jp4nF7FDn7R4O0DX+49ZcA=;
        b=dND+5twHMpcQFfavqiMCRFPWLPK972ttkIQF/p+/P7sL6hNtzkYXawBTI0iHn8cFm3
         XUv6lHrHwsRHH2C6yACsUMCUMRg9bANjGm0kiS3E6+LEz+x9a9uHRJFMCvwNxenX6TDm
         2V9YtdniW0eR+mfP5kvwPMSInhr3Y5b+BbhIsLH+YFZI1I1z4+JGgalettjqhMzLha9r
         7e8zoTEbU7nm4DYho3lDqXQuTmEfXZdlQ+B9Gq/KkQU5JAHWzJVkSxYEH4JI57KdgSYj
         i1XPyQa09EEiwq+eAD4e1Pz7i9hIO8rFGtcZzuqQ7YcnKmWybhi/xqpbYjjMRi0F4TjK
         mg3Q==
X-Forwarded-Encrypted: i=1; AL+hErG8BVe7H1Ej8b2U54h/3G+OXuETZ6hXXqmL7rzFyXfW47TKQXiqdTjuvIl6xO7JjXM2WQVEgznt1WKGWSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaPL+MnMkdcBmNZBwbCkSdtpd37O6Q2JHrl9+eH8nTuhKoyDYs
	XA3BoYqmjZfUKF++yeT8LSOOB4wNs4Z7IWPLcSPv/8Fi/IRn82qPZxY3JYnYgGtHwJU=
X-Gm-Gg: AZFdTZdBBxasJbrMlV57p5wYJjWOEvl7RV0CxRuBOvDTCzlmnN1AtCBAnuKaW1Bce6j
	bUrhcpvdvmIJNjJIzY8tu1DFlxtUeG2Qwh3ibcUrWNUdPi0GNsH3BdHB9xES5LrSm/34dmGki7h
	oW88WjCGTEE2HTxK5Pz/SaL/786oyKJ+xTYROnVXBwcTRfCx5TUTXVM0IG0StgsF80Hxb+eIeQ/
	nhqBvrVgXdU7tH2NxrO5fxaFH9ypug/2XIfpAD1m5oxR//i4JWN5zNbtBara0Cpy2qkik6OC3Hj
	u3NZcIbkl7inBUiNGjODF0rDntG25wBJyTWfTZSu8VCdCMEzy460rfaVmXPlD6sGhZRAujYqOCU
	FC9EZT/dB70ODBwenTRTN0CeMtaorfQllLanpFdx+vcMu4F/virFrGmY3PQ0ouyv2MGCk8KB6Jn
	HS7fMpiR6nPdC0BJ2QWf5B9afmmbw+ns24ddCn6SghiiTLKfaAlEkHiper0FwMNxa40LvQzTt3N
	ZDmoVcXyxfdBAS1QkBhV8ta96YQ343EG0c/IJyC1chI5TJoAe9sBDaXTlqTqPKXU2qJKAmLPt7J
	McZznxOllP2ltF/7QMH2bOS+qIOJ78dKqz2sI/3f6fsi/S5Jdumz5A==
X-Received: by 2002:a5d:6e12:0:b0:4a7:45a2:ec26 with SMTP id ffacd0b85a97d-4e045d5d726mr9959562f8f.16.1796919985880;
        Thu, 10 Dec 2026 08:26:25 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:25 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:47 +0000
Subject: [PATCH v2 27/35] perf cs-etm: Require OpenCSD 1.9.0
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
Message-Id: <20261210-james-coresight-jit-v2-27-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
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
index 576afb8ebfb6..a8e71d4230bd 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -534,7 +534,7 @@ ifdef CORESIGHT
       endif
     endif
   else
-    $(error Error: No libopencsd library found or the version is not up-to-date. Please install recent libopencsd to build with CORESIGHT=1)
+    $(error Error: No libopencsd library found or the version is not up-to-date. Please install libopencsd > 1.9.0 to build with CORESIGHT=1)
   endif
 endif
 

-- 
2.43.0

