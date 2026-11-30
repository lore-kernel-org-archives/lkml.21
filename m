Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796082926;
	b=Nsw0Dqnbd5E9eOe69x2cy8CHnEtmSDv1T2JtpuGR9RYjax2y7D0jwW2Okbz/PeZ+zpkY
	 sT8j2jmkWecwWFZ6girVGSH1953ZuqyGAMPEUAyNVt6w8FMCONA1PccOTHSKY76YDgPad
	 n0IZTITsgimnDlyJCh0DoorT6kY6BiEKdCp2Hm4/vhveCkg5BHGEs5ltx5Bvk5ilegvqo
	 5z42w3tg2nAUt5kBwjEyejxEqAInhs0Z3cDTsI5U2+7Ki+N5VdV0qDI26ZiSOZO/CdjFj
	 ml/feTMGcZTttXS0sYJc2MqPPRypEh0P9P86wriL+4dzpQc42XU/lO4rKTSiTRItfIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=E+EuA6aBKKzq97qinY7SYeGe/SlgplcB/iLX3pxCURM=;
	b=0KpusO/g3M1V4cVeoSPm6i0ptxotekkTy2WrnFACpxrzXq/v/le/eMZWoiVE0aka+zx4
	 A59KP2nqZmkhUj7YJYhBByzPxUTciZRtihWJq1d4IdyKK7DTWAe/vhW3nJc5T8Fi/eDwN
	 H23t8oNflTn0Fj80f8OVmU26FNFMCiDaFYGdmTYHTbhXfSGaxKKFq9rNoKgXaqV1xGI6Q
	 KyMk6/jarkxssr/pTimXH9CscQO9oZA3KQ0pnP1qvGd7I6JJwm1ymt1dqamvmfPsYJBBn
	 VReHjLQEukcZM1q96rem4IQ1rEOlhO+av6ZFwLEWkxjKaHCehkSHK6/2Dao1lla5L0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y32VgRhS;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28545606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28545606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y32VgRhS
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-862b3a39d0dso5230688a34.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796082925; x=1796687725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E+EuA6aBKKzq97qinY7SYeGe/SlgplcB/iLX3pxCURM=;
        b=Y32VgRhSuMgf0vv3PzVdAkBh4qZxyuqSnb38NrATIy2o7YdQqMmyq5jY2d7Hj/J9bk
         KwBoyqrSiyaBwV/gwmP9aJO+ieGzTUEsi/g/xa31y4jvP5H7A77hrFAfxoNc9mwb5Z6T
         YrGSADIb9rE7OHivWJxliAfg/3vN6rtXRAcl5ojVtOulVqJ8y9TccqAy4/ktTmVmebhF
         sTvGhFn7Vl11zpyMWS4+ijthOODfRHeTuqOHEhq90yVEcssQjsn416qFC6Ri0lvqlUqb
         IBjS/kb88XBQuc6Nn2gCn4wJxoiWy2HP+a7VIx6EihNJ7/GD7YZCwwRX8kwpGsFS6+B9
         TgUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796082925; x=1796687725;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E+EuA6aBKKzq97qinY7SYeGe/SlgplcB/iLX3pxCURM=;
        b=IFjvshMv5j67PfRKFExh06DfffUYdXWnYoEdSnY/sr8awbA41OKGPIWzvWjdJufabM
         fw5SbTjXgtwANtv5fRxf12RTDF6SnSoCoIES7XxzOWeoKbdjDoUMgDNQgbuoGyXkjit/
         +4tiIuTuseGZgxWIvoXwThYdqXqjuiCNp5uV40xGFPZLsMadSALbKqy2fMvApYPyJF/E
         ygAtM2AzYi6bR8Cgr3HuBw9pxBUR3ifewxtRMX62vl+L+jX5XRRqkOOYX/cVhb/1Yw2X
         2G7yxPygpic5Dqj8Q8/c1Ys5LN6LObpiGpsQ770sFvtov9Dm5vhsnKFZeAFoUVSlzkKv
         1qmA==
X-Forwarded-Encrypted: i=1; AL+hErHOtFBmcBjaHI/ZRKa0byiOtpoqmGHmFx1iQjLDECextjjbQ85PcMTNV1FzEnimfO26Hdln+S8GArbbUjQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/03Ri9G66Bf07T7PjSX+IZMnZBTeYpxkzzgGS3xyh5huxLEizi
	FLfrcRU8ATFdwDowvUfSKQPpbmp0bA63Um/4UhsreSrAn9HnZkEFQaIK
