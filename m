Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795989331;
	b=3ZZ7gVFH/4IDQDqbZQOjHkHW01mIqeAkaNYkNo8/hhYErVFTTKvghMuIvTFr9onyYM/z
	 CrsM2mZr0TJZ3o94H/i752agXtJIdFniR2DI4IYD87ZggE3vLYln6suIYamzGmzXZyz/I
	 YC44j5JM7aVggiSJWe0LvwbpnmWJfrfUT7pD1urfNfJie01uzGEzVXImlIQUgy9C/8LFC
	 ObAxJq+B+yGbmgd3ZiE5by7dMPiHTrnps6QdSFxBTmkgKCxQ5RygE5MtP3F0cnCtrIiqu
	 REWn4ABY/begbfbCUU3hizKH7LNncoumTRtg3gheKkU/kRjzKeu7Yw6XlgzOeUypwtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=xOsIdjUbmCASkQmVt/nUOEYMM0MXdEf2q4aJBjBQEz4=;
	b=TttcXBDMeCw5KLOuz4giWBs8CvD4DB47tN0MBZYk2bl/A7v6ATd1Ah3C8h7fuo27Ugo/
	 JMhQsCS7TobfU/QlW7xHISkwm36eNuv/S6NhWk71Q1K2ESkBKVxIylIDzMFOSJ5hOUK+7
	 Az/zcBruX0KU95bWn4OubSYHveU+A97Cs4O7+XpHOccly1USWzvIxYWJhQgyEECJHaJYs
	 EbdHuk1mpG3Vj2L7xz/dpw/MYdbkqpYaop0V+ZXma/0yjh82MJrbhV7I5YsATxtRTSFxG
	 uf189QFNdst/iyTAvRBI/+cXiE3qbH0OosoKdi9wUrmlnRT6X/2WKegQRahYnDl3M7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQ4uyXWa;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE50606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE50606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQ4uyXWa
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so103184795e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795989329; x=1796594129; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOsIdjUbmCASkQmVt/nUOEYMM0MXdEf2q4aJBjBQEz4=;
        b=DQ4uyXWawfBVQsbs2p36uckKIT7gU2twSw8SYOpaETuQ1c4qEBdCKAimY/IsGIlo76
         kzwPYhvXCVm6pOv+31PLmaxBN4/cYZMdBN/JYBMrYWQGQIVkFJdyWIXx1OKIVpHybmX/
         7u/TvfXhi8zQEW/PkWMLE++0eUFCbdgo4lHQnxfP5V4eBH/50bjzWAhwzhRHpkNuNrT6
         q0FSbbQbQd5yK4WUPVTbfV3xZDNLkRHYevM674jtZQUpjEVIXgKVwCLz4ekz1P5pieZB
         Pi8sn7ybYfD1lObWyl0Rzj1ZJ+KNSiGOekVimQdT+rtqjUhceONM8IhXdQYLP9r4xf5b
         tQug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795989329; x=1796594129;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xOsIdjUbmCASkQmVt/nUOEYMM0MXdEf2q4aJBjBQEz4=;
        b=ntwG0UUYuaEPXa4WRBDpSB+PJA3ju1KzI41grjuLNcpV7VQIQd78nLIrCudT8D0k0y
         hYW+EadqTLIZx6hScfuGO8pgOv1nkNlPBeH17RJgy7UEJp7HYNuO2sQ8/EOIYGa3jmax
         47oL860c82j7mYPCwLjBPpz9AC5HckGj2N7ga8YclYfKHAo1tJhqaDHSyjr9uxEAatSs
         gDeIH3V31m3mObn68IfbDeThCB6xBgkDrgDUcuDg46sKdJFgJed58Yxd8pc5Tvk0qtaZ
         6J+eO3GxAI5sJ0eenWJp13QRNN4d93T703mCGCQ1iFYukVRsjf8KofTCt4+vHokSnE1Y
         crPg==
X-Forwarded-Encrypted: i=1; AL+hErGnk19l28PI5es0q70IiIxOW+UvYrDarFygfKB/Vgq/ByP5PbycoM6wRFMxYV6gvLIvXvu0FnsgG+Zp99g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8THlVgV/ifB9/2yT5QLYPdRCXcODtt3luN8EvLx/UOPyJC6cyh
	URgKmJ0p6rMV1I95STa/a+8jesCKFNtNPbjg/vElD+hJzfKf93BDn7b9
X-Gm-Gg: AZFdTZcpjgz6ZRmM+2xk5wrQtkHdentBnhoYhzzs4NfNiGAxFikwi5+FK4mc+SEFSoX
	sdVbsj8q53qbybKDyra2CGCmYbqErqPwP1sgjeTmyRaFFtWlHY1eIuIi0x3TCOvKWhi/jscgkBO
	BPbjDLuv/RzNasNra+ilkvLxRYqK/CKxz/2Tn4zeTQSDMqB0I0oH2MPgK+gyoXzr74VHj7k5FNT
	XXXtLp3pBLguusX+EdzITBl529mDPanfc6HgB1rT/BZ5wTjpwse2ogLIvpYQckQRzscfvEjgzCb
	hx5nlzP8wLekJw7HTkqa2Tnl0dl+YblvKlLsnotymJPeN4sSG3i/QV/4CjA/LAqVIlQMU0yHpyu
	rIKJlWPlfvrBQRJb1CT/KDbmRZKY/p8PtQTFSbwJhocDFcjZbJHc2/SmkEpBHmz7+lPJHC4VpNr
	Rjnwab85hLHhmb+kKCciO4B5lw7kcU0E+K0TOX1SfLI+JwZ6cNieuHG0BTugYY/G1ydBmljyQoD
	kjQ09Ci6r4vI834ltmE3uZDWbkCr3IZLK7ZnOIqh+q0Z+VrhqBhgeWLI5pwPtulIXcStYUSCXgY
	LCMMrUQk5YC9pCNQeGuWSj3pHH0Zj0FHshWHJDRO7lMBEIrGmXfoQYb6WbJ1gWEUzQ==
