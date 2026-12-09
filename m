Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796825043;
	b=UuLdh7yQp8h5cgs3EdKBXh0l9wbjna+pGt6H5yoU+w9NrVhU0uur7tYwaIOJ6kjSyCyc
	 wMOTK9kJWlNpbK+5feVgKCmdWIL0niExFv64h/pE4Zbur6IZnifBpuA8zSjferorw1MQP
	 NPiXtsPaDFAEGdByiJsRZLJ7oVQk/mzBqcslZUGbHYmKSPC38HhbzElJZib/iwLkWllYN
	 wFMosKriRlc5LXoZGMH6QpSJt6kxwEsl4xiVvFs2hXzF2nrz8W8jYc1KrevBgFXtdOz/D
	 O6bREEaDF2s+n/ur5q+vUimbMyRQqo17Ovhb2kJvNWoM+gQRivOw1njyljUvfCJw6mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fwYfzNhoU1iB38o3dADwHxOdKCvYrecUUlQfKCmkJzI=;
	b=5rKXN7GC1HMg//AKry7tKYlZ3iSxGB80N8MzynjlEl9qR5lwuHNsv6L8Wh+iYmppF9Gq
	 O7Ye7JaKsiYeNxAhIKoPu+rcXRu1IP/G1r1TrQ92jm1EnQC+N1PSGXbfq/cUEjQClmG5j
	 cavdmIxdBKYXiS9eHhwFzl0UnWCGLA1b9ha02InGMeEDYLdDvwRynh6hj8N8LuMIN1MEq
	 itd8s08fxJjofttVR4F+vdUY89FnwpCFPlhVzLqei0UxZyYSiQQ1iXZgw7IuPJ2igspo/
	 2Xs/SFLRZ3i6WGyo8okYWC0CZgWw9Xms0K/knmAmbZsP7fu6fq67UR69gn/Kw2lfJvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SsPV4GI2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33C0606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SsPV4GI2
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso9197917b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:04:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796825041; cv=none;
        d=google.com; s=arc-20260327;
        b=o6mz69HIELuSiFJzbzr1KrQAnFbGoRwMnmR2RUMXrtPcliLWWXvvvTb3d0wWR884U0
         GAEn7NQhXRMT/LCNos7tjC5uRaQwUZlNuM54Wa+OuY51nlu0oXPifLuSpWOX9tNQX2fm
         HM2dVQrzAXbrJv6GkgMEdJXY74CBh74+2FYOnXusXmAe0GDBmN2P6QbakmzRX2cIFdEK
         8soHEHjXf1bsGGAIoVMhDfq202qCXEL8h7fgusop/8qbZVNv/T0mE12Sw238Mi5DbtOr
         DnUE7Uw189HgzO5ESJdQdjRS2X9k03PffHbK/pbqoSEWyo89BOfOGzvSB1cV4ZYFg+nY
         bIXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fwYfzNhoU1iB38o3dADwHxOdKCvYrecUUlQfKCmkJzI=;
        fh=F5d8UnKUKqP8kawmOSByHcLwZCkj8G3GGYFNh1qbZb8=;
        b=X2yfV16+R6tg2KR8ZG4O+BX1HJXjf6dOR8M1FWEj17fYP0oY4Gm1TFEAj9bovCHUzV
         RbRj2eXLblhnqO7ofbNVm5r36Fpl7Iszmlu/VS6AjyElzQyyNVPy/QhhhUq5dPotJ3+K
         ZYjqmdcECUp9UF89cUjBLk4WzItjWxVlcvJbr0ZBSiQECgW0FYcq+1PjJI+bBwD+XfSy
         2CLExY5VCHSoIZRyj3//x5HNVJm0cykwFsmjnCvPYnQT3RL4GdJF3bkKb8wJYGHKgvG2
         FRrTWFf4ImlzT76ev6Hh8r6ZRdOny4VFF6wZ4+XxHoWQn5vE/nAofhP27tIKOHCy+Vks
         kUEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825041; x=1797429841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fwYfzNhoU1iB38o3dADwHxOdKCvYrecUUlQfKCmkJzI=;
        b=SsPV4GI2uqjhBwEZSIpqx4VeSPsHGLfrP1S1fsg90Pii04FfS7pnZtYE0bXm9zUD6X
         7Z59vxsjWlgxVUP7bbw5js7CdY2+wVesAEMIONQiZQ3mnnsW4b59Kcog2jrc5H+jLMJY
         njQJj/kH6jVgqVBPurvwkzhrZ+7Hs9+ImNOcRC4MqzGzAYOEuWgcFC/clZUoP2hkPFyD
         hM+7/JKjhJ500h6tTujpHOETQatS8pEWislcOfrzZwHLeUCu2SCZ8uTk1cRnvsGQkgAn
         efNkeikhtExN92tJJsiYEIw8k1cKk9Um91DNPWjfuZ89q83SXwxr5ILOOCo45hBuSIKm
         2XEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825041; x=1797429841;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fwYfzNhoU1iB38o3dADwHxOdKCvYrecUUlQfKCmkJzI=;
        b=tqZX3sot+b/NeflfB+Ta/bUZleCocUeiWN9gomc+LnW8iIJJnfPDgnNx9cD8H2mkvy
         T5geEg1jtiAK0jzMlCMGl/AZiUCvOfGCmN7tWmUNbfDRtNs8O1Wsx3Lo2ZbNu0scvneG
         GwI7ZyDcJ+wgJEUBHirhMX62qAR21YZHFCp7gtrOo/kpSPZXv74qxdkeprYBeVZ6vMtp
         eJ+O5aMru5wGvhWqjqS+QdTYppa2seyg344+1MpShSY4gDZFsuC4heB+rVUtmiOwFnp2
         iZDPbwp9vtQufSm2BvzF2sBIH0hjGhAnre+N3PBVBG5tM7YHYMRXYygsK/JXGPVsN4yG
         64uw==
