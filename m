Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463111;
	b=Al88IMsJkW+zLOvSEubvlhMdTxeD9HJIKT2LHv2HBdGXt2iMOfNH68AuZlJ8BivWHGZb
	 OxyAiMDr/8IOaPepWIFiCqGtIgKUWttXuYPelHBgT6QvyOycZBZWziYz/BMUD4cuc482i
	 2/nDx7oPdP2ftWF2ZP6oyfdhcZyLFPKpV/2sYjbY3YqsVtSC6mtrqxYLGu1E4olkmpScv
	 GErn8ngywGasvuUwOn68rlQlxXNiHFHeSc+EMOUvaaQTqDJ+UdOMZ8QS0GdHh5n+oY7X2
	 OcUxhOgdYY4VaRzN8SEnpx7x+P1Xh5OZaik5FreUhKbAxC3d+332su4ziIS/E/dnM6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NWQDy6J07Abr26epYbwBovN7wBlkVPEUZw7oeQFB6JY=;
	b=QoypoG/RfCJxMYEDs7LjTYJkYYBDeHm9FtrF7cSWyJWFb3Q9wR9q8jeiu0ax1w7CEvO3
	 iLEj0exJN0Vw7b000akxvWi7FxBWWIEJtitQv+qu3LWJVRkvqALtLY3UYbncHVfEGxeuS
	 yaZ9QEurYwP+0vgg53NlO02x6B1v4B99GTNubx8s6ZmdHnI1mwqGaSSsLzhS4tHEGLRpz
	 //CkDf7q0XnYI+X/eu3Cmak8R744/ZE3+qHGR/pG8amSetObRiV4BM9imm26Vwdd0wS0r
	 VinW+/yuXkO1bZ2CmsmlJujTwPf6+m0SDCPnJYzTIVpYOoo08JvIpBOPlDsmk22dPjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kYdYyPfA;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE14C606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE14C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kYdYyPfA
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef23c94113so3350505f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798463109; x=1799067909; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NWQDy6J07Abr26epYbwBovN7wBlkVPEUZw7oeQFB6JY=;
        b=kYdYyPfA5ZJ1ZjI5fGjEDw+ySdzhwklVIEhXflBS3Hq5TgetBQUyK/JCGz2zTzXvVS
         caMBzTLWVZjQKhP2G8xmVXURHdHkNkYseChGtTcyGx9ImYO3qeubQi865WK7d5is7GC7
         Tque6tj7YGwLv2LDS+DmKfTinrdFJGsRrBgHhMxcB4KMwPnTqAo1suus0W/6jgR+2109
         3+Ayowv46Nal6R1N/MMkNGVebUSjIhIqfjEZ/N7J6jPBII9mQOJ0dk0AhBZvJgDNNweH
         RN2fe7/dMYrXBv7tNfYGR7t8bjMOO7dqgbsl+C7g2t9mb3g6MhdEHqTn/+EhvUFsrdqE
         pYaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463109; x=1799067909;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NWQDy6J07Abr26epYbwBovN7wBlkVPEUZw7oeQFB6JY=;
        b=TCc0h51gOl0Eb3u6Jx6LFU5uniLbPxxMWXq5Ptscmd6msb9BIo3IgzbMwStP2ozMpE
         pnAzFnj+b1fYN4GE6PrphntAgrkbJK6kMT07n/d15XKTLbjIKkLEy2Dl/Ti04x+H9OmR
         1K6Gp1leRGcEpHlko6aOz+hc3hqD1uzgG1aO/wjRa9zlGxjHANDEu8MaNDj7k2x7OC6f
         o6fgpC9zkAhnjCk1K42X0wR2+WMzdhXak7yZ1YvNKlDIFE7WpJXVEjiLtsN0c6E/hdzb
         tggZP0/lmM0PlmS/YEDf0s+iQl2Hg4DeJxAHZ1bdW94C6PqA4AILTkCZ91alDm5WpWsc
         ys1A==
X-Forwarded-Encrypted: i=1; AL+hErFyGNUyVEk7dm7K5dZ5jXvANLsmX1VnnXfcy6+4IdGOCg3D+gBeII347rwMsC4RbXOJRvzQnZYuugVBLnc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOt4YJjxVtltuKaG1GMoF6SbnW90Olwh55jk9WQy9k7mGYVAMJ
	/IxqBu3qHv/AeC/E2PxRpe2JjctolblfPSRM4QYNZPcMaxvib9k7yp4OMI1Cz/eXnVA=
