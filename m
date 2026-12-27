Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346788;
	b=sBnSv1WDDMnuUXD/ELN+fCkBlH7aRrbI+o3qI0jbXbgkRpxENjj+zUtV3kKRrm6MBj3+
	 LarJHiOXAvnnNCAD5mv+BIzIr7ct6kpfvnWnM4mTwcSfPXHiE+g7i62E0WtODMhbA3WKo
	 GIhwKOV6dXyzx3gJokjaNJXgaY8O+KSjdzPlq91UrJIsiEkz1pybxSAITkARmOVg96yzi
	 1P7GQ6RfBKuvQpRdXKm9sjij52xyF1kByvGW1HXcK2NkjKh9aTKRMc0rl6GHhzOMBt9sO
	 EyhKHqgV9VmvAmO45W40BmhWBkaFui68X617S8a5qFW9fQFQvPWnerLMQHciTUJ/B/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=TXz95U0aourBNSny4JCseN8Ad0rj8IQPpMfOjMv0sN4lJacC/G6IGoCJanw1wpoTQar3
	 NwHy/o4zC4HD4wszXukr+lzFHOo1zdVJprW6K1pJT0LIyFmdaziXa/i5mQhG+q9jvdEgN
	 2qiG5ihs5ANQl3mfcAz2sgVLiO9kH7Wnv3Nx7XiGCg2VJBUricF0dg/sV2/hUTE2zUv/3
	 KrjBPmKOFuDTpYx3yw9VdbLBMXkTRHEpdqZz5WHvbKCpvENw5evydwEp43EmP4MXD+s+Y
	 i2MMOPBUDPpbiqaoJu6QZ7ivbwHTMNROziMaPP8N3zLS3obRFQC1ciSMyO+Ayjq8uqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KHeHfN/9";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6AD606A333
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B6AD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHeHfN/9
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3957228f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346787; x=1798951587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=KHeHfN/9OiPRvRMhg8INUWc7WlK9a3MwQx+VTfieK5pd8WCv7IoWQC6IPtAituuBKx
         9RQP/rOgax+BbljXT5c/bxktZUVCp4j/UMybZZCFJQiom5bMdHzfXPytRzRpbObj9s7B
         4SPDFRGkHmYUbEJHUDjbig9erq95dWtR2y1V6QRkMHqfDLsqdw+XlSuCHZ4CP+abj2D+
         Se8GsW3eY+5pUyyRKO+kgO7zQbrWEqocQUteDOYaCw/m0FBKx7FaQFvpKOGDou2cMelF
         R/bQJhfrwMOi6JUFnXxlceIobzVJbYAE4g7jgINMHvKO1NGZqts1fjgJ5br62OUNQWW1
         8k1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346787; x=1798951587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=tguDQf85/sh6Xq/vejX6PZ35vaV4cOox/HJ38ksvImO9W8Vwyy52NyrihFFcXZQ1MF
         7qz2TO04kuZGOLnnu5zQWk8t60YFg9O+kwPhRALgRSx0tKnESVHDkDxCZm99CKiIrAyJ
         li2jmbDmMiHQPz1lMK0TFCGtYjlC4PM4q09ayKOaEDPj00+oXzp4tPzVPaEH95j99U1C
         8WlxiT0IH2bttNWfyLdgiKj4/VTrlHu6t3Jt4nApBKqXo76SJ51HTyYqYUQ3l3ekew5f
         QjKVYTXagmU/bDPCW8f9bAKZ+9K5//jDM98URIuLa2cP6lVZDmXmH0cPxvzutbbnwFXc
         Vpag==
X-Forwarded-Encrypted: i=1; AL+hErHPelNFBf5GGlplyJ3aUxitFuy4lM/6q2H2yOyjwJjvFcFSh5xI1k2PGjUHUL6BS8JdOWguc0W3AWkcdQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU2IlWwg0iGrNkqVn0F29ArwWmJCHOVsA174ex70gdPqaRB3hV
	3HtG5FpzByLkXddu6whHXCw3PyP/vtMKDLImooHl1k4u4MzMB+k6xgXo
X-Gm-Gg: AZFdTZe+3BEKprSrfWQ50q/BaShY6fBK3UMg1+E+/p0MfzYt7mGw/VPevI29P4/rsBv
	xECBBR0Swrr9LYrjRAXNsFGsTWhjcUcI3hyuADKX+heg9asEP/6qnJPJb1Y6/HOyTgQugwE51y8
	hICwFkTfVVm3uwTSX1qo8wmKSjyQOQx5U8bPjpxIwTJcb+YadiURRi1HCn3n47Uw8mMyaw/qcCX
	SyhOJEcgHFIh3eEbBVbVPT27jq3A9lmUgCGX/dDo1DBEyxtgjcvAb/b4ds24xj76cbqw3Ny6k0f
	oPYV6Zv2x5AAlhk6YPyC+0iibS/UctXDeToEGmcRoWdFqaNxJPhO6yI43BTE0WwDLqhG6gCcch0
	DmUdtcHdjb9X/loDob8n9S4gTSo2JUlqWuvqGA8aXMGpoe6cLcIYj4tmuwnt5pBIw0x2AS1BhIA
	+l/SqKKcmDSjC9UiJaJvi+uYm501uvg1yEp1bWavqHPnvfgeBzaGAz3SiOWE+IkEU/AvZU4BI0g
	mk62/6fUZRNb2Rt9e5Cr9IqFYdsh58qmmPln+nTB3YEfSfc1O+juiQjAcdCbiby3rlkpKgZW/O4
	n+zOgaTr4RukJtl7ZYKCtEENIEwdcp1/ARVU+HiSJ5++zeEXWE98go7prDtRQTTylnaPIMHqGmz
	t+HM9ymEyE2l9GLlfhljscrdyz1/UP900Wg7yoS0tUwZ1xg==
X-Received: by 2002:a05:6000:220a:b0:4ef:9836:2790 with SMTP id ffacd0b85a97d-4f00deef10amr26770325f8f.35.1798346786566;
        Sat, 26 Dec 2026 20:46:26 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:26 -0800 (PST)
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
Subject: [PATCH v9 1/7] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Sun, 27 Dec 2026 05:46:17 +0100
Message-Id: <20261227044623.20952-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227044623.20952-1-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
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

