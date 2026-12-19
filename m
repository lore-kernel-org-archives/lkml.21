Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797695430;
	b=mzn+jr8mMPXPDBx0Xqq5SyQ31u1n3enS8Yfa+GGgVwqgADRTtk9l8XgOoW0Kma5plgTY
	 TQ8zinJotZa5zkWC5FSZ1pNK+3CyVBmYy3S89zUnhEBYhZRIZZfnNYE8WmDzbbjzpoEI7
	 xED5kcPTyKJjnprA4SLYFC/ily/AWQm7T6QptHcpOx/HteHABS09tRTE7yeiZR/Bh8uCK
	 owogwAwqMYIfuohvlAm/KmC9Qwit7FUpUiHC0yb/dfeSDWBBig3qm/yyuPvWO/53F4Czz
	 x0a2uQYuTHAsoMO+K0suE/joX/VCkWhZoMpbguMrJyxBHYN+dCNUbrqhaYyTJ7AXnqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JfDGCVbAmx89+9N6pCImpTeVEAzW+1Bj/PmU5/L0o/Y=;
	b=KZPjHKXL2/RNsrZzerK7QPaVV6sJUh8YhnBJMkzznTG2GhPKBuJX/bMyoEG2Hk9pny/b
	 p9wbexYD+Dk81oaN+wq7ottM+TdHHne+Ic85sj9icecuKRVsm8t8y/b1Q+2ltc33oRJ8x
	 JCh+FhcDFc8JI9Xm5C1mEN7mK9ijq19woE9OOrubltR1V9p+7Ie72aGQdXCJ45Cf3qkMk
	 HHE4MZ4nvM+pBld76WzyQMmUjO0cj6g4IBxTeVurpOuJ8/ZMKPKWtyv3owJH52Uu2myO1
	 56aU/9Rk67yqk2gqF3DsPC0nkIToS38f5CkR8wTnALloLrg4fGrap2LUpfAZKdpV3Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yevAZcrJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BAE606A686
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29BAE606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yevAZcrJ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso2468245e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:50:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797695425; cv=none;
        d=google.com; s=arc-20260327;
        b=YsGN+le7H8qbVTmU9NHSbO5dNasF37HQFIvXVhwVjh0anYDRXspvHoY1X8B4UHjncx
         lnFBAKtaS9o+sT93pscD+8pMuc1Wv4UzLsGPl/4hsMv1qC5whAkhDOeYWU4tNrdI69cU
         WN0L11lwHTuzBB2pJJSJUD0AlqIgHCqzOH2NjrMk4ZXzgvK9XpgyneDdqxcruyDcRh42
         4ujlw7t4OSPMKGRjrEwZ4ll1yYWRo88mgxePdS+XTygRJPpYwD9WCwuSNLKIS5XxjxW6
         Eb9TEFo4m19q+KXKeNdbkEkd0KHFqsbd1iHrwfqra/6mWbCJxIpEb6ypPvk0Oh/Jxzm/
         uuvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JfDGCVbAmx89+9N6pCImpTeVEAzW+1Bj/PmU5/L0o/Y=;
        fh=jVvEcTSGvAbUvLIWC29s0NclGjlF+ichKv1jSsCUDcs=;
        b=Gok4Cw7Y+Ymbnjj0Tlu/xbu7noRopeHeF+BI0mbOujZOWtgfhwmOE44DspO8cgrgiV
         zdqBaCUl+ZWERAH8tqVbYkCKQj2rvHlJfznhAA40/TsUflYMRbuQPdpVDZ9uTJqd8ipu
         xcWCZ6jzuRQkXjqT2TZfHyxS7NwHYIQovaP66i5zk+sOyKQP/r2jnCc/sfvci8WjWYI5
         CqVwf/SbUd6ctt8Y+ymfCikNaCE+SZo6yNyjyyABt31zjiC6LQylAr0rvSc7zZmwwg0v
         GOALHMN7CEGMCb3kNHPaQjnAfcz+CItbHRRuwGcwuwekKDd+XuOLdyrR2rkkO6TTGyMG
         AXoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695425; x=1798300225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JfDGCVbAmx89+9N6pCImpTeVEAzW+1Bj/PmU5/L0o/Y=;
        b=yevAZcrJBLsV0oE18UGgr9BgppGCG8M9u5/5+/v9qdSXWqM6stolfiiWEPLnqbbi8L
         vDZny03mm54WjrOaQsgqbL+pCkXgLLwm6mWJjRo58//LYoir/hv2IGPJCXe1cy/JCGBA
         Cd9gUaY6opFmGmxm/I8yAy0ksB8D0j6M57qZl6hPDURg5QWWp11U8qMj/po/PjyAw50a
         jGN1i6H+9az+0AbpjTsSvzb7EnPnJp3b4OxfLE7BZYQ9nlIDUN8MqHAUeoW3Wz7Y6HXG
         DpXCwSCKfkHX840XRmov/v5scXKy+PvgolJXvWK30Skz9/QM9CpEIbRBsbPAaMQmGp1i
         QoiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695425; x=1798300225;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JfDGCVbAmx89+9N6pCImpTeVEAzW+1Bj/PmU5/L0o/Y=;
        b=GbNUN/xbs4hvBT/B2imTGOLoJrAV5IJOKSJIKw43fDhPlcGgPv3C5afPrChuTL8Hww
         Y1j7Lbl9PlHs4UuxUYTQICD2ziIi+0yVEYisdLb+vt/X1dbT3O3y0W+HQJDUCy7TxiI5
         adVWYUrZuks8TaOHx+joNXM2Xk+EmOIS19ktjtHbKkJ7cGpoLnDzWG/A2sQgn1R7kDaS
         R2x0lvwELpE19nQWM3bVKDmOPzZIkNPRJzKsSdxmVjAVz2qk1Y5gEjJtLrIgtPX8J8iQ
         u9VWvTGwiQNLfPOlV4p4tGTEu+yw+6VwblANtDSG1akVNgbTKDsYeIj/x9sLr6ipADQp
         EEfQ==
