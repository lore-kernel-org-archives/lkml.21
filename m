Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748701;
	b=eOvVLi/NChZdugJR+zHcT4au59tOm6JXlQT4y40waXQegKAtux9YZtky32s20LTX75WN
	 2SGGDzhTAoY5Bea2QYUza9CkJTELSug8wI44XZrABn1jzVOXLcB2Ptc23lDnfdq/xKCC7
	 bmM1UuD2a1pkjPjfDWtkfUeAcDXFi/t4EhFuN3tVIisnmfHqQu4HZVxdr76P1FTIy4Via
	 GKEhGPX9biCO4EbOtHtR7ppH5SSc2sA03W25HR41WrGsxrTyBT7+uEzhVEerh0+V7JOAv
	 7Y5wAnEkk2j7WdWqPDsuaILfdX0+3bQ9+5slDBMuCkvC8+wwCb4jS8HCR+4UsLMya8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FtdSyuYvJ6ROIs+Sc4IctNvzaBzyqskbwvu4JenFvpg=;
	b=swyIT95M2BmrsoKVaPRNAvIG7EtD1QVp07Z9v+ghuzbghKsgJF7Y6HtONS3iLjAkJ1wm
	 asKQnWEJrS2LpDVhJU9a9939dP38tTzM0+6dgYtopJcHudeRa3DLZIssOUCN5NID/hEGl
	 bNBIItzOP9iiVi8Pj6DXLANidhNvt1hFD2QUUmV1Ry9VQBi7A6oAN2i7jAz1CAuJiPoUO
	 qV4T+pB1iYmmBRhbad7wdHM4AWrF8E+koYZ0WkOFU6wOyEtnqdE+eXxjAnbbxIPx3a1HT
	 uIHUIcCSvbHgckzX2iREiE0QkCUTobegKy/rEU3NizEL8Ei6bp1SVdRoaPJyu4CTQOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TwMWbrs1;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415DD606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 415DD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TwMWbrs1
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so35845f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796748699; x=1797353499; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FtdSyuYvJ6ROIs+Sc4IctNvzaBzyqskbwvu4JenFvpg=;
        b=TwMWbrs1VHvL0hOA4U2rACiuJ0Otbt0pk16757SddYPR/Ebb1GqO13fYmJIl753Ouc
         653lXTA+8OCq6rToMR/ZtHISNtTCZ4jCVf8nxUP/Xz6HQpe2wTTcLf8PPJfdtSOKiel5
         wyfhPZbto2xE2eC6LD8aB5fIwktFT9BWeFwFi5ijW337bpfg3fBvKcXsTFf3saM6qd/u
         pAusUTx6MezdCQMEFFdUZY5FDeKp5pcUtN5JZhk3n8jz7NLTOdfR+wwSaLvWgIevyIDv
         lJSbyEXEbbInxKTMjlbr7ys8o+nVMrULiSGKF8Iohe7Kl/rULXcLjpZGJ7ZTFtsmF45S
         1N6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748699; x=1797353499;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FtdSyuYvJ6ROIs+Sc4IctNvzaBzyqskbwvu4JenFvpg=;
        b=st3xqptjo1JKkgUOon7ePhw/6YlIeMaW3lRZISD9GnP8UpGWN6rhZZviOrCtly62T+
         MXAuxkbRmiVrxUGA5JGdVbnb743dWHkXwRNw+Mgsl42MBcW44mD/pgoZcIoNa+jrZAgQ
         oDyuYAFjrwXxkMwJ9dyMIqLx1Z5abk4dCrlmGOwwvF5SPRVdILxjL+yTSnojOt5uThDc
         kY5b6Wf3Tgv+rFapmcMvwxJ8ktUnP9Z5Wj1II3XqGVVURaN1X7cEmVsDHbS37TXH8rxQ
         0a5yYZgz2KS24j8D/EXNAeCnBOVfkp01KlDNshI4urKo16o/69uh/gBsD8v5XIEyXEvI
         oE6A==
X-Forwarded-Encrypted: i=1; AL+hErEy21LPd/DXrBGHU9fFL78zRexHbzsq4xVvDrXZ7z1H091Pp2PsRN9mlM6q0qROPCRctd8ZQBmjZ2rCDp4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Fv5mwKy6CAxMFEz8cNhqE0Le5rvP4mAdw793/1lMjS9NhOGNB
	B4T40RMLx3pntV6hCJtaTpCd3Hs3saKLj3ECGEV0oJxLjkqqzkkAPI/zYNl0ft084i4=
