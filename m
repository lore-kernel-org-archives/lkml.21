Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619026;
	b=fE14U421z1UeyA9aoBuRwM21aCn65F7AMfuFqFB5tC+kuotADXg/0zmDolCZmpQlV5mv
	 eb0fn8aHiT4uLEoIWbvUnXRZV47NC+bzWh3ZNHM1cjrtDzZtTJaIrwrVO5bFw3inQ+yEr
	 E66skpzNUxOE+yyBvL7DfVzMQLSKJTYAXAtMv4LWN/J6ujLM4bEungavUP2GKC6hmgpl4
	 wWXTqugIDMp5ykTqcR+QOcAKFMZLK15gjBQ6xEafAB9BMO5qUAL7ib8KcE9gUeNtv9c47
	 vr9AnTjv7SpqM89JH934mtHshvI66BdgR2zhNClSXqwDhnu56mOTo0ewmZRE+3L21Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fXEHMYnwlitoQQV4bz6xwNbHOnxB3JrI0KmlUesZ0Uk=;
	b=NAFTBAq6uXgqpK3scZiH5/WrEgAWg+b+K8rp/jt257rFRQIDmKvguN4cXnEyJN3sFYl/
	 XF2gEaSUYv2Ip0e+h3vD2RImkb5uvB+oEAjPp2a3uapM5bPFsAh96ylYC8qbk69H10VzY
	 BTD4WqMNe0lorsuh+4gEWc29UH1znxFels+tlOL1Np1hpmW0LCklLu6Hgmlx7XByVjG1Z
	 JeN45n3WXzz3AXhHqZjgXdenn4OxExvo7az/utjcxUHno30FkQFwlYG7dGpBB6szN6d4Z
	 864ZsotrY+C3ypUqUeOwG/rAEtrdfv1saj6PjQcTxP32QsDUnqWan6DWUMT0VqBQfcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UOoccpH;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C12606A692
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C12606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UOoccpH
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f16b711e33so1769521f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619025; x=1799223825; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fXEHMYnwlitoQQV4bz6xwNbHOnxB3JrI0KmlUesZ0Uk=;
        b=0UOoccpHgxWo/KEPwLlTtw879crWxaWm8k3GBv6gT11fVvONNAM/zSp9JM2f2cTWpZ
         TVKq/UnPF4/vmkjVpcXJd0vtkcxvMGWIjFDEH1jfm0/ZtOdkZefzDhbkm17JdkUarBj8
         aSHX9/5QAiU5XaRhzO37CEceHckFqU07VvQF4AZGNhVTWkZwt2lcB2ZBkGF3RdgTomeU
         vtZ648NEysz4CDWCHrEGDw16Mtwwgs8d1h3uaeMWXTQRT8BFCXqfMkVS3xLQcS+qyA1k
         futY5eBO89qd+zHzmGud5ExkpRNQYCnp+EeIOJHnPi8JiB1P9UZGKdxMUcTHXZXvOajJ
         oq0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619025; x=1799223825;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fXEHMYnwlitoQQV4bz6xwNbHOnxB3JrI0KmlUesZ0Uk=;
        b=QiCrYvaR0efGRP4xQYS8Zfm0RyRvF2+i0KNKkC1PfD79oZ4O2ycj7oAGb9chOaYFB2
         lY22+1nqXVOJSgkkRg5LQchbq+ce+t1UFwD2ZQXxojN4oTAvFN5wO0X2z1DmInxEzAxX
         wOH4sjdV9XrTWI1+x608lyfeGVRVAXmIpPrcV3BfSMTiUiUyVk8sa43mLPavg1ZQNF1E
         nkb1biYo/ze8X3HfOJn3Ql/pfZS6zCGLzSz9bxKap86YADCd9XyXYrwnILTHrXmrYg1V
         pT8dGPdi+ymWXCXN6afYGck7yQmuiX2heUGfmP4F+30f0lyPT8S5LISea65738mdUzHi
         tz8Q==
X-Forwarded-Encrypted: i=1; AL+hErHVJEThS7uDl9Ip9Gn0U388dFH7nHq/dOgv8Knu4ylOXmbt+vTWEGQbxj1EZc28e9NF7r5QvXgX9f4Mzs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTLzwX8b6k1vfThZ41TRlQNSBs64WXIhv55iwizekNTPU3KS5l
	FFcYRqnyF5sx2iPPHg4pavy3qVDtot+V0arYpDWZFswMWdMYBUeEq84A
X-Gm-Gg: AZFdTZcHxXCs7pByU5u7Kx0TD5Q/1CukguszlKDu16yrVzK5eCUVxxE1908cISadDT3
	ehYOOn8gMsdVz0lt/zp25G1pGdVYMCEVgfbq/4ilVVNHEyqsLF0Cy44prt7E61bScR0hV369SGL
	SlNhqbfWVtY8m/jpUNn7Q0Pt/ZdbS6n8GV/8uC+2396nNIUsJgPfh9iqHbgFZeidO4KdGVZUQ3i
	qdg8g1yq6eIiFmnD9P4A5M64d9rg6oK7MJVZqcuDoi4zSs4I2oTBwVcqtgeZfSXg8EfC7NZcjuH
	UTPVBXiyl8791dHlvj4tANI61jqzTm1spWkdqc1SKOHphy27bfv2fM+rXpWud1EOebUNMKZrVhg
	h+nVF9UldVFOX538XP6jxoeELV3vvv3imUCWY5qQRljgZSpUFsvbJVGqIRFrWjM1yxl/GHIM80e
	hardykPQe9Ju/5Ncmu5XSfR9eDOkBsofEfvZS8pm0PR4rFz2sMT0VHfXv9NxovcCazoojEaCVOx
	SVOLD7q5QY/HpWcync4Li00SBgGSYn09fY2z0eCxm9W9SQrT2/ijKwMDcADPj3QDIPdnnurlL8s
	037yFh+N9tedVqunuNMOW6IQ5D4/Tw1MBkHwcyppzSOYNgrb
X-Received: by 2002:a5d:588d:0:b0:4ed:e0f1:11d8 with SMTP id ffacd0b85a97d-4effbcc1aabmr40235452f8f.27.1798619024929;
        Wed, 30 Dec 2026 00:23:44 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:44 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Date: Wed, 30 Dec 2026 09:23:29 +0100
Subject: [PATCH v5 2/3] dt-bindings: arm: amlogic: add Magicsee C400 Plus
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
Message-Id: <20261230-magicsee-c400-plus-v5-2-6e6472dd33ee@gmail.com>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
In-Reply-To: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2

Add the board compatible for the Magicsee C400 Plus, an Amlogic S912
(GXM) based TV box.

Signed-off-by: Josema <jomadeto@gmail.com>
---
 Documentation/devicetree/bindings/arm/amlogic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/amlogic.yaml b/Documentation/devicetree/bindings/arm/amlogic.yaml
index 3c732230bfa1..5e734be14b45 100644
--- a/Documentation/devicetree/bindings/arm/amlogic.yaml
+++ b/Documentation/devicetree/bindings/arm/amlogic.yaml
@@ -133,6 +133,7 @@ properties:
               - khadas,vim2
               - kingnovel,r-box-pro
               - libretech,aml-s912-pc
+              - magicsee,c400-plus
               - minix,neo-u9h
               - nexbox,a1
               - oranth,tx9-pro

-- 
2.98.0

