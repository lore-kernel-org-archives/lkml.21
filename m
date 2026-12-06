Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578502;
	b=Jx4UolfzfnllGqM0Sojjc5Cw6VNscyfkL6tsyFJaiDd6PY2EUDX2ElLMgU8wVGDDLaH+
	 PhVOGLoyanseFoRE3+z2+hVuZgOG5o+0ktaw9DMaAxXCAsYZu3IQM08DqLuaYy3+aeEwT
	 1HH/pgpQavKZnAN4BRdv+JuVJ+XwwcBqF3BkP7NMMDUpVtJr9s7S+GnHYBnEAozX2weL9
	 uciyNr57kqh1FayIf/kGHWfcQ7XDzFDM8k98veAZF8rLWAJJUfWlnoW8vdzZfabIiGMmT
	 FMHx4UsNeEW+z/beId6FevUjjxVuYRjRLhnA+F/ez99V95q4gHEgBsJYIbcSyRRw8AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lF4Tbkh/QgtSJupjSDS6bVhwkxZf5JMGd8AH+CoRVKs=;
	b=xDDYLh6TmvqyU1j4FIgi7HORmp95asiu2mj8/z+5r0HV9Ch55Cgpglta2JMGwwhjQ8Kt
	 C0RdCXAH1NlxEIaVmjLihYFvW2V+Q/szbKGtSSYM7frIUIiWGf0jdfVP+pwyVN1jRf+FI
	 rLtefHoCHT5keKCtHRdcnTEyUSNnP8yzJdVzEB1sS4TdGwtnLExTUtx7Fmtdmpvg4HIMC
	 AvPK4cHpdqNRdHF88agFvgF0UPf6IlVg1GjX6G7tWsCVFpE501iRTUhvScA6vsK4OAhxj
	 aARx6drc0JNOSMszkO7S3rYeJhPQtOluoNWb3iMPQOACKn7gc4mk+m9DZTlvGR4W3JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hhotz72B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D9E606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D9E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hhotz72B
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c526cd606f0so254723866b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:35:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796578500; cv=none;
        d=google.com; s=arc-20260327;
        b=Ax9k3DjUdDCNE1FCtoWotj6zBcm09PwHwj2cYADBm3qJgTc5ggylI8rZVDBJtKEpq9
         xE2WSG1V0wFFanu1rQMpfb2nuOosDm9chtdVD3+3z9XOcAQv17dKOP6P1VybG+uaPB2B
         U0ZywdKIX/0FIHccq15qYsaDl7PCH/AlALZzA3Z4d5XLRw5pIF4EST/FNHSIC/PCG3Zc
         9mMa8Ha7oxORlDNYVlSZpulIcTsuI8gJOqghTAX75xPDS8TZEObtUI+oAJGuaXkpoX9/
         h5wRFD1bY4AsDJkByTB5xdoL2/rvXnaCYj7iRqvYj+Ye8HXczOW47kOq6LiicrC9mfL2
         phIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lF4Tbkh/QgtSJupjSDS6bVhwkxZf5JMGd8AH+CoRVKs=;
        fh=8KODvTiaYXYzJXNP9STnYChsjseiS00chBlyvRkukSU=;
        b=rsQJojOkPYETtII/cVT0KouoRa21SJj5htkaE3LwHtz078zybpuAZIM70hATIewQVL
         kSKtE/A6Ko1Amh47TmC6dVAQTrzIBkIHZm0YmRoKbIiaMILBFEdqhg6p2nv2MTObrUxj
         tVAJ+3idzeW1NyoS2DjZqpQ5Nm01z+LhEy/K3hweUjs0tF4f5KjCGvLuizt4oqjElh8H
         mp8XUhT0xQRKPsagtjWl9IPRrytxKtVagiasjQvSeHYYikMfNIPAB9dFRe91+UTOU+/T
         ghNoDqAVR9Wm3RGY37fU26kuXYK3v8vZLimx8nVC+0rk1Pm79xTbwar3NLYXnqO4pvWB
         fw1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796578500; x=1797183300; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lF4Tbkh/QgtSJupjSDS6bVhwkxZf5JMGd8AH+CoRVKs=;
        b=Hhotz72BA1Y8k6iqMp/l4LA6A9hOPrGtJWdz1kgHfdi8FC4kIKE2xmowmO/ZIw2GM1
         FMfSOUfCkQL8JV8fuSGwb3MuPvGZr2luhIN8/xzCHrMUf1USn+kLxsDJtxeFJGxNLDCi
         VUHYYbOkiTq5s/7zw6o05zheRmHgFW0DNleIOgNdx9eBblZnvWlols4GwfXcL3PQpoX6
         /LpMvxkoJ25oiuts9Z3VmwD+z43j6JZY1Cus18E7uSpm++2zG+AJERFRZ6eVsAtDEk22
         m+uaJ1wvmYDGk0uZMJCdGVfPUIHJaW3MjZ4kjKROuLWw5FzK9j0EF/58daTXyHLHDObL
         gsmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796578500; x=1797183300;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lF4Tbkh/QgtSJupjSDS6bVhwkxZf5JMGd8AH+CoRVKs=;
        b=UUU/fUlkix5ieSh1eo4CoZ6chCNOkkQg4m0+G6xcZxsrDIVzdYzrOijDhTqJbfyVv0
         vOGYWfAhP5yznl7gDUfCTccb+BjedJjo9vv7EXmVoGusVz30fJtiJ1zd/NCBweOgjnZJ
         /F8HtYzwa7rpozMxxVJhNIPTAWqlRmWh5X8GvD2qHhvYocoS8LCOfngIK0xAuIZ3gCn5
         k09U7roeCimTsofQrMTDbsysB5D1XVcHvVpAXQ51LxFTeDyXnzW2fygVpEvf25deNdrO
         l/3oRHmP/sHOQ74IN3MEBXQmgN+1veFkuWY14sjR+nNBTpJltMc45GA1N4rVJzzci4Xc
         Bzeg==