X-Forwarded-Encrypted: i=1; AL+hErF164MZKprxflX5iEzl0Taf5lXDuBWSncJTDVGQa/6dS10oESCXJChaQFRmdMjg5Iq1/Vf2qCaPyRcgolA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh2uVjil95DMmGN57r+dNvjszchQ34uKO5LtkewTSfpsWztQ+C
	KCuOadadltd+K8wX4S4ZWlvC2T1WidcC2NyqSP5hY/zPGaHBJsTWakfyBzV03lSFeuE2QOyCjcP
	XIsbsRI+o3O3+Bd8XwBPEljWWdpySWj3qK4oI84Q=
X-Gm-Gg: AZFdTZcr8cQ/UHeL0YHfi6KhkQYN4ri0oC/pJsVSVcDbYew4vdl/iU9quhnBIM/OXm9
	MGebGJdlpccfqPoy5mR6CxOnvXjeQR+gl3AwsUevjTxfIqjdoow+ch8dvJpsXR0DuAfQlNrcVA4
	NDb7ez80CYEg+rTfq0Lv9C+I2PIq1/Mmaon1iwA3Jc2WWVnT+1aasB2lZchRZRQgdLq9N2+lpxH
	0NuVT9ojIRVAwF/MfKKyMTE67ZKF67rhZeN1b/WXJlGs0o37M1aXntjNr45GpXKoYZHi4/TMwFB
	eJbCYo7fHLA/RRdSTBZTrIEVK7UrF4kEv1Qrbwoqf+KIg34YD+6jPGYgd1TF4zScVmvm+TuEzBc
	U0w/121MS3HBPgAv0XOY85/OdH9/jP81P+JjtO4tvKm+vdlt4BKphuhZS9mM=
X-Received: by 2002:a05:600c:3e05:b0:4bc:9068:fc5b with SMTP id
 5b1f17b1804b1-4bdb255768emr32996575e9.17.1797695425301; Sat, 19 Dec 2026
 07:50:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CB9247A8165D975F+20261219151202.4027873-1-huk23@m.fudan.edu.cn>
