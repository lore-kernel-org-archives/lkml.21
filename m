Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840824;
	b=YC9tQSIOAPXCoGDNhTeEBCiYLIE9oGCEJ3stm5VL/WJincWatipnzpa4629wKgAUPGVE
	 gCrukyXpgDY4qKe69Iu90AM4rltuKRmO2lZ3Pcls40LpWwjFuBDCMbCg+lxqYhnm9t+6Q
	 YA6fYg4bq2cEtAkikFbSZ+edarSNDzBnSaTbbnqm4RyjY51dRTVxeW7+I6pyeH7ad0tWC
	 w0oSraOEbwYS1Cw7ISRBpDIxksC/cUF5ArbbP+wIBOSXlhEmOOBshjh5zyJZcMKgLYmcp
	 9PMx9/4mDOyImQ//m+SzRMNzHbTu1IHOO3LDPoOI05/VWwTAWLHxzrwsu0Giz1kml3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=43F+BWePpe5G4mJhIqHSuCgZLXO2bK4PR5P4sEO8M4M=;
	b=HVrXok5+EET1yAuH2l5p1yfdtHGt1I6kltspQoC3dtEH7Ta1X3jpqUJA9S8UpRvEDHic
	 CCajbo2Xjp22UNIgCwQLeaMBSL1skK1pi4OYFe54Jtyzq/iKIe1RAUgn1BkrJsZR8MIVY
	 KklUquhlY/tB/4eOrqC0y+cw2Zx4Wch0l7P/SRwyj7ONj9zs8Cgi9WgJe8jUMaH+WfuuG
	 9doE/affT0qmXTESFR98a4ge2xh72rHiEgVhG3G+AaBDnoRq6+dkOy/5uqxkuatNLTtsh
	 ojRTqK8SW/vWRzwee0hOP5qVtIbfjmoipw8KCvnuZ64w1ZHr20ufdjXDKl3aTsRTfSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Cmuhee/S";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8F3606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D8F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cmuhee/S
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67be9601f31so1062026d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:27:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796840823; cv=none;
        d=google.com; s=arc-20260327;
        b=fPPO49vuk2YxZakWRUJllSJDV8IzyApq/pmYv2POvABCE70s9a2raQD+qo6UBvsvGN
         Y460nhqbsnc7nRDAc95nvulwWKeSMdMOnJ4U2/x3Cl9P5IhlH+vRe3AwzfCLeMej2mNp
         ccRAHSHXTHcuD51e2vkQj4kpQIBqk3lV23+k72sCm6keIpuz6fSuooUAfsWf+ZBIfupY
         Uvsa5CQyq/IIHYhDknaFjuJrcQZ4ceDVe93G9+7UeTy6fLVTchh+Yyo5uH+kEsTTX2Y1
         qZnIkUJFDnzKmLnUH7jJXAMBCyOg9KfnamnqUTt5VrZwqGtTMAYjD7oLt8d445iCwM8k
         Dm/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=43F+BWePpe5G4mJhIqHSuCgZLXO2bK4PR5P4sEO8M4M=;
        fh=rupSM8+EzGsw1IDAC5K/dVpy9QdLLF658cCA+F/Zrwg=;
        b=pqwL4bPxuUTOmYeoPS/3WPUunuH6HIjpuo17J+R7MY3F5N5MMMso+r7mRIDTYDkhu6
         VUCBwsK+1WrMXYXmDqa131fJklNp+5Kopf+1WK63TpFzuDsv9p0kBAvTUZGgpRolA/No
         HlrumC42zerBw1PRSBo05WKr5RChF9E7K8hseHYItScYz502poLRpB/vJOtbypYtZiu/
         D68gVN3CBb9UbKy/0evqsTIxGPK4trxnv5jr74sTIx7urRg+m24kBFHnmdKWVzXgN9pd
         c2OvyjIcBAM7/6D+Un7x5DsbQxIInWCKmVqGMU8M1nwwyTlkCN0Ns81z70a/nWpAl8Gm
         76yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840823; x=1797445623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=43F+BWePpe5G4mJhIqHSuCgZLXO2bK4PR5P4sEO8M4M=;
        b=Cmuhee/SRZmpabagF402QM8BNB1dJe5KQ36SUbY/Oh35K7YdqyUhxbzgcqmbRwdTQJ
         PMjDANOHqc5yZjYR/M/jJezEIqsu56jdNOddVvT7z9Em24/jHvSftS7Ib8yglEafFX5X
         VLh9qTFxpQi2nwH6vohh+zvE12c5vHbMfB+bKMNWR2h5Vm1hb4yzXIHale1ls4HrNz8X
         B4iHhchsPL95nfDle6BVAATC8ZNx0n+bKstbIG8kqL+kzoPVn0LN/SDEukrX7osAimSw
         uPFVinX2f9JKEX0ba5hT85djWhtNlsExAKUXfxCUG+PMvUpd0iRhvL6b9w52EeI4sIsv
         bgqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840823; x=1797445623;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43F+BWePpe5G4mJhIqHSuCgZLXO2bK4PR5P4sEO8M4M=;
        b=EV3euVoERJaEJI1IBdCyxz/qiwJHBO5MYNAbsnsICDS74dk/Q+GzWV+DTO7OQIywgA
         UWg0u2t1UyjToqI9njqs45LX/7mLx7xm8mu3h17cB5WONbT68xGXBadpfVplXUWSxjmp
         G6yMabJX+P0DKoKr0yls3qxKf5v2JSGJQ9f6OmBzuM/0zCebzpgXEF5KaXzygtdCiOGM
         EZ5Z02c9FrbSL+SomJLvYCQCaqK9oxvbyoFpXV+xaYI610uyEagXODJEWMB1NbG9mpGE
         ZbBONKfJJj8wzuQH7XA2lzilqCk/1B7iN37OIuV2tKz8AeYOsxbYVXPGruR344zEv8TH
         HQmQ==
