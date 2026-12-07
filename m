Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=116.50.60.190
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796610360;
	b=IkYoMYwLLAmiwTu14qEEJ4Woi/l9zVQMvKEylaz21UOeSxMzNTdZDahjkaUBagh8cdBp
	 mvXtwMq3AEgED1X4nQCCcaKnhdP96YhFC6RChWZCgw9yhAMLh0PcexkmYx0tN7xHtv+j+
	 QUDsJMSNB+tJlbp5fFOtLR+KnbTG1QhwsSztcZN8AzniFxAoP79isTNmQqbmoiST6InIo
	 o9pkhz3bfj3kSPS8d0iztYxZMJ9vgTn1UTEoaFpPF+44tckOjP2SsrhSbZBj15QLSLwz2
	 2RCYxDeDuNkdaECqr2mz3As7y+Sf8r+OhEfhjPfsJjhgrcgGe9MJAlmYw1Ww3/koTDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610360;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-MailControlDKIMCheck:
	 X-Forcepoint-DLP-Email:X-MailControl-OutInfo:X-Scanned-By:
	 X-Mailcontrol-Refers-To:DKIM-Signature;
	bh=6HHzLJaChLX34gp2Ifxa1Un8KZsbWGbyw2A9Zw0utL4=;
	b=GBe5W9Bg3SlcwAfFGnPiYsbwNJiGfdZ9EnG4Em2KtU2kf0fQZnaEXPWpijYzkEidbAcr
	 v1xwTsGvhzXqvwwlygGQV3a4+BHb0G8cKqQdK/+yGeebrBKkZ42lCoy1ARbeiL7rgMvTg
	 e8tWfsOwCPJ5i65pMRKbM3/aA1nOlLvlZdtA/s/TzCHE+EBBkHkS0twW5CXpqPSJddX9i
	 hDCh5UsD4FYKS5bm75K824oa+2976MT4YfFzdRdxhHcITphy+7CDjScrWhObfOKmoVQih
	 gWkAscx0KzJMSkWSziOypYMl+rfBm/Zn1Tp03O7z/ap2CuBoDdCAeCW2e6FVP9BOFiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lycorp.co.jp;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=njIBXeM8;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=kWV5e0uq;
	arc=fail smtp.remote-ip=116.50.60.190
