Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796475523;
	b=3H2hmV70i9GOGVh6Te6TFX6wYhB1VNqdIZQCWlTMamIqJ8ZAcBG6tp8IrkixrnrIGonI
	 SNdLIG5qKy1SCSfN2LF6Vxd/Ym6EbfNxZrexEzySUzOpF3bpsOgPORRwVd09P0guhGE/U
	 enlmGdl7oIo2RS7mgppJbx72kFgwSh2fX24HWU9Spnf1jDhf9Uc9KULX/jPz/OlF3uDWE
	 pEp2H2+mHJID5SX80nR/aOWrOFWHuwD10bPU3XmEgzTLZLkDbNaBB86CZdQV0VZH6HCqB
	 /WgQhxTxEv/vVtdz9K5/CQAC6THMal5wdN79PyaS6FCzDmCcfR6rCu4MfbnTiWyslZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vEqcil6MzdFzpffb7MvyRtgfwNqyzJZb3K7ES7Tv0uE=;
	b=bGRnruuURXRyB/UpQ8D/FMum6HV1TvXNxzsK07BRsIZxXjd/TlfUz4d6MRdIojY9Am2a
	 HdR4boD/6seajDhs4836dapmXsK/GyLVXbP/CjmolM7PIe7VHQoYMzW572L9W/4gc8Gwk
	 I+9T822MMy3OUFhE9984oo/pm5HpLKcp4Xd0cPQ8lV7+OavOQEvsZaTDFpUWczu8S41uO
	 Dnmiac82oe4V2tTgc6lLl/X6IEhlT8hPzubzgoEoBlg3SvoxdAbz183mZ4oZOrL3NOBDL
	 OuDFYW7qtKAOU6oZcfb94dV3mNJSlOeNYhTgwyjxYsi4YKQ38So+MdTQgrVwjVKXjrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXhi1fn1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E683606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E683606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXhi1fn1
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3130819c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 04:58:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796475522; cv=none;
        d=google.com; s=arc-20260327;
        b=aElfCmAenWD/WMjKovl9f55S+V1NyW4q8owT+P1FJaVJrUtxE/iehLBLwmyh9OXauq
         So18xZOmDzR9HwUkU4vPBK1h3rJb/rJ+kaaq45yYw5ClmNGo17/F0l/hJsWO4fPAt20u
         3//Naki9tm/3rXoWufplpVzw54xczVrwC/jhid4ArtL6oDIei5v/oCcFArbm3vwCFcBd
         h8ctKk2m50Ep6PZ3HDcByTsQNfCutC0xiMZy8tuiDbD6WaHM6sDKxCFF85/HkV+ZGjw5
         yXd2a6t5FDVmIwNSgHIXBc3pSX0x2OHzQRFbVCjZ5InOEZsEycSqpGffNetI3pc0NeLp
         84Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vEqcil6MzdFzpffb7MvyRtgfwNqyzJZb3K7ES7Tv0uE=;
        fh=/xL7rGt1P8Fp7Q7Xh6TXjjlQX2jqoYkSbB0LwmbrQAM=;
        b=OhNJIEjx/J2AOufEHAYXRbcMT/sSH/kcQZ6V1HP6yrL4m5g0smhhFs3vXmwCgsVYYy
         kM3srxheLYU74mQ4KxHDpsLD4brCqR3JvQvWlxdukGecd1mmYaGmtG2W5rJIGJ3jY0us
         j1MmGWUnT4dwnoPaxmHgx7NUjrH6HqwRBOT0oB94Q1VznsH03H7Pp0Zf2nfURxyGGOgA
         UhtkKLUx1OSwygqC5qAG1fhNsV52tjuOb8r41D06kc+z51z6DuvqLpBniebjrb8wl69d
         Em+3xP+hRyzZSFEVEXr8MHrY5PeCUXre9bgo+3YUuCb4NkVwqLNXNaGDdK+HxO3Q6z4c
         sOsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796475522; x=1797080322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vEqcil6MzdFzpffb7MvyRtgfwNqyzJZb3K7ES7Tv0uE=;
        b=tXhi1fn1A7wwATIMkYl24La8eJm+WZpTk9UvuhL9qKXk/NR/JRUYgc+GTtEskgBoul
         2bnLkv6RAmhhM36M583r/cz+/FsKNS5HflD5/QeLRK5MfIN4palt47Gws8AAH8iCg54g
         LkhA/rLp9ZjDtSPv/Nl0Q/UqiLL5sZn74BVLMaFx8fKa0dl3eF0RcZNbRxAHDQ6AS9Bz
         wVuw7N4BVYbgDGTUyegW72A07gmM/CaE7tguza1/H8+f2MfwMnsMId9h30ZhBnQCoAsv
         C0G61VkQOSi+QW9dnv90vjxc26AWxMga2D3ctrg+YiUPOyZtpiQQRudMWRmyPtGZtHgh
         AdNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796475522; x=1797080322;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vEqcil6MzdFzpffb7MvyRtgfwNqyzJZb3K7ES7Tv0uE=;
        b=SjigjYx/i5mmXjo1vgH4OV6FPVyDG7V2ZTM8zVuLB+yzbcfV5Jb0RJg+3kUxtbjQir
         U9/zDUj5wZL5tl75g/qL+42/DRmGBrq/Dhy/Y4o/vc8FPLbS2K73MSysgNo1BDKXo9Wb
         FOTciDha7rPJIOwmOmQ3GXS+OicObEbBPBAly0yvexos4b2pruRuBvYmX4XMaoFuv85m
         RugO9M5+jVqUtovVMq3WXTunya0MeVG+H3alb0/+MwB9AoPibc9WVX5cDpnrDQhSRhx8
         qUjXYSXKuaWiy8C7dY5bXFt8ryj0AcLiv/xTiyZxjYD3Ag8EXxrLeV7HSggQeVbda+w+
         qT5w==
