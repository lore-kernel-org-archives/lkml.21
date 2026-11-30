Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046407;
	b=h7qE+an3ZUI1G02JITyfWtF9+KkUMJa4H0FxKQazZLAA82ujQ0oirZMkZdq1wt67mGaq
	 JrQixQfcT9o8VpZcSM7eWDnqFKbuP0kn3f9JcRm8Ho7gv642A+5pGqueQ+nXNia//6M5K
	 Pp5NAiuCbrluTSg6BEne28IhAKSndfMXQagm+vUHo8wa6QQmE2LZQu0v/BKVgDMPRdO7n
	 yvCSFl3SdGkm3oIXka6Wta0iFlLlssnLmQhFh/PRQaU4eW4uGDHHgyNJ3io6MuiYUYd5W
	 aUX1bkMXH9HzLgho6mOar1D5LG4TJZO48ZN3kyO7XkUBNcchxxSpwQrLEjMt8RKbxag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
	b=uHp87/HiI0GhwlblnWPhVsN/C6gSheOzxiTarcnUSgdcsurxBwLKwgkWENRXWBbboNDF
	 cS2adut//WZlVinH0gQQ3X7Ld+IqkoLpIeY2kK5dt/rM99dJfQO4gtaVqWXouIx7wDV83
	 tmLFdMrp7BOiZyRuc2BPJxerRPyOm2+hahHIV0XjLhl5//TuiJHWoJ5zqFyfTgUUWBcbQ
	 GIKDt+WrnqwfeEV8DboMvnTN1fd3fBezkRHjRFW8+rm7N6GU68zZ3dff4K8J2hkwDVRUL
	 IqS+CwV64CXb6ixWUT402ubmYVMDGWTKMWYZUjVafJ3GePZM7G0PmzaxbrMPnAT7vzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+SfiUuM;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340B9606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340B9606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+SfiUuM
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso100628585e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:46:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046405; x=1796651205; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
        b=h+SfiUuMZk8BbwUI2IWl9bsVvC9czHUgrjF7JOo/xI1ol4y0SHbSC/6kNggts4ejGB
         rj5E2xgj2FpvHrgkV3AYhW6cf7HsX2jsS2Qyrwz5MtPzlm0UOcIr1wWWJwt0NneP+JeM
         BRz6wiEG075+Cpehm4IMop+iFTKaVINDa+92z9b+RCGrLzRjkxHtlTcsojPHDrS0Kclf
         odn5/V9IE3UiraFfOrU9sjiM5LrFcd1mX9met3dpWLUHM1CWoehS99Q+tFvHi0AZxfSL
         pgnF19JleNzu4lrN5KmSK9fxlW0+hm8rjoIzg0GuNVj9wz3J95rcKNz+7tfDUJfZojW7
         AOkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046405; x=1796651205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
        b=MSLzjEH5t8ev2jjtQH63APnLdSHfx6BFSCIz9T9ti4v+EiByGSwytWGlXlEcNwtsYG
         Vn4SvISnoyzmh+ILPAdQaLMqIoZXOFcRGzSLYT8eCguPzXg5a+KLl0VhuxgQ+rfkDgWH
         NnUMDyKalDzzFw0Grm5FufRyWnT2DpvSBd9DmopgHAr+BMYErSdZylueWurhBEhZcll9
         HwgCy9HZbttKx7rSL9I/9883+HNPt5kvcficg4ely1g8zqiVfDAHFPESescwRJnaGh0d
         ykLUEqWZPGjO3va/UkOLKSsCKNDTAZJIrjOhGxJlsX4ZWSgMVF2vja7n/2Q8SKVoFF7e
         v48Q==
X-Forwarded-Encrypted: i=1; AL+hErHle6w6Y1qA/bdU7gu+G8QYLDtCqLsW0W3XV0kOkRB9apQSyjcBwyBazOQekDjJ5Dtaf4i9nHb7M7hiUoc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MR7TwQmMW8F4LHX5RYVLwVzhx3XVjsF8ce7/7o+YOljxpdUb0
	dPzQOrPROImQtNWD266jPACBW/ocbwWOgnpF5PA5kJflSOw8W+3p26xV
X-Gm-Gg: AZFdTZftrG+CJDZ7nFemSzT6b0gbuRCm2Ge/2qY6EezwHF8YpjBYEKXlpLug7Q+vIum
	ODSduAeVxb+O54NnUsLwcvAx7/p1tMZMiUSgnoNGv2fKjE5ei/areqHswVdlOuTx1O+Kq/h0q8Z
	u1l7QvQQabm2DLxiiWkdxcW4+PN/Mo5eHxJgPwhU5NEmmoqHJn8nYoc1vvmfOkg6kZH3qQ6Pcf+
	2tDhLmxC7xEyT9LUEtFVrR6DQTvHzOBphmJEVqcNFD1x3lN2eigl1ahTNOeurxR0hgyHfI9/rD2
	hbRZNny7cdvvG7jqYOzD9gPIbjG+6dYheJpmImT6u8RGEiMttek0XFh+DWvC6/mdmSekmgjeTne
	Fc0x1lK5Z+vCSa3lfNyj3cva+MN9o4/7Xoz4CMTpWDokLagMguN1XPJaaFddfM6M7SEAVKnL2j7
	A7MJKOxMz/i0xr88BguSUEpca9H+66oGfQNfRapXKOIA5IZUb71t/sOCFDEy77K5/F5nNwRlS7Q
	78vTgmcuHqdYbo5Y8dTROjN3eZBQ5h4fWNTaP5DkS1yY3aRYoEklaS2PgFOte8cV34FJYPdl7rN
	f4A0xU8rtrhC0RP3tp9WVIXjiB+i1SjOV/a0XA==
X-Received: by 2002:a05:600c:46c4:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bb888106damr690779085e9.20.1796046405488;
        Mon, 30 Nov 2026 05:46:45 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:44 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:19 +0000
Subject: [PATCH v4 05/12] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
 Halliday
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
Message-Id: <20261130-halliday-dts-v4-5-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=LnBBJKb9fDjzFgKcPxLWG+G1ECrWNheGC13yLk2PP7U=;
 b=c6tUuELqcxoOegptaENauhi8EkPTQw59VHmF2UXlGQ5nr8g3xZFJZd4li8Vxmq/VjhOAL66CR
 MdchfyHGduACh+Pa83YitVwInYpaLuYqAqAQef1ZD3OCkrA7GRsbgSh
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the QMP UFS PHY on the Qualcomm Halliday SoC, which is
compatible with the SM8450 one.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..a42bba9b550d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,qcs615-qmp-ufs-phy
           - const: qcom,sm6115-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,halliday-qmp-ufs-phy
+          - const: qcom,sm8450-qmp-ufs-phy
       - items:
           - enum:
               - qcom,x1e80100-qmp-ufs-phy

-- 
2.55.0

