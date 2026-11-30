Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036874;
	b=rho8GOQ2Pl8F1GYd2/IX8xoZ9KYk68kdhd2cwLhIiHUt46GCFnSUtk1ASsIlDYBDtyVx
	 IYn6QRFIyk2apHxUGHH8QOctv3ErfP6zevIHqlXPzLIFIxkPGA6QtyUin2BYdxmkNOZVq
	 wYcnMUfct3ALNULl5jnQg87eb6BD6aGg4p5tLBtGtNG0gbI5/VJ7jDUSJKwtNtHa7bd/u
	 aH0XRXJ0wFXU2IWod2sVTbF/ba+owKbHr3daTEG68GdtuUgNCpgVJWbFGn9sHYas4E1iq
	 6rOM7X2kJJK+C68ERmtQeNbnhWJuU9ezlQ2p5B84Dt/cV4EuFHUCAUPdr2O9K8zdWnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2g5j0KWgShcm3+b3D8g63JOAMhRYdBudYmmvr1Gv9NU=;
	b=iLVNG3hrDC5yvufChZCI99yZZRcX+L78H/x8UZ1Hs41IFNkrzMBYM4RSxOBTua9m+wXD
	 tgYJzUB6xAyztXXKwi+nhrkNnJRXJYW6BlzmmqOICkQZGNTeQdux3tkgq3LK+Neag38Pr
	 x+Xedrq5MENs+vmGmnd89bYnoijnkXBI2VjV2Z2R6iB6i2E+yWFhKzInNCWaKSaxj2qtr
	 O1J0udaH6QVPhc3QplJIV5ybGinxNmwX3+TEh7yYhwV1xCCULUs+Y1nZkGmytARqLBWQC
	 HwRTs4jIxYzANtrMgpryfAXdSd36BUxhtexEf2sFW8IlsTYjXvUvjtY+qsMoHEFpmCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0lhnIN9;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A83606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A83606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0lhnIN9
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7d6a6776719so6355061137.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036873; x=1796641673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2g5j0KWgShcm3+b3D8g63JOAMhRYdBudYmmvr1Gv9NU=;
        b=d0lhnIN9lGcfFvhnBEfrkiHgHyevKBNZNWGIxHn4ka9b8L0x6RcX3tvAMvWIw7j1q9
         fFQXYbRUPDVg5lF/28JdMxYaC7FFQ7Oi62OCG5NspBqllD2mkWmoIFLDJ/HGCepcZTRB
         z9zvZEsKsqyx/Ph8BUqYCc84HGy0/ixtnWcoL7ReyOStF0hC+8zycTzeRjyg0KuPqxNk
         EgN26i4Q8nkD/52cgeDdff8mqgXBSX5gj8ej2++MdsfUADfqxMlAmQc1uMcjI1O5S9pI
         Gd7+tI+RFlu83tKv4jNK+1cLx6pgEyDYlxuFHk4J5uSWO3vwOzDsuCIIn9O0UctXU/tv
         78cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036873; x=1796641673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2g5j0KWgShcm3+b3D8g63JOAMhRYdBudYmmvr1Gv9NU=;
        b=CVpqz8FeezfSSzy/uShbJxx2X4M0DAcEE/Lc/w5ms7A37aw5fJK1BOwKBoTWW+x7g5
         yR9ueWzj3Un4Zpo0sVwPN/QTKxA8SdxKohzuRy5ZrixC/AIAwwa2vJn29ldISlhuJgjR
         /8rabKMoCozZeRI8kVvqdYpRdWrtDcueSd8vC4Vvzr78LAxMtexpmQ1O/Ipk4xLF6QCt
         JcE0vYnEgKJsQlNPi/kBNsEwn/OSRg84k0d09/EbSLnCBg6TN9DKYEFg2ghQIf1no0uw
         laKGHv9u16MzO2YRZhNJ1kAx2AM2dDksonBSGBPbe99ENYwBDB6c2yBUhfID91bShca2
         xL3w==
X-Forwarded-Encrypted: i=1; AL+hErFt/R4UsOFMuxQafbY7spFhSVKYFRnnVU8/tT1cfGwjnUJWSk4exxycOCb1faRXFxsY3Hz/z4bB7XRFzJU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9N22N/2iA/i9ckQyCGEZHLzL2bGIWRF/hqO+o5jfR28GKfbs9a
	nr+3e/wrVNETBwxddNqzjkvD8BpbxtbU/PW9sg23zrd4duBfr3CJFNox+g4rexoNNK8=
