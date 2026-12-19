Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797675712;
	b=eThx111Z3419QDX7nLPThaKbo0Ob9yuqcgsuMQ4G6RVcqp2xXfnRf2wdZB1AVf6Qqixd
	 VBBpyWUlRPUy+Lv/yFAbAt8TP2D75jTwVa/6ljUlKTs2QKRR+y9S7QbRaXwqiVthBbpeh
	 iix26H72DTz1AJyrMAp75cxrzojq3Zuvh+/iXxNmnmKKEQx8KPS74BW24+7gb4g9OHeni
	 +Xkei9yN0rKJvC5zpRHNflgoUkNHRwdh2GwpuhEkT5fg1noCExjw8CP9zuZVt+uS/XDvV
	 e3/rAp/X6T5xZLe3CdcNDoSThUfCSZK0AM/JC7/+HPNvIG1r/3Mb4OC1VcxQivPfnyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p8JmUuHkKw8CvfH/6DYFcIgeCU0WfB/FizF/VoEQsjc=;
	b=GVDmCIhzT0DqZ3ydHu7orVTzlnbLZAaunLOy2rI8Q+ebg3ZT5sGbiGy0XoFZHZdugkw4
	 G0bdx07piZ/mT2dpXtyXN7J8ZvWl8i3IA9OiubgrDS4husRXWzu3P2SWjhftb/ZJmqtxc
	 kKnwXwzrggxCnMOXGgmPhSv2UYzzGoTAJOIWndDFxh4mKvZTSNqBBr2ZqGqY/y8xVJQea
	 jQaY7izRLzcNa6PJL3+a56NwspilPcDMxt71EiC64b1TUy6t8DGuZOlKgzlVwjLHyKbxq
	 0q/m+qGCthV3v+JWYdjvd9Zh4+sLNHKqAJSRBOWPVTQ4QJPI+8FIM+pM6Tvn8LuMDow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHblVVlx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B22606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B22606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHblVVlx
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so3167875a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:21:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797675710; cv=none;
        d=google.com; s=arc-20260327;
        b=ir0ot3FDW5IvAgZaGYKXP/8sB2Dcmg5m7F71owj4Y7StjnST+RHuTt8q0BNMKinFck
         ELbMjstWzSdREEZYa5aXl6DE8fPND24z2uN4AaMywvfpwIdTzXZ/4ZNku70frPqxdEsJ
         t4zKZ0UcXwne/d+D8SD4OP2Xm3rjPRcHBl3c3B0em/XJkehLJKiqbFHvvUtbefDvXy3H
         CtztHNOKfkndaL50tQOpSLwseW4xfNBdmr7J5kIj6hC80KNGLLUaHgdv7Nw4QIEnHL2h
         xRTm3537m56DPQAbJ622dwapzsiR7e3g5eDlyAP9aD/4m0s/mqxndDzSmQofwdOpNe94
         Y8Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p8JmUuHkKw8CvfH/6DYFcIgeCU0WfB/FizF/VoEQsjc=;
        fh=9yBA6ff1J0jU0YnDpIUcG/SnHu/JBgyHbKRMoL2PwEQ=;
        b=qlWabxzRtwajMQTWN1ecNfQp6Lmve3Ykg1NggC4DRe1O5DTUKCLs8HlnrZ7yflq4DS
         NMVFoXWmIM8TS+luhyWs2AkSJOF6tJwXiG3ZNZ4MKXiiQoZRx0p6AVlX5EjmBL2gjRSG
         /4ghRwoXTQQwf+fsIgxGbzpdzmi4B03KfiyaWhOQdITHGtAMYWbzVH3UvgpGHt7QIS6X
         SjvV2aNKYmGF8cGnff3XQoXpipDwVJLwddFzUtCAtoT/8Swy40j7r7fVV8srecT7JjDZ
         /tu/dIyA8hkPK60CI2xrJyPCycMnd/0piEi4cim2dZs24q7q7sRV1zm+9+5K1eygH9hV
         3Z8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675710; x=1798280510; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p8JmUuHkKw8CvfH/6DYFcIgeCU0WfB/FizF/VoEQsjc=;
        b=fHblVVlxL+mrGq92RPJgTDu2YTz6LLb7vwYaloFXprXEjzrN99F5U/NzrMNisiWLG7
         RjzV7hfmDO7vA1F81qnUGqg511yvkOprKDBqHxBqZUsEF2u/JRgZ1apaRzkkulLI/eI4
         WSuyvdKKZzN9ohnyhYKqttOyIzvMC33TIXjD1rd/3hQgN+RXWa0h9bXQyHIuf/OhM8Y0
         2/31G6AEMui4kPcYMrK6+GbN2YiTBb3yYTvGcVhV3/UImDM+SIgfLVZoe5icQgiia9zU
         T1cxFp5rwbQ0OdPIcYuPsssrp1+Hb5Ca44FqrRF5GE4JhqrcOyr0JhO1QlVUQNqLW1i6
         4iAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675710; x=1798280510;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p8JmUuHkKw8CvfH/6DYFcIgeCU0WfB/FizF/VoEQsjc=;
        b=aP5OuHCjkG+n8zxbANmAbJ5fJ6FAMPwIhc14wq/X2nZoYjlSQiB8PV6NxWyh8n4Zi7
         5KrMo5e7Wz+ftUUfTmC9JnOWml0f+4BE9R4CY+XY7xKF/4H+7eWkh75YImhT4W+Dwwt7
         /2xYtgtAmdOr+PV8a61XlpReRQJgMXg1Udi412XIulEfm6K6u1pbGMi8cg50f4MubX9e
         tKEgpxXwASRTHQ7kKdyjRgT9RykMCJOqlgXcLpy3yxnJLXw/ZO7x1k+5HtGuFkiAO6WT
         EfWsXCBf/Ysr7qfhKVVdENK/+c3Z39yzsW4gj/QcWyddgHIeNoNndL2b2j6jB4ZtZCXR
         xicA==
