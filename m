Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796911675;
	b=xhudsdTfNGLq16oWtXW/VICRfH/YiHBG1kP+9B/cgy4oeIlrjXnSnyZMXRxOAQex3Cqk
	 89o+h5hLNiicaSt4X0F7B+jC+Tc/my+x076YfmYtsM1ONSDcK9CiisWKG0pLmiPuU6sAh
	 FmHfg7pPxBPOBrZd5Mp/VwfjUAmHWCiBmzpqtrktFjCbXPrB6AdPTVaIMVJ+rGcrDHl2O
	 6ARRCTWnzdPOK26+fpP3XTSOTIU4by1pFaNbJ7M5X9kaAMYn5w/X59V22HB9lbyf092eG
	 yey75y2rE8J3SmCnzFLivjMWtiMSKPdsFyCDeNTj2FHtldoQ4jYe6SvVg/QeJFhtElw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
	b=duxCSGc+3a0ZJXNMNxpTgG7GS9cLmaSgvWlZX2XBep9RS6G2gFffBmprs0jqUNlh6C4M
	 NxSZSGImdj7gy8UBAzi+Q2U7xxGbof4INbFTLMIkAdfpqcgNjrefPUeqQKowIfU7B5htl
	 F2b0GkfLMl1DtxrTao7AOcuC6kthhm2GFShgbMBV95FW2aGWEchm56cwqhXrQCyY9aKVJ
	 z8l6h6lMn9H4blImwxpuG/4jH1OVfYqQAUF16BnJtocxk0INwsDKPjHyKIFo7qhHPuqM5
	 FSkKwWi2ldPy2yLehF8E3ckj89rouQmwWrB78qvX6Ull7OgOC/SiSkOaW7n5AiqTlug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vco/KLV3";
	arc=fail smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D45606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vco/KLV3
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4ea3c5afaso4864237b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:07:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796911674; cv=none;
        d=google.com; s=arc-20260327;
        b=TK1rUBubfgnhQUU9kcrRTK1shskxTO6APCjlPf0VrzbCAv0aFyoDuK1Nx6azjwgExY
         NVcsVZcUrT64Kv26wJE5XKbWspoNlQr6kFg5WcKQMk20ytwBe7gx023tP4I2ZC8UWxgr
         L0Bd3OOPPl5SJ1+LTfc420WtOeCDoCOamgTcpQrJP4nzcJDuLHCtRWQBHav3MqEuh0nz
         Jo6ew8eDE1MOo0a5iQSQWzkb2g/N7jM/M9OMSjS14HoYg7e+Xxzwe935qfg9/Ibmu/kl
         S0p4zv7NHHNKC9wlzZy2AIPh8CCkGPRBOCgE0QYCC/mAdPkrkhtzIJYuZMJrkDxU5ENu
         v7zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        fh=N8O3H5iACQkIGIUDad7G0Gu3T0iNoSDaz+MLMM/ppGs=;
        b=azwduWWbINYlCxp4674JYOsST+RXOiUr2KYj5Ldb45i+XX0h7qnK0UaPnWmQsOmgwk
         P10MjwRDQ4NTiOttgi0wwKxSE0iEEnIgJi/dbRqyF4fDQiK+zQcqqVZV75x6XP+jUyZH
         e1OplZdIqYXs7eWQv3C2XO90ZA3dpqxfEdfNfD/rCSDdSXF1UjDTBt9Vc+NCLQnaUmgs
         NlYAuqKm/cbFwqfBlJMBdgKhLOjAYxuMj2x+hZt0kWbQ3PwGZMLDRPjRRCa0a26M2xAF
         Rj2PL8ET7YyFcsKQfbzzLgIh5NWUyzB/Jqk40gTTFRAvg9uveZPe57pseTWCQtLZPhZa
         zmiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911674; x=1797516474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        b=vco/KLV3zWJiRK6h2SJeGC+FVa/liriJILuKFLfMAjYUXtLGpKjglQ8CAC8Y5oML4A
         cLufWgXgaFrtZrSaKBh244II/g3tVeV6Y7hTwINuit+CDiCCC/IcXRFOMC95QgWmNAkX
         thpykcvBQ6zYL9Ct78CjzlW37SaEXpkLh/r8my2ZnNYZ+S6Oxq7M/hNa9nulWdGAceKu
         iEw+k8/4YI4d5Smk982/MTH371cTLiV3JdEmRwGt19s2E27TDTE8IHFLfZDUxMSMDCW1
         gfIGczcMsM/KXgNqNtrEYrQxf0ImR+zDs7geb7VJCYfVPDuvvQc92q99kp5IWmYPqc+R
         U2Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911674; x=1797516474;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        b=QelE2LdjtrzFQy5OUpD3MNjTkRgyIC2yIKpd4lnKzZdjNLgrYhIPub1Upc5Adq2Bza
         TYgLJuG+vUAK/rFagdKCZKiPrhGuDURlLQNqG7qUEt0/tlfNa6jIpOM5xW/SSr0iVDQ1
         gozfEFXrr5XMpJVzdV1NSTuHxTETOeuPGIBWT3FF84dgwLiv//bl0sLhonh2IgvXU17C
         M+5jIv4A3hitG+27eJwN9X0MFwc2lxoG+OWhpJ6ZstCQ74dL7KZ+DwepELWRgzXHdcEJ
         1fRwieNJx5OzrTfLhSGj+IEq4mHgWgEqDxSu0xbfVQUt9nIurincVaz/Fyn0s50asvge
         hBKQ==
