Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043362;
	b=n3j7sE7cfnDvZ5aB5OlxIFB7WMw5ztxGQZ7K2+i4W2o5c1cBmvFaW0UC76X66jdX6nE3
	 Jiq+p2h+CvqXATwq9iJ/zDzRZRrWdmPnEqXT1T1Pew5vuNWFQx2nzFPoViF19mLDTyq2j
	 P9ntlwUS7CmWeRfFKS4WdH9zjCGuVqHnY3zsebhwP2mCqpSDAq5X/bav//4GksDa9iqS3
	 G4KexXXiLBsR1O4DMJ7ujz3/+wqKscXLQv66siECngSxEq0a8hpNBAClufLtfTW7iLdzd
	 R+ALIjPv8C8ZN1tAIE8ox06gfZ+CX7PS29klR5V6cyHe3xXmerQSdYbqfldEY6WwnQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=W6GeqvCDvQ3QbN1jcZxC8ady49yeVHXTODTPfPeIuGY=;
	b=OvYoRqBqUE1Fgxd5+L7ukvytriBX1BeTkP6A6lOhvH2LE10TNMrkUItczk7xXJJTL4Wg
	 6cIq0ytO7sbjBxGFmEljZHsDvfT4SPa8OIeIZdlbZQzBNYQoJT0AREFSga3A+1IBC5ILa
	 zzpiL9bi5nev2y8WprOncCMzZUBvGmawBqTmbTP9FeNTcDYzSAKvgGBfO39Myenh4+q3f
	 X9otqewl0Iokgq6fgg3HhHggZAlwHWhsBrnaxvYzP50sz36pxU0PAIRoWi/9uajJ4oZ3o
	 E9NAoIaWz44/ElViglS5EWoJ513d6STtqeMT4/JVZJk87sT/JJnjQARvXywON6d09IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Gy11ywmb;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECBB606A681
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EECBB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Gy11ywmb
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso55124895e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043360; x=1796648160; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6GeqvCDvQ3QbN1jcZxC8ady49yeVHXTODTPfPeIuGY=;
        b=Gy11ywmb6DfqqWC8XR2qvfDqgiYoeiv+LdzDXdnTFFh57WzJ0A/mkq1O42hNeMPwF9
         d6dnTm+Ww23LkpBdA0GVbzV6E80JdZ87S7y3N4AzPNFvKaKtp5pplBOV98mRbSptSCyr
         tzD3mDhNyJ7eDm3tFumF4KssCrXv/SELr1bNk0KijH0TtaYbbUcwDYxGHKqy0wBxWa6R
         egWxXySChOZJbY4s2jk26RltwTcv6S+D78NSwipBOHyWSIgvdeI1tD/UY9GcXvmovo0e
         wAFA9D7qvPflwyukbyC4qJRHt0WcQcR6ZxvKXJ9TuTsQBass37NCqKB56jIT7NdAfAn2
         FnnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043360; x=1796648160;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6GeqvCDvQ3QbN1jcZxC8ady49yeVHXTODTPfPeIuGY=;
        b=tSZnzRqF2PzJ5ZxVSqEjy7JRG3zGzqnXdRhOYa6Ak4ddTNlSLsAvsE0K6e/mRdECVC
         vKWs0WeLEnsbiPcN8H2T7KdSual7XY5bxre5vJF/+g7Pmb/zel6x5t8RF0mFu82dkShW
         AKp/DD9Zx5ZDpwJrOJ1edQOQbHgBuXXUoTXW13VZSNqxdPAQ7/E9UqP/eMxFisp079Ee
         SjpA6MR/hbZtxygVl9PNvkbjR+lbnk0zbxSuEEiD3sLcigE41Sl/eN07rIXEbuHHoVtq
         pbSQ2eK+Oh6KBU/bxxlN4nRybZ04im130DX5AUgbEaWabs4LNDdIUtLIiry8ZKXR3mO9
         eAbA==
X-Forwarded-Encrypted: i=1; AL+hErGKRRs3BegpN9MbZkTdRnvoy/A2A5NDVyy9QS+q/k7UDulJABbiaOUu8XZG50/Bc0R7zkIfkUaygQ5GdiU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dc+9x16qiNo6EiZPwf2qEY/82c5xqA4UCLpmN4poiTuqVzv1y
	oyn3lpIvs3YKmT7e+6uEzJFe4vwVj/c24haBBa66ACGOyW0EUEOO7iV8ph1MFF3U4/I=
X-Gm-Gg: AZFdTZfYPJRQR9BIxvDRmX/85ml7Uk7zaVT2Lf+1IRXe+ec4gBoxZ0V+8x9UTsrFKaP
	blGPf5peswDtf/RfQtKWeouvJeZ3WhmCzbPOE89wheBa/Q1X0oA69wTVTnWY1bl3aIApvPf+cAU
	vhxGVEQ9OmSrd4BwiiBFQBpF17ri9bUn9uTYARnOJZderdGKKX2w+72aucpeTAQVXb9n/PJjhbn
	xnKIuxjROP1AXk44JOHjwbR8sANNpwvccmNrjCBCNKml++R1AvM3d+FmZnkVvqlP3rCvnWzuchP
	AytSr6Q+PNtwZYgxge30NUIds/pOCJALWlDHPlJ4m5/BWC+GrAc80f+0BPVbXDaMQJ+fM0bA8xL
	QWL5nbIwlezo+fdXATEFzIaTSKWqJRQMvb/L361a4hvAcLE42uG4tXv2nC2+XAAOKnhtyeFig2W
	5SiEumz+ipMeEPPOnEWiV12hvwJgjTJL8A9iERxA981RHgRttcqzxe5uqA5RwHsA3AKAlT0Rl4K
	gmdbHtRNeTEhz69SDxbNJgP8eaWso7+8Y5mdNaGf9YquF7gY4AJdwBKDxvMNgxQwGLDnYM5ipDh
	ue01WRZg2znP6JMvi2HKI00UkV4h2tQOEpvLGae33o3z1eloLLx2Ig==
X-Received: by 2002:a05:600c:638f:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bb8880607cmr639734905e9.13.1796043360237;
        Mon, 30 Nov 2026 04:56:00 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:55:59 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:14 +0000
Subject: [PATCH v5 02/19] perf cs-etm: Warn for invalid timestamp option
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-2-f1bcc4d18c9b@linaro.org>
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

Instead of silently returning an error, print a useful warning.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index d2861d66a661..acfdb3f53821 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -176,8 +176,11 @@ static int cs_etm_validate_timestamp(struct perf_pmu *cs_etm_pmu, struct evsel *
 	 *  0b01000 Implementation supports a maximum timestamp of 64bits.
 	 */
 	trcidr0 &= GENMASK(28, 24);
-	if (!trcidr0)
+	if (!trcidr0) {
+		pr_err("%s: timestamp not supported by HW, disable with %s/timestamp=0/\n",
+		       CORESIGHT_ETM_PMU_NAME, CORESIGHT_ETM_PMU_NAME);
 		return -EINVAL;
+	}
 
 	return 0;
 }

-- 
2.43.0

