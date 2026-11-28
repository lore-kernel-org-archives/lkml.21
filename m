Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795897128;
	b=EllLlILdfeqyOZ5emotj6FuOata+qihwDkb8po2nePNUoLL+s+qnxEthjyiz2O19kUkG
	 9yH6/rzdaexpGD/jaj4VjBwxvDCTA4y9yOBTPJ0pYjXhba+5ZNaxsUC42tnXds4sq+PEJ
	 VKMx3x3tZtPIgcQW6qWpC84rB69DGQK0K6bDXkGpJIcLPZExDhK3gKvJwiSikHKPozhKW
	 EjiOTbwoG1FWoqrneWiemfxXRBXzmmkTGJm9zwpBcoPNwy9GhY5WSKl7KxtmOKYuSdxf+
	 dXpjboNB3iPtn+lfqb4wqFK1TwMpywMn1plJB/tgFSLXgx6s0IngSQrqPKbb4c1Q8Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795897128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=2FRxwKdYKM+GMvf4nDruwmWg1g4puns7abrvZANrHqY=;
	b=iTXNsmvXHxGsu2908RY7ChIIzPj6RsW2RE5vU+d6CnQ14PYfwcitlT+E87j2wm6/FHP/
	 W/gURzoJHsYxk0tkMTNKcySeFYTAiRLPVLJQXbh87UM0qBQo0qgW4/DhMF2hhDLrobMZt
	 uN2qJYEnkZ5xuuBOw7xDqYEKaRZ2NWf1XEzypqVSHMJRrMbHVFOu8dQsDzElHHUbGISWD
	 mFvigf4kzEARZQLjoAKbvs6JL5mP9etLAQQcyApEo1wlxgJ1HAdCry3+w/KiI5yEFWHQ5
	 9LOO8NYiVU0MpLKyMzyeYEmjq2YQKxtpBxXF9ps6P8PvQ9g9lxiBDPSASOzrxkI+9Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpaeKxp2;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23924606A323
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23924606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpaeKxp2
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86288992de5so6653279a34.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 12:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795897127; x=1796501927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2FRxwKdYKM+GMvf4nDruwmWg1g4puns7abrvZANrHqY=;
        b=tpaeKxp2Td/R4X46Xxjm/u8DZFEp5puqH3lbxHDOd8bUv3iSRWcegXzG8975YzrYp4
         Bea4ErEcP94/D/eC8hppjpipj5Yyrn0ta/k9k1PGnHqt+FPkNk7DSU/QxSKovtulhQGz
         UOto/ou8p99eGsJDir/f193XXXbon8NCvEWZxS3+zmei7aZk32VbpVSVYy7vgvgUrFFu
         0Hb1FZhroqPSTW21qPprPgL39N24tM31XPAK03eNBi1C+75fsd06NomJRZwkohenRJHJ
         Vdd/6a/LIDDjAUgzTi1FiBtQFab8iSGgoqZYvLYPjPTuJYx1JibgwMoPc5pphHSeLYwr
         RXQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795897127; x=1796501927;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2FRxwKdYKM+GMvf4nDruwmWg1g4puns7abrvZANrHqY=;
        b=XUfEEsvXw0bIkll7/zD+JxCYFu7XVj2f/mkDeNsADr8uZ/n9aqIeCyuYclsFTwaGa3
         O1NgocIPaClpF3yr0eAcZMidABX0tRYGjOFlwqyI+ZCMGKNhA7rz0hPuq7YzMxoteWK7
         G0Au0sqTYoJVAB++5NQNm4q6mvv0SDXGySnUxjpfLNh9vycXDp5q1HWRNsAIrLkBLmLs
         6JTLvjnYEFnIDgA7gsvv/yZRdhDsihMtquVsM1usn52Cs8zoh2oQXkGozNZK1Ozf2ook
         NQjlpPSh6BZAHJxbCE310WL8o/+5XwHJzCvhxVV0R7xpHgTp6Iik1OfKFO1xsMZ2DCAb
         JQgw==
X-Forwarded-Encrypted: i=1; AL+hErGu8AL6n/3BEeI1mbulRR4/aWwVYNvR7xNeF9Ep1mMgxTRz7XFIpVXIDC9+TDYx+rEQ+xw4Wl6m+ryYaq4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZijSXnaOh00Z6+GW+ZOgkNCcCXG6qDjECoGx2L1SSUKQ1AXlR
	YgezLdpiXGpiF2q8Bced1qBMeU+Zt7NM8UnOqfE26rRGzM2IjohH8KEs
