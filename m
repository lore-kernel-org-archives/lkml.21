Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829435;
	b=4wJKtMvs9Ya5s7JNRt03jaN5l637aYFjpkM1SIapTt2yYcWCk71OFqJpUgIF3J9rjNJf
	 amoLx5RFAyjIalqXPWMAo4NYgIbfisJ3Yy9Dr1f1YKt941STut0y0rO67gWqcvjj4KXov
	 KK1O+EB/Xy2bMuB1BGSkDuWMtcons73fpg120D6PYBzNKBjoXBzZd/Kbsz+5D6jI81ThM
	 zgABvKF0wryMmEnY1TJ2+tN2oDUVSH6AgRp8XYvg7xjiS9vYKDJiB1tKS4QlUKASCpITr
	 vfLpj2QWPy6IBypiVFzJCM7dlARLw+QaZ3EYxu357DEhuGSjEBQapwle+llXLwKy1og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OvGYa+fyHBKh/jMaI5GTAu6qJT5epjNSffcyKMB3Ghw=;
	b=ta6Eqpi/i5Qj1v5rMcOYRTvh8cxcVmXkeaxIATCwxDGKt8TiMgPDW8nOvQ3MsG8Fp45v
	 f8NIV+TzyuEsunYyLynSi/jfNYjbwqTmUcpRsfApzqja+8q7tb1pn8IrLtGjEnRBoylbC
	 Y+PB+uNjt+VbgaT1Y2zhq89zT+2g9vHIs/eMD6ccGENhXcoiKr7VwmpPN/1JM1I9ng9Ef
	 qas9iKbvau55QimPBZl0X6j+n1af3E/dc8c5PDk2+ziQ4qC/BYRIyskHW5xYAYFInj1g+
	 KIn4v+3SsllzMbAQ37wv7yDmZUdn4AskKxHg2r+blKUVhGOfsujbZNPWKbtU03utZ4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xafRKQdt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0E4606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xafRKQdt
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67bee1f693bso883144d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796829434; cv=none;
        d=google.com; s=arc-20260327;
        b=ouGs248a9B/9N61x4BUdPbFLYOa0WBJ1QCzatoJNkEIfTPm6bFNj7FXELA74Hwr6RP
         xFUWDfo1+FaA3gjWkIdL6kjo6nV2On9iXIooCgHbPrQuriIYXx9lrNtd9rC1P23ImrHJ
         ZRlUphOuIYZOxTwEtW9j/8Y0W3lXv8y747hHXIZW3JonRf6Y/BgiHrWqoK0SKqrXoxpB
         NapHDzYmNmBysCyglVx/vOBvtT9CZQqgsb7dU8dL4gTdm1HIxExgI4XRBm8oCkjNRVI4
         INke5WpZ61rT9aKOSbP39H4dmz0KrWS+T3RIKhBb4sbpmnP0wtCE8rm9wOXcyc+V6BGQ
         avlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OvGYa+fyHBKh/jMaI5GTAu6qJT5epjNSffcyKMB3Ghw=;
        fh=UWrzUn91iejonJgq56a1GEGKLhnykf1DSyF4/JPA6mI=;
        b=aKhkkFR1vUKiQqA/lmrvXYokODsCAaS0GiSxvLkkJuq+zz0uozbCk0N9h3HIvLuooh
         124EtXBBvTtz7t7dtIIiuWCQRoPPNTemR+ySV9ZQaRG0x9RJzWTQ5l1Jqr+NT4i5z4Wx
         M/UgeTFRmY4X8CNbTD7RbgRmUiZBDjk6yqo3RbXsYpkwVV7MloM5agqxerH2mgUw4mL3
         nSy8q0K+iBhowahF5BKXLcbtra+UXaVNAaFVkcidkncZRmR67YJkAASHASU24JxnLSD3
         zkyg8ZXQyPL69DGClFfkto/ckNaDJtVs2+Xdd7f0KEVY22cRaU9lYREYStqcrmgsCsBS
         ocbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796829434; x=1797434234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OvGYa+fyHBKh/jMaI5GTAu6qJT5epjNSffcyKMB3Ghw=;
        b=xafRKQdt6ByUVne9MD5jOeyQvFerLFSqyQrrHrRIMiwDwiTOD9vkxDhWlnJxlBBc3z
         vNvCV5BfFOKqSaHyrsPR0RohiL3JiPXNOMcfx/TY9ltgkUa054RouGVDB7h6UuRFSL5B
         q8WV7Uj6D+bmyXEwIMZLjtr782IvGEbXRLesxDBINJ3vMf/tXxkptg38bt8Qi7lQsVhN
         E+++vPEycU0wfXXyHEk0laNgkmYnMT+1GpolWZZNO8R3cOaiaIzWluj0bL/6u/M6nkGB
         DraSoG3nvQwuOOPT/AfibDHuz8RAv5+CyrQlhvUtWCtF+AhDyDxV8o50Vw5Gk/cD+DK5
         2gCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829434; x=1797434234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OvGYa+fyHBKh/jMaI5GTAu6qJT5epjNSffcyKMB3Ghw=;
        b=LoGQORZF7ZcVAZe8pa6wHDDJOyY1keEbhK4BnF8F+JN7X8sVaBBS+B5tMf7lW65rJE
         vjmH0Lyc1LUHFPclmuu3+J9rs+eo/Laa8SZTUJOOkZDKYDrM22tgJ6KEqbc5vsP8uOAM
         GScL+4diUikzYvT54GpGIAb++zoAzSXbE87HDxmEoulUp4IPJ8X2Pa5X7wK8bYS4DO9s
         jhG2nOzZMVPZjfTamKzEa0ovI36U2CEc8Q463y6CReGQC0p9agiMRiKz2FH4WOzt7kF/
         cNf7dVkUrjyuR2lfNOAsvKCg0erbtCWpnvrdOSGNU4Zeef574fQ73YtaPghSMRxZ0z+W
         2XNA==
