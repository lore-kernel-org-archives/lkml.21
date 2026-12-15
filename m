Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308852;
	b=km+T5q39NZ3CF4UNcKagh26ytPhaZAjMqrVw/GzgBi4vPoF30rjcn/2AQaEr/nWlar6o
	 Y15AmX4NUaly2o/nXO+OeMZ6VhRxHJHYjSR+ylWOhVVfu/LxVqm5LodOyM+XX9NgHzvzj
	 FOKOaHk8pILMPEmxqgwawDO8PqSegb+fnFSE/rv+N9wX5V+khUV+eUYq+LaIIrE+U2DdA
	 5YL3qU09izda7olU1sTvunzedyiM/KsKHpvwRJtmKCscez8yCXf4HuuFXVhPatX8xKq3z
	 mUbDAUD6tuF6nvrJRgHktIMmLFiZTznGmPzV4VDLUi7bnG3XN+Wtx9pzR9D/vnWMt4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=a5jtCVMZqxrf7MYZ4zvAHkZnFMSnuGJ/nOlC7CCcx7SCkKdrMwQ3nqEXSaEmYPnRDMum
	 M0hfr4Apn06jE+1MvrMYNxnR2JrfaG8VTL2dsrXctQwCyOI2i9La89WH7PNOECapkaCdN
	 xCCaQ5mtxDkc/uEQ0iC/NPJklryLRs2XYhut8omHK58BMq3fvJawC09g6bHW29IqcWCZH
	 u5a9IGrn7aj9yULPbxienyi4I4rUMaN02tBOFwILNg4RpFyfGeHwh/MUUrOuaLAcL/GjX
	 W+wn+D7OwZGpGd3AFN8LrFosu4cGKbjH7GPibfFE0ZIk4rkf328xHpJo4AiU7ScJ2Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7sjG1os;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D953606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D953606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7sjG1os
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so158913f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308850; x=1797913650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=x7sjG1os4irsdkpgRyxZcuGxKX1bCeYEUpExlrUFB+TEp/UQra97/eb47KngVQzWX9
         EcHAhglQv3A5hLsR3vZK/6x5pHIYRHVw5kvZzanT2HY9lCxAY9JDEqyabPN9qNaIgwvN
         vNJhTP+R11IcwJuK3FuHeVT3bYKGmV03+8OX3pIDFFJokiri/SBftnVgDXUzDpW2xMLC
         TT+aTjEUpvBV11QyJeAsA91IWVos8enEtqvnAmWjvC5urkQQkQekQji482tY7cXWx5Jb
         nFVpARI6sxmXMnuelhXoiQAWwE4/l2I/WsxXBkscr/2KpeQGUzX2jRJOBruuY5svwIwU
         3mBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308850; x=1797913650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=rKEZxdldyBzOXumyDeTPVbiKPhwyFyTOw7wVgaeDNu5RmMGqqwmKUntYL7vTSmXJCK
         NCz75Ix9cElFEEJ2fxEl+C5IQ9sUozzabjz+48bLQ/wXkOHfndg8yiG37GI6G5HiyduG
         BnzKY+XYGJK2F89IXhOACp8Q+M2l6wb5l7Di/6aex9G1Q74jOK9s3XyNlHWBhDMw1GVA
         yqD0HHbDVtdHAK40GJZaaZTAbhA3F+gY8kykTawFrp9aU58BIeaRMzBaaU01WVuaDP3Q
         5HiBqVpiy9pPovLrNGOmJIpD/CQJpRrbMUbrS/CXY1O6qmaOD4/3sHwOVypEbC57GNjI
         anKw==
X-Forwarded-Encrypted: i=1; AL+hErHKV/GNGosGf+1j0RpixR3BAu48MKe3Yx+sixQbdudKXDeasTljy7in0I4K9fGMYBmGtKPHXsUQ8k4ZKsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT0Zjp7HLHfBnTxyetOig2i+zTKglf3tGMQtWTc3lioN2ZB4g0
	ER/1PkhYr11u4HAv5cyzzr9yIye3bVP3vveAWM1TJiECskNA1X3VBaWB
X-Gm-Gg: AZFdTZf9MpeTcpFemgKdY7/YYr89SR0+JEzMfY9nrZ4TglQ7ACxmDFdhukaOV4qERrd
	DkjFrj8gae2m5YWLtHJqiHbKZNN/OvoBkUXgh3GF4jvp4LhK3kRAXO+EKpYInFXTh8rDjwfeNQp
	Ww7l+5BGmUALOHPyHdD0Snia5MLT0cz7eVPKULOZWVbk7ymvPvm8kuu1AxY0cs4ywVpsvk5lCqW
	niI53Gvo0p/xucyhLNUrjVdYC8KxNHdXSbtlx5vBVLVrlLAC5vvq64su690gvxGlFOs2d2Pgybd
	eF5otlDNZuWIPjAmhceazkm9kQS8npiKXQcY3bJeR/7XXVKwig78O6gyaLhctG85uCnxA4FJKZe
	5JFIgCbpMky3AVmpMNyoq+KsuF4ezfzjJuLjkET0bCf/Zfxv0ghz9B/9cQkDNHAVCo1QkSpc8GA
	y+gJXvb6UGg2rxqFUn+he14ZEDowhTmV8JLzecSm/VoxBPH7hQsvHrqOaPWXdPOl23vS/sCFMZW
	Rnoo7W8NH1M26KceaYdNVl6YHR06JKIpk0bHfZW2WomZSAY/VmCYEnu4QN/IpRNEVAh96nSZNF4
	NfXV1gh/RCXNQT1Poukt/gGjTJOm0N/OJs0VcrNpTEFi9x31/3wbBRhNfedD2WyoYA+mlMzyKE3
	N9vlOJKsWX8sr0eu1lDEmglY=
X-Received: by 2002:a05:6000:1a8b:b0:4e4:a3dd:f5df with SMTP id ffacd0b85a97d-4e555145bccmr13504845f8f.6.1797308850501;
        Mon, 14 Dec 2026 20:27:30 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:30 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v8 1/6] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Tue, 15 Dec 2026 05:27:21 +0100
Message-Id: <20261215042726.73674-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215042726.73674-1-rofikcoga@gmail.com>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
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

Document the compatible for the LG V60 ThinQ 5G (timelm), based on
the Qualcomm SM8250 platform.

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557ce1ef..85635a871e7f3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1139,6 +1139,7 @@ properties:
 
       - items:
           - enum:
+              - lg,timelm
               - qcom,qrb5165-rb5
               - qcom,sm8250-hdk
               - qcom,sm8250-mtp
-- 
2.39.5