X-Gm-Gg: AZFdTZeK8VQb1YA4zioR2on7MGPw6Joh7jbZVwAZIREIEMFhoM/CFi3HS0gVA4SYuuA
	deREAs223l5y4ovxvQkqZVw7IZSdQ5RIxl75YjiPNHI3+ovZ8a6dL1fGomyk9WDLAaH44eHIyGE
	uhRgEqIVs2y39rUmsL0ukpR3+X8V9r4mdqui5Ny9gKvl6q2uJo85I1vqFGNN+iVE9s6RK1hKAAJ
	dzbgDIwicD3jduO+u2R2WPpUzOnsM8Gp4Z4/66GlfW2yeMGfpIbR/V7Ogc16Rk3MneE0KqIJKvw
	w1uVyA7jF0gA9BmEV5KGhertI78lXOb8lqmlXLbOx/nnuHWINUPRDxsFvKC5rhU1p847A7ofAAc
	C7E+B+TmTfVbHwia/RzRSvbFeyAJKY6xZNGIURUdCRoOtI+Pn+aPrlBlrExKb/29uFWdL1TYC1H
	muCjz8DuyOmnwfyGJqBvNbKCMXoKSxK4uLtISRY0BmE1sQPaxVPkOkyRnNtsUadGLi9TcxsKfax
	6vnWp2w47/XTx2xYbmUD6+ObEMRMIgHhfwE+yAyjVgK4WWK04d+p3RCVxFykadBWc16l8cO80uS
	ljHjTWCMXScpyb6MY/+jnBm9T9ORuFRZb+bLFbJ+czAUwMrb5ZAV/+3R5nL65Y4bvQ1Sgce45Ra
	yoDAZNH1M6iTOGBaM+pwz5/4hvcLAsG2d9rVTQ/iVQNtgOgkw5BxqFxr6jPCUsaW8X1DiuA==
X-Received: by 2002:a05:6102:604b:b0:7a7:b6a:b022 with SMTP id ada2fe7eead31-7d7395adfc6mr17214431137.22.1796036872818;
        Mon, 30 Nov 2026 03:07:52 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7d784b3sm33583930137.2.2026.11.30.03.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:07:52 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Andre Przywara <andre.przywara@arm.com>,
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
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>
Subject: Re: [PATCH v6 4/5] arm64: dts: allwinner: add Radxa Cubie A7Z board
Date: Mon, 30 Nov 2026 08:07:35 -0300
Message-ID: <20261130110735.44699-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261127-a733-dt-v6-03-reply@gmail.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-4@gmail.com> <sashiko-outbox-236169@kernel.org> <20261127-a733-dt-v6-03-reply@gmail.com>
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

Hi Enzo,

On Fri, 27 Nov 2026 13:07:20 -0500, Enzo Adriano <enzo.adriano.code@gmail.com> wrote:
> Vinicius, could you check VCC-PM on the A7Z schematic? &r_pio uses
> reg_aldo1 for vcc-pm-supply, while cldo1 is named "vcc-pm-lpddr". I
> will carry whichever fix you confirm in v7, with a note.

I checked sheet 7 of the A7Z v1.10, v1.11 and v2.00 schematics. The
connection is the same in all three. The SoC's VCC-PM pin connects to
VCC-PL (ALDO1, 3.3 V) through RA13 (0R). The alternative path to the
VCC-PM net goes through RA11, marked NC/0R. The Port M signals are
labelled PM3_3V3 through PM5_3V3.

So I'd keep vcc-pm-supply = <&reg_aldo1>. On my v1.11 board, I
measured continuity across RA13 and confirmed that RA11 isn't
populated. ALDO1 was also held enabled by the pinctrl vcc-pm consumer.

The "vcc-pm-lpddr" name for CLDO1 is confusing here. I'd rename it
to "vcc18-lpddr", as on the A7A, without changing the supply.

> Also, is no-1-8-v on &mmc0 fine with you?

The A7Z &mmc0 node in v6 4/5 doesn't have no-1-8-v, vqmmc-supply or
max-frequency. I'd leave it that way.

On my v1.11 board, with the v5 dtsi and my A7Z DTS candidate, MMC0
ran at 3.3 V and 50 MHz, with no 1.8 V switch attempt in dmesg.
I haven't booted the v6 DTB on the A7Z yet.

Thanks,
Vinicius