X-Forwarded-Encrypted: i=1; AL+hErGqKnbI9Kn7F50bGIksDfOYh/EyNHVLzmxF0SfaACMbdG1kxR5Y5HEI/aQAB2RWZmXtRlXJ2msyCIfIxqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw2dF67Ao+pvxKNqKwNVIk25/vEXL85jJOQgZ2xMXIzoKUt9kC
	fLwHuIRxCc5pgHmBAmOyXlwMrlFWTmK9IYi6xFr/qjVi5zylAtqCYC9RD+FXzMfI0CU5LO4xuxf
	Vrd2OBa/U6eXlrRR/QHmneNlwtBS9dfY=
X-Gm-Gg: AZFdTZcc3tSquGfRJ0j/zBbceYTdxiz9AHOLlfCjx9+80BQpJZkTpRMl4titREkRy2K
	tYeTAZQmVTqLOnbEmCHzCMyRbNI2olN5RrMFTdpgraQ/mZrQH5NF05JbxzuUUkgu896cQ3VirRC
	3JsGwvYM2qedW/7Ikm9LaE/hkY9kR8tIniwHTS7GnfFerf8IST0mvx4/77AbtI4QNMFkulsjo+t
	9Zp3f4/cgS91sbUr8sncDo+VQCCrAo/bk5XJWk0YaMMMjNgLQ5aeTRSkWB1RmV4XP9LrsB2E65Q
	8cPbVHVpNEruOW7AvZw4W6MaA1ZPMZF+HaijV+10IPv4OWb2JyYXTJrnCFHnveSq7BpT3MnBZPh
	oP8nb4GIs2K8CRW9/SSTMHo0mytitqyF3LCuqHn4hnFP7NKqk93n4XbPJkwqp+RnZMHpCAWpIlu
	XTyP82mZpvBxh2K5c=
X-Received: by 2002:a05:6402:1d4f:b0:6ce:6a8c:ff5e with SMTP id
 4fb4d7f45d1cf-6ce6a8cffb1mr463985a12.16.1797675709847; Sat, 19 Dec 2026
 02:21:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io> <20261217-b4-ovl-fixes-v1-4-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-4-96b0ddbee4fc@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 11:21:38 +0100