X-Received: by 2002:a05:600c:5246:b0:4bb:6de4:2f7c with SMTP id 5b1f17b1804b1-4bb8881c5bdmr646615225e9.20.1795989329268;
        Sun, 29 Nov 2026 13:55:29 -0800 (PST)
Received: from silicon.doe.home ([197.250.160.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849247asm900047355e9.7.2026.11.29.13.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:55:28 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Arnd Bergmann <arnd@arndb.de>, Rob Herring <robh@kernel.org>,
 Navid Ghahremani <ghahramani.navid@gmail.com>,
 Krzysztof Kozlowski <krzk@kernel.org>
Subject:
 Re: [PATCH v3] ARM: l2c: honour status = "disabled" on the L2 cache node
Date: Mon, 30 Nov 2026 00:55:19 +0300
Message-ID: <WL7WQU0STBiX270NzP56bw@gmail.com>
In-Reply-To: <20261119100922.2722103-1-isasmendi.agus@gmail.com>
References: <20261119100922.2722103-1-isasmendi.agus@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartew_0gPviTKiHBlMgvhePdA";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartew_0gPviTKiHBlMgvhePdA
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
Date: Mon, 30 Nov 2026 00:55:19 +0300
Message-ID: <WL7WQU0STBiX270NzP56bw@gmail.com>
In-Reply-To: <20261119100922.2722103-1-isasmendi.agus@gmail.com>
References: <20261119100922.2722103-1-isasmendi.agus@gmail.com>
MIME-Version: 1.0

Am Donnerstag, 19. November 2026, 13:09:22 Ostafrikanische Zeit schrieb=20
Agustin Santiago Isasmendi:
> l2x0_of_init() looks the L2 cache node up by compatible and enables the
> cache whatever its status property says, so a device tree cannot keep
> the L2 cache off.
>=20
> On the ZTE ZX279128S (dual Cortex-A9, L2C-310 r3p3) a PCIe read on one
> CPU deadlocks against an L2C-310 line operation by physical address or a
> Cache Sync on the other CPU, and the board hangs within seconds of WiFi
> traffic.  Running with the L2 cache off avoids the deadlock, so a board
> needs a way to say so.

To give this patch a nudge, and in case someone was waiting for me:

Acked-by: Stefan D=C3=B6singer <stefandoesinger@gmail.com> # as ZTE ZX main=
tainer

I can't say too much as my ZTE ZX SoC has no PCI at all, but the explanatio=
n=20
of the hardware problem and choice of workaround makes sense to me.

--nextPartew_0gPviTKiHBlMgvhePdA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsMn0cbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoiFzwP/3tTVCCGI1sDcHsA1Rhm
F598IuxXPt2OEbyDGKrIAGcvVTdqctSRP3iMrw57B/H2pgu2P2ytnGsP29gTGRzK
1+pIS8nJtVcbo/g2Wn6IFd4WqyMh956JYYZd4IebOU3OqkXIFqnmR56MKmN8H+/h
AM/aI920XTyTFpwXhekHVrCWHzKmwISkkwpHuiZwFd8S7YYDd/MzFE7qmaDzS/W9
YZNgJWqAkkwz6+W6UQPpuow8oe3VxtctHQwRElqHnD4bvZ6YiFke4ldtINAQ3ycd
PH4V4c172nQp0nT/5bJP2vXO5tcjAe/fcVAJf2Nk+F49/syEOrfUsa8MW2Wd77ke
nFrrLXqnR4x6OkIq3NAmLah9OBu8MTPSgPKVocV10NbGW/6z7i/xAoZ1hREcWOL+
TqddK5rO2pxTOmcdZAjj58GpCmV5fRIEjdRkJVHNhbnEktnz1kBnbQil7NcCVE/W
KDunJbT/qWUfmkE7NSgdXGwTHlcJR6bVUmRB4E0jlGGg17xS+F5bKSyUZFnAko6h
AWKDbW6JO2Lni3Z5Fu1ZvOPfmubuw9t9NRobpAXjVWVG4lNeyGMziIyQrCbMQ6jW
9yRitCImBO4PXZ8X4/oI3WOQM24N4x6elWA9vizaWtd/Pxh+b4Kfj+pGnodRNQhq
rTmCVaYLqvVnwxHaiPlq5XE7
=A7PD
-----END PGP SIGNATURE-----

--nextPartew_0gPviTKiHBlMgvhePdA--



