Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704853;
	b=zTv7rmj0WOSQgG6SVVUJqG9F3v9ESiIMM3N6/T9yBdaF0JZgryWACj5d1yAKU3vT10u+
	 3t8rtNCsj/ps3LDL+KNMan0Wis+1LkifBBigFrBfH7dPOq3eBHq13K9scxzwlbwcT3Eh/
	 s2xJzJJNYBMQAtzLvw7ZIVEQD+9lSLZAtMGgtyX7fiVOKhHtqWuM7+iVPF0hWCBHH3E8z
	 qUmLx8e2+kJnFG+bgT0S1kemh87k7IxBxa9SKqJgc+KL4Iotu/h8NDhMUROfAT+jRgyDN
	 7Hl3HLX4kKiQG/28DqTfSVM01dB3UeYKiIPZt7dgZ4EYxvTUFTwzze3Mz7fPOmGsoAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
	b=uVK117V8qh19VlusmIQ03imQo5Nk9rKziNbCppLrYtsoCYaV9VP7aoSveJNs7Jc+Hw1E
	 wMiPCRS6xsjIBAFtF8Ybi2W3I9Hy/CRa2I4KdTWbm8W9CAPh18i4bWBg9G9+0gjfZEAWX
	 HrerMFl84Sbm7gTHPuApUyl/CtWFe7QYERmqTU+ajjI7UhARXaU6VIIerbtSkfXN9Zt/3
	 CoOBZfYLH0YWKrwbuwe/FOj4+8ivV2e+UmTxu9PrZd9oKJcI28KE7fsMwU0ZMBfpI4T7A
	 ojcxnbeWi3SsWIa0wlT0Wkf5XD2kjCBZHPbK+t2K38ExV+OUk9V7aWTvYPsbjw5AI1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=g6nqxAKC;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC78606A6A8
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC78606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=g6nqxAKC
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so8806534a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704851; x=1799309651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
        b=g6nqxAKCPWgNKDIh8rTvx/CMypwMSLdxLRnrdVbX9OIvnzk20Sy5VbSst4OSDoLFQf
         TOJUkrLgACIz/oEerNWnKnw35VnHnBBV+60s584xjLP3SQi1z+AdRHRlYBv9H0IdZQhI
         T9IBteXJZndjTeXeKBHnOorj+/gAhhWfI9Kc+OeBpMW+SQtIlB/0OiE65qEf32vrgxyE
         owSeUZpP6MurUHtTyn1doW4eUF0S1TFYr1uwUa9PoW3k03v1w3INqc1dBGWKO+xh2PXP
         dhJsDUk02kSagvZPe8h9D3i04u2h/bnjludFJTqdSLft+4Q1Cnwwre8FuCPEfeRDz8fF
         3MDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704851; x=1799309651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
        b=1+y35v62Vd8N8k2AAiMoiWgFzk7h5nypCjH2rTMcAE3matpQgoyPXPE65fO1F7gGjf
         Um91qJBxdzJkm5zQ2yxWAfipuDNA9IJy1C/jKYZtTEovWSqPa3AGu6U3CW8qgNAKD4mS
         BFmQCD6Pul3XSjihxbQexqeorPuOZ8TSqYFdnSfLUECEBs94jgjGTbOsm6eUVJscNPVR
         iqU8O8u8bEE/NgjY83gEFGK3BkQfFf45BI22dwJVNEsjVrUULjVMGIMXTBxohWkYwEFi
         SAxY0BetRNK2AWIhC8h2AJp/VnsT6u83tR4WwIchPjtNzUtk0xDqiP6i1d+71ugi1Ggc
         cVMQ==
X-Forwarded-Encrypted: i=1; AL+hErE6qYifRsQJVC9K8VISZmuzJWLPeFNQgpnJlcjRlzahSpGxzcFOGnRw1IB3sM6YL+IVV3j/BisgMcITM9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwpVmQnSxVn8/1q0/7IdZScQ7W16L7Z0hicbcFcvxFJKtu5PpK
	SW/Fk93wM7xReQ7HkVeljRmwLz8idxn2BOXweS6znqXP1X0zZEJ8IHnsoZEEuq04YlA=
X-Gm-Gg: AZFdTZdGrDFLT7v4DL8WA7rJQPi1EurkggTu1P9JRHfq2dhMoB1A3W+ynDfAqTUeeUv
	xG/AWeihdySoZybJsKgcVhfpTXBxHcbqQOEt7l84tnfGMsVpMt902ye0/rZPckE1b1TTFx1CfxF
	9CRe37e/Dw7VSrbRc9dW8SX0qHppjZABbWk8joReJbRKavcyyjXqJryLkNfMzmPakfROMyJ+IJo
	EGW8JEvofP853f31ddavSWcbonr7n1DxyME4H85Dma1npVdERd1pwCVM6QjH+eJm0LnuZ99vjd/
	3N/ds+9W5hbP/ZDWnUweotRweFscd+PQmye3i7AW8OCeQQsGJkMqZy8nbkrGgoWYkGrahvgQjzr
	llxkA8ffMNfW4tifD+VjrXWLvMrVeJV3llSzY51AK/wriJb/B1QmE9bsdmAs6E5/As4i3on7Uh7
	RTXvDlF+L9AErgPCl+qXW69N+UiGZMsj+8vunH1HRWQQbUmnchpKD/xQoM/i8aCPRvgb60rlmN1
	VqI6/QkqroQnJ0bJe70hZtKeC6DxBkdQLRLAdSlAfe/nEJcurfnWxov6WGbza27eRuw86qBKyKV
	deuCKZdbERAYKMUVGcdgXk6BX5npaRJQyWWT1tM/JfIC57mWzG3a/bUx2oeE7xlYe1uOoUQO/HM
	8/adnljih7NtxSUh/g5LlI4FRfBMK7S3a70Mf/YjTKtaN7dZVFhyuSa7WyGmu7ZIQszO19J7uSY
	rw88V1Y9ylG5Vw/tR2
X-Received: by 2002:a05:6402:a552:20b0:6d3:78fb:1967 with SMTP id 4fb4d7f45d1cf-6d378fb1ed3mr11416278a12.2.1798704850964;
        Thu, 31 Dec 2026 00:14:10 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:10 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:01 +0100
Subject: [PATCH v3 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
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
Message-Id: <20261231-px8618-v3-3-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=888;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vEtV52/8F2sIlj/b6nF2o5Ncaqw2YKh3e4tsnIC+U1I=;
 b=L4SGe7MI7fpp9dvhgpWfnG3T1dLx/2fZOA7tk+kQagjzh1VxUTgQNDVbT4FPnzAGjbDd3XA1e
 O48CzvwgrdjB/TahtDNCDvDcKgODOjTKsUnf3YJn/I4/sg+GnVbJT+E
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add Pixelworks, Inc. to the vendor prefixes.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.98.0