X-Forwarded-Encrypted: i=1; AL+hErEV/DkFmXL9AqWSWE9RM+mFVCSp9K9mlFMsVgg9LeehtART1JSugWM9xi48kMNV1hbsXlCP0mv0/NMhK9M=@vger.kernel.org
X-Gm-Message-State: APuU4Z81zNH5xBldtSmaEisWXfrubfSVb1Grh0+fdF74WsmWMCLx0SCh
	XDEE08WgVfXX9DSTTotGzplhey4DBdLkz5AhMnvwgcgl05vmVoHySlYyQdcFgAE7QdIm6IdanYJ
	nRfQ0ltUrKfgSdFMvktO16qNnRKsn1lc=
X-Gm-Gg: AZFdTZe7sYb3EPlWWcgv3AVjoO2pKslZzOnt+GYVnTXW6V1Uh91EfMAaKvOA/uE5sJX
	UbOOOzR/ZlVp0rYiOEAYSTNCHvZBJp9RsxjbBQafaxnUWMOsX1MbgvKAI8kMOItDThOyhq4eLBS
	2fU3b/TWMpS63NDw2+bGJPBOl017PTAj2MrJrIDSpMTlXyhXZl/7tTbrxWQB9dYOuTEwfpQsN/i
	Nsprs7878Qvjw7i8DGuLj3wvBzbnjHDCLwp5S+gt9cTHUurZiGnR308lwCK4e7xMfO6sB/u51bX
	evR1Lu4drIZCZRSL4fX+98WpmDstCGASt6naSCeA/Fgv0U14Mc5bdjbMKU4NEvbxXsLtjtuzllT
	XV2BahH3dfqZ/lc0B5kY9cFXR4htZ9unpDwpPJS54CbTEn33HqxAddz3hTd79gibv+8t7KPB0Kg
	IQJNdhKznxrS5qldurTrlmqsEiMmBUJqAtWa6OHwGt1e51cd089y6uS4hktDo=
X-Received: by 2002:a05:690e:801:20b0:67d:c29e:944e with SMTP id
 956f58d0204a3-6802db22bd2mr840482d50.48.1796829434198; Wed, 09 Dec 2026
 07:17:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-selinux-isec-igrab-v2-1-8758b9dfd660@jamessawyer.co.uk>
In-Reply-To: <20261209-selinux-isec-igrab-v2-1-8758b9dfd660@jamessawyer.co.uk>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 9 Dec 2026 10:17:03 -0500
X-Gm-Features: Aa3M54qSYz9OjYzBw1b-W4KgKBh-UHVLC2bjl9t3ci1Z7RpbXm9QAVvcqc5SvAo
Message-ID: <CAEjxPJ7p+ia_n7HeooHD8R70Dy+k+CKfmh1mBuNzLdzTzaPkNQ@mail.gmail.com>
Subject: Re: [PATCH v2] selinux: take the inode reference before unlisting it
 in sb_finish_set_opts()
To: james@jamessawyer.co.uk
Cc: Paul Moore <paul@paul-moore.com>, Ondrej Mosnacek <omosnacek@gmail.com>, 
	Al Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, selinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:28=E2=80=AFAM James Sawyer via B4 Relay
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
> Unlist the isec with list_del_init_careful(). inode_free_security()
> checks the list with list_empty_careful() without the lock, and the
> release pairs with it, so an eviction cannot see the isec as unlisted
> before igrab() has finished with the inode.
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
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

Would appreciate a vfs maintainer confirming that this is correct but
it looks right to me.

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>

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
> Changes in v2:
> - Add the missing Signed-off-by (Stephen Smalley, Sashiko).
> - Unlist with list_del_init_careful() so the release pairs with the
>   lockless list_empty_careful() in inode_free_security() (Sashiko).
> - Fixes: 1da177e4c3f4. c9180a57a9ab only moved code that already
>   dropped isec_lock before igrab() (Stephen Smalley).
> - Cc Al Viro and Christian Brauner, as Stephen did on v1.
> - Retested with the v2 code: 40 of 40 in-window unlinks, no KASAN, no
>   lockdep splat; the original order still reports the igrab() UAF.
> - Link to v1: https://patch.msgid.link/20261209-selinux-isec-igrab-v1-1-0=
5173c1bbc4e@jamessawyer.co.uk
> ---
>  security/selinux/hooks.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)
>
> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 5f6a81868341..48b27fad02d1 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -601,10 +601,18 @@ static int sb_finish_set_opts(struct super_block *s=
b)
>                 struct inode_security_struct *isec =3D
>                                 list_first_entry(&sbsec->isec_head,
>                                            struct inode_security_struct, =
list);
> -               struct inode *inode =3D isec->inode;
> -               list_del_init(&isec->list);
> +               struct inode *inode;
> +
> +               /*
> +                * Take the reference while isec is still listed: once it=
 is
> +                * off the list, inode_free_security() no longer waits fo=
r
> +                * isec_lock and the inode can be freed under us. The rel=
ease
> +                * in list_del_init_careful() pairs with list_empty_caref=
ul()
> +                * there, so igrab() is done before the isec looks unlist=
ed.
> +                */
> +               inode =3D igrab(isec->inode);
> +               list_del_init_careful(&isec->list);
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