X-Gm-Gg: AZFdTZcTrxwolj6sEkMvRHApcJ+sSRK/rgF9nw/wNhd4ToltqG7pMHFxjIS6aH4bG14
	0n9bZ+IL6EHutRV9qZuV3Aa08vWP/yJHQ3ByIVj8yYH/1FptP4l1t3yT1gtVGeBA0hQ3RAcx7SC
	Bj/jePRlVS2WGNXetJmKHNfIVhPxQwWuucggjV2qtYkflSGNnjqsAKGasiybiGUxBIOTLyMgBKr
	m7DKTOh8xVpgkXyaLPQrtOSk2Mchl9NyGJrlV2z+gAsv1c5SKsa1JSHTHPhAPL3zOHnBTu+3HiN
	2305J3IAnhr0i9V/77cJPifZeWcjJDPjWSp+t/u1unw6RT/tniuzIrAiEB+s5YMY0XJfVpbAqyj
	eDIwcS/xfLV71Hz8nsapS4sfPYiXWP//7SM2GpzLmTvPVKgPios5H3vPaEarfLhFtd13IapOtx3
	gaqFbz6F9FwJgAhtLsf37+MsInDDB+bzhAUbz725LyQgRf6NjkQZNGdYdRbvp2aOA2LVYg0/Coh
	QUSBWG9UEUGGg6K4dVuDlucFE1bvBjYdZNdOhpK58QKfq4ezLFQycoLlAL+sBMoawX+N9MTG1+g
	BrS5iGnpWafcV0IfjLgJPevWD2lY61+ocgitTcSJO5qXpwh+5CkiSkdqiWwbemnJ9l7+8VUGNdk
	Tb/NUlnc/W+sM/ZzyUZFNga8F87zCdwxJGCf6
X-Received: by 2002:a05:600c:81ca:b0:4bb:69b2:d3b3 with SMTP id 5b1f17b1804b1-4bbeb8e0e4bmr276702865e9.27.1796748698651;
        Tue, 08 Dec 2026 08:51:38 -0800 (PST)
Received: from localhost (p200300f65f125a0882cc3d67937a2e2d.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:82cc:3d67:937a:2e2d])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc07c03ab9sm106549585e9.2.2026.12.08.08.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:51:37 -0800 (PST)
Date: Tue, 8 Dec 2026 17:51:36 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Greg KH <greg@kroah.com>, Mark Brown <broonie@kernel.org>, 
	ChunAn Wu <an.wu@canonical.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, linux-serial@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: linux-next: build failure after merge of the tty tree
Message-ID: <axg1EsXcg5uv1Cud@monoceros>
References: <axbnubwZEwq3UnyG@sirena.org.uk>
 <20261207205946.962696-1-sashal@kernel.org>
 <2026120839-debunk-ducktail-ce82@gregkh>
 <20261208144949.2562130-1-sashal@kernel.org>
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
	protocol="application/pgp-signature"; boundary="v6sx7keswoztbuib"
Content-Disposition: inline
In-Reply-To: <20261208144949.2562130-1-sashal@kernel.org>


--v6sx7keswoztbuib
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: linux-next: build failure after merge of the tty tree
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 09:49:49AM -0500, Sasha Levin wrote:
> On Tue, Dec 08, 2026 at 09:40:19AM +0900, Greg KH wrote:
> > So I shoudl apply this to the tty tree, right?  Let me go do that,
> > thanks!
>=20
> Sorry, I should have said: it won't apply to tty, Uwe is right. The
> list of device-id includes in scripts/mod only exists in the kbuild
> tree. tty still has the mod_devicetable.h catch-all there and builds
> fine by itself.
>=20
> It's only needed once the two trees meet, so it has to be a fixup in
> Mark's merge, and a note to Linus in whichever of the two pull requests
> goes in second.

Alternatively if one of the two commits is considered stable (or can be
made stable) that one can be merged into the other tree to reduce the
burden on Linus and the one creating the PR description because then git
gets it right by its usual magic.

Best regards
Uwe

--v6sx7keswoztbuib
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsYNZUACgkQj4D7WH0S
/k4d1gf8DrdGqJHfgFwSbg0CRPpbBNspGcPrJjFTf1hxwTBVobNXOo2bpWLe/1b+
caL3TNmtp0KOpa/ucfvM0laXD5W+Idm0q/ft48rrvwuijLgbIcMjI2vCN97WhWR6
Ke2UOLc92HmIViTgYVUXlbv7FgLLzuKifJaKoOlpox3zcxHQHBBts7LLLRfd+vJT
i545ClT1vSFGVZmr+VRV3M5Mfmo/ekCw0yeeZLWjfHe7KZfJ1RXYKAJrn2KRuUXR
A8vARXgjBaFFkAKp+zjBkiiVYNByXLlHDJnMxdnYNud6d87CCqYMuTJEvyHLyEaU
vq+3yxYgOJmvrbvE1RFcMsSyDxFqTA==
=qVqg
-----END PGP SIGNATURE-----

--v6sx7keswoztbuib--
