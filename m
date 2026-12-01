Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141278;
	b=ibvP4LxX/rY8lqGVUrEX/BqNkFWphKqdLjGJJ+N9TASiWNtZI4AONyY4PTYrpx0/4UgY
	 hV5dvc1dfRvEbC/IPqELdRmdAT2fqnFSAzOhjSnzlRdtxYIbrAjCMtA4G4iGJ7uOy1cRO
	 BK9kfcbtpjvfpE4VofquTj0E3BdYiM+e2sL2GpVtnGALY4iopRWJejHxsbVLwp+Zz2UFR
	 zZ7vSsAFvMzDOyb1F5mKu7N1dyl4cckrs1yBVWX1aKyks22yiRCXmOmC1/1swKARTkRAn
	 zlQYAbAkv2Qz9NoEdhLhmjle6PUUZEu7RLldIkTXsiVAvmlERWWOXLfZP+ih3zJ+qdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=ftr2ycWary1TDstOqYPc7cH1Xqpjd1qjMZ4MGpJeEcs=;
	b=48xYm+86oBau3AWaEpFUnaTR6kBZHvWKJXUmmtIf112KvIcftTRggabuTwugYVL3RHTY
	 w/TMXuX8mn2jEuHw2JI+3BDM2DPGgnlXW6ic9wm0miYVQ8pgLj4jF3ETqH0D/Db4qTVKd
	 PRWms+I0EuCZmjrNWEVeAV8iSFw+2Kf45mM6xVnV1JgqjmluVQMSHOQ+1hVkVbKf5zes9
	 4sQ11bvYyey3pIYkF3J7JpQHx1954v/KoaoyfLNkHaM9aStsF+c7MDNKb3QIp2ATfdpUH
	 16SkAtQPMkmEtK0Md7qO52Jr+tna0Wwv/SCrFsn6/zdOF9lcUT/lO1VlYAESV9jfPMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nROegbHa;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3535606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3535606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nROegbHa
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso110526385e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141276; x=1796746076; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ftr2ycWary1TDstOqYPc7cH1Xqpjd1qjMZ4MGpJeEcs=;
        b=nROegbHaPVrDi3XikG8EAqtFbku/hbs2eEV2nM4ggKcutZV251yJXtfhWZoAmJ3o2G
         ieBP3hdwS9rgozgRrqJe6ABfhkZtEJlsD6R81bpJlN1sVibVJ9flK4N6LwQcNWajx/+O
         aWc2oTJ7NLqeQRQnpXP/1Lvpvbnj+tGRCVzViV/Ucoo/svQ1ihCSkqiAjJGMn35AQBig
         bkD1DBkhPjOo713EJU2Ith6hf070JUcmR38BINErlOQIpQ3UluYGrJYySrb1ei52jYIr
         HkJu1I3OWZN+IhgDa9IhOSyaxQ4aZIWwJr2qO+X5zc45TojjSODZyHVsC58OXrRrJwZG
         +SiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141276; x=1796746076;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ftr2ycWary1TDstOqYPc7cH1Xqpjd1qjMZ4MGpJeEcs=;
        b=UsnhMG7Aq5P6w5BVzwIma+NrBDkN44kOMmc0+TGhSNT5zdu6VX70Kce6GbO2XscOLy
         eN19S+YGZt5ARves6aG10SgGKiqZYvjH9db81fPtTYDCPr8uHCf8/q3mAhJi33IRan9j
         6mY3V4WJZrLS932+s7PLpGvJX5ECont/bCqEfO0TmAhcmv6rL/Kb3Gk4LpgqxuVhqu2n
         FyXbSAXRhms3TuRCem83+S1BINa/1nMMJdw7Jzs8lSf01NWDPSZfjqJqPwmaVhkjDEUy
         SX7fo2tYOCsEv7PFPE4wAwRnm9WPpMSSihUtkKqUUfdTuRwvH+/s/z31X8DBWt4r0D+Q
         A+fg==
X-Forwarded-Encrypted: i=1; AL+hErHxI5EQgn6Ge6Vt3mQnMr8vE8BAc44Jb1S0TMC2L7VwigaYbeDygsh8On612Plp5q4yRWbu51UiogG8U/c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Z3jRYl77P60ryj3UT6Bs3jDF7iRg8xbKMIelyXC88qtKB0ocJ
	iqL2e+ONvyIo1ghwP45Gquhnrz2GvHkyviIOGyPCZ1N9979ZuhnS6+WC