In-Reply-To: <CB9247A8165D975F+20261219151202.4027873-1-huk23@m.fudan.edu.cn>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Sun, 20 Dec 2026 00:50:07 +0900
X-Gm-Features: Aa3M54orv0U0sorvc9VpULiXvmK2ZgtGoUDX0d_bsYp3RWEUq6XsqYYc16h8PjU
Message-ID: <CAKFNMonP14OSp5MBi09wNZy1x1V2uESvYTjKy8waQCz70OpN5g@mail.gmail.com>
Subject: Re: [PATCH] nilfs2: fix use-after-free of ns_writer on remount failure
To: Kun Hu <huk23@m.fudan.edu.cn>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, linux-nilfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 12:12=E2=80=AFAM Kun Hu wrote:
>
> Commit 8cccf05fe857 ("nilfs2: fix use-after-free bug of ns_writer on
> remount") kept nilfs->ns_writer attached across read-only remounts so
> that lockless readers such as nilfs_construct_segment(),
> nilfs_construct_dsync_segment(), and nilfs_clean_segments() can use a
> non-NULL ns_writer without holding ns_segctor_sem.
>
> However, a filesystem initially mounted read-only has ns_writer =3D=3D NU=
LL.
> On a subsequent read-only to read-write remount, nilfs_reconfigure()
> clears SB_RDONLY before calling nilfs_attach_log_writer(), and
> nilfs_attach_log_writer() assigns nilfs->ns_writer =3D sci before
> kthread_create() creates the segctord thread (while sci->sc_task is
> still NULL and sci->sc_timer is uninitialized).  If kthread_create()
> fails, e.g. with -EINTR when a fatal signal is pending, the error path
> calls nilfs_detach_log_writer() and frees sci while concurrent tasks
> (such as NILFS_IOCTL_SYNC in nilfs_segctor_sync()) that already loaded
> nilfs->ns_writer dereference the freed struct nilfs_sc_info:
>
>   BUG: KASAN: slab-use-after-free in _raw_spin_lock
>   Write of size 4 at addr ff1100000b607928 by task poc/1025
>
>   Call Trace:
>    <TASK>
>    _raw_spin_lock
>    nilfs_segctor_sync
>    nilfs_construct_segment
>    nilfs_ioctl
>    </TASK>
>
>   Allocated by task 1023:
>    nilfs_segctor_new
>    nilfs_attach_log_writer
>    nilfs_reconfigure
>
>   Freed by task 1023:
>    kfree
>    nilfs_segctor_destroy
>    nilfs_detach_log_writer
>    nilfs_attach_log_writer
>    nilfs_reconfigure
>
> Fix this by creating segctord and initializing sci->sc_task and
> sci->sc_timer before publishing nilfs->ns_writer via smp_store_release()
> under ns_segctor_sem (paired with smp_load_acquire() in lockless
> readers), freeing sci locally if kthread_create() fails, and deferring
> clearing SB_RDONLY in nilfs_reconfigure() until
> nilfs_attach_log_writer() succeeds.
>
> Fixes: d0d51a97063d ("nilfs2: fix leak of nilfs_root in case of writer th=
read creation failure")
> Fixes: 8cccf05fe857 ("nilfs2: fix use-after-free bug of ns_writer on remo=
unt")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kun Hu <huk23@m.fudan.edu.cn>
> ---
> Tested on next-20261218 with KASAN, lockdep, and kmemleak enabled using
> the concurrent remount/NILFS_IOCTL_SYNC reproducer (301 -EINTR thread
> creation failures hit with zero KASAN or lockdep reports) and RO/RW
> remount lifecycle tests.
>
> Reproducer & config:
>   https://raw.githubusercontent.com/pghk13/poc/main/nilfs2-nilfs_segctor_=
sync/repro.c
>   https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20=
261217.config
>  fs/nilfs2/segment.c | 24 ++++++++++++++++++------
>  fs/nilfs2/super.c   |  8 +++-----
>  2 files changed, 21 insertions(+), 11 deletions(-)
>
> diff --git a/fs/nilfs2/segment.c b/fs/nilfs2/segment.c
> index 05c33c978b82..7992a555f0aa 100644
> --- a/fs/nilfs2/segment.c
> +++ b/fs/nilfs2/segment.c
> @@ -341,7 +341,8 @@ static void nilfs_transaction_lock(struct super_block=
 *sb,
>  {
>         struct nilfs_transaction_info *cur_ti =3D current->journal_info;
>         struct the_nilfs *nilfs =3D sb->s_fs_info;
> -       struct nilfs_sc_info *sci =3D nilfs->ns_writer;
> +       /* Pairs with smp_store_release() in nilfs_attach_log_writer() */
> +       struct nilfs_sc_info *sci =3D smp_load_acquire(&nilfs->ns_writer)=
;
>
>         WARN_ON(cur_ti);
>         ti->ti_flags =3D NILFS_TI_WRITER;
> @@ -2320,7 +2321,8 @@ static void nilfs_segctor_wakeup(struct nilfs_sc_in=
fo *sci, int err, bool force)
>  int nilfs_construct_segment(struct super_block *sb)
>  {
>         struct the_nilfs *nilfs =3D sb->s_fs_info;
> -       struct nilfs_sc_info *sci =3D nilfs->ns_writer;
> +       /* Pairs with smp_store_release() in nilfs_attach_log_writer() */
> +       struct nilfs_sc_info *sci =3D smp_load_acquire(&nilfs->ns_writer)=
;
>         struct nilfs_transaction_info *ti;
>
>         if (sb_rdonly_any(sb) || unlikely(!sci))
> @@ -2351,7 +2353,8 @@ int nilfs_construct_dsync_segment(struct super_bloc=
k *sb, struct inode *inode,
>                                   loff_t start, loff_t end)
>  {
>         struct the_nilfs *nilfs =3D sb->s_fs_info;
> -       struct nilfs_sc_info *sci =3D nilfs->ns_writer;
> +       /* Pairs with smp_store_release() in nilfs_attach_log_writer() */
> +       struct nilfs_sc_info *sci =3D smp_load_acquire(&nilfs->ns_writer)=
;
>         struct nilfs_inode_info *ii;
>         struct nilfs_transaction_info ti;
>         int err =3D 0;
> @@ -2515,7 +2518,8 @@ int nilfs_clean_segments(struct super_block *sb, st=
ruct nilfs_argv *argv,
>                          void **kbufs)
>  {
>         struct the_nilfs *nilfs =3D sb->s_fs_info;
> -       struct nilfs_sc_info *sci =3D nilfs->ns_writer;
> +       /* Pairs with smp_store_release() in nilfs_attach_log_writer() */
> +       struct nilfs_sc_info *sci =3D smp_load_acquire(&nilfs->ns_writer)=
;
>         struct nilfs_transaction_info ti;
>         int err;
>         size_t i, nfreesegs =3D argv[4].v_nmembs;
> @@ -2881,17 +2885,25 @@ int nilfs_attach_log_writer(struct super_block *s=
b, struct nilfs_root *root)
>         if (unlikely(!sci))
>                 return -ENOMEM;
>
> -       nilfs->ns_writer =3D sci;
>         t =3D kthread_create(nilfs_segctor_thread, sci, "segctord");
>         if (IS_ERR(t)) {
>                 err =3D PTR_ERR(t);
>                 nilfs_err(sb, "error %d creating segctord thread", err);
> -               nilfs_detach_log_writer(sb);
> +               nilfs_put_root(sci->sc_root);
> +               kfree(sci);
>                 return err;
>         }
>         sci->sc_task =3D t;
>         timer_setup(&sci->sc_timer, nilfs_construction_timeout, 0);
>
> +       down_write(&nilfs->ns_segctor_sem);
> +       /*
> +        * Publish a fully initialized writer; pairs with
> +        * smp_load_acquire() in lockless readers of ns_writer.
> +        */
> +       smp_store_release(&nilfs->ns_writer, sci);
> +       up_write(&nilfs->ns_segctor_sem);
> +
>         wake_up_process(sci->sc_task);
>         return 0;
>  }
> diff --git a/fs/nilfs2/super.c b/fs/nilfs2/super.c
> index add1bb8a1664..b86259076e59 100644
> --- a/fs/nilfs2/super.c
> +++ b/fs/nilfs2/super.c
> @@ -1180,14 +1180,12 @@ static int nilfs_reconfigure(struct fs_context *f=
c)
>                         goto ignore_opts;
>                 }
>
> -               sb->s_flags &=3D ~SB_RDONLY;
> -
>                 root =3D NILFS_I(d_inode(sb->s_root))->i_root;
>                 err =3D nilfs_attach_log_writer(sb, root);
> -               if (err) {
> -                       sb->s_flags |=3D SB_RDONLY;
> +               if (err)
>                         goto ignore_opts;
> -               }
> +
> +               sb->s_flags &=3D ~SB_RDONLY;
>
>                 down_write(&nilfs->ns_sem);
>                 nilfs_setup_super(sb, true);
> --
> 2.43.0
>

Hi Kun Hu,

Thanks for the report and the patch.

I am currently reviewing your first patch, so I will continue looking
at that one for now.
However, Viacheslav has already sent the pull request for the upcoming
merge window, and with the 7.4 release coming up and the year-end
holidays starting, review bandwidth is very limited right now. As
Linus also noted in the 7.4-rc7 announcement [1], kernel developers
are taking the holiday season off and deferring LLM-assisted
reports/patches until after the break.

Could you please hold off on submitting further LLM-assisted patch
proposals until after the New Year?
We can take a closer look once things resume in January.

[1] https://lore.kernel.org/lkml/CAHk-=3Dwg+YoaaypJr9FubZPmc2mfMyXKQ3jd1hxu=
28ZQsH9M5QA@mail.gmail.com/

Thanks,
Ryusuke Konishi
