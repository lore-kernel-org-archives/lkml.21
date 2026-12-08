Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737862;
	b=xhra5UGLKqCH96R8BYX2leehtp+xFFRncHzBg/+xG8w2PyiisS46DCqY/hohEBtiMbqH
	 Csk2hyKX8zo6rpHMVsN65IJ4SPIlzpybTr7pY/g5XDkpRKGHckXthNXzGUjzYwEL+cheA
	 O9Sf6y2cVB2nu1AqCDw5FmnMBDmcOAepQhcL5eM5sH0AHaGMQbplvSmN+7wAaKCfdjlRY
	 o1p6w6cK7QEz0czYa5bnal/a+kMvmUiL8OeOOK5xsJEqFBVqIrnL0nAUMjaTBulYrDPXS
	 S9VTsuOLE1qegzEzzvvNEj+QuAuqn+HpyEjZJtNT4LkPgrdQBpTZK1aIP6zCOaYYx0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CS4NhcxvRRpgSYQhjIpNXYPlaV0XSBpgjjdoRT6MFrg=;
	b=MXH1dgZokiPoMRclp8Yfeba5WMWB7sgLCHhLQiwbZKfKe6VMFba95oM4bBddxjZqcZsd
	 4RJ2zEcOEnllE5k/71s/+YY5dc8YNfQJzDzKjOU1r5XocdVlXcZWyGgV3q1PhVJlzK12p
	 Hr7AXGgdEckHHD3dCeRbNvC/nuFbzJ1xz88Tcfp8Lc5oplWkuAaQ4q9+JqlLSAKqZnqcK
	 5nTbbDP/BwsRCMRoF+g7kWN8N5D16LMBe89eWscCpvJXTaJGLs6llDgq0BaiAz3BlVsMz
	 bopAOJQtcIE+bKMdsi2b/nbF9LqGOlzlHeY2ScAH3TpGzsWCQKUi7TBKNeIdzuJt3CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M67qBV4+;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CB8606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2CB8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M67qBV4+
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3716144f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796737860; x=1797342660; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CS4NhcxvRRpgSYQhjIpNXYPlaV0XSBpgjjdoRT6MFrg=;
        b=M67qBV4+ZzZUlc/vNZiyN7ggOEz5izsw4vrja9qC5mHDDaIrfLGrGdC4ffaHLJNLf0
         uEj5A1g8pyuVgKhSITb2YLn7qPJCxb1dcpg8JGnOY1HrSUOaCTOYxrm7DMdQ1wRYhSp0
         srgQe5PcuQmybKFpovZnubreKKy/Az9W2ObRwjy3YAGXTVZnfxFXWyyZzupDo6h+1JKS
         fXbKvBFcQZXY3s8oDzoK9hFFZ3j+UCxByW0v9+8jFANqElUsE5+fFtkumqPUSihFqtVT
         tSZ64Xo1R4RssRpJDAnzZCj9mgUjIxqESttinm78KdC9WPMPcfS4gzF9hYh7jiLA3xPp
         6hpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737860; x=1797342660;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CS4NhcxvRRpgSYQhjIpNXYPlaV0XSBpgjjdoRT6MFrg=;
        b=mfi937Iu/sGbax/wIinTpK8qW2K/8HX2SsqIO4M8IURolMII36IKq51qlLrvxjwyoa
         toAVvq0Lc2CyWdHO3VKfVdgTIA6/l0QQc3c+AzwPgxVAPhHZtiHg0ujgQIJeKFnt5sCc
         l9VT3HRiaC1DCEbF/hCoPI4zlm/co9qvVvLA8sct6xaEVPeWxKKnkrKhAr09fSOerhA2
         HAzXlxtUrtN3qujrOUsKE07jjj8WdGnH7zCg4nlVH0x9QYGPHMbm9acSxE9BAWHF5e1b
         1OgMrz0ssOICGRgfqqgryvE4wndxX+FQ1Eb1mS4HPuJU9MVhA5+cX5WqY5u6uPxBQoiq
         YA7w==
X-Forwarded-Encrypted: i=1; AL+hErGR31t9hbsIOlVINalddjYjx8jQJw1pJg2C4Exk98CChpoU59AapXklf9orzgpUljxPOnjCee5yMqdn2UI=@vger.kernel.org
X-Gm-Message-State: AB4q+uElHC7EX3BOH9y0q4BWn8MCSt0bfVyGGQjG1LtkiKeKTcCNZTMz
	z8yTqTfsIb5b/mrgMbnG/V4BZT3DB2r3OUW+c+YUlZubhPURrDCTfqC+pfKjCmOYDrA=