X-Forwarded-Encrypted: i=1; AL+hErF1YP3r1xE97ujLKRYHUp+o5+nmmrdpgC3Ck9urRgvW+420R5DbpZad21nhB9UrQ4GNTx0hagpuz1RZLWA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AP9REqauCC3lOyUhvSsh0FMS1IVca4XzV+6dFa9UQXWEk+2Mn
	7djoUBtt385BpT4sT6UVgX17Rj8c8LNvAIkwLDIq8aqqHCsUM8YLFc+Fs082u8OLT0IPXiAig1Y
	vHw4Ba188fU3Q2azlsTb/CLfr9lYMNzA=
X-Gm-Gg: AZFdTZcmB/WfLyE4MbcyUEHExc34Ua8E9kAFSutRgw12H8xGNBpyGNGOBNidwR/HZ0x
	SJY76w3sJPyS57MC8p0EY3WJWmS2Mlsz2c20HnjG7a0/0TXAewpFdHQJjVSNYJjqlb0hFutTc7n
	ro9E+Pn9c8CjrJNjkKVhnO+EA1ilwAGztmmFmpmSubYzRPr5uQl0eu6QBReuh7SrbjRXptzxEr/
	eN9Tepsv7YH4Rinq+mowDIbaKHG3z1Ttzw/jm7y4Sh0cEi9hZXHckVjC9WHD/if29sQjK9b7X9X
	UIgVvDqcacRy4SL931w42Cu8uboOW8c57g1DWxvDiq7rWdvKMhtFlYnHmnp0ddn1Tpy18wppGCF
	zqYEivukOwdqSb62TgjSFjyPRmKJ6XF4sFzSDVSFghegRcbzDyKdhb+Cq/W/S1haWnxDysmATBk
	HfR+GpFyz5PBTI+hpShLx53nmgLJYj5M/NFPG9QSpfWGniLngVEQT7v+c56g==
X-Received: by 2002:a05:690e:4504:10b0:67b:e862:e228 with SMTP id
 956f58d0204a3-6802db47b44mr738034d50.86.1796825041061; Wed, 09 Dec 2026
 06:04:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-selinux-isec-igrab-v1-1-05173c1bbc4e@jamessawyer.co.uk>
