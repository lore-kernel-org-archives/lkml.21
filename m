Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797102854;
	b=eClQ+xBH2l56gdwA2NPnUPQ5T5WqunaLQY2nF7IlIrbri8XL/0a44rQMqm1V9afmfJ6R
	 4mRzXKMHe/PqKFZj8GcpH/qon8iwG/NbwS9yC6fXnk5LN2Ef62+wwoTW9yIG886HsBBEd
	 Sq9DjkYcJXZUihCLcRovv1hj8QQ1CL7IlIwb0+2XfMHwwQBvDOQTuEeNI0dlGt1hOyAOr
	 V5uVBkn0jNXB2y2WjzuewbmZibC4//5ro7G0Lb2Gsf+/DCfXIzRfyCigT+7XYZRP4Jp3Y
	 i1yd8/pz8N9j56DhHJw3xTgNtKZ+11abSNBtVOdMuYRukVu6WJnfl2H9ZtMBYSnZiMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Dq1srT/ER+oSsY2oNEEwtBu9InLbnUTB2xsxurzJPMU=;
	b=gUsjuXJGs9f7lGKiVjTIzg3TneJp9MxvPPYmPmpvR1kO/fzma7gv/jqV5E44OYDU6QHC
	 tmOMqHcH7s/3813jgXZWs5nZ7OWanl9ID+rY+wm5luUZ8TJ2ARzkl70R1b7Re7L0fhXzM
	 DRV8IqBlgveJF85GjjgJ+PK0UgMYcXZQ4y38LIruRwe09WWsQ+e1kjVlxeCg4H5bPKvrY
	 7noDu7GXDqN65hH6rj5Hq2mJlYhnrB8fIiX17M/cS3jqJsK/DVXEWUlAx47ixPEUVuW9s
	 vgqC2TQld+RsatKLHwkTA54siZ7yoImPKPUACpkulK3bvkMMlGkib4kInEDu/D5ZDug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NXT/ktFr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A233606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A233606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXT/ktFr
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67dabd38cdfso1792840d50.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:14:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797102853; cv=none;
        d=google.com; s=arc-20260327;
        b=JTbjr/5aRf6ylvrjpL6BKWvoUKXB9XyZDgp9x7TxX824PronlkhXP5vCWsTCaTTZUq
         /BHbhwtdv9EaVqD2hRY5792zzIPJqMoeCqSizRLCvKdcZX3M/TT+N2egRtukkd5dr8AW
         z0SCDbtNsGoaNEbpBo13os7VH2TBAjXM7wetN6uQcYds4leVIRXft5HRi+YuAVzYWes/
         6x0cqOMqJzCCwqYcMVXXtG5Xg53v+Bpd3dNniyjOA/t86NRqpzZ6YncGTEnMX/1pZL2z
         yrl22YMgYdrcJKihR01cg+ZqSpJw1pnyl/3N6UCf1QrdB28aBu7h3zmw3lOS1b2lCxyW
         xz6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Dq1srT/ER+oSsY2oNEEwtBu9InLbnUTB2xsxurzJPMU=;
        fh=V8CDiYdyctwYRbeok/c9ed9lg5/OPaVMNucnjoTjJqM=;
        b=bCCRu/QeMIPOi2HPmyB0KXVQLzE7CYHzILAKDZ4OAPQc3pT/H49GD5BtlWFiqiRbNZ
         Zgg4w9ktGcCJ9D+KaeIHdvrvw8VDsj9rm9NFhDFOaonxPD8ACItStI8cVflOUCYGvdY4
         822rDWPfULwWv7uJXW4JuxLmNhg6473Ic2G7uYJT5tkOgelkeTmLW5/al0IcsFzjFzBd
         +IYFCndIgqDQIFaBePlHKd5ApfVWmNo5gaSWO3KPFjGSw625N5KUMM4MmIu2CnV4gxR5
         rW2dJYWxSEqv1Ffks9vOUbmhOOrztWtbxOlQEuv07FY4iaA+6qNaNH9d24Fc6WcZGEMI
         NMuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102853; x=1797707653; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dq1srT/ER+oSsY2oNEEwtBu9InLbnUTB2xsxurzJPMU=;
        b=NXT/ktFrkqLJZZA0YmLNOG787APNnreS0uHssBJKcAsDo73OoHR0tnovDjj3BD09vZ
         wDY1V5urZr9yC38bbmg5DjtdgowHXHCVKV3GDORI1X/+YiEtXR9HdCSxLZMinsahD2gI
         1Lv6aKoZH5J1rrjP9poWr+iEdS7P3KSjljnstIwfof0awzac+bdOApAh1Y9rZs5uC/Lo
         x9UlCN2uHJccMZ9sVH8wakOQnJWmB91Np+I6X/oEmmOXRWC+6f7H6xKau3Wiq8eN6xYy
         RrdnSShAV6FuA6pltyHRszMj1DSd3zJHj4OqgUJcduLxO2eomI9wpb8maFxBKfEELyKE
         BNkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102853; x=1797707653;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dq1srT/ER+oSsY2oNEEwtBu9InLbnUTB2xsxurzJPMU=;
        b=ILuv0beGYwvrnG2KUSVs78T5hiwu8Y6102yfIa0yDCJxIv/AGi/92dOMlRqctpM3gv
         MDckPGAe6JcJOVhw6Rr5v4qdFiq4CG+hvHylj7MB+XebtMsXdUXNqx74lzGnNbGhyAEU
         7l+G9yZ8aq76EHC0CHYZK5BHPaTwLzrVtv6QGor1Dn0t1M782cDVaXjYU4y5bcRbOcdU
         8RtjI0j4ALgpgk4MCK7jKfxA3FPXl8cR+C9PSC09VI76VfyXNuOO3T70h3Mfclo3yzRC
         pcJPtouKzjBNfx70pgcbOsAkpTQu+mjeQPuFGTzua3HkAA36OfW5TFyIT5KVNcnvEUpm
         mRBA==
