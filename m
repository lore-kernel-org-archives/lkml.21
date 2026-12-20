Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797800561;
	b=YLy5DPoySU6OfqkzBXpS2Fr+cKmqYesbn/PYzuwjoklB175++Gf2+faG+D+1DG21UtbE
	 +7o3mLllxJa//63pgKeGlfmPBZVWAQECEd/yzrQM64CuBD8S9zCOONu/Y0zy9UJdGLRFN
	 guOYXn9634UjvC2p82QLv6jAFks9VbcjOydRA8b9Fy+X4iXLy+LrYf3CKCUklqY718jyu
	 +kRMBSH8UEd+9om47Qd38YViwbfD53Z3Rsu5Utl3vH1Uix6V9PUSb4X5q0eztLF1pgvCt
	 riBjS+vJ0yCRHObRPaBrKixMOJfkAwq0jMe0/4Y91vFcWkuVuvgvQX00nXyguZu9nNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797800561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
	b=H8iyWP+oFsQ/JOa8S6pSMkP5W/fL8D8d/G6mH9qceXJGBktKnuhyiqU9LZIrMag43aCz
	 DCDjkCBwQmG56Pvqtze13ZdS1+BCCSwm7PkGCpEL0hVi4QpBqLgCb3CjGTS5zbiXbvvcH
	 MKti/bhH2ugZUhL5TbrIc67bFBMwznYTP+9an0POTceCJfugjQIINzuZSgvtjbND8RF/u
	 81jYOIwCPdLfMFJ3+dfBVJF6H/xIC73grLqY5e3oqyv4oOFJr9FNXfZyEJC8ISkN5Ph41
	 mqwpQLu0ROxvkLr9ni9lGe7w8DaK6uym5G+X98A1nbvmofY/9RAVcT8OsutOGlzfP3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZhhNIUP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550FD606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 550FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZhhNIUP
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2453855b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:02:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797800561; cv=none;
        d=google.com; s=arc-20260327;
        b=HHiYbnn08EzmfPO+UQRBHNtgr2mCwGjiJKhFbPULiV7r70w2TscxqxotdCLLSpq3gS
         +IyT/X5L6NZBpxJELC/mox/CINk6ynJNaj8DbPcqB/sblTc1eM9I+vr7RG+74EWj8zW7
         8DGzqNw4FcOl8BJS16Bi1LuNmjnBoM4vz5mo/Y6OqwvTy0kCf2tF2aDe1EKX4VBpAGQ9
         2j3dJ9eNX+pARt7CxrJWg+vvaTksHP8s9jzN/kpwPqHyeEtu7f22OO2rvmqHv51QfuLM
         VY/zDoN7OxNOst1pHLhU1L11biOThoxSn0vCdobIUB33DyxrfsNpCWQki35GdQsDDLAC
         p95A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
        fh=wSr+1zqDNp/G4p2iDTEHqAvEcfMZTDiGKpxSAXHDdRQ=;
        b=mcNGLonJYKlndtGfBy+eDyA3l1t4cC94XRCu3z12Hsqt9wU1HId0rcJz4sB5OxPM8y
         Ja2MrOV/0wbWczG0VMlwQ+RCn5oA+gz5esJDg1rT44zRBgMPPv6g7Evs2F8SSNV/5Hhp
         JE54HY+rp6AAcwHc3cYAOmPkGJY41ydsC1+5lFIJ+Y3HI05839dujZNGXK36KXNcwdW5
         A0olLYnL1mdSkqTN7BF7qcz0wd72iaz6f/liC7hjTz/mbZztwcN3sGkAr3IJRDbX1RQf
         GcrwoMgRdUHCa3kYWRuPBbWOlWBALNpGbYy3GxoqKXkhA/EJ8Uemwp0haVbVGXAvjtif
         RVjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797800561; x=1798405361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
        b=0ZhhNIUPc1JLNaBovpUPR4Mtj32Pra4tHp/qPgHQf/AqkIgbTExJ0w1bF73q27wKMl
         1Px2hXrvEa5uT+ZufTVrxxa93FI5sHV+eySV6H9NwJ1zI8HYDxs9DB2W2ZguKw7XzVa1
         CUvQUARCHAVubdpvY6gs4yZHe8gWnuv1VL7O8Pk3btIj/1kfJo23DcZQz9kcdYnzA17f
         J8U4sVMJj+jtj6npmUrb33PGpjrrfjZiUtMAVyPeX8XQudlHGoRJkHvnrv95cXHnISNG
         JCxhHhZPImKB7sL6cz+BcnQWDGiRcMjBM8HsOX3+IVDvb1HYojvU6D8z/YlLHZouKQWe
         MLGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797800561; x=1798405361;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
        b=FuUWPvxgwDPu3RZQOF0TttL78a/Ral29EWnvCa/8yiCHidRATpsP/sagl4tG/BLYHR
         WxaCqs7ZGRIgUg1MWDiu637yi5egcG7ZuaK6XzrFINbZ9QYsf90MKaERcEeSQ6ErjoTr
         wD1H2WeLKTg7C0+Q/LJCqSG/ttNmA5OGH/USFJAnZ5baaLkAmk6edICEJn1CBQ+GfobV
         gi91GdsKnEzvM78zXw70y1ZJfrmn2vKP5F+njqoG92KlDWx0lo5o2Q5JKOxtraB7zXUz
         scS6GtU8CiebQotFjswPN0dzRDgxjIAdxoP8Vs9TqrQyVep0eTWiriXd0fv7ZGducM08
         toLA==
