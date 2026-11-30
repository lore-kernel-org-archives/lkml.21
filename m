Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046390;
	b=vuaI5oJGxEEF1yYm3LetxqeAgAa8LC4qCHzPZvHnTOPX8TINUc1Cap/YafWGLt9S2UXk
	 YoqroL0MJiHjhwa/MEnFgggEuBR5pF7e4jzm7ptEs4AKkKf/KFb3HMNYfK+PWaA5XNMpF
	 5PZRGSzY/JdvlnL97OOL5W6gfK3f4DqdVWD2CS+s2Z2s7F4/Q/N4xI/JdJqqGslPZKoVl
	 ulPqiBjBTk7qLnaXyKJQngwiplbC3KagaV6zowcumKPMox61ckdHXYXsnCX0zVTImG0wd
	 DJMqwGKn5NxN0Yhh7nvD9D/5Hgwcegv2Tm58o1489KDaqkzd26MRN9Db9unaIhu+3mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
	b=cMX2OONjV5PZqb6ld03Mr6xqqxySQ0DIP+gFUsc35fIhjzwoIitQ6m80/f20EO36eyPO
	 z+huSx4f0hETgoxKEixcVL5laNuzLSA2NDLcr5sSTLhDoWsuEzD8aDxvD823GD0NdDqlf
	 cfj5rTtziTi/zkQYj+Fsna9dhJyZ7G6lCjevAWIaf0oxI8lm9VUdAnic2e+n0XJRedYaW
	 5BqZLWp6hCPVmbzRUk1us/d63MO7e+UMpOfD7d/Az5Vib6huxqRR4PWIRCoZEbvEdlNNa
	 BXXVKMfves33pIY84uyiKFOJwbPhAoP07YCHJd4cUp5uiFUy/bIgMeJihGfrp3q4giw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QyYs7/zJ";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BB5606A6A5
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BB5606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyYs7/zJ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so95484895e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046387; x=1796651187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=QyYs7/zJHMyLQMp+LKAWIUiqwqm7YpQ3szrCbqcWdUeM3yMhQtrUQdGTIq1ys/QXlv
         xD5Wf41LHexgOtzDS0ty870ih8FRUFMGqmElqdXgRzhUq0TzCqo37UWPtLsnSTINibFz
         q4jbTEKqHXM6tPKN3Pm+M4Kg/yUTPwYnhdi6o1QzxL42SYMrJDAddYoyPJWbfgW2+yDX
         G4yREFcd0UruEPBX3T5gdDKijDbigNEYjW0LUDUfzaScJ6ZBEbREQfJ8GYEi/3MpICvb
         eJNlkgpdKrMEgcGHBMyhvxGnx0pFc6uv+F9jX55S3zraCX+lnU9pdvRPOkDpo9CETKsz
         DHJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046387; x=1796651187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=WSoShDGn/wjVTt5RzZ64F/ZswPWSL7Ay2sFMv3ZX4EhIvFGAacm4nfBgPfqXwlgsdL
         Te9HF61Fp7fXKmVpVll+X+GfIUUHmfawhG1ttYjmzb8GuAjOONmcBBXiGiS8kHWzKYin
         1c6eFRFhbCYDUiW5kYFGBtBwOaX/VjWGD2TEvdKCqXU0/6UUiSXB68vod+Q1K/QXfBc6
         ql+fCnvy0lXG6JgOZW9Krinjrt+3QhS1DR3ThzcBnqtesSYWr5NDvbgNQbclbWPir9CL
         5rMf9vb3DeU5MjFDUudbPeJDo1eWqQdCB3BlZt99Otr0pNrY2pJ+nQeemc5Q0jh19DFi
         +K+w==
X-Forwarded-Encrypted: i=1; AL+hErF5/7E5huV6+4qADOpgrkjprZpbW4896j2xvgvPPMaGHKEeDjgN1Ip4BGY7h4t6cSjBKsbOmCJI6r1L9qU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vjKRP+CHXRb2aPrxSdtXZnXc5yL6Xep/zW6TkrrYmoDt+3Ftt
	g/zGmXfJlAKTKID1CF+DgSpsKIdbUBlAkHpHN/tWC7JbG92cRLDHMmY1
X-Gm-Gg: AZFdTZdvB9q6bHjneD5em9CDsUukrI5mwxpvjcxj4HKnYFIEE5TVniPgPkEzyTZOug0
	jxE0+CC7q6py6jVZ2KqLTC60i+QQ6gQoeaXASKH7flNSGBlbxxBs1a+HImUc7VPy2DxJc8wp3AB
	6fUvPmeL6hQeWM5PqyG8JMbVgmvr9K2TJo9c8m8hRXWgjZq1wlVfa426MlYDTeFCkNDEAKBGdD9
	G6OdbRcEEiU/LXzaPSXAn2tXI8jjdhADxOwyA3EXJ5kDvEqRbTDzdVUn5NMl6PGEYdAVLd7gjeo
	6i4lVPLs8IvCAXtnwFA9P6EeBIxgCBEqP2LNavJJxK6BZTWEVMkpeSmMX1jphIjH2YbB5vuTI6p
	NEWXZqTf7POpdrrouixNDGHitNEwfs9r+E5vuioPzAqtdx/VckY6ekQ9sxIufWKZyA0XM/ABj9g
	ceJiGVVpk54R/ehfKG7DhFjAGgfyaQxwvfrCd7VombZ7Q6kFAlP7bphehPLickkaBTNA9MlvthW
	KPhG4BEdTBOZTf/04X6gx10xb087Q039JqCd8bolx7nt692WyKlvlntMZgwLLiTvpNCduw7+kfn
	fGMFgo3gGztucwMotDMm8e8VG7NUChleBbar1g==
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr695890895e9.24.1796046387490;
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:15 +0000
Subject: [PATCH v4 01/12] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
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
Message-Id: <20261130-halliday-dts-v4-1-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TIEe9N/cyAzKgpuoZBtDZhrBfZnBIMsVZBId/jMf7sU=;
 b=rEZ5A5Jk5Y9C0QCucITkftTgHHuBiyDror+kWFc+JuROQgIjqiU2Tg8C1IW9iSHBqIcPc5aWs
 qJBrw/KbYMgAMRWpV7z1bXEpS+hLB9XOboXJ2MSae4WOU45Mb7gbYiG
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.55.0