X-Forwarded-Encrypted: i=1; AL+hErF2eLSHAo+HHFKBJ/bSihMDx3ZbLulbhxtgPlrVny/b9uVWWYg5wu+TH5l5nu6d9Fsh7oZEcau94TW+OE4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wQYyiZahaE24XhvLW8ieLmLlK9uoAsjruqLpPabTNZgfgY8F6
	gSzabpgxZG2l44/Lfb6Aqgle+Pq4CO8Wn6x4MZxkfdpnWa64PgrUTDUmwEDDB3R6lkxr+B+v2XZ
	6PT5EuBtaz4X+YYmFwgBJ+fg+Flsz6FA=
X-Gm-Gg: AZFdTZdiLCEkRxoo9Mxv6+nvXd38ReHvDzof5yg9FAmvI4NsVlsvZ+SuDq0qWolARKZ
	9hnxVnSpbs98Nh2UazV9j0LBeGnv7adQ0H+PQRfzbXFGwuA1A/1E4N5iZLXJAbKHC6bG5DdkueB
	xBa7FHKeUh2nuRmQNYLFjN14HZKLehWvmm/Qv5TqkZnskNvJ/FeEkg7tW0JTYi0Sf2h43FSyh7d
	6oyir2sf/JEPw60+k5xjt2Bg/1V9cHhlvaURmM+vONkbeKxrPq95eBZELljONm0yyYTwqopJ/q+
	qdYVJ/vprZUbv6ovesMruCHtpR6sPidoUV3vXdDiYPtPHbAE9npIEMBuqo3GKyxtznwsVukmfeS
	/Kc/NB+mr04p6QKkm+y7ByAzdEVvGk4sFEzrBIlQ=
X-Received: by 2002:a05:701b:4213:20b0:1b5:888a:a1a4 with SMTP id
 a92af1059eb24-1b5d70e42b3mr4946726c88.19.1796475521981; Sat, 05 Dec 2026
 04:58:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179630412330.565.9260762935217160800@gmail.com>
 <axKAfM1uEnYL5x_n@infradead.org> <179644866020.268.4885883217145755379@gmail.com>
 <axO3TkMoDOKFxWDm@cronus.toxiclabs.cc>
In-Reply-To: <axO3TkMoDOKFxWDm@cronus.toxiclabs.cc>
From: Zheng Shuhao <viennaoffh@gmail.com>
Date: Sat, 5 Dec 2026 20:58:32 +0800
X-Gm-Features: Aa3M54qy3e4LWxZnSY_DChAtn-nONjpjhScLcZyYgy8NeFzB98ZkOaxi4-PMScw
Message-ID: <CAK5gB1hZGSrmErgVwMVFTiQ9JfEmDGv-JUJgTZjPHOUG5-bjnw@mail.gmail.com>
Subject: Re: [PATCH v3] xfs: fix slab-use-after-free in xrep_newbt_free()
To: Carlos Maiolino <cem@kernel.org>
Cc: hch@infradead.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	djwong@kernel.org, hemanth.selam@gmail.com, shinsj4653@gmail.com, 
	syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry...It was my fault.
