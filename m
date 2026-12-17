Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526374;
	b=hpj6PL9OPfHJqELI0iwFje2CbL+BR8m2W+9AW+g4HKIDBVICa+H8rUC86hysBskSRPzF
	 FL9wFTAPPv4S9iX3Xn5wZcs8caFG34JXqRPDxcfrXN5FUoIWTem0AeZHUlJD2rJFTQvWZ
	 yl1l2yCxRWXexWnQuOILQKweKHaE82jJzmDaZSG9CHu0A99pra/FU2ZG0/AZRnlp3+RAD
	 c5hodj0dMOVJ1snSso79Cg5MCjK1ZTCmcbBsF9qXEsazMdoJZBSWUe8OTWRuZYA2CsBIC
	 On17jsdBzPEWwC7zcNUnmVKt1X6CagaEsiLeOWcxM+FjhITofwZguBJHjuUk70MUmWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R9XuGBgTx47pzI+oKbBGHPj1vBGds0Zi+KSAqMOh32w=;
	b=HFs9/D6cpMgYF47Z7TeIQMTtY2MvdCzLZASdmgPJIAAjGCnO20x7bUrKz0p70lzE9hbE
	 YyBbjo01SP+GLpb2Z/6I+W9aJ6a005Ba7xsDsO1qlW9aq1sYb6V9Lhs1ebrEZA67BbZ51
	 92Omhi0bhLPF3Zs0j4L7BSnTIexQ4l7IbiGZL0A+lJptCfSxX3zlWH7D83hYQbOG0O65N
	 g9LgWTdzKGzravfyShq6EVnKbUZjwncVb2S4yjd4ADuu0lORA6L9sIqFX7iEkMVLRNLo3
	 piL3CBe6oxkV0f4rgoMkCjwpw/I2YxV33e2kUqub0BEgDYfnwkyqYPygEnhOrI7S7Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3MiEqW+;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A56F606A682
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A56F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3MiEqW+
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf7625cso1317805eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526373; x=1798131173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R9XuGBgTx47pzI+oKbBGHPj1vBGds0Zi+KSAqMOh32w=;
        b=w3MiEqW+tEIxMIjVNwA9zAjn4TsrCPOn/gFCRB8xrmefKLG2HECyeDp6msuxSV3T4N
         nnVy3rZL7bC5CA0Vrm0ub37FZ851sA8rklB2Y182HhXXkpNR+BsvAiFBWzl+i5RfV932
         uD8h2LVrSMPMU6t5ZVCAsib3OfAQC0zyVi8toKwsij/3FZc1YI9zNQ0vLihekeSBlZeg
         ieQ7mN9tYocnSGwNWuGnvZWuvUDkjdDv8LFRhPGJlzXpDXdpu0QyihQPyAy1Gy8Jnvdm
         9bBuqT9s2JysGmfGOdKKuapaee81n/hVXzn2M3VAdfEHZLEhrDSvBNP55BCcgfxSbjuT
         Tk5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526373; x=1798131173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R9XuGBgTx47pzI+oKbBGHPj1vBGds0Zi+KSAqMOh32w=;
        b=OpZZCol39E1q7Yk6Kiv1BnuEEPYZfRPoG/u4DQxUmyPZNtjwVK25Xz111gr0DFVz/U
         COl995sQt8wKuB7ypNIF2iStkpCn4tAT51jyoDJQKj55dtmWW1mejIcLpskC/s90SVOr
         c4NEjelIvW0+RXR0DC4pumj4CZqeMYfn5cJ+vPUukr92cH9KCEe7rYoP+s9sgP8o2afi
         XbHXjGylxWIAhodBv0DS6qeCXzUcjqVyldDwT5wSuju3KOtXQLYdewNTrPXj9p99/69G
         4FP75pu27ozDTsxdANLQlgjwYIwutmoiagBREuSF4nCim4yc3XxzApT0n07hztRfF+FC
         aDlA==
X-Forwarded-Encrypted: i=1; AL+hErHTPuv4TjkRI+WLc0adfrAbFgAzwYM2Fii9rz6kBnTXZ7g14539QSfH0yCylHh/cKFugWzh60bfJsHY1jw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe8IcJki3ewWxathumigS6Ovdv9WI/L3oSuRhTK7p9hf7SCBWD
	g3i8dJPULXYupnWt2maJFFFzOFTJtypDB+5GjQ5UUBFYJ2h/PMq7uN/M
X-Gm-Gg: AZFdTZfvXnvvVOgffY6ponix1S1HXpcHrZB1HdBDFc6oqFVECG+KCE55sr6Gj6ZLxam
	GYFh+tTKsQcTB5rreORKJLgqT2kLWFFF7lxxPIGL414WVz7n1nls2dQrBae2HiF38dEDUYYL6YL
	quvFSeY7YqAOejXYggMQkjgD0GkwG+t6daTmf28hQdSstPiPhDp3kxIV/JNbsAuQm+6BKNH+XLL
	eCGsvpfMXEH+gRPVDPBx9gGXJGLA7Ywek/+1sUiZZirsdZ3JFaLBZqGX+K5eUc/jtVJsVcSfWbQ
	vD3dn/wIT1hctItT2QWitJkPJDy/8Gy2ZF2VSnSTLT4rmQJu+MUx6IIXFTv55ikVjq+tF6gj46n
	uEEjYQ8IBfZvCaAy4yJW2txelPMnfKgokwWPhBsNGqiIUcxqWp7jbGCcqHf6pNbt7XGNskxlEBU
	1/VLve8+QQEt6Vi+rVOoElZjfj8ISeMGo78HnZrEkBT8bMs8YFjb6oR3VPBsRl5YZiQ0JGw4joW
	9MSZeMWktlWthF2RVH+MoWnvVyfkzP/t9mZtePskmsrm5by5klLz8eSY61QL4N9qr4fk5jEI0Ca
	pblVqQXLz2LBQNS8KV3ntQNcgDHfqf5sZdL5H+3I94I5dSoJUcC8QIrQp6cHH6a0ZDMidfREdD1
	4ugryAbY60E/Y/gT2Yt0+
X-Received: by 2002:a05:7300:5408:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38a725b2c9fmr2612237eec.12.1797526373120;
        Thu, 17 Dec 2026 08:52:53 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm22600755eec.27.2026.12.17.08.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:52 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2 2/3] dt-bindings: arm: rockchip: Add YourLand CodeBook
Date: Thu, 17 Dec 2026 16:52:43 +0000
Message-ID: <20261217165244.2284702-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217165244.2284702-1-weihong.guan@gmail.com>
References: <20261217165244.2284702-1-weihong.guan@gmail.com>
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

The YourLand CodeBook is a laptop built around the Rockchip RK3588,
made by Gedu Information Technology.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v2:
- compatible nanocode,codebook (the vendor prefix, Conor)

 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f..2b213b3c19 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -1483,6 +1483,11 @@ properties:
           - const: xunlong,orangepi-cm5
           - const: rockchip,rk3588s
 
+      - description: YourLand CodeBook
+        items:
+          - const: nanocode,codebook
+          - const: rockchip,rk3588
+
       - description: Youyeetoo YY3588
         items:
           - const: youyeetoo,yy3588
-- 
2.47.3