In-Reply-To: <20261209-selinux-isec-igrab-v1-1-05173c1bbc4e@jamessawyer.co.uk>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 9 Dec 2026 09:03:49 -0500
X-Gm-Features: Aa3M54rq3LNuh1lfhxOGthMI69Bz_lBlhJw1DyikWWCxBnqViNKYVVI02-9Xgog
Message-ID: <CAEjxPJ5MDgYLxtzz3FF-4F2vfubCvXot218Xc9hP=a1J3Cs+EA@mail.gmail.com>
Subject: Re: [PATCH] selinux: take the inode reference before unlisting it in sb_finish_set_opts()
To: james@jamessawyer.co.uk
Cc: Paul Moore <paul@paul-moore.com>, Ondrej Mosnacek <omosnacek@gmail.com>, selinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Al Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:37=E2=80=AFAM James Sawyer via B4 Relay
<devnull+james.jamessawyer.co.uk@kernel.org> wrote:
>
> From: James Sawyer <james@jamessawyer.co.uk>
>
> sb_finish_set_opts() walks the superblock's list of inodes whose labellin=
g
> was deferred. For each one it removes the isec from the list, drops
> isec_lock and only then calls igrab() on the inode, which it holds no
> reference to.
>
> inode_free_security() only takes isec_lock when the isec is still on the
> list. Once the loop has unlisted it, a concurrent eviction skips the lock
> and the inode can be freed before igrab() runs, so igrab() reads freed
> memory.
>
> Call igrab() before list_del_init(), while isec_lock is held and the isec
> is still listed. An eviction that has reached inode_free_security() then
> waits for isec_lock, so the inode stays allocated, and igrab() returns
> NULL for an inode that is already being freed. The lock order this adds,
> isec_lock then inode->i_lock, matches the existing callers: the
> security_d_instantiate() path takes isec_lock before the dcache takes
> i_lock, and nothing takes isec_lock under i_lock.
>
> btrfs had the same pattern in btrfs_destroy_delalloc_inodes(), which
> syzbot reported as a slab-use-after-free in igrab().
>
> Reproduced on 7.4-rc6 (arm64, QEMU, KASAN + PROVE_LOCKING) with a
> diagnostic-only msleep() after the spin_unlock() and a tmpfs file
> unlinked inside that window during the first policy load:
>
>   BUG: KASAN: slab-use-after-free in igrab+0x24/0x250
>   Write of size 4 at addr ... by task cat
>    igrab
>    sb_finish_set_opts
>    selinux_set_mnt_opts
>    delayed_superblock_init
>    iterate_supers
>    selinux_complete_init
>    selinux_policy_commit
>    sel_write_load
>   Freed by task 0:
>    kmem_cache_free
>    shmem_free_in_core_inode
>    i_callback
>    rcu_core
>
> With this change and the same delay, 40 of 40 in-window unlinks gave
> no KASAN report and no lockdep splat. Without the injected delay the
> window is a few instructions wide, and it is only open while a policy
> is first loaded or a superblock is first initialised.
>
> This issue was found and the fix written with AI assistance.
>
> Fixes: c9180a57a9ab ("Security: add get, set, and cloning of superblock s=
ecurity information")

I might be wrong, but the above-cited commit just moved the
already-buggy code which seemingly dates back to the initial git
import.
Missing Signed-off-by: line, which is required for patches to be merged.
See sashiko feedback in
https://lore.kernel.org/selinux/sashiko-outbox-258632@kernel.org/ .
I added vfs maintainers to the cc because I thought the original logic
here was given to me verbatim by viro but possibly I broke it and/or
someone else did later.

> ---
> Notes for reviewers (not for the commit):
> - Reachability: the window only exists while a superblock's deferred
>   inode list is walked, which is the first policy load or the first
>   initialisation of a superblock. Both need privilege, so I am treating
>   this as an ordinary bug fix, not a security report.
> - The reproducer needs a diagnostic msleep() after the spin_unlock() to
>   hit the window on demand; without it I have not seen it trigger. The
>   diagnostic patch and the initramfs script are available on request.
> - The new nesting is isec_lock -> inode->i_lock. I found no path that
>   takes isec_lock under i_lock (every security_d_instantiate() caller in
>   fs/dcache.c runs before the dcache takes i_lock), and the patched run
>   under PROVE_LOCKING was clean.
> - Found and fixed with AI assistance, per
>   Documentation/process/coding-assistants.rst.
> ---
>  security/selinux/hooks.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 5f6a81868341..3aed44c76e33 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -601,10 +601,16 @@ static int sb_finish_set_opts(struct super_block *s=
b)
>                 struct inode_security_struct *isec =3D
>                                 list_first_entry(&sbsec->isec_head,
>                                            struct inode_security_struct, =
list);
> -               struct inode *inode =3D isec->inode;
> +               struct inode *inode;
> +
> +               /*
> +                * Take the reference while isec is still listed: once it=
 is
> +                * off the list, inode_free_security() no longer waits fo=
r
> +                * isec_lock and the inode can be freed under us.
> +                */
> +               inode =3D igrab(isec->inode);
>                 list_del_init(&isec->list);
>                 spin_unlock(&sbsec->isec_lock);
> -               inode =3D igrab(inode);
>                 if (inode) {
>                         if (!IS_PRIVATE(inode))
>                                 inode_doinit_with_dentry(inode, NULL);
>
> ---
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
> change-id: 20261209-selinux-isec-igrab-39227db91816
>
> Best regards,
> --
> James Sawyer <james@jamessawyer.co.uk>
>
>
