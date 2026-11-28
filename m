Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795897120;
	b=Wg4inlXpF4xDR7fIBGakP8I+yPaHhX4Wpgc0dFd1ILkjAjAxIFyrr6bTErE6xLseU6dh
	 wPcu9QbHP7SlSuMjK2a9WaE0lVsDeGvDbkJNlOeuD4K353eOuBI+R5BDOArd8lW5UqggD
	 BlrWwMO22mi/N4JxFZUVlgeIPQrGN14EW2aI1+4l21LSwonwQvHRyF7f3RFSk37owJ67E
	 dCZL0H3tBV+cuH+CLvdV8QZsLiLQQecsnrCx/km3W6qukd47BvB8P47f2GrAiBzWKKtd/
	 zVgNCbiPD5nct8ChzcQndsMVehvZhrPJeqEwk6fEKLt9JkwGgUpVApsrj13sVwvoAtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795897120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=PDJ2ODlu7qz8vLMzUQQTIbFjvpAdtoMIfAo9B+P0yIE=;
	b=AYNIxqrC+dm3ptfNlYYvyLtGaOa1BE++oN6RVVspP38a07J4zOL5ABKpcba4lumXGX4q
	 tPMoE/H1aUy//M8NP0rJNkKNUbChXJyYv/YJErO1ZzLLfT5TR3g568mXASTAwTbZjtbTD
	 QqZDp/AEi1MHqMgoIEAx3iUN/+iMHsFnw74tvuT1WydtSIbkS9EpavjtBwXNSXLBOTW0n
	 Ode6l9eFEcgaSrAcRBYl3r6ELqDaPWZCNHA7kjjMOqZCkvcx7LlLwaUUxBQoC6pQZJWA4
	 Dg1QJw1/gUegTT7WrTejAMNikpHvDcoL/Cb5Jlwz+xIPDm14bC8MF+ffsiGpve2V3vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ni949Ga;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481AE606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481AE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ni949Ga
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71ae5389c00so5727876eaf.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 12:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795897119; x=1796501919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PDJ2ODlu7qz8vLMzUQQTIbFjvpAdtoMIfAo9B+P0yIE=;
        b=0Ni949GagLpiXXlNs2nhtKjxonGhrw2CydIqimweVHHpWLqHaSe7YpWnJt6Ffi7eoj
         q17Bnqr6udAOjIgudQLJzw7psDo6myAXZ+ohS0PmBAoxC0oUqf3X7nJs6CFjpMsfBZQV
         xyREyR33tD7cgEPWBrz1CEa81E+F8aSQr+y3DSW8++3IHapB9o3gRYBrNPCbZiaFAJ3S
         HPyPD68T+QlVG+bB39QzSXYBiQwEF9LuAMoEWExOt4Y1eNy5PWGBIb4Y545LjzpJie2l
         +YW6XUIvH4FINFw39Z6YJ3H/p8FCvWM2yDnntPt835Ma7sMlKHeTivF0bXIvyu+cT8s9
         gisQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795897119; x=1796501919;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDJ2ODlu7qz8vLMzUQQTIbFjvpAdtoMIfAo9B+P0yIE=;
        b=BLKnyH0scLUUJHWU6WHcOc9b6OC/OOR2h9Ghki8gmpTw9DK8Edq5tHPQ9Cw5hm3qB2
         LnzLOYg7cCiqaojdQSgVXhtAafziiCnRTI4Srbuu1Q81OrTJBTC5p5JdDrBx+3W0NzsM
         OwjHFEzymuu7NGRI25Y4gkQbYM34zyB92R4SDk5itTRdkMZKReM1j424nmLFrilEEXnr
         1kClmj0cQ5uxUkOFAsAWsY5PLnMFLNuefDx8dBa0yxMVksuMykGALlvubpEUbYvJ99ZV
         v+IGL1L9D8RtIAOBVDsPrIPBFDnWKDKof6td2qrtiJ1OllUZ3rJPnKCXG6XqZVil9HH/
         eSLg==
