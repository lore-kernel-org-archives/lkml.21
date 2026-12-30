Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798665251;
	b=4Fwp7x24Y9VmV8NGRUX49Ld6BKqXaTAD5QC/TYLhtL9mvnxYUfpEApU1fmnQ0X20PBio
	 Ua2e5ipfXVEu3okHAKROdixSoTvYBc1Ops8Cwqs2F/K56CfsmzkDEUwzJVaKy28lIVYWX
	 9NxXOzpAS7vGuaiTHuXhNT7O3KNBQm7NudcLOxt/zhUATes4HfIfRkvsxQgJ/9Se9WrBQ
	 DLHiygDvCDt10HSaMlJMeqehS1SguEGsXBlRpnHSDXdP5Q+NRl7A90UWw7WxxIq2qHrlM
	 iEeYurgoEXZQpi2WPoizsUTkW51MV1OtRG8jBJUK87Rgkd0mjOoRFt7sD6k+CCwZigQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HAl/yhTNFEZaFqZnKU6J2vRlohrealJ1lFUDhXnDa0A=;
	b=KlZroMTT7p26O/9f6/7odqM9rHquLkgdYadXSptwRJ09eT20b2oPxH98aVLzVFWJyqyQ
	 uDMkIonB5iBR8RDxa3oHssaWscucxY6CuPkW9IgWfi/G2xAtJAhoo7y7bbpFlJTnP4bej
	 xEUac0xkgQzC0paSMtFUtmBEU7Ufv6Fn71gpx0SUgmOEawzPK0h251CseuiqjwOfIiFke
	 Pqw6Lr84Za3zoqizifM94IdG+t8/Dhg2MzqO+sctTM/27Xctba1hIid1NIHmFyEfsFGJ0
	 4akrjkWTvQTFHXTdg6nXcVnVRcTFHH0PnS5MCgDu46hv1/Mh037XhFgE0H9+diOOO3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=eb3mbZOf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CC6606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79CC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=eb3mbZOf
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so6653207a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:14:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798665245; cv=none;
        d=google.com; s=arc-20260327;
        b=QCy7hM7A5ag2gm7O23Ai7ynp7ldtdZstf1NA/Ur2SJgiZLtRnugy29a8PRkw5kV7Tw
         yTKJEiArvGs00NgwIyWGuWq1X1eQo/dyeSlLS9qM/XMYp+BvtJQLAotIWOi7U9un1d1U
         SfPhE93SmE7Ni2kA2MDZxRV52xP1h5Djsk13It8Jn6G5FdbAxXCePNv4HwUOJfHOat2h
         lCJbEMsAWD/lUfSU0G+3BEC6DmfvyExTJetTb+znyYrHHkZJbeXpFtxOx/227bK3aee1
         8/OOrlR8DZg7trnZuEyyABMvhrBFjRpbF3iHwqlmSmT6C5e6lcZ2Tr+6sz6cWHmYYtj8
         2o2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HAl/yhTNFEZaFqZnKU6J2vRlohrealJ1lFUDhXnDa0A=;
        fh=gRJYRrbwMfOOyCPQ8BnVfgJ0P/IGfONTxSdE3DpptuM=;
        b=dbWdOX94A5g40gjE3o0VUmMufOpcqjGr9l5WNXjo3yDIL0ijs8QdO6CC6UF8BbKkrn
         ns81TaFMhzguGIjs7beVUuvhiKyRbpR8lL/2eG5vybRMbRae8AVO+x6ElTF3Rfs7133S
         EceBFOG2/q7nLe1NjBlBYW2wnWPCeYIPt/WuibGlAgBzcKs3p3kC7Kjn+ZM8V7FftBu9
         QwxYoMgEkF5JOVRWixjR1GyzwJ6UnN/y6bs4TCHyBpQlrjoUj5iMmfvb9xjOP/4X635y
         Mn14IDguXdhFlb9jT5wrwyNiWm/fjscvvnuebbsRGnUc+j2A1VEXqNcrxu6s3InnUUXm
         n6OA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798665245; x=1799270045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HAl/yhTNFEZaFqZnKU6J2vRlohrealJ1lFUDhXnDa0A=;
        b=eb3mbZOfdMMSUk0SNgK9JQdh0ybeqDOCiMFnilgrIDjtZ15nW+iQAF0w9Nejx/K39v
         /cjxf3GQ2yU9T5CrIbJZjPFZqI4NtoXaLzwoqSoIOLuVZyzq74zCedGStYBt8pv26MYo
         v+WKpv20mdrwYwWy5ecbwAD+erMFPseW6vNSQRidFV3o/7O0CmpX0IHjKZDhaCNx11li
         JzPGhUqZDPAE3c45UUASRzfSERAE1YoEKsOehHqreQx2Q2fp50aX7DvfSMAdiUenrVRT
         6Sk1UCQW37iHJfF+j+971prJXFweImFokLDxktAQlvmYpCK3hoacS1oW0THhItyx3fHZ
         dPKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665245; x=1799270045;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HAl/yhTNFEZaFqZnKU6J2vRlohrealJ1lFUDhXnDa0A=;
        b=jVrkPxRQ9chI+dwEFPMxotL/jJtEEbqUH91kasVcBcGmY7+M+Z3GRSVEfaegcdmn2g
         WRjks0kbrUfK9SvvD3hNIZ7t/R/psDOKqBbZ+y6geno5IJK9i3bTlTnsSpO01YrekH/D
         yaU+G5tORlHtHS9IJJk51A4xVsflxF2OVrGqSODSQLt3kCVAC8XTWU/QvJBN8o1zMapG
         LOZSQFVQoSYRRwJYBq/SPFrb4TIZFfRofF+ZNlE5AukHFh3C3qfXXMf6277FUtkIeHOH
         fGZGTjAu9Tos0sEmRSp6iimvBrBYtoPzXP92bhRxgTyhPySsG9kX+iSXQqxaQw2WFT1X
         DBXw==
