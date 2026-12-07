Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675707;
	b=EXIQVOlp8UA1LAqQZey69YVerVgSD69MzD/Wnet84uob4IEArq64K/hzLPxl6u2DZitY
	 HVORxCMXcDmkrX/Fq6sc5ZYz2jH2kHoAJqrrojwBrPrAComJ5wWOphnP5hSibVsF7HHve
	 Qh/VpflC3exnRud/sT4sifc4/T3n9rFQqKhm6vuCWRvM05cF7eUIz7RRZ3KGBnsEplnO8
	 C3nAPHKoNzT7yxo+jUN/Z1QAx3F2E7f+fbJCxQSHGnCgnj3gOMhDypQxIaKcx0vc7yMTF
	 phi5Ee2suX4DO46IswnN/scxEAH0EVMDe24wZ1Gltk0OzZgeNuAQ4IyLBByq17S2Aig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=zntmF05Fe1jF1bwi2sDteze8c47EUdDn9S/I/cb36Iw=;
	b=Z/7D9AUPelezBJY81aZ2Xy7OdciG3ZAl+mDF2NjCPkYzKdMxKSnJeBJrjFF7j1sy1cJx
	 m23TvloGbrvGFSp78FX4CdxmUmTeeGJjVwJvVh5dAk8oXVXgjVp7iybbf/UIiJvd3TODB
	 DDCkgSlfeQCqA1omD6DFkFyhvwYOlmVE3ZaWgJQz40Y5KYebxk9zKxsfWCVXvKUNyyOV+
	 NXpLV4sc7If95GRR3G+p9GH9aRPvYoW192BQIpkxMLUENyVwlOd3Pr18MdueqqY3Pj6CZ
	 wkj+1aj9YJWJFOVafMF2zLCVUFnGIlhfp+FoIYMVxP/AyMTYxgeEgZL+yAt3W4GXc8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tOB6b9X3;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F5C606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77F5C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tOB6b9X3
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67dc7eb1442so3270693d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796675706; x=1797280506; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zntmF05Fe1jF1bwi2sDteze8c47EUdDn9S/I/cb36Iw=;
        b=tOB6b9X32tkQxh9SIUz9MNivXyYBxVhgjd6CTbYy59ODUOxaKsDb+C1INVC+PSNJ8j
         +Kay2ATAHh8JlZcqXKPoUO7xk8ffEa049lXQkO4c3W0tJEE8QpMjQcCEKVElUg2oQKDM
         8WU1o73pzKUYR6Y8iv/EB9Y6uyFd0UXcPS8DFTr3ubA6NY73e5CL445vi/OwAkFBrVW0
         P0ic3iaDzYrHnbBll6mH6WqilPvtAtj5rLcU59jO5HSsd9rCZMisiM89kiTbecKZxnY8
         HlWY5LVjYVKcTXi2TUpJ/ZyHcsw6vg3fVU/qQHEf/KoCoq4B2EA2bwQhfBu/1JY0M/8c
         AMuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675706; x=1797280506;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zntmF05Fe1jF1bwi2sDteze8c47EUdDn9S/I/cb36Iw=;
        b=POmQJzW8ngD8gUTeQWAlYivBj9hwNOfwWP3tOGL8sYuW1KCiVoTP7XF0X+JfPUrjMt
         VWkrDxsZGRoGef23Ya0uHorI6bRyxrRyw1+SucYTmeW2SQvxCbIZaNO71J3VCq5tcPsu
         TyrP/Ut5jjDXd3EnhnGIHZB6OwmUe6CrxNf3NR+nHE8IhV3y8QkGcvPl6VUt7WrdsUuG
         3YlckvpY99mwwXEYQP+h0ND3Qf+6DhxFk1LbsoucfDbok+xTVJtJVYNXoG8k7MvEx5xV
         ZgLywOzQM+xhkeDxCGCwv4+Q06pOoUoFOcExPqHxBNxaFh61NnDu/TT3auHwpEDPWOVU
         Q6dw==
X-Forwarded-Encrypted: i=1; AL+hErEP4qYZ7oQuk1OzM2QxmEC77fzTLkFg47HPUcgiRYTdIWKLGN2GF1i8TdUd6RCBipYc+r2KkbdbEbJL3OQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCm0RPfIPq344YmzPsmNVw2NQ6LFZLSOLuQGcu3L5BrzAWrZcv
	YTMUf9P9Z36SXx+/pFWQv2yebZq7V6g6O9C/rvgpcZd7+wCnaKlbSjXmH8Uo7aBf29ZQ6p344M+
	cAvG0
