Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128758;
	b=AWpS8gg5lzZ/NGYIzjdHmTWnoAtz2NaqqotaysbmcqbJUoOaq2OcmL4yabinAAWm3F+u
	 5EEYC9TGymXI98mWz3VnISHwLlHq/BCik1ps4iZIrpEGBwkB1kQI+9oqV02kufwy5lD8L
	 jMnlpO7WePi+qPp1rxuWdBLyD+52s99yaWyRTK2qlhfcsBSQ4mO9hdMY1ukxQtLrKCjWA
	 la/YA+PtwitwRdooIk9pJQ/35i5LEiv9kWV8gdcMAaC36rnMNmlUhukHpovR7dImH/MkQ
	 Glvl6U2xY2ViPKrjPgVzZa03OG2xSz6c00GjGau6XkAzBw/Z+DCSNQjw32UCy0+9NiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
	b=ND1iZydg3BgB0Ru6ZZAVYa2hJGfsHt2Wzis58V30ld6fJ79Uhe/4nSWPH4EZJ2zVT958
	 vPjV96HAYC3SVaJ/xm3AsHNErWjRgXkSoTjXv+Kswx98asL2z7Ko/MYN9Z5BWVj6H5qkr
	 Nv5SJ3JCRRb/xO6Awkv6OKxz6COh8q1MdHbeoNjvO+AUeub45IoO2mQTn1XmkvA8L2/HQ
	 PeglLtlY5MpXolvafuGXj1I2eYLkmuiHnf9n5zF7ptjdRBTD5Yj1s9Dxg5LRmk4OUB3jR
	 V3KK9qwMaRO2xOUPfrJ2WLEMXHpDU1QHSoeTQLor33KdVAlCZnSbkecgBfU1JeFe3XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YA/6I52X";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D7A606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D7A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YA/6I52X
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-380c28f9e35so12469147eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128757; x=1796733557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=YA/6I52XVVO5+599DKWqnBs4wHY0k3WNKK5gZ5SzEI0dbxEBgqNa9P5ehMNBKgUmk4
         YU5qcz3OUi2eTP4xsJufRTkQONvTrozAh1GGSObUGAP7T4ZSpQYl5EYKtLnV7PjDNhVd
         KoIFz+ppErDKjuEmlbuZMPF6/A9QAWhZMBWqh6u5bxPMPJa01eMe5+aqNp3czV1IJaCl
         L2t3W90WnNcE/BnJT6rzrK3vRxpRJKf/Pnb5OQPNX1kyHRbFDcs+182152CxSP3osksH
         oVI3djjQxxBGzea8fn94fxMwBBfyKA34aR4Q/b9cRiI/RYcVz92KzMp12fbN1N+jlIaR
         NiDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128757; x=1796733557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=IKcGF3VSA66NB3wDZUhSzkX2l2YAof+S9rDwz+f2haI1Hmv5cjS21kwJsSs4Lu7+OO
         edaflnIRK2UOtRtzDtXLf/nV+SsiiqReHRpRVXOHaUTnd3E4DPLd+eMHe17RmW791rBu
         y7gcZ3eDZxqxpbq+/481KqVkLoneJE4Ksnbv5C+hyZTkX01zPgzHUKyjUnSVagst5CnZ
         cTpPqVxbv6IFyACHGBpud7vpu2ASXmdAaGhNNYFIYOdqMlzfEoMMx5IQrQa1Z9tRwk/6
         TYU8O06KWqWGonyvOPopQY7oG+VOPKfrGjtxNknEpglfR7sgf6njKtMky1rxg8dkVfih
         7Q7w==
X-Forwarded-Encrypted: i=1; AL+hErH+OWfiEZw+abDju9zwLH5JWPaX/MzmRagS4L3k2cH4hUpHmg90IECIRBltg9DR5qt+hUz/LvkWG98nBvc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5nn8MWDB1pxm8UqVeCLH+FTcztffBdOihwWSsAR8o0KTLKd+h
	70P1kDeiSrPrQtLkTJHMt5eUj9zXzofWZB1k1A/DaGbYKfK/IZYKsAbW
X-Gm-Gg: AZFdTZdeuq+FxSY+utb8O/HuwEDcvWcWbDuagqtvokKF1NjeGyM9fH6mEffXVQznctO
	gBEsBAI5q1l+I+rgRDDZ3NfFpnSIyXBH4P+VOB6V/cEEk7vU2X9emiH1MD1kdz0CWq0dRoqR9Gr
	RjavGlBOIT26mHJ5R2gmIe+v69w3LrqEJ+/dDDt6s13m0m7HW5hUR6lp7UxSoDm7vEv3u+0lzJB
	w4313yxovXxsvxDErU4W4G0j1Ek4/Durk6j0RzRk9LMy5ypirIPXrSXZY/XkHgxH9QUNejNnRph
	DqVKgnP/HJW7HiPBzr12v2ROJOWhEWrdgs9KgPpHOefSg2iL0OBvtQdqzU1bhLFXONGLP/Hwndx
	noliYI1YNmSdIUB9/wEnFD0AYUgRxewZKwjamITgVbDkQ1M4D1IYgShIx5jL0QVrLV/BUIHcN8F
	jc4g4a8LsvCudbVsN0WMxwI/xDVCl7OuRl1GwwQA6vZUcz7bB3g0rS10uzym3Ey5ul9w97VI7C7
	/JPJREf61w4iu86UmZ+MdlJI8g7PJ4fnn6ciGmobh3fXGWDwVwfPgj65j70BJLP9cSavJF37uOt
	xPZ7c5jSuuSn+1iR0W7OSe3rX9HE26RSdc5RlB17ep83Yu2FQg9cI1gmhkNRH2QtHqSz0qAsBIY
	62K+3La3QXQ4lfEvherfDglGk3tinKg==
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr51595725eec.5.1796128757410;
        Tue, 01 Dec 2026 04:39:17 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:39:17 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:58 +0000
Subject: [PATCH v16 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
 SCM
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
Message-Id: <20261201-sm7250-v16-6-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=838;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=rejlxjgmjiSGoOQieemcJFRPRnZEl4/NvRv6It0RMUo=;
 b=OdlB+ki3JZh9p8l4+3XYi2gVvHD9/4Or97gxxjXTcSLOtqOKYTJyBlcbPVtpVGjfQ5VPRc9gB
 bHKJpKUD3QlB409FSbAmUGQjL2OmmOJyxQN/7amZOAawvxE0ab8HasS
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the SCM compatible for Qualcomm SM7250 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54..ee02a9c20 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -76,6 +76,7 @@ properties:
           - qcom,scm-sm6350
           - qcom,scm-sm6375
           - qcom,scm-sm7150
+          - qcom,scm-sm7250
           - qcom,scm-sm8150
           - qcom,scm-sm8250
           - qcom,scm-sm8350

-- 
2.43.0