X-Gm-Gg: AZFdTZfGbJsUw4tTH4AeXlbpmAfA0r2h96VUBoJT1n+C8Fn5xtUuQiagBLIN1ZRvqBm
	gBArB1fZOTk3ziKGnU4jrs/0HU31fFYJ43MEjpL+7pfCTlNqvWdLLJg1XjqNTFN+c1ogF7mtmYU
	b0hQ1VUzJWjAIJjsn/fHjkbUiMhC80xoTvkjTmeDXU7Youy5rizx/z1bc0K6W9KFFao8qnXMHKc
	WQQ3Z9DL75KWkhpXfp4Xn54npiUsIo+/NhOSUWGFX9LC+QDMRDeKqd3/r1/Uo5wVriyHg7rfI7N
	nPmkap0tH3/uwhlM2VbFiyVHotJq6Q5gBSC1tSvIGTvpw2UNJlDAsJQ/QmNuBV0ALncy8Tm4znU
	hmcYcXTBWelPy5g7Om5ZZW3YXa2nyY+Zo7gQ4ogeTGCPBAdB896fihowwNdADAULdoJ7Diwm0FI
	2OTJn6Nnhn9eAPk3vfWvy2n7ggZOV0Lqw7vIRHsV35NE72wOUlMNdesOEWLeaf4cRr24GQYPMbg
	fbTz19RA/Kj7wTFN2162DnHR2GMl+qwNsdageqj1OkqSPuGb3K40fM+m2Ed3nv59iCZA7hgsrdq
	HZsVOym+419elazfm1HoiFpF8M9IwAy0AXl7b4Y88Rj8yrYD+xoNgrXoGrBSf1q5ZwjffO1bnRJ
	Hx5RvXu94kz6C/16yc79STX6PbLE=
X-Received: by 2002:a05:6830:2587:b0:863:3a1a:91db with SMTP id 46e09a7af769-8633a1a9fffmr15373346a34.11.1795897127059;
        Sat, 28 Nov 2026 12:18:47 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631670c44dsm19465810a34.0.2026.11.28.12.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:18:46 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com
Cc: Norman Herms <dockseed@proton.me>,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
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
	Cristian Filipescu <filipescu.cristian@gmail.com>
Subject: Re: [PATCH v6 3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
Date: Sat, 28 Nov 2026 15:18:44 -0500
Message-ID: <20261128-a733-dt-v6-07-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <fcdd57ea-8f03-45ce-886e-f0efb6f23d3a@arm.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-3@gmail.com> <0a7f4a31-81ac-44ee-8cd2-7b5526af7442@arm.com> <IUp5Ow8SUNdgtour7we7BN_rry0fuoBNw-ucfXERukfbwTWvoWo5QjYLXAzxftTjGnsuhCCnwvxZ5fBpL6pFPL62oTr2hZddgE6XmrQ76o0=@proton.me> <fcdd57ea-8f03-45ce-886e-f0efb6f23d3a@arm.com>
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

> Regardless I wouldn't want to leave it completely unbound, but
> instead provide some limits. I guess for VDD2L, potentially the same
> as VDD2H, it should be 0.87V - 1.12V, which seem to be limits Google
> turns up for those LPDDR5 specified values.

v7 gives the A7S ELDO1 (VDD2L) a range of 0.87 V - 1.12 V.

Per Norman [1], Radxa's boot0 sets DCDC7 (VDD2H) to 1.12 V, above the
1.10 V maximum v6 has for vcc-dram. v7 raises that maximum to 1.12 V.
With either loader neither rail is then moved after training: on our
chain DCDC7 is 1.08 V and ELDO1 reads 1.075 V, with Radxa's boot0
DCDC7 is 1.12 V and ELDO1 reads 1.10 V.

v7 also drops no-1-8-v from the A7S &mmc0, as you suggested on 5/5 [2].

> I will adjust the DT for the A7A.

The A7A board file travels in this series as 5/5. Should I make the
change there for v7, or would you rather send the updated file?

[1]
https://lore.kernel.org/r/AzjLG4iAqXVYU5xs3jzLGCHNElMjyalfu_xCbgGLeyvgkAXIXMDFHCm4LUyEe1sq6C4gcLhjyje0myr_eNKHhYEmWpoAVHJF0YHgGW7cDVA=@proton.me
[2]
https://lore.kernel.org/r/5cde8317-61c0-4405-915f-44fcc3c54389@arm.com

Enzo
