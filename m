Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198560;
	b=lRsG4BrNvPXLlUZ60g3DjeqSjAz96gaE7q1CkhsZzu9qNDNLtCfBRsRaqKY5h1aWe0M9
	 TSvFgH30cGMkOM9p6TowHN3N66pvnWB9T3IU/rHywuK4Of5VZ+0hgUbtpjigCwEDMrYbP
	 lTP+rM38i/eVBDGqZXWwPz3Fj/oQCRm0AkYfuibAASzQPxBhkL8lt27Dxv2mHRneZaYJI
	 nOedgr6VhTd/p17JoiZcuMjwJviM8wp0lA5Zp5FuiyrKPj6AuMuQF9sWL0Rh2pizt6g9W
	 cXSWrJVX9iPifTKUiqKBYyFJ8WR3jvPqeG07QkQ/BuLWfYlNqSleWXqATGTW5OMe3Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=RVA0rxhpPtuUTQpGbd3QA3kIWoxQ0WzFgCUHOqg75Yg=;
	b=Ug8iJIhABzjybSjx0tOJY9GCBmxfoD5kztfODddUeojJ4WFcbsV9tFBmMsMBljqS440F
	 yisflXElqC4QwLFGDj+jmMSqRcsIh2AUFn47jLfzglNMGLJxJh0RdrZd2WdSi3maixIea
	 2i/vFo45KSSIqqc0TwE/olhM1L0HRG0IxTLuROJJdWEut0w0rjHRWIxjAtbof1nzpqTYO
	 UsjawJOr0qmO7Wk9ShcmCscwOHDTsnzrTWdmd2MwjGX7fBNqGNRQs4vjHVIhju9UGjhxT
	 JTU9GoR2xxGkGZy0E97WE2U62Qt0e7cMc7xHvm4s3AfVsBZlVmSJpbT1VBCD26iR+Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b="gyqa1k/9";
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE77D606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE77D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=gyqa1k/9
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so9640037a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796198558; x=1796803358; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RVA0rxhpPtuUTQpGbd3QA3kIWoxQ0WzFgCUHOqg75Yg=;
        b=gyqa1k/9qLXTG0hnLZDp0uEBK4ehJ+BmbeSyTXxgciPMcn4pn+SNWBHQ8qiWCmm66G
         oQoP33OM2q4KeRowN7xfenfdNXHqvTKnuzhHkqnkKunJnlCvKj92pNoJSIHUs53VmCzK
         a9SBiPQrsm3HlwE7p4pzcj/cAuPp/ATvWugbbv5U7tzFL7iVGxsfkiIidW/e7x+6Ognw
         StfN3ER3+UOzbIi6GaPUdsEfQj6DjzyHwktv9pROcLfhZTweU/WPjCl/1imkPWeo7vPh
         Pa9uOi9k1iR3VKbO1ilzERWGLku1KzuglPGUvdwBgJgTcJ/ngnOTTb8OFO5iNdjoeMBp
         bNSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198558; x=1796803358;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVA0rxhpPtuUTQpGbd3QA3kIWoxQ0WzFgCUHOqg75Yg=;
        b=T5EJVIfTyRydHTtihAIzyytMwHXVbWO4S1s5zPWo6k2eeW7IfRtCLaApMztr4wj1sF
         KbZ+C4CH5eJf6JiL459fEbCAkNF+srBzMC4x8c4gmHUDG5Pn2lK9ighTCeTNqnDJiINO
         Gp4UHXV5CW96mIyqFjjO8trWJbTZUWA2qhLBNVgtrSE8JuiAId/oQSPL+HVYWYME3NbA
         EftMaxDNkp0uI0BUwyPLYQ9DooSUYRsoQCKelOGS24i2uTHkck1r+0i0t89dzh79s8pt
         rwkZ13nthI+Vb8AjR+2pCb/mrULvrUbAWjckW4/KsWyu+CTLnswyIaTyEM6FOB2AvCzB
         A4Fg==
X-Gm-Message-State: APuU4Z8jev5l3r+xi6c4w+8rOcFsDgAU+XW3XOGor3sd8hGW5tveE1uj
	A/IE7KsclSBmrlyGQ7Avan4Y7scWRAWPZ72+F5kC7+xMiqGT3PmlcQEoSvf1vN+6K3Y=
