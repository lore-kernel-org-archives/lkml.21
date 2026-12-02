Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796224736;
	b=urLC8Mw2ePcbTwOt7u6uCPftLlp3Vy1bhyIsKTMJwDvGYllGsAA/TViUGLr0/EZ1GUlw
	 uQJNHLMg3c5sw5dr8cSrEhHKOuMPBmzC+g7wtMAnwauQErp43k7MOKDwFrWltNkp5ZHyU
	 J2eXL2lC3/tXdt+QG4nTJQl5fpXmkLbkDjB98lnuxP0rR0B8hM76O8fZVr/0sQEaj21/T
	 rL0/8n+vM9kwyKPYFT3F216+058ADVWTycy412OItQNxztyEkxjYr48KSX0T8tLRsmUwo
	 9JWhBAGbOIbHtxDZfSqboS1eFuxAoHr8/zVfAyS6ylBcJ5wOXxqfIpyhYpoaaQvIMOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
	b=RB9vVVZdXg6jqYLzv6xcJZ2W2jrMyCJOHLVgCElulvkIm34/IepallO0/ujrk8VAopdc
	 S68RjX9dMrX5e2wfWk6dyqK41H4KvqOd6iQUdHfcx1stoYTGhgF/XPn+MmIdp+FUkBbGn
	 XTRcwvnDxfnp57c2yVkpWOWZhBTqS0n7PmxI3tmG9A6jEVMmNGWrpxjeJcDArkkpo7QZB
	 l4O1DVBF82R48KtjlLixxBobtit3fX83O1EG+2n+GNPP52O1Qm08X6YhhZ1/jd0AhdDEL
	 Azp13CEa24Uis3mdAWUDmcOwnmzAWqWipWGuHUMUBQiuai4r2w45wKklSvp2EuMSw2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyN1meaF;
	arc=fail smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581C9606A684
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 581C9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyN1meaF
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94965745d92so1287448085a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796224735; cv=none;
        d=google.com; s=arc-20260327;
        b=ogQjaDCGmlAffbONaw50slk+4FOUFxOYTsSAzmCYxTqSmeVZ8/kpRmiPwZvxAcJNb1
         am41rqbZU2TNuMBPJVuN+dcAK3awrc2GykWJvoC9CZNznKBPRDvnEaMfNVlnXvM9CrRN
         R0IlPQyEBc8pqN3g2nxX5L5clePSvRubOkIJIR/yeszwvDqgA9HUb5flucZXr+1yboP6
         USCHTDtWDdl0xC/fl9i4ksKM67AincCbbfL06PNnIUmJggJ8uY8o7cJHKKBoVC8vxeH+
         QpXS8h+yYMf1n/vJajoVnCa903mU5DtyY4oKSMbJ7B/DEIUfckkPe6Yc/YQ/mCdJGWHy
         vzPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
        fh=DL20TJw9j9urcSYZMxkVEOhDNLFQOoKRKsd/e1zCUek=;
        b=pBvJxQ+2o9aqnG2uQqN7ot7QAESQTAVJzaGspc8a6Wz+BqL0FMWlHHCyXmzVCmshXi
         tilBHeDQiAFug7p/GBficCtwhtaMUTdttche08DIgHDATC1Jw8KyEPzzmwOF7eS8N39s
         b0Crecuz6khxSnOYNR1hWollYHtJYG8xjunXKEtNo3VfJ4AHz6wLSdUGWfRiZIXnjVeB
         cFphjR8L88bm3sGK71KcJ3F9kb7DlBm/1YZxd2i87SAa2he/KAVwBmdO9sGD1ZPYB9bh
         CDmPQ+bJkEYeUnVIsGNE1ZrgYV87Ohk7YyiUGvIs0EA/fxbwVqgTLiuQQEa8ZB3arnX+
         /Obw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224735; x=1796829535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
        b=JyN1meaFEYdekoxCT8sUj3JLDgGdTAjn0UD4al/TqyeZfoUbpZC6qoTrRmFTQ8+/vq
         uQ7kGmVux0Qic5hf/Tcus+xknFmwwqG+YceiOc+G+yo1ElBhNCec1n+9lr7bqvTOQWaM
         /gVTefgaxZJqd96La8Em2XyBo3A7ErWy1/6dsz6z8w05Ou08fKYeT+8ySeYOwWVOmZwI
         ina1SXvBNmosrxlalTxDj8IyKadsJd+0OBDVHGwAfz+m/QV2JSCXcQlYf+QSGAsewJnH
         95xg/xLyytvNOTpA6fJ181oBUhx/aGlNq9cMT4NUALmMlcabGBTwPS/T0XWFPTDLytVt
         4ATQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224735; x=1796829535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
        b=qoLp3SsAuDDiLnGpNbGxSNrUJOy//U+noMmBa2fr3QqaVdxtiayiptO5cqMtUduNgW
         ywoVEoHs6ddoRLMWnDxQ8Y34fO5oAzXm/VUOeSy0V/SSrgV7BAuH4ddfqF+xLgTrv7V5
         RB2Pk3ORAY6O8/9V1jOEEWyDpgGIqJcl5Ss+y8N5kiMLU5LpPGztEQEehectg1QAQ/9F
         8p9UoueQVmajxE8FSnzWf6/25Ay1g0gTbeHANkbeHHLKeKWzzdTlauHH4vfjjKHcUQkc
         va82qDsQRf+Ug/XoxiVT2UW5cqMZgTVFsg+PTFmrb5BGAvCG4hc1kQO5KDNQsTg8Zm/i
         3bbw==
