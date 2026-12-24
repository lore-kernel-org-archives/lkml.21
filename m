Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130774;
	b=EFBCpq6zWRSl809RLH7b+yfMi10l5cZeO6+I6mV5knf6UHXTy4xCD0ifgMyUTOB0htWL
	 zdIWCp7VsNeYv2VNDSSpZQu5wmrq/fEVmTU319RiYThjNOeQhfUS6llJTRV0WmVE7tO6e
	 LAjWedw0dzm18aY+viM5uwcjj/9361Or1Ux2PUCRZI5uC0ndllmrSN/36GrwEvSLhoE9Q
	 jxNjS5jllcxTvwkfpXGKy342Z/tyd/4WdVKHIc/eat1K3t1CFZ9i96gcyJlGeNfAI+n5E
	 4IKxxyD8nRE+T1NC0llOpSbCCYP7H7BgdPdUff4JbVEI6uLOmfswSoHdA9bKRO3RGXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PZruneQVoqNhr21YutjG3iWWCMqjHmAG3kpi8yFWI6I=;
	b=j1UpC1iMuLiNrPtPvSOj2PMAs4Al3W9gPqWO86uSaoy2isFDYC3j6TeVtyfS90JcZ8v5
	 BSuGARPUbjvjUIt+2ahYUFZ+mem0VRXqUvtiucTqXM5cFhFIdlejHg/1BmS/BmuytlmU+
	 RiOxW8hjW1CHvFUir7H0au3MhubBrE+zoEAppM1NZsJ0U24A1CoQZfoVV4OO+uO6bda8H
	 CW6ne7mHPSmbMayHnxVm596jGXEgshi9UTXTDskwotVe5HK9ayqmaEjbCYU1Ygxi0nJ6e
	 XyHWJLwo6DSkOJ6Olh3c2P7yAqk60yRr65wIj8FYoWfCLbGJ9LTH8EP1TsXmVoP4w0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYrxjLNl;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F7460A2601
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F7460A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYrxjLNl
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso18708135e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130773; x=1798735573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PZruneQVoqNhr21YutjG3iWWCMqjHmAG3kpi8yFWI6I=;
        b=oYrxjLNlSoWIE7TEp6NnjnDfiy3WSZt4fcQQsWZW4BPiO7x3YOrMctGYqaHG3QV8VY
         1M5UWMX0EARK8TvJ6A5xPDnVHLYr3sxIsgrE68GlJZ1+Ezeo3WPfyKSc7Vz1OKwQYK+f
         6SiDaLsvEZIabGN9swIosv2f+wwX49HukA8yozDth9/3VNpsV35RsCrQNy1qITl4nyhI
         BD9AeZVMbA3amR6inISM/B+NkG7u1cfncyB8ZvCNPYDYWHN/pqK8YiutL0G/xUGRAa6l
         H+2OyRAABStLMVrw1AZVngo6sYht5Q4TLwstsKbNgL0hblGPs6IwQ8xpuv7Hpc8k2tbO
         GUWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130773; x=1798735573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PZruneQVoqNhr21YutjG3iWWCMqjHmAG3kpi8yFWI6I=;
        b=v/HJfjzcBYZYhc4OYjfA4cwTivdsJRLx/TGTsTUFObbcOgVjBsWKvygNkBe/pdFTiK
         ZrEdchUlB+QL+102ZknKauiQZNI70Rrkp24T0dHTvkGGSz3Dy8S23oyg2zBEHKmI8LB2
         Ked0+IMUGBiXvzN7wv5W0CUHEefZlWLC9isvNrhZP8w4Pqx4DFo1P7+iaqCILVuXipe5
         aqhBBhFnge+P+jmm3HJYkAjrZrjCWbK4Qg4qGQw7mFSu7Z5xvgswUTiJniW3m8xPOU2M
         2aEgiqY6NsdXpXJDFmtVaeBG8ZG5O6q8k/5YXLjkl80VAJakzcYXmeaLfWcuzEAHYZET
         HCOw==
X-Forwarded-Encrypted: i=1; AL+hErGv2nRGRD67zP/ElJFbKvGF7ZxlLjqVqAd8TofiW4wERqUj39T4A12LjpJCePCMumNgupod3AHDPUAHW0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNNwGvciAJlwk63rQcDe84exMnyLkcOhkOHN1DC+ReVDYVX6Uk
	IyRTv4OemlOIjUrh4UONfJvgoR+YdjABx1J7GYfWF72uN+A9w6KL6OFO
X-Gm-Gg: AZFdTZfV8SiqwdlBYXDwfhxdk+uZJ380CxSOMsRMZ3l/OMwjN65ytWT/p1g0I/4xk/J
	njhoWB4GPTyIb+vIX79lbidscT1k6UjXdZVrnDkvWEk+duGYtsixV2g/FT0pGb3Pdt60R578itd
	TF75rNnR8xeoPULzqjDy3epbEdZEg/ABOcFaSZibUuUnfRwqmLmxSoRdFtRM7vG0Mi+sM0hzszr
	qPbdogO2NBCLL+Hoof/8eCU7h5K5CKi6GAFkmM7gY2Mcx3qgLHcQJJo8tHbFtzdImcQz8xwRqFu
	r2ny0iOULLs9TYsz4zEAPK7h5LEiQbLEQzaXsUForA9rPA83hxFIfCiQUS9nA7vVNARCyix8kjo
	sCnX8Ds4SCA3m6x5eWNvs3MlzW3AHmslISzWt6NzBCdg/H75pMGCmtX2O6/M6KGV1VKzkSFqI+7
	wfcr8AIG9XGaLnT1cNxqk/CtYe3wtObk7o5DUO9HOInKIkrohdEx2c+YazMrXVIM8qAtFWhyT5B
	/5mOCrbKcRDGYrmCL31PyTIiu1A1yDh+hfm777tA15EqPPW4AWEhuf1fDeFZq5VjmODjK4Z9Vg4
	fh/YLYAMy8d3fRaXU7LHfXN2+I0E3vQMuMooR/ALs97AfT9W1OwoHVlvbZkQ84m98wbd8WPJ7s1
	+Fz/I5El5MF6Y10xG0MqMK2/uKLygczaX78o2rVU4HGBVomtbpLjPFgZHd0Ryv+20CbNvZ5rJq7
	7WhgDlbz3PFYaBeGvNRjNyWFo5eDoSYmfgXWdkliV6fJdAl3kFqcnimYY=
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr166439355e9.24.1798130772833;
        Thu, 24 Dec 2026 08:46:12 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:12 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v4 6/7] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Thu, 24 Dec 2026 17:44:37 +0100
Message-ID: <20261224164554.970498-7-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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

Include the PMP8074 companion PMIC description on HK10 boards. This
provides the S3 regulator referenced by the APSS CPRv4 controller and
allows the HK10-C1 and HK10-C2 device trees to compile.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v4
- No changes.

Changes in v3
- No changes.

Changes in v2
- Move this patch ahead of the APSS CPRv4 node so the S3 regulator
  is defined when the controller starts referencing it.

v3 https://lore.kernel.org/r/20261223203117.1652562-7-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-6-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index f5c125e20ada..2d8d773216b0 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -5,6 +5,7 @@
 /dts-v1/;
 
 #include "ipq8074.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-- 
2.56.1

