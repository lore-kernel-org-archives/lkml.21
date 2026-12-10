Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919968;
	b=C7hvVvs0beF+8p2+2JSbk7v7kw2p1sPVBeOUUgqEyncxQKkyiV67t/1+tieIhjeUk1Rc
	 nEbJdvBIeQTAGV5DeYcNEeB96QsYADP7jrAQ02inLh7JrsPo3AnZh5NEuhS38YfsmLxDT
	 WC1vtLAeqNhGvZVBc1SL9aUyz4WZn3BAK0+QiqQTSgviPgDEq/PhryTqM8lZqiifeIjo1
	 dnA96rhmgelw7FxzxE92ciH7gBprLHUjFoBibpUGPBjM5rTjRS5HnCa9yLGI3vLr6lScq
	 Ic9yD0GyZ3P5iZbS23kqpVe/5BCgHvVgdd2a0vte6gkdYMmqkSA+cgV7j/hpjxULVtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XqjkmMfgNZGBMzqUNuESUkbxBno+SUpnXC2EkRATNvQ=;
	b=H1HvmytBLPObO/XlDjhANCyKp/JbHLFNTWdLDGhF7e5y3rhgtTA8IgrnVyo5cxY/7x+B
	 wUJ4PH0OediExGBjXdBo+exwpCQsNIDg4MFWjHyVUDAmcTn0ErSr+osWLuqDRFzM25180
	 fLPOHch5URkE/zLMsvtn4TRzsqkVXL8PkpCHDeEpH5Ot+y2sg0BoAIA7GAPkwNCX16msk
	 FaNHRc1lw52x6Bz8vgHGfk4jDlnADFjKFINVcjgJ793w5I5yR5fcD+WEBsbwxypy7D4x6
	 U8Mx1azeB7SL/fKxP0G+6vo8mvsANQXH9NCrL0YGMDOXyhHNiiHO0pt9spp9cXXGZHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fKxteERe;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D162460A2603
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D162460A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fKxteERe
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1395938f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919966; x=1797524766; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqjkmMfgNZGBMzqUNuESUkbxBno+SUpnXC2EkRATNvQ=;
        b=fKxteEReZObarA5hvHJEdYdULmYVlx9YCVNCAYUqX1eCgrkHj/MUG8UGusohzgFxV2
         j74c8ntL3QUBd5FhlSflgLVZ7pyQipUmX6OioBW1vmmuo0+904QChdwLHNPxzy9C2uYG
         Hrs4ngOvDQiI57nXfH2FHKeTmPRkxlNZyfeMPjLOOzDARbAiwp1u4oc8EdqHNnoiOcoM
         CUpeD+TJNESBI7ynshiTjZ0TIargIUvfyYQ/MSzKRyEZfI4FwtJGeK9spTpDTfTP5TYC
         EdBFuaaxMzQL6I7kCYYrPiZ3UevkQ5rMd3hUzHe8X6KuTI3rOu59o2R7AemeqkyeFPDX
         +gUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919966; x=1797524766;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XqjkmMfgNZGBMzqUNuESUkbxBno+SUpnXC2EkRATNvQ=;
        b=OeSP4I+4YH7Al18c6cjr5NhUZBkBTptSV/oEcz2GHfi7UlLq9MQNEaJwykYeaQANoQ
         eCtQ69qEo+otkW+FchO7jyzr7aBovgSSxqQBZ/tmtBwvSXEVFnmXML7w2rMoyWpYZgi/
         kEhijZqaIucJ3LP43GPjvS0M0jsFxwMuLt2jxaroRCFXpeStU+qJCg5jwu8oeHYZFfxe
         i83C7xzDF1uKY/QunuP5xmqQ3WksQ6xQuChU3J/u0QrCazc0HaKyNvDQQdnyjdJmqPkX
         mGyCbBOpAQtvhc3btg4tzeLK+nzQYtJ1l8k6gaEf0+sVgpb0K2ed2zH+r4920anaUaXl
         8/lg==