X-Gm-Gg: AZFdTZfyI1XWZ6KSD5FGYfEhULK6wtEoKdPXeWwt+8X9s5fN2lLNauOqHbpUeh6+WjP
	g1EE6lf2fp9H4Nou/9rJe6LmJsW03c5HXIeUZmwCeuFzY8W2eBXPiA/Z1jbuDkA9I7Gp+vL3x8/
	vsqu0o0la7BD1qz9oaBQlWiY/GnQMX2n/SKxwFZzZ/QTF91AM64ri/m+yFe/o6gbmWhn6tf+Myg
	IMSYUj2J8rn2ppvklN6uO8NRPKnxf/DVNHaXZHKbIxo6miyTU7AoIf0WGh5JW5P831ZTXV0rTFO
	bdKD12WMXcO2Lf1neSBhZNknA3fr9DQ8Nw6QOgy27yii7f0lDsqCk2+cgFjgmhMKb0yEzp5XuQ1
	cXxYNgCQWYhu5W7GtQ+l79anZJUGnHspEgFtYdC8h9CNO+0PjmC/V7i4WcfML/4J2H0cjdH9jWi
	hbNsOd6yWWrWzYvxP7ddJlIOj7CJeye6xoY3vQ7QPa6ZmMOvioPv5XRjMB/0xfJVGa6GJddG6V2
	Czz6ACW5OLpzCOS6cEAtVUlFX2hjzXwyz4vNCv/YBKU6n3QhU1he3AD6mDQt6k2EzYlfPcb0BWX
	98pWoOvhL3f3hutyD9vKptOjZsHH0vfphDnlYNdTmoNc7N+YgnWVUJpAiooihZzgK6HRu+mBaZY
	D7T8w
X-Received: by 2002:a05:6830:2709:b0:845:156f:58b1 with SMTP id 46e09a7af769-86315a2d8bbmr35501184a34.24.1796082924987;
        Mon, 30 Nov 2026 15:55:24 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6d8sm24144680a34.10.2026.11.30.15.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:55:24 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: dockseed@proton.me
Cc: Daniel Golle <daniel@makrotopia.org>,
	andre.przywara@arm.com,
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
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v6 2/5] arm64: dts: allwinner: add A733 SoC description
Date: Mon, 30 Nov 2026 18:55:22 -0500
Message-ID: <20261130-a733-dt-v6-08-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <jnkvkeEaQj2vKU7QG1lBqq8HVnuERMCGLEfvfOF6jNJ5nil9PzhfwQGgJNSGcFBl8UUyGG0J0e8vFYEiweZ0PMeLXRg7lSX-6uPWoq11114=@proton.me>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-2@gmail.com> <p3YaXlLJTguQBGnWyMpb1w@gmail.com> <9ab5f851-1b56-49ed-bfdd-46abdbdda1c0@arm.com> <20261127-a733-dt-v6-01-reply@gmail.com> <awrsYdpvQe15l8KX@makrotopia.org> <jnkvkeEaQj2vKU7QG1lBqq8HVnuERMCGLEfvfOF6jNJ5nil9PzhfwQGgJNSGcFBl8UUyGG0J0e8vFYEiweZ0PMeLXRg7lSX-6uPWoq11114=@proton.me>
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

> Enzo, the mmc2 node in v6 has no max-frequency. sunxi-mmc sets f_max
> to 52 MHz before mmc_of_parse(), in linux-next as in our tree. On our
> kernel, with the same group but without max-frequency, the eMMC ran
> at a 50 MHz card clock in HS400ES and HS200, with the same data
> result; with max-frequency = <200000000> it ran at 200 MHz.

v7 leaves max-frequency out. No board in this series enables mmc2,
so a higher limit could not be tested here. Without max-frequency or
HS200 caps, the controller stays at the driver's 52 MHz limit.

The board patch that first enables an eMMC should set max-frequency
and the speed-mode properties together, tested with mainline
sunxi-mmc, which masks HS400 today.

> Not every A7S comes with the eMMC fitted; one of ours has it, so we
> can test the mmc2 node of the next version on it.

Thanks for the offer. v7 keeps &mmc2 disabled and only adds PC0/PC1,
so testing it there needs &mmc2 enabled locally on the eMMC board.
I'll Cc you on v7.

Enzo