X-Forwarded-Encrypted: i=1; AL+hErGmoimwuNF44nHQc/LNg+PqgDmwPjmkmXSrr8inQXvb+cIe/jEE0OmxkQtvOGfwprQcIpax2wMlVRb98uQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uXxtzz63jsoNszDqqb46D2yrsq4PVQfZpvF+CLR7A702umPGQ
	cK5CA5+Plz8LECg0V5zMcOcsKA/wY59Su6RZxXjUDzfsRDhyLvBv+67EDwoBQjvu1PuGhqAs4kU
	4Ez3H9PBNprBWJyrL9VxjnsonGmkVCdw=
X-Gm-Gg: AZFdTZfSKE2J6qId4QzUWQTgwt/yLG0vEkDN9SaaNFdm3OELBa6M4nQTDxycBNmZ4WB
	uCXMVsvojvQSYWT2g7FQBrzMA/qFxjCFKQ2tmCsjp2sXiJ2ZDqDu2b5Ixndh4SiGC2uO61Uyafs
	oVJenLlP/BR0c542puslfrtFdBUmUqq2ZU818gpZv/8GDfxXrd4JM+NLTfTOthiKllqFdXA6ppL
	mIEqNobLqLR7CtaeigbSvMUz1bpMBg4HR6L5DY7j793+/SuAqXVZQvCsb6Aauo5KCS2qeJzkV0b
	8cr7UbQrdHS3LYH+GNz4Ek50IKB4x1PJ/b7r56BIWPVGHWRIv/IBcSSdptF/Lae5wRC7wr1V7Pt
	WVrHFw+Va8Cw5frYPcHUyp/xyNNUsxqs3wzMFWbVzp0ojBI1X0tgThcpoWW6fMf2yRxjU/jb0jT
	RTsZBWWMQUIPM=
X-Received: by 2002:a05:620a:40c2:b0:949:5db7:b32a with SMTP id
 af79cd13be357-949ba9be85fmr7395258785a.43.1796224735428; Wed, 02 Dec 2026
 07:18:55 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 10:18:54 -0500
From: thanhnguyentuan2007@gmail.com
In-Reply-To: <46018d9e-df6c-499c-adbb-4de10edc8806@acm.org>
References: <20261202041507.603-1-thanhnguyentuan2007@gmail.com> <46018d9e-df6c-499c-adbb-4de10edc8806@acm.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 10:18:54 -0500
X-Gm-Features: Aa3M54pULijQ6pC4Rbj0yt-yRP2HCr0nunv3l445GPz22V19Z4KupPAY4-gIHro
Message-ID: <CADjmwVVbxqiZg1eQcCVfhDSJ6u+df9q13TRQpMACfNYPdR3FRw@mail.gmail.com>
Subject: Re: [PATCH] sbitmap: reset alloc_hint to NULL after freeing
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
	linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bart,

Thanks for pointing this out. Your patch is indeed more complete =E2=80=94 =
I
missed the dangling sbq->ws in sbitmap_queue_free() and the
init_alloc_hint() failure path. I hadn't seen your patch before
sending mine.

I'll drop my patch.

Thanks,
Thanh

On Wed, 2 Dec 2026 07:02:33 -0800, Bart Van Assche <bvanassche@acm.org> wro=
te:
> On 12/1/26 8:15 PM, Thanh Nguyen wrote:
> > diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
> > index cc7ad189c..620480e33 100644
> > --- a/include/linux/sbitmap.h
> > +++ b/include/linux/sbitmap.h
> > @@ -185,6 +185,7 @@ static inline unsigned int __map_depth(const struct=
 sbitmap *sb, int index)
> >   static inline void sbitmap_free(struct sbitmap *sb)
> >   {
> >   	free_percpu(sb->alloc_hint);
> > +	sb->alloc_hint =3D NULL;
> >   	kvfree(sb->map);
> >   	sb->map =3D NULL;
> >   }
> > diff --git a/lib/sbitmap.c b/lib/sbitmap.c
> > index 4d188d05d..59879e27d 100644
> > --- a/lib/sbitmap.c
> > +++ b/lib/sbitmap.c
> > @@ -119,6 +119,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned =
int depth, int shift,
> >
> >   	if (depth =3D=3D 0) {
> >   		sb->map =3D NULL;
> > +		sb->alloc_hint =3D NULL;
> >   		return 0;
> >   	}
> >
> > @@ -132,6 +133,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned =
int depth, int shift,
> >   	sb->map =3D kvzalloc_node(sb->map_nr * sizeof(*sb->map), flags, node=
);
> >   	if (!sb->map) {
> >   		free_percpu(sb->alloc_hint);
> > +		sb->alloc_hint =3D NULL;
> >   		return -ENOMEM;
> >   	}
> >
>
> This patch looks more complete to me:
> https://lore.kernel.org/linux-block/d8da37180d44f60c0d4345683bfa2e3a2cfb8=
335.1795999192.git.bvanassche@acm.org/
>
> Thanks,
>
> Bart.