Received: from cluster-r.mailcontrol.com (cluster-r.mailcontrol.com [116.50.60.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0291606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0291606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=njIBXeM8;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=kWV5e0uq
Received: (from mailcontrol@localhost)
	by rly04r.srv.mailcontrol.com (MailControl) with ESMTP id 6B72Pms2357788
	for linux-kernel@vger.kernel.org; Mon, 7 Dec 2026 02:25:48 GMT
Received: from rly04r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B72Pf7o357100
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Mon, 07 Dec 2026 02:25:48 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly04r.srv.mailcontrol.com (MailControl) id 6B72Pf35357081
	for linux-kernel@vger.kernel.org; Mon, 7 Dec 2026 02:25:41 GMT
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by [10.82.0.114] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B72Pdxm356032
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Mon, 07 Dec 2026 02:25:41 +0000 (UTC)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1e7e3d078so17696605ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:25:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796610339; cv=none;
        d=google.com; s=arc-20260327;
        b=JbbAzPAPRnsdO5/2KnMIKcCcLF+R+qa2izXTzBJXTxE0ljzA/JU+17wOM7q6l+K0zk
         DKu1meAkX2mJSXn0F/Qe6m9Y6RuP+gPekxSyJuH1mZLQmKQR0z94EQ3iyXaGU85DIwqr
         Gzvdmv46UYo6jf2Z8u4P/bhKKSiM9qzWKTYTzob5O0hrBhB4LUz8veWOo3PgOcKWVbQh
         gcm+LXk3M39IHwPdJrcVhKoAkXWZ7C7zWPXbwVtcw41L7NK6RB6/9vM2d3OQpyZlqt0Y
         HkDRPOuyKuEvMEN+HjUrXODniHBvm/Rt51tjMfkt5K4kMADXR5Zy90YZK7DsQ0++FYkn
         8Njg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6HHzLJaChLX34gp2Ifxa1Un8KZsbWGbyw2A9Zw0utL4=;
        fh=pKL/r1697sguV/N5re36okwF9iIOroQMTUV0BeTONN0=;
        b=eW0ZQolj6/M9H8Yb5AS6auylzVoGMKzEAWXVqnUwZh7iGeP5tzwaY6zdQ5mKYGRpYk
         XYQeHyPUIPbftaVY0HKU1jBllmFn1OnOoN9xF5B+TmoEPP1w89XnrWyJ1mYbg0gZRoWk
         rLvce3oB2Vu9hqY0UdGwnjAF3WD0GYKyLmb1A3QVqx5CVzy/hlxzBVkB4gdFry+DGmxv
         C0scCRT91Dv9UUIURl7Gffrd+6hBQ4c0wspZ2uXKOUhnQkupO+Cxkeis2CA9FzUffd+B
         Rzt+OckTifwaGSbxC3wE4HN6ech38rchuA9RnbgjfbY8bAphKa4PeAEij0YNilJh2rD2
         WBEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lycorp.co.jp; s=google; t=1796610339; x=1797215139; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6HHzLJaChLX34gp2Ifxa1Un8KZsbWGbyw2A9Zw0utL4=;
        b=njIBXeM8Dw9MgPgdIy3kc+gZXOTuuA01jCW8rt8ekBuqE89LQOaTkpTQntwoRzY9tJ
         9/i22g4lyfcXDpXwxr9HiDXsUVeScDXqTblUASqqJLVqh76KCm9k9iGBNHSytzeG69Jj
         D2uc6uZ+IZKP3ERclKPfX7OYfbTtcuz+Zil1Y9xY4QyIpXpUolqJ2br2Kp/k7ii24t5W
         UEq9G0NhkzSLiQc0nXjSfMYzoCZJe2+egwFGBk12pabeCSTLiVKxFHmNRRg1lQuvrjvv
         lSx8a8bOdw17A58K1HchRSo/jxKrpLplwip+z7WXk/bvQCneENFKJrlJix7awp6Qix/m
         gMtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610339; x=1797215139;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6HHzLJaChLX34gp2Ifxa1Un8KZsbWGbyw2A9Zw0utL4=;
        b=XNv7oKxL3lcgHvlVZgp/2mBIxxG8xCzjVuZCg9HF/fhi0MMkzgX/kLnytVBB9NVnnO
         hfxNPfVFKMSsAe9Jsb0EMvkQun+TynjS8Rleo6bRvisrLek++2j3cuHip4X1Kwqn8okC
         8yC0UJradsaSfLmabtxRHHT8I5vut3wJAG3G62Qxtk10EDetCackEaW7hhHfs3nizh86
         7mO07JVxy7dP9uDBITYpTpVo1MyneLz7qs8KLwnb7zMC9ojgOgTrfF8eCnc0xVxguUBS
         c7XEfwWzyX79ydfflS//C1auSD2dyUAoPsccvTMhsL2b9A6DAptz0jOvA7URlqWkbCh4
         WWgg==
X-Forwarded-Encrypted: i=1; AL+hErEchHT5He5vxiubRU35zpD9lmV8/qUa4u13jysvtUQC/m46a0C6sHWi3RvKzARFA+HPf/MznuNfQdWI1hs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmd7kQ8rISZIAlcePqH58y3YWpk1Ck5spkWXKda6beROiKEC9d
	pMS1DSuJVP9kSM4bvkORLNr6Ed5j0kvilmzd++R5E5tOuLzMZ7bPehZRll+QZLg4Pi4oInryw66
	Oms8l3D2g8XyOvqUQY8pSzW+OztUK7AZJavz8tK5HgRxQq7Mop1cqjd8FbwqvbLLd/R9bLPJ4GI
	/XbL4vcHdq+G3qRSlbB7r9zE0EmLP5hFcMB2wGRsJ1EtUcNvXypQLQst78eA4RiSaNtkMukJEYi
	WTcqg==
X-Gm-Gg: AZFdTZcObfJtdwi8pP3MNwMdQMT00MRa929QGpCGrhatEkn1xLlKDqwiin/qNi6S5sv
	JyViFbVh6Idr1XkpLx/twLnKYHRoTnwdtQL372mGldbRRpSF7mTmEpTwtyEhvQlDNbQKrYAJOqj
	yMuW6q2uiOtsrSpUdGZ4ieD317alxUaXh1UP8rH6rRGB3bbYn60JFw7JiReyk=
X-Received: by 2002:a17:903:22c5:b0:2f1:2fce:ff4f with SMTP id d9443c01a7336-2f1ba12cf29mr94907565ad.16.1796610339032;
        Sun, 06 Dec 2026 18:25:39 -0800 (PST)
X-Received: by 2002:a17:903:22c5:b0:2f1:2fce:ff4f with SMTP id
 d9443c01a7336-2f1ba12cf29mr94907385ad.16.1796610338671; Sun, 06 Dec 2026
 18:25:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
 <DNCPTT3GRE9L.ZGSPTLDU3EQX@arkamax.eu>
In-Reply-To: <DNCPTT3GRE9L.ZGSPTLDU3EQX@arkamax.eu>
From: Kenta Akagi <kenta.akagi@lycorp.co.jp>
Date: Mon, 7 Dec 2026 11:25:27 +0900
X-Gm-Features: Aa3M54ogqxYPdVpOgf_V2aj7sz9gVYCMiKcGTgluo3hXJMVwe7RH42hxfQM2ihU
Message-ID: <CAHAfc0fDhutoShdoou3hkVaew_q8Xt9wrXsm8a3Q+AW3GiRKqA@mail.gmail.com>
Subject: Re: [PATCH 1/2] nvmet-tcp: match the MAXH2CDATA comment to its byte value
To: Maurizio Lombardi <mlombard@arkamax.eu>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
        linux-kernel@vger.kernel.org, gerencia@idkmanager.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MailControlDKIMCheck: cGFzcyBseWNvcnAuY28uanAgW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjYxMDM0ODpGUEtleTEucHJpdjosEX88S97wvaPYYfGAwbX7oxTzNeYj5+CUX/U7rR1Zls4E/pcDQWvXHnbJ3SvKyLBiabt6uzDIV6AI/nx9Pizjw0AZdTcBaTjuCLU9HdsVs6jeF+W22RczTqhE5/c9dmRMKDdqbTpQtMCVHglQQwuTPz24jvaA+JlfnMPs4Px7yLChdVqzFZKmJVU3ciNH2Vo5V+Gl1dRf+b6zcYX+LeYDxIcrxD2yPbahNziw/kMqkYvuaQvgQ+aiS15JcJuhr/arL4XeObvc6B3Jh2ok6efJLwNrxE4ReBmCut7EWX3kqYNSAVI0pkc/255WDC52sGXKti9PgmxzftxCSrm4Hwsl
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.214.198
X-Mailcontrol-Refers-To: 6B72Pf7o357100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=mime-version:references:in-reply-to:from:date:message-id:subject:to:cc:content-type:content-transfer-encoding; s=fpkey82084-1; bh=6HHzLJaChLX34gp2Ifxa1Un8KZsbWGbyw2A9Zw0utL4=; b=kWV5e0uq6uzXStfbNXSswmYkmva6u/gBVGZpS2ZaI7o35YOIxbuUeZiRlnjK7GRtjYUhMo0vYZ9JB3V9Dy6yv9hGY7O1f9FYAHAueRf3itki7B8fMqoOV6KljQ160j/Q+0Tthep0mfhPCWyEqGncJnWII44eFx59NDm8RQ7rP3K9ZPDGAiZdb4ZwDKs5I+LFonXahINKfJTuI0xlFZGPt6sRI1hPQkMXfOWlmWU3VzLi4x9lLkmhLZ2isAPYZoKEkevthQgnX+WkkxCoYjrdYvsF/Vntv3QWgG49APcOAKaa9OvNGwaL6IjWmrxZ5+s/U0AZcxQ7eutZRmYvJ8FYxA==

2026=E5=B9=B412=E6=9C=885=E6=97=A5(=E5=9C=9F) 19:09 Maurizio Lombardi :
>
> On Thu Dec 3, 2026 at 11:32 AM CET, Kenta Akagi wrote:
> > NVMET_TCP_MAXH2CDATA is 0x400000, or 4 MiB. Update its comment to match
> > the existing value. The constant and its users are unchanged.
> >
> > Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
> > ---
> >  drivers/nvme/target/tcp.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> > index 8a2e0e056131..c70804efb853 100644
> > --- a/drivers/nvme/target/tcp.c
> > +++ b/drivers/nvme/target/tcp.c
> > @@ -24,7 +24,7 @@
> >  #include "nvmet.h"
> >
> >  #define NVMET_TCP_DEF_INLINE_DATA_SIZE       (4 * PAGE_SIZE)
> > -#define NVMET_TCP_MAXH2CDATA         0x400000 /* 16M arbitrary limit *=
/
> > +#define NVMET_TCP_MAXH2CDATA         0x400000 /* 4 MiB arbitrary limit=
 */
> >  #define NVMET_TCP_BACKLOG 128
> >
> >  static int param_store_val(const char *str, int *val, int min, int max=
)
>
> Thanks for the patch,
>
> I would suggest to use SZ_4M:

Makes sense. Will send v2 with this included.


thanks,
akagi