I will be careful.

Carlos Maiolino <cem@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=885=E6=97=
=A5=E5=91=A8=E5=85=AD 15:03=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sat, Dec 05, 2026 at 01:31:00PM +0800, Zheng Shuhao wrote:
> > > The email format is a bit odd.  It obviously is a reply continuing
> > > the previous discussion, but it breaks threading and adds a new subje=
ct.
> >
> > I was told that new versions of a patch should be posted in a new threa=
d to avoid mess. Sorry :)
>
> This is not related to what Christoph is saying. You've got things upside
> down.
>
> Your "patch" obviously contains a reply to another thread, it is not an
> expected format.
>
> Whatever MUA you use, look at how it ends up being viewed:
>
> https://lore.kernel.org/linux-xfs/179644866020.268.4885883217145755379@gm=
ail.com/T/#t
>
> To quote a small piece of your patch:
>
> "
> On Wed, Dec 2, 2026 at 07:28:34AM +0000, Christoph Hellwig wrote:
> > Using the control flow instead of global state is usually preferable.
> > I.e. check which path can free the autoreap information and treat them
> "
>
> ^ This is obvious a reply which very likely should not be in the commit
> message. This has nothing to do with sending new patch versions as
> individual threads. Whatever you did, you got the tooling wrong.
>
> Not sending patches in the same thread basically means using
> git-send-email without filling the In-Reply-To fields.
>
> If you're having trouble with the tooling I'm happy to help, but it has
> nothing to do what I told you, i.e. to not send patch versions in reply
> to old versions.
>
>
> >
> > > So xfs_alloc_commit_autoreap won't have any effect and we can just
> > > remove it entirely.
> >
> > I've gone through the code carefully.It seems that removing this call i=
n
> > junkit really doesn't seem to have any noticeable side effects overall.=
..
> >
> > If the filesystem is already shut down, the remaining deferred items st=
ay
> > attached to the transaction until the repair unwinds and the transactio=
n is
> > canceled. If an EFI was already committed without an EFD, log recovery =
will
> > handle it.
> >
> > If xfs_defer_finish_noroll() fails, it cancels the paused items before
> > returning, so the autoreap pointer can already be stale and must not be
> > unpaused. If the final transaction roll fails after xfs_defer_finish_no=
roll()
> > succeeds, the paused items remain attached to the new transaction; tear=
down
> > cancels them regardless of whether they are paused. In the successful c=
ase,
> > the reservations have already been removed from the list before executi=
on
> > falls through to junkit, so its cleanup loop has no autoreap items to u=
npause.
> >
> > I also found another route to junkit: xrep_newbt_free_extent() can retu=
rn an
> > error. The reservation that returned the error has already been removed=
 from
> > the list; any remaining deferred items are canceled when the transactio=
n is
> > torn down.
> >
> > I also ran some tests after removing this call. It looks like it hasn't
> > introduced any obvious problems, and the results are consistent with th=
e
> > baseline. I reran the ten tests that had failed in the previous run usi=
ng
> > fresh disk overlays and a fresh log device. xfs/310 passed after enabli=
ng
> > CONFIG_DM_SNAPSHOT and CONFIG_DM_DELAY. The other nine failures were al=
so
> > present in the baseline and list-empty results: four network-dependent =
generic
> > tests, generic/794's EOF-gap mismatch, three xfsprogs manpage-output
> > mismatches, and the same reproducible-image mismatch in xfs/841. There =
were
> > no unexpected writeback or no-space errors.
> >
> > The focused reproducer also completed without a KASAN/use-after-free re=
port,
> > and xfs_repair -n exited successfully. The trace recorded one defer-fin=
ish
> > error and one transaction-roll error. This was a rerun of the ten faile=
d
> > tests, not a new full -g auto run.
> >
> > But is it appropriate to do so? It does change the original semantics t=
o some degree =E2=80=94 is this the kind of change I shouldn't be the one s=
ubmitting?