X-Forwarded-Encrypted: i=1; AL+hErFPQMLNPHKpddJyPLrtIF1k9vWDmvqypGX0cDx+K+OOZFSJDXZgxnOGe4AAwyrAfWxU2pjkw3LKTJIO9XE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Avbu4EM4e1vkViFE4h+W+hOLhPEm+wYd6q0YqI71IGdvPmUbv
	vpfk7FvEQ9eZs00hP3wWJtyQIRJzNm4vMgoAlqPSbjuqP9Hd0if4ckbgsXw9uMXagCV7dpZ6FVp
	RmqPHc8FTd/c3l60IqxfQ2GkT9jukbLc=
X-Gm-Gg: AZFdTZfcZv651z0AMHfqfEjqvYliwrO+Rhe9Ga7buOGbs4YrIG/D9r9pc34+X2Si9Yb
	tG2RCSSbzV6Ih20T/6NZucDAT4OXvLro4AakXEqHm1MTXr2EHZ3KShRGYcezBWydyxrtN9m5KyD
	eOgrfOCZDFO7oXK3M+xJT6BH5Lg/6MN7LMwSzAciBehg9aWzmBKK1HXvGYZWFITuLbuRm8Wzcg4
	gjpmmJL9k8XNZ0dv0CmL5A+LcHQ66sepdcZk6mcbmlh8Gr/ptoBsUOR4YOJjX+yYY95k5JqN+C/
	m/12Rkeq310c6UngUAt3xWxdPTHKYzlOuUcjzFtpYRCSgkPwlD/1I/nnWHZEm+iDRg0TX1YrJh8
	It9JiKolwrs/G7K0ixee6zLP45TsRTSyXGtgBDA==
X-Received: by 2002:a05:690c:e3c2:b0:8b3:90df:6264 with SMTP id
 00721157ae682-8b7358e7859mr26820457b3.1.1796911674391; Thu, 10 Dec 2026
 06:07:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205143944.45754-1-parri.andrea@gmail.com> <20261210-gefertigt-teleobjektiv-tendieren-cf52429a26e7@brauner>
In-Reply-To: <20261210-gefertigt-teleobjektiv-tendieren-cf52429a26e7@brauner>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Thu, 10 Dec 2026 15:07:43 +0100
X-Gm-Features: Aa3M54py5V7Dx5Cv4pm7JncY_ANiUyU_fY0Guh9w6eS9ybDVyvggannDckmHXdg
Message-ID: <CAGn_itz6nf_LK=5PXADYESs0VqVfj9ObWQC9tNQSjsNfiB5-Ew@mail.gmail.com>
Subject: Re: [BUG] bpf: fs/xattr: bpf_set_dentry_xattr() hangs on path_link
 and on inode_getxattr from nfsd
To: Christian Brauner <brauner@kernel.org>
Cc: Andrea Parri <parri.andrea@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Jan Kara <jack@suse.cz>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Sat, Dec 05, 2026 at 03:39:43PM +0100, Andrea Parri wrote:
> > On 7.4-rc5 and next-20261204 (x86_64), a sleepable BPF LSM program that
> > calls bpf_set_dentry_xattr() hangs the calling task in the two cases
> > below.
>
> Yes, that's a known problem. I've been describing that at LSFMM, at LPC
> and on the list multiple times now. We need a generic bpf solution for
> this to annotate locking contexts meaningfully.
>
> LSM hooks are called from all kinds of contexts. Whether the inode is
> locked when a hook runs isn't a property of the hook. It depends on the
> caller:
>
> * nfsd calls vfs_getxattr() with the inode lock held shared
> * getxattr(2) calls it without
> * in path_link the source can be the very directory that filename_create(=
) just locked
> * vfs_link() never locks a directory source because it fails with EPERM b=
efore that
>
> So with a BPF program like this loaded an unprivileged user gets an
> unkillable task that holds the inode lock of a directory forever with a
> single link() call.
>
> I warned about this.
>
> IOW, any kfunc that takes the inode lock from a hook has to know the
> locking context of every caller of that hook. A static list that
> guesses it based on the hook can't do that.
>
> d_inode_locked_hooks was already wrong in the other direction which is
> what 35d442ed1f86 ("bpf: fs/xattr: don't assume the inode is locked in
> path_unlink/path_rmdir") fixed. Fixing up the list for these two cases
> just means the next report will be about the next hook.
>
> I repeat: We need a proper solution for this.
>
> These are kfuncs so we're free to restrict them!
>
> bpf_set_dentry_xattr() and bpf_remove_dentry_xattr() should only be
> callable from an explicit list of hooks where the VFS guarantees the
> locking on every path the same way bpf_fs_kfuncs_filter() already does
> it for bpf_inode_init_xattr().
>
> Everything else gets rejected at load time.
>
> Song, or someone else on the BPF side, can you please take care of this?

Daniel and I will take a look, as we need some new hooks for shirudo,
and we will need bpf_set_dentry_xattr at some point soon.

(Related, I've just sent [1] which, hopefully, avoids locking from new
hooks we add by rejecting non-read-only kfuncs from them.)

  [1] https://lore.kernel.org/linux-fsdevel/20261210140734.994655-1-a.s.pro=
topopov@gmail.com/T/#t