X-Gm-Gg: AZFdTZeDzXuuKs0ZPoTIDwUVZZzbGDdoc6LUZaxcTepXWPKslAlsF624YnkhhyGZssR
	8dQPwpCpdiVe66BatWg522ZeLx6llGPj1TGK3w8uW02IqC4wT5fr/LX1N6elm0sAouIm+bOtAgC
	P2kAK2QtMIQxsAQtyO61p7QjzpeI3a8Wa1fOvKKCGa3yZhfD8RensFedsLW1VHHhTtzxYQnw1MP
	yk2ZMoHIFUJk5tJdQv880jbm/L8tJmw9zbaKRbT+5sGLfUIFjbIgl7CxpO9lemcJEX+DffpDZz9
	Gges7PqfcC1nkmbh1Crua5zIQ/bJqd1qjZMr9Oxoc3DkHg+qawswZTYenuXEOd4yf6t4LGti3jL
	bbgPPWh1J7leG2Afbnx2bu8nuGkaQyGu7ponB2MHPavH72GQuAbCrkPi8Hh/YNLei3kPotBBsn0
	UwevcTC7fS9XUscgIj8o15jcOq0oPGIiJWsVK4AIU4+ZFBIrP4RnBe8775UwajFbc/YujkqrPel
	oQyN/rjgjuLA+1G0tg0MXvx6pPorQY8ph6HI7F0NjwnoMRyDvfb9/dyjSres6vggtG7WE8+LM4A
	2sl8Fa9fa56xNaW6oNHN4JnLJHCbwyD5wyiXsG+3K7qLlq8sqCJNhbuXGM6yqQr+APfE0eHibiu
	ySZA4YTnwNy5gyNL/WTCFIiAMAsrocQhNRbuPjVR5aUrlTI7X3QOKT5Hr2UEFK2IP5I5DlUeend
	0R71QtXUUQZXNdfj38/I5q
X-Received: by 2002:a05:690e:12c5:b0:677:d023:49e3 with SMTP id 956f58d0204a3-67f72430aa3mr6829447d50.65.1796675706317;
        Mon, 07 Dec 2026 12:35:06 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:e6ca:1dec:7395:65b5? ([2600:1700:6476:1430:e6ca:1dec:7395:65b5])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660869004sm50608897b3.10.2026.12.07.12.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:05 -0800 (PST)
Message-ID: <e8e2a29dbdfd93c7ad01f0ea1fe262567c97a0cd.camel@dubeyko.com>
Subject: Re: [PATCH 0/3] hfs: fix writes to b-tree nodes larger than a page
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Mar Dominguez <mar@talkjune.com>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 12:35:04 -0800
In-Reply-To: <13C30uJftWBGcsLXeedCzRVIfMjV8yaRbGM4@talkjune.com>
References: <MNEd8Lar2cPfPtaOkVL2PispJ3ysmgFipjnu@talkjune.com>
	 <e2914a3111777fbc7cabd6e4aa9ddb68f0418017.camel@dubeyko.com>
	 <13C30uJftWBGcsLXeedCzRVIfMjV8yaRbGM4@talkjune.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 22:22 +0000, Mar Dominguez wrote:
> On Fri, 2026-12-04 at 19:32 +0000, Viacheslav Dubeyko wrote:
> > Please, correct me if I wrong. Have you implemented support of node
> > size bigger than 512 bytes in HFS?
>=20
> No, patch 1 didn't add a new feature.=C2=A0 hfs_btree_open() has accepted
> any power-of-two node size since 2.6.12, and the read and node
> creation
> paths already loop over the pages of a node, so patch 1 only made the
> four write helpers do the same.
>=20
> [...]
> > So, we should support only 512 bytes node size. This a difference
> > between HFS and HFS+. HFS supports only 512 bytes b-tree nodes and
> > nodes share memory page. For the case of HFS+, b-tree node cannot
> > be
> > smaller than 4K, if I remember correctly. I assume that we could
> > have
> > issue in HFS b-tree nodes management code. But node size should be
> > 512
> > bytes always for the case of HFS.
>=20
> Agreed, thanks for the spec references.=C2=A0 I've sent a v2 that replace=
s
> the series with one patch: hfs_btree_open() now rejects any node size
> other than 512 bytes, for both the catalog and the extents tree.=C2=A0
> That
> also closes the out-of-bounds write on crafted images, since a 512-
> byte
> node never crosses a page boundary:
>=20
> https://lore.kernel.org/linux-fsdevel/cqBIXnOxXx3ey7plxkEtHUghzAOub4g70HW=
j@talkjune.com/
>=20
> v2 drops the KUnit patch, since its cases were for nodes larger than
> a
> page.=C2=A0 If you'd like KUnit tests for the write helpers on 512-byte
> nodes, I can send them as a separate patch.
>=20
>=20

I'd like to have the KUnit tests. So, please send the patch.

Thanks,
Slava.
