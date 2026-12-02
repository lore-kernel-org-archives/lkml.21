Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796224904;
	b=XflclFoNed+ylsFL49Q7j1e/w1lPd8ANgf59G2PDqHZFEs4/vri26rN1Axtt/Qi3eYuK
	 Pgfk/FWSX69ycxVjO9Mel5B+YeXAZ6tvG8uPNnJy1+02hm3XW6fTOAh7MobAHa3PKbaV7
	 68hgKqXPmXp2wrfMBoqEKHxdysAXK6t20B7IcdkGukzTTbqj4HPIRWGr6JdBY0NCJKqEi
	 OKRQVEVeT9OzxBvMxhWFZZEBX5Bt0fMEUqwp2prC12JZ32+yZCTt3VqP4mk95FwjglSvQ
	 UlCSsHmL6URKrMYpjv+rusG9RUJqth4aUwTJE1dq0TyqLQzuRMKbp6t8d8acQMtdDjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224904;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hV/k/f5fbJcjPJ2ZODj4J4biesErKEozmiKxvry9Ils=;
	b=2azW/82V8SnI2mYof6tOaP9h73KM58DljgPFLWgtjnok/9qRrT8c5nKXnFHQOh5tkJsm
	 Aj1wjnsC5SBMr5KQH7qxsR0GDJHzdLqaib0XLvbUQZDCfl173+3+vG7fffKUS2Et0NLAz
	 bRm0bUj6vidBkMca9EdHtUM18ok4Rub0xPh61WFeLu6bxG52I2BuIG8ANXi/UMD4m/Ofo
	 QGezfJdcUmRsynfPxqnjDhxjXb9t8WjATgrdmkUZOlno36zIYlNS3v3wthYsQvuPOlIgk
	 hQk8QI1l3Jv7OaF0fH/IzSpkNl8HMvIS71E/COBkD+k2nRx53AiV90hvm3XPI+TEQjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9kDPIsL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB67606A329;
	Wed,  2 Dec 2026 15:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9kDPIsL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796224903;
	b=h1F/RWJNa5JRWZB87cRLFVZR8ikBbomMaVGI8rfFMgN2IroLkZ5P4uolSsbV3g41patx
	 89plq2r5zCPmAiV4ApizDj/xEbdoPUilXpyB2f9JZQTjcY67T1ac6oaY7YR8Ow/bctt3E
	 KRc4t3cH9/xjBbRmz4AHi8MlsyjqmIXlEQEbVMr5RaJMmZRwXv8FLYmbitQ4RQpSRdfoh
	 O0enlkUhkYqYjWUHZ36vThOg97Dogs8V8jxU4niB+nQWs4pAP/odMoGHyiyorKZ5xyDv4
	 46e6ss2jPmGH3m+GWkIdL1DrQSmcNdrkW21XdtFyTKwSQaubKyFHHuyyUHuE1czn6xQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224903;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hV/k/f5fbJcjPJ2ZODj4J4biesErKEozmiKxvry9Ils=;
	b=Gcc8JRQF6wyUqaYbaUXbEb2WXMlHXF5ihiWiDh90NzJ8UD+4B1cv4RiCK3ommaM7oOir
	 zClta6xxUceeilLPTiahZ0JZxVG2jBMuO7KzaKnfSHeL048ncbc7UdvQlIQt8jX3xPJUm
	 jBMbyf4XRBIN+Ce1JWLLY4oFYP/PgC03v+sq5WMOqGcAzn4BZLhuk/gZWnAYz3E+8DvNN
	 40+fj2QvhXyA3mIVLiwIVqtv3JcuPZ4aPcAdsbB+fiYXkwFJegcUX8O+VIpJKHHratbIo
	 SrRNQnuw1fG6fl7DOfS0LlUTinfqdcGSZ6rnLgxLZtUDKIIzzJBeIVD+91yIKlQwdOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A26391F00924;
	Wed,  2 Dec 2026 15:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224903;
	bh=hV/k/f5fbJcjPJ2ZODj4J4biesErKEozmiKxvry9Ils=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a9kDPIsL2KgWIHi/046oDBGxrs1ydLuky04K7MDedJNVMPwVPMMq9rF33q35h40nZ
	 4PWSNmgGkV3kzu1Jl1EHeRkuxT08SJk0UdoMoeY1SOvMZrOTkl4rK1txo/8u3agELP
	 M0ke1wHBb6c1GWQYtWWt1ufl6AfGn/9eKT2JHTsJGmGzjYTEmhBgQKAXEEnOY2HVbj
	 WHfCjQz6lARzL4hxzweWXlsuV4HkV43AmOdaLBM0xsgGpST8Sm7RBxTy5NRuUp9+Xm
	 Q60Uz10G9/pexuzZw99UMnjlNUflJK/ChMJ6K/Q3sWnKhNnGqN0QRN1RVhHTXilaWQ
	 fCaHOTlp/OG0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29C634F49B;
	Wed,  2 Dec 2026 15:21:32 +0000 (UTC)