X-Gm-Gg: AZFdTZdMpLIbg8cFqTrPZAZGeILhCGaC5UioQKLG518SyyqHzTFW9uNPsZmRytcRXpo
	KIzC7pXSj8jJ/dU3FUHypDfK+vMo0jymBxJ6RTllNES/N92YyKX5LKJVZ0k9vAu9wstXvWdskIq
	tIsd9G3AOd0uereBa91Jm+YR9WgHO4nagH1xrGfBNyovM5yYt0UYY2Y0U2vU35MxO6JGWQo2glM
	cC+wzJcpSMl1K9C671E59Cp8p4myac3RXZDkNVeA4vp2RPa6/gtjOf6sFQRia5ez6hhYRgICXIU
	C9/LXJiPaG/ymkuVXYQLW83LzmXIU8rPBVgl61fYHPp8FWm6nD52e/7y9u6RgOiQhNOf0zrNd0c
	P295FjbLmtJypDG4Z6owqU7iwBbcxOaGd0aYH/v3iz+dg18/YbHHjd5sk3rJKBhUQdmjtVsayD+
	3AVkdYrViOytALM5/hg7bKJJ87mwNMG74uq42tlHU7eUVwoB1xGDJ5Eb3VlROscW3d6HxyhjJ3h
	NtlgcweXI3yysmMnIls0yCBisNKpIq4M1s7v2n8xXmtqjQqu67o26FCxubrTPWRl3nxe4rPOwk9
	Io+/OQqW3kW0HaI+zcJNLNZ0mUZqYxCB/H/3jnlmJggv5lF8MzM2IrF8xsqlYeeSSGQOBlUpfp2
	0c7dmPkkuyKANeBc=
X-Received: by 2002:a05:6402:c521:20b0:6ba:a614:2fa6 with SMTP id 4fb4d7f45d1cf-6bb92479c87mr9209482a12.43.1796198557440;
        Wed, 02 Dec 2026 00:02:37 -0800 (PST)
Received: from somecomputer (85-127-104-29.dsl.dynamic.surfer.at. [85.127.104.29])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm77981858f8f.31.2026.12.02.00.02.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:02:37 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: David Woodhouse <dwmw2@infradead.org>,
 Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org,
 Haris Iqbal <haris.iqbal@linux.dev>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Tristan Madani <tristan@talencesecurity.com>,
 syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com,
 Tristan Madani <tristmd@gmail.com>
Subject:
 Re: [PATCH 2/3] jffs2: clean up xattr refs in jffs2_del_ino_cache instead of
 BUG_ON
Date: Wed, 02 Dec 2026 09:02:35 +0100
Message-ID: <GgsQSotOTt670iDuv3uaEA@sigma-star.at>
In-Reply-To: <6fd8cc9d-57e7-46ee-ba38-df4e8e3132dd@linux.dev>
References:
 <20260501110246.50647-1-tristmd@gmail.com>
 <5hmscKuSR3ughce1aoesBg@sigma-star.at>
 <6fd8cc9d-57e7-46ee-ba38-df4e8e3132dd@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On Mittwoch, 2. Dezember 2026 02:18 Haris Iqbal wrote:
> I was able to reproduce the above BUG_ON hit described.
>=20
> One alternate way to solve it would be to move the free into=20
> jffs2_do_clear_inode().
>=20
> diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
> index 1caabff9dc91..9ff780e5f65f 100644
> --- a/fs/jffs2/readinode.c
> +++ b/fs/jffs2/readinode.c
> @@ -1439,8 +1439,10 @@ void jffs2_do_clear_inode(struct jffs2_sb_info=20
> *c, struct jffs2_inode_info *f)
>=20
>          if (f->inocache && f->inocache->state !=3D INO_STATE_CHECKING) {
>                  jffs2_set_inocache_state(c, f->inocache,=20
> INO_STATE_CHECKEDABSENT);
> -               if (f->inocache->nodes =3D=3D (void *)f->inocache)
> +               if (f->inocache->nodes =3D=3D (void *)f->inocache) {
> +                       jffs2_xattr_free_inode(c, f->inocache);
>                          jffs2_del_ino_cache(c, f->inocache);
> +               }

This fixes the bug with a regular JFFS2, a crafted JFFS2 image
could still hit the BUG_ON().
On the other hand, I think it's okay that a crafted image
can trigger a BUG_ON().

Thanks,
//richard

=2D-=20
=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8Bsigma star gmbh | Eduard-Bodem=
=2DGasse 6, 6020 Innsbruck, AUT UID/VAT Nr:
ATU 66964118 | FN: 374287y