X-Forwarded-Encrypted: i=1; AL+hErFY2e9oTIAbvA6bhusxJNJ1Sn6slaq3to8fCZ0QE6V9du97YgT2CmHtMbZ0pV7WLNnVO+9e9pWOPPgRhN8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aIUwovrkdTBQ+el8Mh4HiXcT3n6kE9zVvU7/KuRDLeYu/ndKX
	UiBpnb7ZnN2Wuok0TpBvSZMRoqiRlzoqXGiRfDuzkizfxYuAarmsr7ft7naH7+3foIzZ5T0zmpD
	yGjmUwTY9WHoBi+JVN57h11NAdCpNxpY=
X-Gm-Gg: AZFdTZecRzXBeZ1BZQVt95TIKAi8PLiyRV3UAiyAdjkyjMIxYrIn/p7H1ui8nF1tOgX
	BWx0DiGhLeyYshgXXhF8C4ZlEOCZfS7wszYdHZTqr5Acst1k9fgE8mMrnc5DJaCJSamuWan1cOI
	082r/4p6PMha/VofWkQBwluiCf/8YzQLDduvCEDzXI+fky6TupdVYFn2G20M7wcUP/Vgc1o/R5N
	YfA/mtVYDWte6OWF0k2SXj0bvTB9M5YPibM2fKVa36xsbuoAbq1EPT6RlbMevMZiOFty5iTjYLW
	WZcay83xw55Ykgho7j2gO6Wy2R/h7yIl2vc8WBMfICAPUUD42dmS/XWez3BngI80wiyyBqbO11f
	iMaJApXtcix7oeSgotyaHkDxY+RaIfsZoJygg2QhxkdTIyXCXF7vwWaCzMT6gZVF82Y2rKmf4sq
	mhG4Imr2eRzzY=
X-Received: by 2002:a05:690e:1c1a:b0:67d:e7da:4e3 with SMTP id
 956f58d0204a3-6802da58a76mr1395216d50.25.1796840823235; Wed, 09 Dec 2026
 10:27:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-4-cb6b2be5e5db@gmail.com> <58fc373a-a6e2-47ac-ad10-3249d86593df@gmail.com>
In-Reply-To: <58fc373a-a6e2-47ac-ad10-3249d86593df@gmail.com>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Thu, 10 Dec 2026 03:26:52 +0900
X-Gm-Features: Aa3M54pPrsfjmGInF5VXv9TKq2GGKUQ2MHHDMKII9pK3O9B9oxyecDLtUOoBMf4
Message-ID: <CABFDxMHdQYUq_pmC8QBSiGaRRoxTcW-By80mU7q-SpnQjzWAwQ@mail.gmail.com>
Subject: Re: [PATCH RESEND v2 4/4] lib/tests/slub_kunit: add a test case for kvrealloc()
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
	David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=EB=85=84 12=EC=9B=94 9=EC=9D=BC (=EC=88=98) =EC=98=A4=ED=9B=84 5:58, J=
ose A. Perez de Azpillaga <azpijr@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=
=84=B1:
>
> On 12/8/26 5:58 PM, Sang-Heon Jeon wrote:
> > Add a test case that kvrealloc() zeroes the bytes beyond the requested
> > size when it falls back to kvmalloc() with __GFP_ZERO.
> >
> > Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
>
> nit bellow but either way:
>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
>
> [snip]
>
> > +     p =3D kvrealloc(p, KMALLOC_MAX_SIZE + 1, GFP_KERNEL | __GFP_ZERO)=
;
> > +     for (i =3D 48; i < 64; i++)
> > +             KUNIT_EXPECT_EQ(test, p[i], 0);
>
> nit: maybe a KUNIT_ASSERT_NOT_NULL() before the loop?

No problem. That should silence sashiko as well.

Thanks for reviewing.

> --
> cheers,
> jose a. p-a

Best regards,
Sang-Heon Jeon.