X-Gm-Features: Aa3M54q6DtE_w2Vtcw7mVRyeZvyKVcfMhCpk6ovSStkpJ-I3r1UI8hTpOtapZ44
Message-ID: <CAOQ4uxi3ARZzksnPQw1kaRw7RHK-enV=mYOqc5B6ONfYg7830A@mail.gmail.com>
Subject: Re: [PATCH 4/5] ovl: don't cache an interrupted readdir lookup
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:26=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> If a process gets killed while it lists a merged directory, everybody els=
e
> can miss a file that's there, or see one that's been deleted.  A failed
> allocation can do that too.  The wrong entry is in the readdir cache, and
> stays there until nobody has the directory open or somebody changes it.
>
> Overlayfs looks up character devices to see if they're whiteouts, and som=
e
> other entries to get their inode number.  On NFS for example that returns
> -ERESTARTSYS if the process gets killed.  ovl_check_whiteouts() only pass=
es
> on -EINTR, and after any other error it takes the whiteout for a file.
> ovl_cache_update() hides the entry for good, whatever the error is.
>
> Fix by returning the error and leaving the entry alone if the lookup got
> interrupted.  That's -EINTR, -ERESTARTSYS and -ENOMEM, and everything but
> -ENOENT if the process got killed, because a layer can turn that into
> another error.  The next call looks the name up again.
>
> rmdir() and rename() read the directory the same way.  They took the
> whiteout for a file and failed with -ENOTEMPTY, and now they fail with th=
e
> real error.
>
> Fixes: e9be9d5e76e3 ("overlay filesystem")
> Fixes: 9011c2791e63 ("ovl: skip stale entries in merge dir cache iteratio=
n")
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---

Thanks for the patch!

staged it with one more fix (see below)

>  fs/overlayfs/readdir.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/fs/overlayfs/readdir.c b/fs/overlayfs/readdir.c
> index f7ad63c92582f..8f68a6d28f9d7 100644
> --- a/fs/overlayfs/readdir.c
> +++ b/fs/overlayfs/readdir.c
> @@ -15,6 +15,7 @@
>  #include <linux/cred.h>
>  #include <linux/ratelimit.h>
>  #include <linux/overflow.h>
> +#include <linux/sched/signal.h>
>  #include "overlayfs.h"
>
>  struct ovl_cache_entry {
> @@ -350,6 +351,15 @@ static bool ovl_fill_merge(struct dir_context *ctx, =
const char *name,
>         return ret >=3D 0;
>  }
>
> +/* True if a signal or a lack of memory may have caused @err */
> +static bool ovl_lookup_cut_short(int err)
> +{
> +       /* A layer can report a kill as another error */
> +       if (err && err !=3D -ENOENT && fatal_signal_pending(current))
> +               return true;
> +       return err =3D=3D -EINTR || err =3D=3D -ERESTARTSYS || err =3D=3D=
 -ENOMEM;
> +}
> +
>  static int ovl_check_whiteouts(const struct path *path, struct ovl_readd=
ir_data *rdd)
>  {
>         struct dentry *dentry, *dir =3D path->dentry;
> @@ -364,8 +374,8 @@ static int ovl_check_whiteouts(const struct path *pat=
h, struct ovl_readdir_data
>                 if (!IS_ERR(dentry)) {
>                         p->is_whiteout =3D ovl_is_whiteout(dentry);
>                         dput(dentry);
> -               } else if (PTR_ERR(dentry) =3D=3D -EINTR) {
> -                       return -EINTR;
> +               } else if (ovl_lookup_cut_short(PTR_ERR(dentry))) {
> +                       return PTR_ERR(dentry);
>                 }
>         }
>
> @@ -599,6 +609,8 @@ static int ovl_cache_update(const struct path *path, =
struct ovl_cache_entry *p,
>         }
>         /* This checks also for xwhiteouts */
>         this =3D lookup_noperm(&QSTR_LEN(p->name, p->len), dir);
> +       if (IS_ERR(this) && ovl_lookup_cut_short(PTR_ERR(this)))
> +               return PTR_ERR(this);
>         if (IS_ERR_OR_NULL(this) || !this->d_inode) {
>                 /* Mark a stale entry */
>                 p->is_whiteout =3D true;
>

This was prompted by sashiko and low hanging so I added another hunk
to your patch to cover also vfs_getattr failure:
https://sashiko.dev/#/bug/linux-ab20983f-de0b-4b55-925d-9c779bf97cf7

@@ -621,6 +633,10 @@ static int ovl_cache_update(const struct path
*path, struct ovl_cache_entry *p,

                statpath.dentry =3D this;
                err =3D vfs_getattr(&statpath, &stat, STATX_INO, 0);
+               if (ovl_lookup_cut_short(err)) {
+                       dput(this);
+                       return err;
+               }
                if (err)
                        goto fail;

This required moving the looked_up =3D true; in patch 5.

Thanks,
Amir.