X-Forwarded-Encrypted: i=1; AL+hErEIrDdRcm6W2ora7uD2efttuiXeF1cKXyqYhWPzfDvETnrEENx7M9tr4oneOTHMhVS5gKz9s8UtYPJl5Dg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFvJywwhrpJtHYaXOH4T3bDtcy4Q2s1Qv9REgwxcF5/QVX4tXq
	IKXT77Xja8U0bWsuQGpY3Zz9bTUyyWjtvtuQfq7iqPfy+vfEQ7Fpp4pmIoHVB6aCJpfLP7iDoDj
	4Cf3QD9af0Pxriq1+fWYEsIuKIv1fsPq3lV7M/OelRv68Z2XNa/bNx6QU
X-Gm-Gg: AZFdTZffETfkysMOKPwvxaHlKJudxol8qbFG7/BkQO3cn07ZTNTiWSwK0RnfxWTWwoa
	qlh0/Bk3PsjV5h8PnZqG/LfMX85O77zm518SmaxuqST0PYwk32+MllLgluuYMkhpe1LLabob7Vq
	3SzafkzxPtg4c5+DT1P6DBsx8aBvBgGk11ZZo8RyjJR8u3YlM28Gah68K9G+uBs17Ldinm29WO/
	6vn1rPXTpNpVWECz4HJQuh3nNv5IH4T3OmoenFljILJN/2WCf6XvV62hJrTwoSwIRQZFWxePPpY
	ftR0bXuOizpKQLcdwi9PInYiiikShaN1CplvZHac74UacLQ/zP1rpi/qS25RqOYRxcWw3/8ibIu
	+lVeuuPxTNfoc6qfgxmp8LfPEgbVqiyw4RrzwsX9uOLkhCsJkhKle+tAUGuwC9K4y40AlK5jOnG
	CL/q0+wxSn13NZSX4MSLuqqbgZfG61RmCgLeV3kGCtzCwoUz8s
X-Received: by 2002:a05:6a21:8b07:b0:414:98ed:1100 with SMTP id
 adf61e73a8af0-430e02b1723mr25686511637.57.1798665244900; Wed, 30 Dec 2026
 13:14:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218071846.497170-1-xmei5@asu.edu> <20261228181028.072744b5@kernel.org>
In-Reply-To: <20261228181028.072744b5@kernel.org>
From: Xiang Mei <xmei5@asu.edu>
Date: Wed, 30 Dec 2026 14:13:53 -0700
X-Gm-Features: Aa3M54rH1Wqdq1HTLlOU_VRYXOscmYwBlXamQsx9vwngaRaUzC7AIXrN_apdjBs
Message-ID: <CAPpSM+TbbvC1Ar6y=9vMcQAqR+WDo5sp4M0feqPwkm=6O2uJGA@mail.gmail.com>
Subject: Re: [PATCH net] net: core: reject out-of-range mac_len in skb_mpls_push()
To: Jakub Kicinski <kuba@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	co+0c01f3aae4ccc28c@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 7:10=E2=80=AFPM Jakub Kicinski <kuba@kernel.org> wr=
ote:
>
> On Fri, 18 Dec 2026 00:18:46 -0700 Xiang Mei wrote:
> > Kyle Zeng's "net: preserve skb header offsets during headroom changes" =
[1]
> > fixes the same offset wrap, but only where an existing skb head is grow=
n;
> > skb_mpls_push() is untouched.  Here the headroom is reserved when the s=
kb
> > is first allocated, so those checks never run: with [1] applied and thi=
s
> > patch absent, the reproducer still hits the same out-of-bounds.  The tw=
o
> > are independent.
>
> IIUC we're working thru the headroom reservations and clamping them,
> so this fix is not needed. Please repost with a better explanation
> if I'm wrong.

You're right, it's not needed.

I retested with a9187d012cab ("netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM
in netlink policy") applied and my guard absent. That patch works.

Dropping this one. Thanks for the review.

Thanks,
Xiang


> --
> pw-bot: nap