X-Forwarded-Encrypted: i=1; AL+hErHKPjRIRmcbAP9hfuKN8xSYg5YRtVrnu9P9lIW4s8QaYukw2rB01ntbeo0M9o5j6FESZtcfk186QfQAIVI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BWDmClNgOWnA3xZz9WiG0nDF6IhrVGm8zGwCuqMSSkXqeaz6/
	2zyn0AexIrlY4VNRUn1ascPLVLDar4R8xovCRqCuYQTIcNSNpBfKdYXE
X-Gm-Gg: AZFdTZd82d2iPJ/Z+fdoyJr6py5hAW9gVswzouQi7PskB0kKuu9h6Ajg60QKuZJpqJV
	rHHPCeleT3lA560IoEj3t9yDJA1eC0l2Pc02T9xRYM5T2Yfocrn08E5fgiTWkd+LJdDQ9tnG31S
	OwLLHR7oNdNJ7MV6AjOkuVY3sOFPbk1GvBBrLzCe2I/WKqTvjTs2/nBOSLszQw94BZrE0L2uCZu
	rA+UeZQ8wVDwc6LK3awZf29rQvo+JehkRncuASPrvlA+3EB//Bt5ktZHFgQAX1kNG4sph6IJ2vc
	RERyejBAHSI/trD2ch4+RcDSTqe2315IfrY1ORq6UpK27SJTmTn30oK6UgeLkPiM5BO0G14za2F
	nF9wBoGCA09jrCAsFVi+WZf3ej/8ybDiaFHoRnvEHOS8HhVpWa0v5p7AnAYJMPdlFuJQZuiu7Uk
	VaQUc9vkhd75jkGiad8WwWJjCHWnuXCspWUY1D+o5gEeo+JyJkfCW6bebfdUtwrqxgBP29vqOiQ
	f0LvsLAcFLoGdPQ3Vhooc/WEgbAmx6m1Dvf/WXIzgr4XLwJTMuTtEcNDGCgXwYA6ygULx6DLw4V
	V4r1Ua35e9+I6hmb8DE4yeRPQnNWs4MA4LjVJya7QzaKOBIGdimlSrQ6sI0G0SMSJheZ+djJHQa
	PgdV+rQ==
X-Received: by 2002:a05:6820:f021:b0:71b:7f47:4ea5 with SMTP id 006d021491bc7-71b7f477464mr9878661eaf.83.1795897119246;
        Sat, 28 Nov 2026 12:18:39 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dde05sm21011285a34.13.2026.11.28.12.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:18:38 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: daniel@makrotopia.org
Cc: andre.przywara@arm.com,
	jernej.skrabec@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v6 2/5] arm64: dts: allwinner: add A733 SoC description
Date: Sat, 28 Nov 2026 15:18:35 -0500
Message-ID: <20261128-a733-dt-v6-06-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <awrsYdpvQe15l8KX@makrotopia.org>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-2@gmail.com> <p3YaXlLJTguQBGnWyMpb1w@gmail.com> <9ab5f851-1b56-49ed-bfdd-46abdbdda1c0@arm.com> <20261127-a733-dt-v6-01-reply@gmail.com> <awrsYdpvQe15l8KX@makrotopia.org>
Content-Type: text/plain; charset="us-ascii"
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

> Please keep it. The Xunlong Orange Pi 4 Pro has an eMMC module socket
> on SMHC2. Alastair's posted board file does not enable it yet, but
> the socket needs &mmc2 (8 bit, HS200 at 1.8 V, hardware reset), so
> that board would be a user soon after yours.

v7 keeps mmc2.

> While at it, the mmc2 pin group misses two signals the eMMC socket
> uses: the data strobe on PC0 and the reset output on PC1, both
> function 3 like the other MMC2 pins:

Agreed. The A733 User Manual v1.00, table 18-30 (Port C Multiplex
Function) and PC_CFG0 (section 18.14.6.18) give SDC2-DS on PC0 and
SDC2-RST on PC1, both at function 3. The A523 dtsi has the same pin
group with both pins. v7 adds them.

No board in this series enables mmc2, so this is not tested here.

Enzo