X-Forwarded-Encrypted: i=1; AL+hErGMnCs1ARszEc9+55rlGrgUmB5TJrI5QyXG4BF/RO9UelGvmIUypYHnMB8GAwCdunefJtR3TLrCuUTXqSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEqnuM0bMYw3wMc7cR7w8UPhmwz62pCXRO61UgQEPwGz+YSbA9
	tOJt5Ha/WDas6Oy+MMur4YZVDM2p5M3E70vOy8NnYvogE7YvsgBBJV+4I4VXXCqjWmeawvObN6F
	R1hH5cOZ3jTQgLDiMdssenMMYT38GwQs=
X-Gm-Gg: AZFdTZe6RJXXrNs+WsmjkBiNBnK6ADtsePA23t8k6l9lyNpRDfy0+dbXbiULOxXPRVT
	KriRcX3S7XHahheKiK1CHgBWiSEiYPPctCWiZJg55dbLMId0o5BC4NZIS+BIVrFZLlE85rdF96d
	pkOCwOmzwotA5a0M2klueDcDctph8NKF2RVhi26nnrFmPiPIJ0z5WL/gslm1XV6lVHNqQdMHP0R
	pGpeiSnlvl0ZODq0gtfmCJ7GH8nwFLfT2GBt4uMiEYXnkvJys7TMIl+pt2qDiWFQ+b8IDhhhSyD
	hQ1eeE4akrGhvyCf4KwewahKF58m4v8X2nKZrdsJkQttbXWGG5/jctBoWn68cU1g28DZs2b9JiF
	mivPz1OgRwNgj9OOYpA21JLWW2mNS5N8MXyrBo3hO0QWR+5bqEe6EIfJOKfyKU3YXpD9Vf6mfqQ
	==
X-Received: by 2002:a05:690e:484e:b0:67d:e6f2:bcec with SMTP id
 956f58d0204a3-6806456b2fcmr370853d50.103.1797102853198; Sat, 12 Dec 2026
 11:14:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com> <8f8eefc0-c6af-4c16-bea9-76b761933f2e@yahoo.com>
In-Reply-To: <8f8eefc0-c6af-4c16-bea9-76b761933f2e@yahoo.com>
From: Gustavo Foletto Mora <gusfmora@gmail.com>
Date: Sat, 12 Dec 2026 16:14:02 -0300
X-Gm-Features: Aa3M54qW6MTEIYyqjr31TCVkYW_NUpWnRsQzZxho9QvyWMd8hrL8NONShVzN5m0
Message-ID: <CAK+kzgy3=O=rMMTp2KC2FBOrg80kKreACQgCLCU8k-CLsvFDdQ@mail.gmail.com>
Subject: Re: [PATCH net-next v23 10/15] net: dsa: realtek: rtl8365mb: add
 family D SDS13 PCS support
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	alvin.sipraga@analog.com, kuncy7@gmail.com, fabianotassotti@gmail.com, 
	gabonpivovich@gmail.com, contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 12:32, Mieczyslaw Nalewaj <namiltd@yahoo.com> wrote:
> Extend the existing RTL8367S SGMII/HSGMII PCS implementation in this
> driver for family D switches, [...]

Tested on a TP-Link EX511 v2 (RTL8367S-VB, CPU port 6 over SGMII at 1G
to an IPQ5018), with v23 applied to OpenWrt's 6.18.44, loopback cables
between user ports and hosts in network namespaces on the board. All 68
tests passed.

The SerDes CPU port came up at 1G (MAC6 force 0x12C6 = 0x0016) with no
driver warnings, through the SDS indirect access now serialized under
map_lock. 20000 full-size pings between two hosts on the board, through
the CPU port and two loopback cables, saw no errors on any port.

Full results:
https://github.com/gusfm/ex511-hwtest/blob/177154d89735290a69ec615484020fe3bb603f98/results/v23/results.md

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