X-Gm-Gg: AZFdTZe9OdrgIolZHu7Ohp6HJle+MiMx6x88tnIIP3WAuQKmtGki+vaK4d5dUtbS9Sk
	4BxT8pp/cCEiL7tGWEwJ4hG4lBN06zVvrtM6B7dG4CjK1xxXD93E4mJeoRTbu6nqkpC71D0oPb/
	+3UMyp/4/9drFL7e+fihTWSZkKGymKX17Hhs3jc0WTbtH0GMx0r64Xw8+Y9dn7kjUEtLzebmT/G
	zUe2cdtnOVALX6R6kenOWshmbqnrofa2HFlm++aXRpzCwZaO0RgKD3B9UWadtJ1a9SMzUqrX3Nl
	BBa8Av7YHENtmUQYMObut5RAiDjh8cNEkZc6BOJQBYewoJAuEiwHoFTJ7h26ehoS5TceemaP/kf
	Pq9vFyCDuz55JXcTkBg0M18xjSw1SbesDVinfu9aE2ODFPRhOADdwSecP0+WUtT+PrjlCtuoPLQ
	fE5Y8TAzCeuo3N8btGR/uiHlW5nUw1X5QQ7frxFBOkzzMFFG1L3GbJD+1gHxxqgNFM2jpGEimiV
	MMWWmWiCbnnTZPjaBCaU0WdTNlC3FDqyf14/GKy71BsUwMCPx5EXwS2LzExY4jDJMYWXAyJJaup
	jap5EKWQV6TFMp+FMHk7a9Ov0T1JCNn3bkADd5uaXcniBf30JWDw5La5wjVR7vIPDipSTV7liz4
	=
X-Received: by 2002:adf:e010:0:10b0:48c:58d5:30fb with SMTP id ffacd0b85a97d-4d1e2a13060mr20444846f8f.5.1796737859694;
        Tue, 08 Dec 2026 05:50:59 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d1723b8ac3sm29735125f8f.13.2026.12.08.05.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:50:58 -0800 (PST)
Date: Tue, 8 Dec 2026 14:50:57 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Andy Shevchenko <andy@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org, 
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Viresh Kumar <vireshk@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: Re: [PATCH v3 0/2] dmaengine: Use named initializers for arrays of
 pci_device_id
Message-ID: <axgKZ5jYOFO-jxwi@monoceros>
References: <cover.1784547700.git.u.kleine-koenig@baylibre.com>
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
	protocol="application/pgp-signature"; boundary="vm6jsgpksmpxasct"
Content-Disposition: inline
In-Reply-To: <cover.1784547700.git.u.kleine-koenig@baylibre.com>


--vm6jsgpksmpxasct
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3 0/2] dmaengine: Use named initializers for arrays of
 pci_device_id
MIME-Version: 1.0

On Mon, Jul 20, 2026 at 02:03:47PM +0200, Uwe Kleine-K=F6nig (The Capable H=
ub) wrote:
> Hello,
>=20
> the objective of this patch series is to prepare drivers/dma for a
> change of pci_device_id that requires all users to initialize
> .driver_data by name. See
> https://lore.kernel.org/all/cover.1780048925.git.u.kleine-koenig@baylibre=
=2Ecom/
> for more details. (This is about platform_device_id, but I intend to do
> that for pci_device_id in the same manner.)
>=20
> v2 is available at
> https://lore.kernel.org/dmaengine/cover.1781161455.git.ukleinek@kernel.org
> .
>=20
> Changes since then:
>=20
>  - Rebase to current next
>  - Add review tags by Frank Li and Andy Shevchenko
>  - Fix commit log to talk about the right device_id type (i.e.
>    pci_device_id and neither pnp nor platform) (partly found by Sashiko)
>=20
> Note that Andy prefers the use of PCI_DEVICE_DATA() over PCI_VDEVICE() +
> explicit .driver_data because the former is more compact and the
> follow-up change to struct pci_device_id could be handled in the
> definition of that macro. I disagree here, as the compactness is bought
> with quite some magic in the #define once it handles the union, and
> being explicit (and thus less compact) has its merits, too. Additionally
> the affected drivers need an adaption anyhow in their probe function,
> and switching both .probe() and the .id_table in a single patch seems
> right to me. Because from my POV my subjective opinion is obviously the
> right one, I didn't follow Andy's request.
>=20
> Best regards
> Uwe
>=20
> Uwe Kleine-K=F6nig (The Capable Hub) (2):
>   dmaengine: hsu: Drop unused pci driver data
>   dmaengine: Consistently define pci_device_ids using named initializers

There is some disagreement about style between Andy and me that we won't
be able to sort out. Can we please get a maintainer decision here to
allow me progressing with the quest this is a part of?

Best regards
Uwe

--vm6jsgpksmpxasct
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsYCz4ACgkQj4D7WH0S
/k7yWQgAi4IcO0XGkAQCSomRyVNRwMk39JGIujAMR5vN6TObpYPf7JKQUJwB/qYF
2mybhxaVJ6tkgNWrFvGbgKO9+ZaD2W+CGtrZdz8dk1/Ol9ZrF/6xmVwEAIRLoISa
wdzklsiwaDeBdeaebZeqWHpXOKw0JGubqpx4dRg36VrIB+3c+5QBWfChOE6Tb+47
EpY6sJgCs3OYaN4WUmhkuINyfn6kVin7C5l7avWc1HrjM2gCRYZRkuNImiZBxIDM
B91CEezwJx9uhjLbpOhtrJMcaO7hbSq/v2GFTgH6TVAkNUksgyEatK7OwC0frudM
iBzvUc5zfSus3and11+erCrcAI//VQ==
=ERTj
-----END PGP SIGNATURE-----

--vm6jsgpksmpxasct--