X-Gm-Gg: AZFdTZc/N7jnCSWL4C2N8KVf+4x7MplrJpNCtTkYSp1UVD5A190+FNHkMytE2pLGSPM
	ElmTLZT307xUSb2x2ifVYfKZn06deDf3EbsWq1+72Afpg/apn66uucoYboJfHSShqKejheNcZdO
	j3Dz14IwuHsxD1hLzYP/PWBldwqAcBpGPwHgQJhBBBIvQm/J+YahOfSYC6/PqsBV3jjgnWQ1jJN
	cxJhzoLzd/a7OWuAbHuwe9bRGPHCwGSngyIo5Zb4th47i2rmAuyjS5ew8FjnMX0cKwDPDxeMIDp
	od8Qj6ulZt7d/9QgSkKLbWCNeemD65TBBmU+QrzF84cRuHI8zFz/jYs351U6TpmT6pdt2N+VsXU
	KOgUJSS2ay3wo0XOkCeXN307G6GIy2IHMPqo0bdB2SGtD6d03trElcjawq8NmEgtQ/La6o0tTDf
	FAKr3di8JJANmCRBzwwMZUFpGzHIIa6tOOuMPBOXkLYbWXrUndIEITq4WOoV/IFdG+fYlxKGtjR
	0l4Hv2g7OaVdiVaznN00ljJFugLIND4I38o7C+wtPbMIUkYkhA+QG9bcyGs9rTV5kkll/TcES08
	HMTsL1ezhyMw904kbYYYAJvFyRtgtJNhGOlxfuADUeBx0LXnD/4eQJtuxiRb2aCmG+D94SwJniN
	8U9UHNG+ZdCHfXk068LGD5qpW0l2fTrvaz77Gge698pnWKDNO8N+QUNSYVlqCiBBr19vKij9KOy
	8XAKFU21uSCiYTHWVnJtcRlp3LgzBU90eaFVMOjxuCfZs5wRuvV3MggPb/9ZW4vggwZ5JsKnFss
	fHYcCH4sf4cPqeXQAj23oeng4FA0PlZcrLbbyvkCCBgl8PNsF5nQb9VKj8ME5bv
X-Received: by 2002:a05:600d:6512:10b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bba3e35821mr317243445e9.8.1796141275814;
        Tue, 01 Dec 2026 08:07:55 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1038567735e9.8.2026.12.01.08.07.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:07:55 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, aiyengar1990@gmail.com
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org,
 Arun Iyengar <aiyengar1990@gmail.com>
Subject:
 Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit reader setup
Date: Tue, 01 Dec 2026 17:07:54 +0100
Message-ID: <KlrStotqSi2pajqlEaiobw@gmail.com>
In-Reply-To: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne torek, 1. december 2026 ob 16:26:56 Srednjeevropski standardni =C4=8Das=
 je Arun Iyengar via B4 Relay napisal(a):
> Cedrus sets up each slice with its bit reader in device_run(), with
> req_queue_mutex held when called from the request queue ioctl:
>=20
> - patch 1: the H.264 bit skip can wait forever, hanging every close();
> - patches 2-3: userspace bit offsets past the slice can lock up the SoC;
> - patches 4-5: H.265 and VP8 ignore bit reader timeouts. Patch 4 is
>   Dmitry Osipenko's 2022 v1 [1], rebased.
>=20
> Tested on an Orange Pi Zero 2 (H616), 7.3 based kernel, with the bit
> reader stalled by holding the VE's IOMMU masters in reset. Before: the
> H.264 skip spun until a VE reset, H.265 offsets past the slice locked
> up the board in 2 of 3 tries, VP8 decoded until the watchdog. After:
> -EINVAL or one -ETIMEDOUT within 30 ms, no lockup in 9 tries, and 42
> conformance decodes run afterwards match the control. On this base:
> build only.
>=20
> Developed with Claude (Anthropic) as a coding assistant; I reviewed and
> tested it.

Which part of stop sending patch series you didn't understand?

Nothing of this will land in v7.4.

Jernej

>=20
> [1] https://lore.kernel.org/all/20220914150105.209484-1-dmitry.osipenko@c=
ollabora.com/
>=20
> ---
> Arun Iyengar (5):
>       media: staging: cedrus: h264: bound the wait for the bit skip
>       media: staging: cedrus: h264: reject a slice header larger than the=
 slice
>       media: staging: cedrus: h265: reject a slice data offset past the s=
lice
>       media: staging: cedrus: h265: fail the job when the bit reader time=
s out
>       media: staging: cedrus: vp8: fail the job on a bit reader timeout
>=20
>  drivers/staging/media/sunxi/cedrus/cedrus_h264.c |  31 +++--
>  drivers/staging/media/sunxi/cedrus/cedrus_h265.c |  40 ++++--
>  drivers/staging/media/sunxi/cedrus/cedrus_vp8.c  | 159 +++++++++++++----=
=2D-----
>  3 files changed, 143 insertions(+), 87 deletions(-)
> ---
> base-commit: 95c189b26efb07257888ccf9d873a5c366aafbc6
> change-id: 20261128-b4-cedrus-bitreader-49a8ddfb794e
>=20
> Best regards,
> -- =20
> Arun Iyengar <aiyengar1990@gmail.com>
>=20
>=20
>=20




