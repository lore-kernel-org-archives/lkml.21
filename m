Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260536;
	b=gJbEQ1x7/p01PGnjx2LCgGkN8zDYvGXsQmsbHRhYfcm2CCn6vmRWsoFX5NYrgayclLgb
	 Z11L8/gcbIgdkXn8q+bhXQHVW4BXz7p3t3cHfr82tjPEHuZsiOc5gE4NrkoC32ryc2pVK
	 xB3+hV3ayis9i+FT1WK491gZajL3td5WzswcpNyJYmqt5yhdjmczTDbsaq97vfWMRW7o9
	 B8C8S3fmQfyNIQVSdZx8qOewOWKa+JbSfqLjBiL3aNT1Zz66rdyg//ubYym4FVtzFF0oV
	 EUL9aGs/SPOxpY8eDxcZBPfQUXRpJXeI/WzWowCBP90edmDfh0BfphQt/nRXFfuFHXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xwSiBua/2nMaWsLnL1eq1Bp4Ov/qxyrhlp3ugt7Sw0c=;
	b=AQI4vkmdjRgv8xbwGefEO8YEfWcTavEMD92TnZuv04TpALHtEJt0MOqz4mqZhMhGW2JV
	 HCWVUuWDivLbmwaRw5smANWhwJNoNJBMeUMM6OLoH8viYCiTB9wi7gYbB0wVVnLw8sAEo
	 g6uuA/XkLuxJSIkk4DmkbfR4iVvoViCUdrDdgdGVq7EqMi7/hG2B7ZZyltL5GCydCdD9A
	 fVklyZH1ESqhzG0uF7GB/FVqbXSyS0RUkVZYX0vJqLhqUDnOnQIaRUb4HriDnn/btZZ7Z
	 pwFvU3LLWdcjjLdZQc4Yvdaa9jQN62jSb+JyRocPvqL7iSGewp6qx57BIaavagCk8Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="MhLM6/VJ";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C3F60A2615
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C3F60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MhLM6/VJ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so27567145e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260534; x=1797865334; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwSiBua/2nMaWsLnL1eq1Bp4Ov/qxyrhlp3ugt7Sw0c=;
        b=MhLM6/VJIdLyMBTSe368foWFMK+dRUJMxWNIWnfQwQRSJw4Avn1+sjUpIGGz1X35l2
         XB6j2D6muNIe3apyZ83/CEicagWMgWtq4xk+PLrAARt3oBX/wKUyWBwZsHAAhfuKgyME
         +EvNND8BvcHbH4WUiYCZzZHcgfnv1voc/vuBzMPk5PI7pnCBG3D6pXjWI5K3zemXw/A6
         aWKU7JiDkqelSXXC1T2Jlr4AFi7z/Y/ciY61YU2T551pRcN8Zlk/1xFjH+GUeQpgQX4B
         rPgGuBnNLDzJc7NWk1IJkL6jXsCQtrr8p2N8XWkceGA/12FGsUYrnYekq3VbmnbMBCPh
         bHog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260534; x=1797865334;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwSiBua/2nMaWsLnL1eq1Bp4Ov/qxyrhlp3ugt7Sw0c=;
        b=gpbSJ8sMfUZJ2TGzqNe7Aswm2g9GFLkxhPWZ2EmfvRIC2zjRkujbBhF9VS0qBVPePJ
         iD3i+oNrkFsZPWsbIcJf8is/i0xQ81Rm9bfFK2+NcAj+OwrfjkEUMXZ0ORzdBR6hbaMg
         P+1lhzVjl1Y6KiMDAULtBEYE0h1gZgrwZlwb+8PYWus7mJwzMSe6TTQo10R4+zneXR2x
         qzJ9NP5ohxtP/lkFC/nMiRtYagkOBWMjr0Ia0amLd4hRy+gGod0/EMkVXlQQ2XQVgwFK
         2iNOi9aSuAXFAhPvjLAe94WKSj5Q0du9MgQrRofnVjjDnhNoh+WXoxK/Xu+/R/337K3W
         gSpA==
X-Forwarded-Encrypted: i=1; AL+hErHHUYVg8+yy4VN/S7J0oZ9Y2UEe3BiVqtwIh+oiNAKM19Jvgbm13JERjV4EFanfUOLwnflOX4vSvgyXEXE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+srLk8SfWDJWSVYr5xXy/5jcq7cVHoHPRpc3WDWv57haMJRGOG
	QCB9ttyAj7uEbrso4b2OrnzMNpAjZbJy2Vtm1cuF7qFA6BBDXxEVMN20pIQSTaJZg70=
X-Gm-Gg: AZFdTZeK7gNoK+/qZPY5Y2V/fuVRec44bjmWFOck1Qhcmo2XhkFMt8ApaSRvPsZdu20
	xa9FQ8YG5o4nrsvjKIq94l1PwujC9QB5/wmKWlrS7g6E5C3QPeSWDHfbSxyS9eZGvq/auCKJls2
	OpKELH3WzdQ6alyTQzu83LQY2aCQHZeSJXwVITCauw0spvF/YCKIjeN7kEnTPS52aaDZHM5kQDh
	N8COokjXgjt9zcv9vGEFvs/gAFJbB+RB+mMG0+LWth3gUuojvqjBJmsBog1hLPUuFppTQd+Wmlw
	sNDFirQu/onSOzGg4ylMw5rniIDwdhmwgJwxvc3f/UADO8Pm5URXlon6YrvoYW/ppcA/QC55Es0
	Z6mj/o7DRk5dCNzwQbDaQr0vfjA9cm7lHSsbWGoHaugroHfX6VdSvjPaQzKPBk504UHevO+yBhA
	RPRiBM1ZTpHRDVQEPWVVOLGzJHDbk08xEul5w5y5Q0Pwf5FdJYajl1SXLzNyrtGqJdomAglNoJM
	+fYX9wlXx644lSoXtxbouyOqfV0e74mZgP+2hWbo8W/dUfmA9UnxFQ+X7+DkaQsgDua7bv8m7K9
	ZNGXno5K9lluJ/7xKyY7iuwkUvyhPyZbkZsOHsf19Femky+ZAGG/yg==
X-Received: by 2002:a05:600c:4f83:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bc368754a5mr110546845e9.5.1797260534196;
        Mon, 14 Dec 2026 07:02:14 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:13 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:15 +0000
Subject: [PATCH v3 10/36] perf cs-etm: arm-spe: Report error if default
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
Message-Id: <20261214-james-coresight-jit-v3-10-ded477841da5@linaro.org>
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

Coresight already reported an error if a different clock was used, but
this also applies to SPE so add the same error there.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c    | 2 +-
 tools/perf/arch/arm64/util/arm-spe.c | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index d061173e581c..498f63b5ee6e 100644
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
index 186e0d3c7f7b..9f3097c0c880 100644
--- a/tools/perf/arch/arm64/util/arm-spe.c
+++ b/tools/perf/arch/arm64/util/arm-spe.c
@@ -417,6 +417,12 @@ static int arm_spe_recording_options(struct auxtrace_record *itr,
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