X-Forwarded-Encrypted: i=1; AL+hErHOaezn61PV9ZNTscDM3G9E+SPNtQnsannrYSaxOzq1V5lHIZeVol04NZDwgoOFhT323dSFKjmqZML4ZDk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/CLCPlLchvnXOFUQYbH8xKcP+P91oasNjQ7+sFS8Bx01oJWTO
	9mAxQtepQkz1zIzBiqKhnp8lpcoZh3zx92BZKOKHAybBMDt3zWGxpNAAaL44i6MEXg6fYDLCb9N
	h2M6hj36AnqB5aKMjslCvS3d7PfezWYU=
X-Gm-Gg: AZFdTZeQcZK2/lPTtOohpXhUWegf2Zy02wwzWmklbQNZtBszjfeoagvokfCN8QgtPC2
	YgBfT0okesRc6wjKNZT/u3ITB9Xo9uOmnZbxoK+wcXjY9h2lNmhhUiJnqsWjTzI0ev5WPFSHW1O
	D3+RzbTQOgH6VKSLai6P+oOy8asoZ4bgHdl0cNeto/KtLwqmrc4PEq/8+GZXQC7KRkMeS4A6JZS
	xHBYDHIL1QXMRx09OGlUJpajQRUONoVRKN+epO6yOhaBxHKJo2T4UfvqCEWddpWk7zjUnJX6jv6
	Se860IllLO4e4gF0qaCy8LQoMY18t6LSkLbi6whhy4E3irVncJEZR4unFrcx0xycKFp0rhruznQ
	y+dZLIvo5jFbseeSn6CkurBFQ/nqpnCHph6RGnqWc8sFOh6Vpbw62yGyR7LSnlWiVuJQx7mm1nq
	RQocupBRTdQrE7T7bvEYMgQltVU4wiUnSBb5IUkRBE4/A2GBGT655nxMpXYw==
X-Received: by 2002:a05:6a00:22d6:b0:8f2:3b60:ff69 with SMTP id
 d2e1a72fcca58-8f246112f12mr3518646b3a.58.1797800560525; Sun, 20 Dec 2026
 13:02:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211171106.2775243-1-irogers@google.com> <179735577218.3136.8749780307737485830@kernel.org>