From: Aleksa Paunovic via B4 Relay <devnull+aleksa.paunovic.htecgroup.com@kernel.org>
Date: Wed, 02 Dec 2026 16:21:21 +0100
Subject: [PATCH v5 1/8] dt-bindings: riscv: cpus: add mips,p8700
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
Message-Id: <20261202-p8700-dts-v5-1-9d8829ef4841@htecgroup.com>
References: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
In-Reply-To: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Djordje Todorovic <djordje.todorovic@htecgroup.com>, 
 Anup Patel <anup@brainfault.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Conor Dooley <conor@kernel.org>, linux-riscv@lists.infradead.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Paul Walmsley <paul.walmsley@sifive.com>, 
 Palmer Dabbelt <palmer@sifive.com>, 
 Chao-Ying Fu <chao-ying.fu@globalfoundries.com>, 
 Aleksa Paunovic <aleksa.paunovic@htecgroup.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796224891; l=841;
 i=aleksa.paunovic@htecgroup.com; s=20250806; h=from:subject:message-id;
 bh=lv7fN/1sfes4OW73tQF/sEOIFoYV8Fh2hXDbsngJw9E=;
 b=NHz8ZXy5SStLNCxs24Rmy7tF7mphmk/iisXz5OzQeOIcFRDGNBZr28W7ht8LwEB4tnqKQiTmU
 UY9D7JeR4AHDZIgQL1rSJdiYc7jx+bNYRdv1J3UPJAyEjJamNLOdbeZ
X-Developer-Key: i=aleksa.paunovic@htecgroup.com; a=ed25519;
 pk=Dn4KMnDdgyhlXJNspQQrlHJ04i7/irG29p2H27Avd+8=
X-Endpoint-Received: by B4 Relay for aleksa.paunovic@htecgroup.com/20250806
 with auth_id=476
X-Original-From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
Reply-To: aleksa.paunovic@htecgroup.com
Content-Transfer-Encoding: 7bit

From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>

Document the MIPS P8700 compatible.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
---
 Documentation/devicetree/bindings/riscv/cpus.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/riscv/cpus.yaml b/Documentation/devicetree/bindings/riscv/cpus.yaml
index 0da219ae6769767a9b7f41f179a3559ae7160d69..3e7016687fb67c53856310f97f4ba587ba6b89e0 100644
--- a/Documentation/devicetree/bindings/riscv/cpus.yaml
+++ b/Documentation/devicetree/bindings/riscv/cpus.yaml
@@ -48,6 +48,7 @@ properties:
               - amd,mbv64
               - andestech,ax45mp
               - canaan,k210
+              - mips,p8700
               - nuclei,ux900
               - sifive,bullet0
               - sifive,e5

-- 
2.43.0