X-Forwarded-Encrypted: i=1; AL+hErFgyMdlKOZAZylH/DLwJGjUjwYiUk/Z0/jciDFuHO7iYABG2UFwFGeaznvBFVhCpqFuej7VXGREsrO3Q7c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8azA2A0uZI1w2O1WcZ5p25lZSn4fGbqh8Qt3/CQzZdL9uEoZ4
	3TOy0LcTNr9itWE7nAlnNrLIZ8u5jneRmfRveRhs/yBCTPt0QewKOowQ7fUXtcja/FGa7Dfc4rI
	QGmS3anzvFaZ/F5ZLJ4Nsy2RdmORdvY4=
X-Gm-Gg: AZFdTZcy4zaYzRmKoV7tgcrFhZima4wRz/jjSCt0qckH2h9LpB+/TNBLB5Xu1AXZonY
	PMqOo4U02ZUVGQUouAZrZs+kJLbBbR5vrv1sSgk58uF24LKdYuUHEF3DAsuZi3IiuUdV61kZqZo
	Iw7V/XMr3jPKnNsMEcPlrF1oT6nEXHhv9kMcg3TnvX9TrTRqKO13Ly6XzIbHwivGqpDNK32BZ6Q
	vjnmWziTfEsvhKK29dgR36j4Tf3a2/81aqSoirwTcz8KLpvCSBP2NsJKIAqJ6CjuoDged/w/QwL
	qsqDPtLOcj6rHSMQFxpku/5qe9NJbCmHQX+8lxYppX0P8btdcr2gnHB7oJ2ypOhkqRKBA3QNG1K
	QEoziqCUqPollddKq7sk9t2b6j9swSQ4ndH5OpxyiF1l+Mw/O30o52Z5/Sck=
X-Received: by 2002:a17:907:c0b:b0:c52:4d8f:a22e with SMTP id
 a640c23a62f3a-c5262538a4amr456524466b.47.1796578500129; Sun, 06 Dec 2026
 09:35:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206122013.496614-1-r772577952@gmail.com> <CAL3q7H6YRrfTxWemVQwGVFUWw1XMC1i4gFJbdzzMXwFGtaE55g@mail.gmail.com>
