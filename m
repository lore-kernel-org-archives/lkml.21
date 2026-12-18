Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583881;
	b=roDREG449gDziubKpNeFbtBJEMw8DzZdAay2qg3Wwpfs7U8GkUNJt2hRIiD0dhhEBRyn
	 z/ladHZoMtqxVk4Tr9+h9H9N3A2ABos2n07saa4k1ytGlORgCA286veSWSYzYLptqWBmv
	 blAJGweP3HJ/nRaZmA3AT/bJIWWGCu4jlZ6oX7MhLgrXnYP7xB8X+wsrM2ACKntEr+1hw
	 J73ORtNpyxWq2AxsbtVRJbQwKThl/QrJf6RJ6VQWpua2nHpGSaC941AY58BAH7hDXNErN
	 itcZGKOmXel9wdi13jjGXmIPZxhNXCjq+LJ4E6EwjPTtZM9OZZPNdVJIzBmzLwwgKMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6N4a45a+iSp680jCJy3F9ilCT+IhjigcGD3YNZdp4q8=;
	b=V015DTbFEaQckndcuf05qp8rLNZlhKvRT7hv7+AIo5XiA057s7f6gI8hdC2+LzanekkJ
	 G6txcYeK9Vq2BZRoidICqF5zq41Pgxr63sM10kk4QXbuK2gsRMHSTx0KMYLSIpLXVgDa0
	 zXewk7/V4tRIeb4qTq+QsNgbcH5uFsHTFB/y162SJerw/ZjuC0rvM9XY3i6Or6sfq3Kgn
	 BnlgL05HRxlXrrDMnZ7KTvvnMH/ohgOpzbQWm9E8ldN4n7GhgWyQtEIgsYSD/Oezhsoku
	 mASpf1+hUJW2zKYOHc+nrZYanpZjoHLsO9c5tXoHpoHwaYOHohR8O0S9UvzvIphibmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdR4CEcZ;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30616606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30616606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdR4CEcZ
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c56afafd76so410363e87.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797583879; x=1798188679; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6N4a45a+iSp680jCJy3F9ilCT+IhjigcGD3YNZdp4q8=;
        b=VdR4CEcZ7kAo+x4MxejE0VhnCb8uing4LUHyt83s8Bg9GYiBhTQbDOn2YuzEtSIegp
         cKSGKLki8TZlnIbap7NMZEKsCWKx352+I9LRFWgN17UZulNVgSlYJIp+hG6otPXFVH9H
         ydNpMMUyQhplVtULJCjYAIdHsAYHpmQ8X2ZmcY/WCtIK7Y4OhzgMdKDW5/tMPs4ee/Vq
         gbbxuv8XUwSoMnopz0wIUEqVAeiPxY0LD33dPPNokclo766EcooeCrC35KwOkHYLQoAw
         Y9F22iOyVqzBcUB7SCphOp2AEKwzvjI7dqVI1Swv6XAGf2H3jr/KxosNPBX1P3zaRnhI
         Lotw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583879; x=1798188679;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6N4a45a+iSp680jCJy3F9ilCT+IhjigcGD3YNZdp4q8=;
        b=S85BeRQ8ds32Ul8Cnf8XFkFp/2aSMsPaDnyVJ2XXQJLynr98ZoI1F/uNocc75gQ5ez
         rEzqPKpQ2O+7XsrvBvZu+mGyYePpDuKbpQ2BbSG930Y09+d+ic6iJlMIDFg4OUXTPvRj
         jW7ErONjYwtZhyXeO/40hGyqlNtfT1ez5J0XpQpZdxHiPkTcNFXU28hsXlVjAYTPlzgn
         jRFBzm3f86mHnx+EGaAeiiinGX1KFfvhnP5SjPaaTt/hwhxgReCyrVfURuumt0ExvzaI
         ryxa0NAPTC2Kgm7Ii86cvohOGBtVXVzOnXVqtOs9iKn5ITejr5C5lvakEbN5+qY+zOtl
         oiUw==
X-Forwarded-Encrypted: i=1; AL+hErGnP16RVBdycTG58J9E8x7oP1xUlo03LPfu2FxiM56feMViL81ir4yX8fH3/4rHmr2DEwSLbeuNtqMC8/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1pc/+rp8TiK6Q2f3nKWbvCYrPgiXDZ8ELiv97oTfw/KcDC8rm
	JKdrWOI7QTRv6ofTH4Rd6IIVPWm9c0sHji7oGD0ljo8VHqyi4eOSTHVMEaB+j2M5
