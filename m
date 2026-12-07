Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656043;
	b=REW0DsXonragEGliLJX3Y3qYsTWwnMu1UpD7O1VDYIDN+Dw3NHiRz6SS/U4DOP52SEuS
	 OJMKDVksm/UwO9aXVjGp1GcFOJ0k+Zkd1c7d85OWdcYiOYEeDPDOOzZG0qIlfJAIb5JdO
	 SOiW9E1eLA7xrbJIW+zVN3j5P3jU9Ax4PV4BzkhPgZNx91hIt7s0PRKG154HDuixSywtT
	 Z8MG/KC7kZM5kWgpPcN+UebCUbeklZsYd7kYArAg3ZU6G1NAZ5RyxDX7XVvvK5RFjt049
	 WRvKVoJWnJzwTGzdA7DI+XzXfNJxC+wR/A5pioIthaV/iuVMB6MMwzir5Pfw6DJvLVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=8ogObKNRKNVArU2OnmScSi5ZJ08pAK9sYVXh0E08dj4=;
	b=ENCla2EY8L8qlJ8KYo2FPvyxxRKOeSBUhu5d8qWnd0jk8wS3U4D5qxtvoFTzfWznWRrG
	 3s2dctI4vkgRVzAqhGk/+qNqFmUmMpo2WCGLPu5cENuDXKns/ofh08+ULLu64yXmP7iap
	 RBsylOo2TSfTrS0Dl6La7atn2Q92y24Fgor4R22gUKrorw9Agdw+BCdCmS/AP/rADfUyZ
	 y0hYL+YTLhA29wD7kGtZ15hThNbL42hyYIPhxqmbz2+/2SiOmumKV6SBOPE1mj8R6OsYL
	 dspLrHNEcWlEm2exw4l0w8qXbzQODPOaIELdapXoHagHuu1bwjBdtTtmXPJfmbeyrfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYSCRiI7;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA90A606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA90A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYSCRiI7
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14634f546so543290a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656041; x=1797260841; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8ogObKNRKNVArU2OnmScSi5ZJ08pAK9sYVXh0E08dj4=;
        b=dYSCRiI7qI/RcB068+qvz5x4X4mpiLO6k2Ex89UHw1qUgxm4IHtnTn8hIGcmTpF+g0
         aMJVz6erKmA27ty1ZyNMBm3F+9DMB2fh4Mq/NSkGwp8qEfosDmeN81eIMvquZeG5e/r7
         yTE73fD4jJERF8tw1yMi8fxz//E6gKgqgUth4MZDt07oW1PEblRik7ihBtjZr4Huqod1
         v7NpI527I9ejp+wuANsT2selX1bkACS76qcQO0G3QkdKHNI30cr2Q0O57LMAYs2V2iDa
         4XTZIx+llHE67ECFYqJfGytds4XuM0Ma/CUD7go3rsl8vB/OyPXUIBsjK0ko7SI+yXay
         b9/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656041; x=1797260841;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ogObKNRKNVArU2OnmScSi5ZJ08pAK9sYVXh0E08dj4=;
        b=b1ciSHFLVEYUj8AKFiBYWnZpx6E+6D8HecZkVxYxV7Qw4lYJk/mAJwVFm9fqDRYdoo
         eueNJ8v8s44NUuKPuUlRTT2i8YIadEoWqVkab4Os9okiqtJ3FRqsjQvROXFhYYA2hMau
         1FEHmUQWxGFghEWeBkHVxphTVBvNzSdPm1BHH8s3chxVNWjFWbQvyNO/2leCerd6kSnp
         /5YfY5a4fxZIUjfh4fCVeHAUHob4IGXP4UyaeOK1iKNzAmVIJRZFG7I+dlC+mztOuqct
         cAsuY9eXzrEq7m2K1GM9NJYeGWqhAv0gWEtq2KrQ6f7bZxAbR8yxq+6AFt6QrGTGp1fN
         sf+A==