In-Reply-To: <CAL3q7H6YRrfTxWemVQwGVFUWw1XMC1i4gFJbdzzMXwFGtaE55g@mail.gmail.com>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 7 Dec 2026 01:34:21 +0800
X-Gm-Features: Aa3M54oIEQmG06y3dEML5WVwout8Ybd7oL5Fu1-LxQDGIYnO-XX873HMpFWU3D4
Message-ID: <CANypQFZp34AcwmjDq8L+0MQ8XLBSCAVtMKS+87=H1_JxybuDSA@mail.gmail.com>
Subject: Re: [PATCH] btrfs: drop __GFP_NOFAIL for extent buffer allocs under PF_MEMALLOC
To: Filipe Manana <fdmanana@kernel.org>
Cc: David Sterba <dsterba@suse.com>, linux-btrfs@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Filipe Manana <fdmanana@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=886=E6=
=97=A5=E5=91=A8=E6=97=A5 23:28=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 6, 2026 at 12:20=E2=80=AFPM Jiaming Zhang <r772577952@gmail.c=
om> wrote:
> >
> > To prevent early transaction aborts under low memory, Btrfs allocates
> > extent buffers in btrfs_init_eb_prealloc() and inserts their folios int=
o
> > the btree mapping using __GFP_NOFAIL whenever blocking allocation is
> > allowed, assuming the caller is not running memory reclaim:
> >
> >         gfp_t gfp =3D nowait ? GFP_NOWAIT : GFP_NOFS | __GFP_NOFAIL;
> >
> > Since commit d1b5c5671d01 ("btrfs: Prevent from early transaction
> > abort"), extent buffer allocation and page-cache attachment have passed
> > __GFP_NOFAIL unconditionally (now in btrfs_init_eb_prealloc() and
> > attach_eb_folio_to_filemap()).  However, kswapd and direct-reclaim task=
s
> > run with PF_MEMALLOC set while shrinking dentries in shrink_dentry_list=
().
> >
> > When dcache reclaim evicts an unlinked inode (i_nlink =3D=3D 0),
> > btrfs_evict_inode() truncates its B-tree items, triggering copy-on-writ=
e
> > via btrfs_init_new_buffer() and alloc_extent_buffer().  Because
> > btrfs_init_new_buffer() sets supports_nowait to false, both
> > btrfs_init_eb_prealloc() and attach_eb_folio_to_filemap() use __GFP_NOF=
AIL.
> >
> > A PF_MEMALLOC task cannot run direct reclaim for itself, so low free
> > memory sends that __GFP_NOFAIL request into __alloc_pages_slowpath(),
> > hitting WARN_ON_ONCE(current->flags & PF_MEMALLOC) and risking a lockup
> > if reserves run out.  Triggering this requires memory pressure while
> > reclaiming unlinked Btrfs dentries (CAP_SYS_ADMIN to mount an image).
>
> I'm not sure what that observation inside the parenthesis means.
> Are you saying the problem is reproduced with an fs image you have?

Yes, I reproduced this by mounting a crafted btrfs image, and mounting
this image requires root privileges.

> If so, given the technical explanation, that detail is irrelevant and
> just adds confusion and noise.
>

Sorry for the confusion, I will remove it in v2.

> >
> > Omit __GFP_NOFAIL in btrfs_init_eb_prealloc() and
> > attach_eb_folio_to_filemap() when PF_MEMALLOC is set on current->flags,
> > and propagate non--EEXIST errors from filemap_add_folio().  Callers
> > already handle -ENOMEM, and btrfs_evict_inode() stops truncation cleanl=
y
> > so mount-time orphan cleanup handles the inode later.
> >
> > Fixes: d1b5c5671d01 ("btrfs: Prevent from early transaction abort")
> > Closes: https://lore.kernel.org/lkml/CANypQFaT-R48PR04tTZRETT+QHN2T4rUD=
2vfg2Si5gb4_W2eCg@mail.gmail.com/
>
> Please don't spam the mailing list.
> You sent an email to report this bug and then sent this patch a few
> minutes later to fix it, and you did this with at least one other bug,
> not just this one.
> There's no need for both; sending a patch counts as a report too. You
> certainly don't see developers and other people do that.
>

Apologies for the noise.  In the future I will only send the patch if
I already have a fix.

> Include the stack trace you got in the changelog.
>

Got it, I will include the stack trace in v2.
