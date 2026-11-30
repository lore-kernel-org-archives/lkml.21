Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046411;
	b=Sab5oDEMAujWckCejqtPcb83zmroluaefXuq4hjvqPAgiGKx+8BoKFICKYoVkPuJPehF
	 d0IRhJ9bYebukMKzKnhvpwQS0yhvZaxnefRklCpBfda9IbiaouRZgP8rbK+zY+MMxuFS/
	 8NOi1Eazmx86kf2nWPnIWImNFfPYj/2rfZKbcvCwXJTviveR2IfjR0Wer5l5IYv0rNZPQ
	 oZjXrkE3pC8xr4qcnljzmtsH962gTKE5CUtvKTx6/6a3ib7fcpit/X/Tr8QIAGs7KzHXL
	 /mXYmQqcTTwY1YnAc/yHu+lqhFEA8zRq8u6BUFoS5CqvUuLd2NNxdfh/KZhd5PEpacg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
	b=1xK5RSL322Oe7Jq8TQ/ALQI4c8jebhu/ln33wbra6T4D3fz7QYOIMg0Naa3NG6f3MYXH
	 Vsv6qxrut5ezHIK7QdlnFa8FhMaFbLQqaR5kWTIujMq5454opv9rhrJ0E6MJqcn6ycKx9
	 Glr99/QiLa3GCVxLKSGGHhAEuAXsGV8MRHiRPe+MAIAIL9oNFmXk1ghFMDnRu6oAGDyrY
	 5GI65YnCNyLnPrCbwKnJsDt7kSpzl2EhsCc4Aa/tUwMJxix1MTsAlFhgB/e/z0siH4IFH
	 2QCM5Yoi4IoYAlocLVxsf1Su3hVhx3QsNp3jpQ35Z3/SMLL0S/vBfKMGodJG1XWROwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQfBVZVu;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71475606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71475606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQfBVZVu
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a42b34e930so9299549f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046410; x=1796651210; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=YQfBVZVueFSnsWJBDh8U8ta+qPnR3UvmUEfK5SgyWC1f37jwIncDEaSmnWhy/ZRuJC
         PFJLeigXJGHZEJWjXe6EAhg7+TMFSBxSMVqfuCO3JjGQK4ojc7q4uvkgZFtOZQpNjXqc
         COLnfQM4KOGFN7iz0uSNGnmzRDNRMDW/DIb5hhHgOFhO2aw1NY5QKYjBRhddXsYaJsjK
         CsF0VN5jDvOrJh8rqWlgPZVolPWQxZAcNN930SNDFq83YHQ4GYb1/neW6qxOzKz8td/Q
         IRb0mb3iqOUvUbudnBgaSfD6VyJtuvLECz1rz5806oi7vthewqUsxPgQ0aFrO9cq8kbZ
         ajyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046410; x=1796651210;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=o83hSWJmW6r9wgf0RwtJRUnShlpLHir31IMp79X5JtsuHJ+9in2Xi51L3cuL/cveb4
         GDbcbyOZP3SirGAuKnmyBywV+TfyFKV5NEEs6KLvvk9/WhMJzck2TtgRxVXbVWGhK5yH
         tfwc73X2ezDFITrQXXXZ7pmMvyoUXsHLTz2XpBwHu8DIRgI6keUXdiw9E6HtoW9or6SG
         fNIKD0Vm6VoXM8BwflsFHFBYjcPAiGsp9sY+tyeSKJOnwoRdNOghrJNR7Me+OwJyiS3H
         5NCX6H5HOWDZlKUPvxuh2EqzdFUtP/bJOcl0QIdkdCBS5zj7+m6s7QsAZsvcA6N5lATw
         rDZg==
X-Forwarded-Encrypted: i=1; AL+hErHAvNWAprhdgzS9uNQ2iwXq0ty2TekMTWzbl56XO6amOuQfTWG5kl3EG6W/bhqooQlZJa8H0yzpHSHiZQc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KD+A+CmWrq3DHK/6fqC8gkvX/dohyxNLhLX5jWF7IMWupqaNh
	Qh1BX7sBpsoXKRygYYGDnQUZRUcW0Bi+zPzI2nZLDupHvj4q+M/Ya4MC
X-Gm-Gg: AZFdTZfai5MR6FGpC8z3GYG+FmwEYbTmf0S5dRpoYZtZdKmblDhsUXl6U8BPh9wf6GL
	l+A+IUB+sS9JgZRy23FyKNZH8Yb6RAUilN4IYauDu9PO3O+jUY+Wv5BZvyhvuKKsf1diarnqcgA
	nLpSHi9d3T3GJ9rrghWz4kA+tCEEAlBEK1hQaR8hWiY0B4YGyddfVkm5kxQ4Hjtik/V4G9Agm8Y
	1JNwFTvuijMcQrug7VxmkRnXLJN8Cl90LcHUWeLVbYME3zbrP78uPeq98y2DcBJMsjl5D2kwjh+
	1bQn7bkuE51gH/i4r6tvAtuNghgxpbR8Y/AVohcFNgLsFXn6cgrdBkEvfLFRv7BoTKI7DLu90Q3
	1YuvoSuBytW7hvI4w9t0jAv2AhizvhKfgApkDdySa/4OQhGD+8Y1I2Wdx6F6Pr8WkGNzzzf+GCn
	U9Z6MhgH7DXj7TeiDOgAcYvIkoNzUDK6gxXb9QTJbLIOy5bvto6YPEKZiDy7F3Z3H7cSe9acCEx
	+6JWTztS/LjQS3L3/dle53NoGuHLpsuroOr0debbjzsE286MdkP1p8jkekUZ1FtamulfnoSMa2U
	x3k1dx7kOWIZrcMbXpQRY+4KaJehfP2fyKTrwg==
X-Received: by 2002:a5d:5f85:0:b0:4a7:1613:7206 with SMTP id ffacd0b85a97d-4abb57f7b6fmr66872525f8f.47.1796046409766;
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:20 +0000
Subject: [PATCH v4 06/12] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Halliday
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
Message-Id: <20261130-halliday-dts-v4-6-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=991;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=iODhhsd3yfvGtcciUvxgx8qkDXgsEtkBlczLh6ZRfrQ=;
 b=cT/P1iaEthC7UfC1kDW2iao8XKyMiFiO+fMhoZxscQCJIUi9pBWNMrNy2C1vNXDxFN1gkibev
 zzgwH9PSurcAKE1LME8v+eW/I8BXNCTcA0uCaRpbADv8a/OTj+tLlVA
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 23bf98c2b9fa..1512fd1d7471 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -14,6 +14,7 @@ properties:
     items:
       - enum:
           - qcom,eliza-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,kaanapali-inline-crypto-engine
           - qcom,maili-inline-crypto-engine

-- 
2.55.0