X-Gm-Gg: AZFdTZcR0rkbYqP90aHgu0M/CvHGsYax7YtBFuGor5N1ARSYmGW8I4iSGMGeVrzb/Xm
	3mDggr6NPWlraizxClIeWzFxqDndq3ugNsnnX28iAI7KK5UZZOhXOjl//4UrUa1dB3kXE8FA42I
	WTx+pRtNJZetTFVhz+juSCT4OHBX3/vsz+rIvtyXa5kEhQ7oGuBsC/Jb8jOk+niy14/cy2v3jKq
	idrY/GoFWQ+Hcc/QTfwBkXoKkPZ7nSpUMVNYLI5KDuLmbA6bJwdtsRyWx1LvQMEiT/0FoFw8pqw
	Kt0hx5KNpCZlWZiNSBQhz14yBjjUbKv2LlYa3BqtX6vv1Mph2rR1+Nte/sHBpm8U6UHC96IQhTW
	BdeR5WPPus3Z/ott/A9avI49dS+xOZqDy7T8uyH8Rc8f4iizPuL/VU6PfuX7NFE0Uu7qQ23vTy9
	bEriA0D3ulye8BpWKcOkjFUtRSjYG+rgy2puYmpy8ddHItZWCXwDkW5WrF5L3ocIY2S0BFntH/M
	CpeH5j3FbfFsOH0SIp0X5eWu758HAstfSIc6CaOHtMMcLwAfYeIi8aANmfnEtIC4OE5tsmWThA7
	rK0fPvg40k5yg64wnTkxTbQixNh9XusEanNFsua0sQYP7i2rtCtufId6
X-Received: by 2002:a05:6000:2109:b0:4f1:490f:d653 with SMTP id ffacd0b85a97d-4f1490fd7a1mr20379976f8f.12.1798463108738;
        Mon, 28 Dec 2026 05:05:08 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm34829351f8f.35.2026.12.28.05.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:05:07 -0800 (PST)
Date: Mon, 28 Dec 2026 14:05:03 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Gregor Herburger <gregor.herburger@linutronix.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Artem Martus <artemmartus2012@gmail.com>, 
	Peter Robinson <pbrobinson@gmail.com>, Phil Elwell <phil@raspberrypi.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
Message-ID: <azJTnz5xJot0kk_C@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
 <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
 <azBmJwDKBRqGDbs7@monoceros>
 <azEZi38YEIVuAT5v@monoceros>
 <f1363f4a-6144-4af5-9d04-c45407dc7b21@gmx.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="gtmpciduthpzgdgi"
Content-Disposition: inline
In-Reply-To: <f1363f4a-6144-4af5-9d04-c45407dc7b21@gmx.net>


--gtmpciduthpzgdgi
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

Hallo Stefan,

On Sun, Dec 27, 2026 at 04:13:48PM +0100, Stefan Wahren wrote:
> > > While the documentation suggests this would work, it doesn't.
> > After some reports in this thread that os_check=3D0 help, I double chec=
ked,
> > and I still confirm I get
> >=20
> >   62.30 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
> >   62.93 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2=
712
> >   62.93 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
> >   62.45 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm=
,bcm2712
> >   62.52
> >   62.53 The installed operating system (OS) does not indicate support f=
or Raspberry Pi 5
> >   62.60 Update the OS or set os_check=3D0 in config.txt to skip this ch=
eck.
> So it seems your os_check entry in the config.txt seems to be ignored.
>=20
> Nevertheless there was a related issue [1], which has been fixed in the
> EEPROM bootloader. Could you please tell your firmware version?

rpi-eeprom-update tells:

   CURRENT: Fri 25 Sep 15:59:09 UTC 2026 (1790351949)
    LATEST: Wed  2 Dec 07:14:07 UTC 2026 (1796195647)

After updating to the December version os_check=3D0 started working.

Best regards
Uwe

--gtmpciduthpzgdgi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyXnsACgkQj4D7WH0S
/k72Fgf8Cl2n2CqUKeZwS17Ox9sdkZYvE08fZu60Eqw97UMuy8D46V1VN5wMcyI/
SPtMIsruehifOS09DZeEPBdI12poYdMFx8iXdOzXIZIch0ktIqD8eF8I/EtDGxj7
HZP0jYl2++3AkP3L8LZ8GmgUu13fLyZ0Yf4vS3rym6aLhnsOViqhAIDebLgZOBm4
q2c8nmB5WeYFFKmTiqkEORbIN6Ze1ZWnaVnDhl+jnZJReGeM3rBos05dB0DYly/8
0f6mu7Qm8cu7aawIvEW2RZp8dY1gfyFi1TxFuXtqWci7Ra/thJL1R+LRkTuZXMMY
YdLT7zs3TTOMoFBi3B6YBdwrYnQVNQ==
=Q5Be
-----END PGP SIGNATURE-----

--gtmpciduthpzgdgi--