X-Forwarded-Encrypted: i=1; AL+hErFJY3peMDKhtqIY/qaV57E6MeGCaTI/c1x5p6jblIKapMZSGoSweaPYRo5i1Bj0wPMsjmKtIoWIZLrNIUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtnwD6fT/W8MjN1J2D0fYCYCMXWL7jaUfUqM0fLXvTDJsrRsLu
	k8q/jopxE07ZKg2fMZnL0tMSGoL+CADCh52qpx2r+EpvnDHoyHydF0qfmc/t2XhG4G0=
X-Gm-Gg: AZFdTZdF4SwdqismiDDop0TbpLKLQMtjwnoQHPhHs0sfxdxb377wiogPiqz/z32xMbh
	Fb9YDXGAA3k+bSfJp6y+oaGam+k6jznhI1KJ+GEiSUHUvEcsfiCOnPwPtje2jzpETx+6vXbyB3+
	IbEubs4TrHPv2fm/UrS3L9KjlzfJrV6irnp9I2N0n3GFwGN1+Ka48kwo80kb7wJMOkeHEZv02k7
	5ObXmjgufQGH2VDKHDaP6bafaFHXw4i3gY4HPF65g1lYp7vOX56+a8GrYr/pQkwItYsoesfPbHH
	FGYpsVFwXcZ1GC5GDggcsWlFIW9FxMr7FBcei9C7tiBz1sUkTUbPFJdIE3TSG3ilWA3fXqJWum8
	HABnAw4h71sIAdUsRafARwIUEHx4rQ8fQobAVL814w5wacHQLWQxU35ME3CfcE7upkzRUQrrAFU
	F4MA6zT7gMjh1SxzREveCGNhDU3PwRjkgaxrITKrUaI7cVEW1o+s9kXQws2wRwbCSLlOkvwyntT
	rTlYHMJoS51Wq/U0r1JwinVz85D7wbSkwRoJzs3VoZ9b/DDPYWiU6bzsbAXfLrHJlQGvOao3pQQ
	V5CWOLJIqVHIp+y53coaqRmcg1Xa66B7
X-Received: by 2002:a05:6000:24c4:b0:4df:487:a850 with SMTP id ffacd0b85a97d-4e046db9a25mr12772759f8f.16.1796919966039;
        Thu, 10 Dec 2026 08:26:06 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:05 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:30 +0000
Subject: [PATCH v2 10/35] perf cs-etm: arm-spe: Report error if default
 clock isn't used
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
Message-Id: <20261210-james-coresight-jit-v2-10-981dc795deb0@linaro.org>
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

Coresight already reported an error if a different clock was used, but
this also applies to SPE so add the same error there.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c    | 2 +-
 tools/perf/arch/arm64/util/arm-spe.c | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 809da6f1a892..5a64c17cf254 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -365,7 +365,7 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 		return ret;
 
 	if (opts->use_clockid) {
-		pr_err("Cannot use clockid (-k option) with %s\n",
+		pr_err("Cannot use clockid (-k option) with %s, can only correlate samples with the default clock.\n",
 		       CORESIGHT_ETM_PMU_NAME);
 		return -EINVAL;
 	}
diff --git a/tools/perf/arch/arm64/util/arm-spe.c b/tools/perf/arch/arm64/util/arm-spe.c
index 53899c7de846..834419f04617 100644
--- a/tools/perf/arch/arm64/util/arm-spe.c
+++ b/tools/perf/arch/arm64/util/arm-spe.c
@@ -416,6 +416,12 @@ static int arm_spe_recording_options(struct auxtrace_record *itr,
 				       evsel->pmu->name);
 				return -EINVAL;
 			}
+
+			if (opts->use_clockid) {
+				pr_err("Cannot use clockid (-k option) with %s, can only correlate samples with the default clock.\n",
+				       evsel->pmu->name);
+				return -EINVAL;
+			}
 		}
 	}
 

-- 
2.43.0

