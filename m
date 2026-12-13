Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189416;
	b=dJoq/WhcqOqxzOPty6b/3/sA+OQWrnYM59zVogJwBh5r1s15UW78C1jmaAkPQO/TrtiM
	 bdT/BZIUxMFMNcIIGWOykGnueePSN7fz78tlfMVQYc4fM9/HUES73D0ypM636H1XmMsVG
	 Mp3DD0x7rw5Rl0v6pkMeIRuQlK9vj7im/68rQG/iZTzQPhPOviuCesZPAW/B1/WPsP8yn
	 jU997OBBnkxbKD8BjprBguK3G3EDbDE8IvnY8cIlj9bblWfaNvfeNm1NGKmX44b09/emQ
	 onjoyKggrD2u978Z4cPx+coE318QuEmb38CprLy368Xyn+ZzfGv03ijqTD2pHyHCyhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=jEAKA55l+o7BJN8NPUtI0f+3zkZoN+eMupaVdkFvdk4=;
	b=Z1M8J8Hf4QmfANywZJm+2V9LSOu2uzuFQ7D/BO1w1MTMAYknchETEnyQlH9g8mSuaFzF
	 JPPcE9cskQ2VssN00ZBlLvUhCtcCcdn+2M92lyu2Tzg90sjr3v/wx8vdVYn8HXSQFGS44
	 qsgvLJiTlsekMoOV9USQjNJQoSZ8l3d5tlKVXOPaIgCrT0uZqmf/8em1O0JpcQZHoLSVg
	 mjNOg8V/CRFwBNR74E02RjrOmvavXPvCxRiFMPm7mHmtk4IO6VwrwCMf4tSAVJrFHGJAO
	 wnR0C7/IK/yDshJTciXHJ3kyGgrB/VAqpz9AM6EvukRlvFw/7j9budo45GVF5mV38kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o8dEqKlS;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E03B606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E03B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o8dEqKlS
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bb5afa736so359777eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189416; x=1797794216; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jEAKA55l+o7BJN8NPUtI0f+3zkZoN+eMupaVdkFvdk4=;
        b=o8dEqKlS9xMYOiwdLVnrxz58HkvyWwcHiMUjVQ+ALIOYa632RV8aPU51URNUo9erXN
         shpWxj56xQHqDY9Co2EAR1HIp6U7oud/ow5N08vQD/sfgwTbv28a6aoqAVUHDxiJ/sqW
         ln3HyoxLYzbreCW7P/qxwg4P9AUVzGunWRPP9sMlRvrTuA4YHCZwLQ8KVF7PNJWt67ZC
         ySoZ7XnGWPBUJr7dr7aBKUaNxIcWzuMROue9fl7jUWjmVdB7Smz17YpiXdaUYwxtKBB3
         K1Hux9hSERTyucUrmKTUnNDsfs8v5dAPyVa7DxhYw1RKV7egLS6yNy4wVSJka30xej+h
         7/+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189416; x=1797794216;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEAKA55l+o7BJN8NPUtI0f+3zkZoN+eMupaVdkFvdk4=;
        b=kX2ndW8AuQF2OUxMhvto2s0mB9gJQvkqrOCRWSMfAjlVLlbNoOU4INQlIhyE5HBx6t
         GCAQRq5HOKgy8wA8GZuqi7ko0UCs3+SUQCIil4MOdXhyZJjGb4546rYfQIHDJCf1pLxU
         SEYqLJHfJsrBs2fjSyHw8mdLOwdcrqmJC/k0jWkWk0H/ukB9q6fcl55wEdHN3pZ0kGJq
         i4aEVw3kkBTaGpb1p08SGKc8+gd3Z97VJh6kWavR/3eQAMIs34G3LsfJvNCSbjFXtGWz
         fXShHxO46dlPbposICbshxo5osxBalvxxRQkTMyeb0XMF5GbNM3BncnycHYLRl8rujzt
         i7GQ==
X-Forwarded-Encrypted: i=1; AL+hErEVeIhSOHI5qZSyfX8+iJlgEwj0fJq7dnq3pbAoFO505tKAU4rkVmcqVtlX4nOMYD/UoWnIa+dClJIvmMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtomwtwxfAcweT26VDVxWAoxie048IYu8sP1RjV5mMR7f3Cqdo
	eW9OvyJ1o8HbLKyl8hLEymePXaD1Kb58GqQ5ZLLNMLD772SCAhr9KUVHZeYkYA==
X-Gm-Gg: AZFdTZcXaBJkSdrS5YOTzZJwZ+CnnGaOsPkjuGkEEAgniNN60+msAPRpkiZyyBY4pvn
	9K9odUZXmaoKD/8ej1aGf02JQhlCaG2RDq87imT2XDSNB+7mQLQm62Hg8o5jxPd2i0YAGbP9PI5
	CWc+F33qeGJCDTFMaexilE1c75U9Cj2ENdg+oib3Z6+KpTAGVUE6KV9j788v4hOnT0GHjQwtMI9
	w/4KPCKbQP6l+rFAG5wqtB3FJcynfNY1YKX2Uzk7EuVEEZepg5bAY+zP4czN7LuGmdFX1/GeRwQ
	w7CWAWVZ6t5grLTSMiHtII3lXDh8SA4XHJzBcsaileMH1glrITfZuJcDpw8ekxdj6vZPAMpROvA
	OnzYJrI9ivVeBEbL4VIOaDl8ULASvlhlL+Z8BLLwS6/+qn1ZRNkc7JkPGwmhMECBNZcPi7ViMc7
	DUzYB4jvLNxh9Hy2kMde3au3ukRwqkG6jN3T6lVpPE8kr/2A3ydJpswl0kYYBWU1m/pxt4XdZXX
	H7ER/nHYkK5looZHbGvsvh8I9IVYM/0I1wnfHBLdwuxwQozASWRbRLzMV9Po5SGhl3AzvnBEr1p
	mxqp/NWv+7qlT1eBxjGINgbmqLiH5T8Fv8t81Zr80aEigqNEts6Z5zR+T5Se2dE=
X-Received: by 2002:a05:7301:f02:b0:387:556f:93a6 with SMTP id 5a478bee46e88-389ea6230bdmr10526224eec.1.1797189415573;
        Sun, 13 Dec 2026 11:16:55 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:16:55 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:43 +0530
Subject: [PATCH v3 2/9] dt-bindings: arm: ti: omap: add EETS PDU001 and
 Newflow NanoBone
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
Message-Id: <20261214-ti-omap-dts-fix-v3-2-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=1062;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=VAN6vS7MZ0ceMYxwuBjNgzGhJiDUPqgAWw8jmHdyQzI=;
 b=ybahgoFvfMM8Ex2ZFPNyr8moW0JKsg3HZaJZtJryqLddPUKCGTcN0yGCYDQ4TIhv2mkYcpjFh
 TCAJxy+SfYKBrGMkV552Rn6ZIwgS4DHEw1efIhgjhc/euBDTTLJq2fQ
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

am335x-pdu001.dts and am335x-nano.dts are in tree, but their root
compatible only lists the SoC compatible "ti,am33xx", so it does not
identify the board. Document "eets,pdu001" and
"newflow,am335x-nanobone".

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index f694dcbf23486..80fb9c3a95df5 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -105,7 +105,9 @@ properties:
         items:
           - enum:
               - compulab,cm-t335
+              - eets,pdu001
               - moxa,uc-8100-me-t
+              - newflow,am335x-nanobone
               - novatech,am335x-lxm
               - seeed,am335x-bone-green-eco
               - ti,am335x-bone

-- 
2.56.1