In-Reply-To: <179735577218.3136.8749780307737485830@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Sun, 20 Dec 2026 16:02:29 -0500
X-Gm-Features: Aa3M54pLywqvPZ4C3PPIasFX0wfidWiJi482v8RnvipePq0f_QmP4Dq_EbjgDrg
Message-ID: <CADvbK_cXEga9xeAfqeatXwwKChsQpJ6ZZJw2BOKvT3YyKWc24w@mail.gmail.com>
Subject: Re: [PATCH net v4] sctp: Fix uninitialized new_value in custom sysctl handlers
To: netdev-bot+sashiko@kernel.org
Cc: irogers@google.com, marcelo.leitner@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, daniel@iogearbox.net, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	elkin@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:29=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] In net/sctp/sysctl.c, proc_sctp_do_auth() still parses
>   net.sctp.auth_enable with plain proc_dointvec() and no bounds, so it=E2=
=80=A6
>
> --
>
> sctp: Fix uninitialized new_value in custom sysctl handlers
>
> This patch fixes five SCTP sysctl handlers that pointed tbl.data at an
> uninitialized stack variable before calling proc_dointvec() on writes.
> rto_min and rto_max now use proc_dointvec_minmax(). The auth_enable,
> udp_port and probe_interval handlers now set new_value from the current
> setting and return early on reads, and the auth_enable and udp_port
> writes are serialized with sctp_sysctl_mutex.
>
> > diff --git a/net/sctp/sysctl.c b/net/sctp/sysctl.c
> > index 2b94c211427de..1d89cb786be90 100644
> > --- a/net/sctp/sysctl.c
> > +++ b/net/sctp/sysctl.c
>
> [ ... ]
>
> > @@ -492,30 +434,30 @@ static int proc_sctp_do_auth(const struct ctl_tab=
le *ctl, int write,
> >       struct ctl_table tbl;
> >       int new_value, ret;
> >
> > +     if (!write)
> > +             return proc_dointvec(ctl, write, buffer, lenp, ppos);
> > +
> >       memset(&tbl, 0, sizeof(struct ctl_table));
> >       tbl.maxlen =3D sizeof(unsigned int);
> > +     tbl.data =3D &new_value;
> >
> > -     if (write)
> > -             tbl.data =3D &new_value;
> > -     else
> > -             tbl.data =3D &net->sctp.auth_enable;
> > -
> > +     mutex_lock(&sctp_sysctl_mutex);
> > +     new_value =3D net->sctp.auth_enable;
> >       ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> > -     if (write && ret =3D=3D 0) {
> > +     if (ret =3D=3D 0 && new_value !=3D net->sctp.auth_enable) {
> >               struct sock *sk =3D net->sctp.ctl_sock;
> >
> > -             net->sctp.auth_enable =3D new_value;
> > +             WRITE_ONCE(net->sctp.auth_enable, new_value);
> >               /* Update the value in the control socket */
> >               lock_sock(sk);
> >               sctp_sk(sk)->ep->auth_enable =3D new_value;
> >               release_sock(sk);
> >       }
>
> [Severity: Medium]
> Since proc_sctp_do_auth() is being rewritten anyway, should the parsed
> value be limited to 0 or 1 here?
>
> proc_dointvec() accepts any int. The auth_enable entry in sctp_net_table
> has no extra1/extra2, so values such as 2, -1 or INT_MAX are stored
> unchanged in net->sctp.auth_enable. Documentation/networking/ip-sysctl.rs=
t
> describes auth_enable as a BOOLEAN that only takes 0 or 1.
>
This is a pre-existing issue.

We can improve it in a separate patch.

> The endpoint field is a 1-bit bitfield:
>
> include/net/sctp/structs.h:struct sctp_endpoint {
>     ...
>         __u8  ecn_enable:1,
>               auth_enable:1,
>     ...
> }
>
> So after "echo 2 > /proc/sys/net/sctp/auth_enable", the sysctl reads back
> as 2, but the control socket gets ep->auth_enable =3D 0.
>
> sctp_endpoint_init() copies the value into every new endpoint the same
> way, so sctp_auth_init() is skipped:
>
> net/sctp/endpointola.c:sctp_endpoint_init() {
>     ...
>         ep->auth_enable =3D net->sctp.auth_enable;
>         if (ep->auth_enable) {
>                 if (sctp_auth_init(ep, gfp))
>     ...
> }
>
> sctp_auth_chunk_verify() still checks the untruncated value:
>
>         if (!net->sctp.auth_enable || !asoc->peer.auth_capable)
>
> As a result, the netns-level and endpoint-level views of AUTH disagree.
> For comparison, sctp_setsockopt_auth_supported() normalises its input
> with !!params->assoc_value.
>
> The unbounded parse predates this patch. However, the commit message
> says the sysctls:
>
>     reject out-of-range and negative inputs
>
> Is that accurate for auth_enable? A write of -1 appears to succeed and
> read back as -1.
>
> Would parsing with proc_dointvec_minmax() and SYSCTL_ZERO/SYSCTL_ONE
> bounds on the temporary tbl, or storing !!new_value, fix this?
>
> >       mutex_unlock(&sctp_sysctl_mutex);
> >
> >       return ret;
> >  }
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261211171106.2775243-1-irogers%40google.com