X-Gm-Gg: AZFdTZdR3iNlvAetKJuNCytyVD6lSH/HS1DLQz7lRuWejalo2OI2DnUI7ww7ViIbHgG
	CHqqjngZ7jhNhna9ex92SdlFHAVwYiZAH0ewYz1ufkdT3yMmaAvJaeUrAtoSEluJkB84ElTQs0n
	7UJQMz6xw1lBAk1x16oMJZR1kzP8BGKv7xpEmcLFo5OvI0tBVVFo2j9O7HpqXrFJoIo4q7vzLW4
	Q3hlsnnSI0U6h40UjhLqfgZE4Qd2nuzrxirk4T1Wl2GvD/yKEofjyBSA9PpV//4gJRh9gDspaCp
	ei+zkibweAz4LCzByirB3vrnd15jcTFc+CtQ0l+TeRuYLSx5UFDzAAtWWQ3Qqm/2HKu4tEI23pt
	V8ZJCQDBBMZUtwg/SpAHV7EsToPWmCmLjLmKBqkGR+WXaR+uISrTkWACuBYehertJNuy4dSuaa0
	1fZ6SimXfSk6YhcpRTSz0kdu8bBowes3PDppZ1mnXNnINCxkDFqGh5LtM/JAauIwkETrXWwCv5C
	BaFjwra6xkEtGr+RLgHw7Kf8G6ubGUuEX/thAFBg2iWSci58UkaxIVJVjszKWrV7bmF1wTQ1a/i
	fwF6l1sEJNKwOeyx6G1O/Rjk1xqkuu2C0L7WVZ5kwDGW4bPqxmEdjVXQ/OjrBVKgzhwGfmNK0+t
	tm07ASMl3aUFmlrWW0mk=
X-Received: by 2002:a05:6512:2512:b0:5c3:9bae:199c with SMTP id 2adb3069b0e04-5c55ac90723mr985590e87.19.1797583879067;
        Fri, 18 Dec 2026 00:51:19 -0800 (PST)
Received: from gmail.com (78-71-189-157-no2450.tbcn.telia.com. [78.71.189.157])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040df08sm2307551e87.62.2026.12.18.00.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:51:17 -0800 (PST)
Date: Fri, 18 Dec 2026 09:51:16 +0100
From: Marcus Folkesson <marcus.folkesson@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 0/8] I2C Mux per channel bus speed
Message-ID: <ayT0BLcnzMCeEt6T@gmail.com>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <ayTwdT_tktKzde8a@shikoro>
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
	protocol="application/pgp-signature"; boundary="PXx2tUkojDvVha8p"
Content-Disposition: inline
In-Reply-To: <ayTwdT_tktKzde8a@shikoro>


--PXx2tUkojDvVha8p
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 09:36:05AM +0100, Wolfram Sang wrote:
>=20
> > This patchset has been used and tested heavily the last months
> > on a custom board based on a da850 (DaVinci) platform.
>=20
> I assume the drivers you changes (ltc and pca) have also been used in
> this setup?

Yes, but with more focus on pca as we decided to go for that one.

/Marcus


--PXx2tUkojDvVha8p
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEBVGi6LZstU1kwSxliIBOb1ldUjIFAmsk8/8ACgkQiIBOb1ld
UjJO9g//Yw2TeRRRKJcHZObpsa1krkiQEe+GdGG9Ov9j1bk9a5wE1x4bJ7NjGi5N
6c0TVedrqzKb6608rTV5GAK4dQUrmgxTGLHyvkgVJVISaUql1/AM0DZ01DvgSd2s
KyHJz+pzHcrZc1q/HOsxvqSk2hPrjin1+4SL6JH43OekUApKh4/xJSmwN/84rjtC
yYzZUSOCp2WZG2OBcqOEO+2DeH+HAW8Ns4Hh9+yPuavKuaJjLAdWPniPPojI5Hst
4KqNpc6kQFwTEXPGEYZiMJ4UrGgRNoDkG5jQVE/bfnmDQOGn9ahMU/U8m1kGobib
tlDJhyswT3/WSwbCy1X57DxRPNzj4fERl4Wg7mAE/S7WzdOm3IAxC32Krkji2Tlq
wvx5o3fyNL7KA3gd88pNM43wXesPvmYxOOPiPQHN4vBeO67QnycP0vXRIJkpwhyt
C6kAScG7sSUXArRPvENoJsi71QVs35HBru5w3uAiUXguQYFlXWUSg0oWhtwKdXz+
PG0cOVHNrB8aaUw/dR2UTEdpGoiif7e97wvqk9Czcp+FVZVRiF9Q1U++n2p5HXH6
GhsTLmVNkKSo2ZRmlICmOAR6FGXe/JIXJGTeadUQLIH9susFEiPaXvsniWv69dpq
NEkVzaGfaA/yZ7O/EBwuRpYLXUIOUrbqh3BpLRf6XZo8z4n8XzE=
=E6TI
-----END PGP SIGNATURE-----

--PXx2tUkojDvVha8p--