X-Forwarded-Encrypted: i=1; AL+hErGURi/L6Zp82PflNCnBEoP7dec3KxWBx3YFhOjHdXHQ4JEI1vFyK/5nQzpqrhy7Z0OkqbLSUJ+81ezbyjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwgUk1omCMp3PT8J17DvjngzssJVjycxu67jFTHandux/2OXcF
	qQ36e0CtFt/peGNDDu2iZfxql9mGkYJ9TZWSusNo+HWVrp60t58aDiI=
X-Gm-Gg: AZFdTZc5ewwn6L3Cx1vu1DPhoFWXy1aMmpHY3ui5aUTPRjwyoRJ+PTHVlIBw/BrM7vn
	SDX1+Tj/GB7MIdcJWUynCvzt08y7JPpgCGkhduN8XEylUgnc7SWFV9Thc2TQsMFcMySUFPkHw/Y
	QcSI5E3nzGSnv7ffR5clNbZsjNlyOsl8K/cDshsgm3d0+eFdsaT2RNU5ol8M8WROqtaKhGH7lyf
	4VqJcnIHp6L2yxyeHC3tfK7LSeWWbgVL61aYexM8TireqB8FwX1PxZDpV8HJggBEbyVCclqWDba
	INhsgz8VTIMkEHaXR5uzGazmtjf1/CHnkCfPWNvrO2xyxXBATyrjuYAupwx8bTLDHpqiqrd0ocA
	GOfnxE4UtN8QxyuB2Wit2SAj1DsVPLEat17X8OAT836pSJO9AdvVMLBgTUMrDdGHHaejSbd4JbU
	mPaw2WVI8NuLTgxHH1BoGtdKwRj3+1BMzuI8ZddlQHDkgpciGSadRTJFu9MeB2owRZFjmvu1pPK
	cPn9WNAuru0YXGtW+Zt4iQuh/+rtwy/Vepx0/qWx7FVE8cAGsBwwNk4HBThdS2vnb/VALLNOl/L
	Msawo1UUUpsKMyTSZYJNSNAxm83UNw7Zoa12wAZzBn6y0iJnIg==
X-Received: by 2002:a17:90b:2d0b:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b5e0624366mr9207405a91.18.1796656040787;
        Mon, 07 Dec 2026 07:07:20 -0800 (PST)
Received: from smtpclient.apple ([218.212.26.103])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm23606395a91.15.2026.12.07.07.07.18
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:07:20 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH] Revert "ASoC: cpcap: use the platform OF node setter"
From: Yige Jiang <yigejiang86@gmail.com>
In-Reply-To: <00293d5d-3cfd-47c2-a091-1f9fb21807ac@sirena.org.uk>
Date: Mon, 7 Dec 2026 23:07:06 +0800
Cc: Liam Girdwood <lgirdwood@gmail.com>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>,
 linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <172AC482-8F03-4162-8D50-6F6291BDEC71@gmail.com>
References: <20261204-cpcap-revert-7c77abb58d64-yigejiang86@gmail.com>
 <00293d5d-3cfd-47c2-a091-1f9fb21807ac@sirena.org.uk>
To: Mark Brown <broonie@kernel.org>
X-Mailer: Apple Mail (2.3864.600.51.1.1)

Thanks, and I will do avoid these mistakes next time.=20

> On Dec 7, 2026, at 8:30=E2=80=AFPM, Mark Brown <broonie@kernel.org> =
wrote:
>=20
> On Mon, Dec 07, 2026 at 04:46:24PM +0800, Yige Jiang wrote:
>> This reverts commit df67373b0eec5a614b4139974e53f6b61181b47d.
>=20
> Please submit patches using subject lines reflecting the style for the
> subsystem, this makes it easier for people to identify relevant =
patches.
> Look at what existing commits in the area you're changing are doing =
and
> make sure your subject lines visually resemble what they're doing.
> There's no need to resubmit to fix this alone.
>=20
> Please include human readable descriptions of things like commits and
> issues being discussed in e-mail in your mails, this makes them much
> easier for humans to read especially when they have no internet =
access.
> I do frequently catch up on my mail on flights or while otherwise
> travelling so this is even more pressing for me than just being about
> making things a bit easier to read.

