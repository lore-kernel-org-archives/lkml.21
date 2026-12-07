Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796668233;
	b=nY8TbzIr/+b6LIqLXaoEwy9ouAzKOwPWWyUnC7JgR2EqZyg8sbp6kw9tJOcM9pJ/DFGu
	 8IwmDexigqDwxFNKv3rfOYxr1uGlBUsouzPyPQ+2IYRznz3QMSbnu/J+oPiuTgZDOUrFB
	 qTMwVDph+fhlkINLcX7wUBd8lLFWwtpknkmqkacHAH6i+1tuJVbHJEZC5w6YkmdLjawjI
	 kLNx+lxtEmvMjw12YGoNz984ptg5sZfjEq3YGDes3NizxWKPLuTpO7hO9WE6IP8Mz99sd
	 +iECyq2Mts+h+LtJslJKKQLC7TbEHtv0cdLcG/ihp3D0FAlqJlre8uNdmKFV+BnfC2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ykrs88HVW2A91wUDMl5X9n+x5P3vSOY0csHh3zJgaSM=;
	b=NI2pJZez9WnyCVku7D7m5U/amnRrNPUwzB224cAente0Pd+S7aVq9f0lByBKbFRPi3TQ
	 A54JpP/mAx3Li+17LpCUpGYymbpcdqjCBrXaO6z7C65otLVzun++uDmMEQUWtWAFthaiG
	 X7sCzAKbcr2AN7gkUPh8g19gzcFpw+3JPXc5GUT5WGPwxTtsG7OFNZYSYLnaXS6fKMDbp
	 B38RW4PXg/6+QyiYmU9yoG+ZQ0Qsr2I4GN7JpVWT7TwwP83WXS2d6QvZJcD4QKgdiAoKN
	 9M+xrzo+8UnhcpOj983ZxB7fM6/OrcljRkukfvojLTbfEbDzgs8bdWfYc2mRhr5bT5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaYfDQGQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2223C606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2223C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaYfDQGQ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a358881793so2153027f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:30:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796668230; cv=none;
        d=google.com; s=arc-20260327;
        b=Fex7VYFsMBs+JPxi4I9pVFb+7FPXIZpuuGE19t3Nft6KtF4TvVkIFr4Mz409UCoTW7
         uq0Lm28PwvnrP0L7/d0hlhMdEKpFmwXilrMRz/zoRSnQBNYLcqvBKoNyCcMzk87jN7PJ
         KIft6ux/q9eW8T2eOXzRgglgjIXG65pBJv27pa1fKiEunaJ8HFH/IVmRqC1P3iU5UWOa
         7mLVawJucD6E/1fhEL6YhBb7Djk9aqWd3jRbuSHprLxYRi5XIMjYC//kBlevF8sGsg0C
         d/NqjFdczO/MKd1PnVJ3FRS90hL0vzWTigq1e298b+chL1ZxrV+Eqv9zdoDq8W0EvyIU
         +iRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ykrs88HVW2A91wUDMl5X9n+x5P3vSOY0csHh3zJgaSM=;
        fh=38xUT2Wctwwrk55U5SNipiVQ4B7RL+lv1dnsW1XQUZ4=;
        b=ffKJ4bgw5dpNnckDVhFN0MJ9aD1WPicoyW0HBPn/AdWPuNK+IyxroYidzc8N1QTCrz
         mzA/fNRs5Hnchhkub7MFOHNnDYPBFph2mnCoPoaST1P87ZrHvS0nh0/mSH3ZUbv2pvAQ
         zoCOSR6hxynabbifCH9UlCNQAqq46JqUZ1KVSR0FWGRJibrsSRw2nurOHWrzV38h1VqB
         K6Nz93OGn5xYFWpW4AGiJ7nlBLZfE4tlIOEa3NQmCWJlJ1aEuxw/w9PkWnOg0o/ynotl
         wxr0lbUEyq/Nej4cZmD9Cxe1jJbB4qPkInRXuDLE2UNRFD+rztObDPfUnxVVaX796GwS
         9rTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668230; x=1797273030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ykrs88HVW2A91wUDMl5X9n+x5P3vSOY0csHh3zJgaSM=;
        b=LaYfDQGQ3ZX+BQ3JWwW6ZN3DNkaam7ve6IiWvPtEWq8JeCnk0bBTGMOnzgKNnnTMUJ
         iBTLeVxSE1n7RTBshPtcdlKxMuSbQZhqMBW0CsCBa3xaJ9Q6OAjd5QS/9G309sewCsVI
         Cylt235Y9AW32gqBZ/pUR2V0jDZ1U1qWRR3xUjI9RWMRkVLbvZv7xjAOTYMPzArJ0V1H
         SOxzBtBySI5H2pj/jhF9wM3R0hoBAmmMUnt0DlQHazKunIdX7Wp9130BiR9R/226A3l6
         lndNmxR6gC1mzwcDDK6YstblFzxx3nDp4s5OYk9oBl7iyynHEpb1Qmd7nQlMcW3LwVQ2
         wdtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668230; x=1797273030;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ykrs88HVW2A91wUDMl5X9n+x5P3vSOY0csHh3zJgaSM=;
        b=qmNz5A8JFSjv8mwnUFzGwarjvLqAlVeKaXf7dUj0BpaPbCWU+GhIVdeVISCIE93YS7
         lsSwDykdP6YfS5/S9j4H2SpvfTHO2XgfTLmn5s3K4TjmfrsTrbOQ9rA7luuWIFc+oLpN
         BNtb3v4G8nkuT1qpvb1g6mp/KMPZAdv284qDybMMhlmitTJtTNFiY836jK+mrK/zK2lf
         /wxYyIx0jGczsih3IB4o+q6kVfiqkRlhuVd9r05KBDeaXjgcsWsx3oAG4aN3IudJtZ8B
         nUort+yi9piAjwd5z7Bu/x/5liQ8tQLb8h/zgqotgXDCxotpri9DLzwzTu7oSCRZS+ge
         cc8Q==
X-Forwarded-Encrypted: i=1; AL+hErFszbn08JMTXQo0q9ojrhcL33FsN5hnxR2dmumCVkHdWhKCT7PTXWlr9UjxfOjDG6b3mVfo0TkMxTvHWlk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnQn/Viej75EYfKT5yBgA8BrAWHkI2IhKevinj+8hHgFiPu/TG
	LWOtLO8VdxCNurH2+M1sGD2iCmuK0TNE2/rxN8o18pW+WyKf8Vfrm/DEthcDw4voXdLK3pf1mTF
	HqIBRm9vZln1xHQJCkb3NxoRn4QGYV4c=
X-Gm-Gg: AZFdTZeFR3Bjkabb2Q/ZLTBLq56RTmHuvY4wYiC+6Q5fYptQ/2Hu7wVY8diE2zapgNZ
	2o1Fm2x1g7+i9BMiN42D5/hpxdlhlkD033bedm5bwgVcXY7YOjemYwdSSpppDHSXCElAa/HubTr
	BJZiPTeNhIKa6rHDdtwdYcU24DDWVZVgizyZg+dMbhMgJiDuT+CgV7jbdm6UZS9ORUHk3XBUriq
	IbF9aQCl4Rm5TTVpWqSkRRaYI5NVk5lcYYZa65L8kJsbeFmG7YVCWiOtO1VjCDjeMw6PMnVj/Fd
	PBo3oB6dpPRAUfZWoFaLd+s+Xpk2sBqn7bHT3SnUIxlKz0QYDPP2ujADcSJ7aP2F5VJHmu88FAm
	Lke3wiH+aKXJBAYaDh0EY9k5Q3y48urSQz7SORQ==
X-Received: by 2002:a05:6000:184f:b0:48d:f470:6b3e with SMTP id
 ffacd0b85a97d-4d1e8dbd2efmr21979949f8f.13.1796668230221; Mon, 07 Dec 2026
 10:30:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207155107.3474802-1-x-professor@outlook.com>
In-Reply-To: <20261207155107.3474802-1-x-professor@outlook.com>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Tue, 8 Dec 2026 03:30:12 +0900
X-Gm-Features: Aa3M54rO4VhzPj2CZ3KDiI8kAo4_jP_msJKiMPDhZLACc0Wmds_BuV3HmP1EQC8
Message-ID: <CAKFNMonCdOH9fPHEQZK1BbDLMcrJ_knecnOG0EyB2=7zZ9adwg@mail.gmail.com>
Subject: Re: [PATCH] nilfs2: wait for sysfs kobject release before freeing containers
To: Yingjie Wang <x-professor@outlook.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: "linux-nilfs@vger.kernel.org" <linux-nilfs@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:51=E2=80=AFAM Yingjie Wang wrote:
>
> nilfs_sysfs_delete_device_group() drops the five per-device sysfs
> subgroups and the device kobject with kobject_put() and immediately frees
> nilfs->ns_dev_subgroups, after which nilfs_put_super() frees the_nilfs
> via destroy_nilfs().  kobject_put() does not guarantee that the
> kobject's release callback has finished before returning: with
> CONFIG_DEBUG_KOBJECT_RELEASE enabled, kobject_cleanup() is deferred via a
> delayed_work embedded in the kobject, and the release callbacks
> (nilfs_*_attr_release() -> complete()) write to completion structures
> embedded in the containers being freed.
>
> As a result, unmounting a nilfs2 filesystem with
> CONFIG_DEBUG_KOBJECT_RELEASE=3Dy triggers a slab-use-after-free when the
> embedded timers or release callbacks fire after the containers are freed:
>
>   BUG: KASAN: slab-use-after-free in __run_timers+0xae4/0xb10
>   Write of size 8 at addr ffff888104ae5590 by task swapper/0/0
>   ...
>   Allocated by task 83:
>    nilfs_sysfs_create_device_group+0x7f/0x830
>    load_nilfs+0x74a/0x1310
>    nilfs_get_tree+0x7b8/0xf80
>   Freed by task 86:
>    kfree+0x160/0x5c0
>    nilfs_put_super+0x8b/0x1b0
>    generic_shutdown_super+0x168/0x4b0
>
> The same race exists in the creation error paths: a failed
> nilfs_sysfs_create_*_group() calls kobject_put() and returns, after which
> cleanup_dev_kobject calls kobject_put(&nilfs->ns_dev_kobj) and
> immediately frees nilfs->ns_dev_subgroups.
>
> Wait for the corresponding completion after each kobject_put() before
> freeing the containing structure, matching commit 2cb947450e0e ("nilfs2:
> fix checkpoint root lifetime on sysfs errors"), which added the same
> waits to the snapshot kobject helpers.
>
> Fixes: dd70edbde262 ("nilfs2: integrate sysfs support into driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yingjie Wang <x-professor@outlook.com>
> ---
>  fs/nilfs2/sysfs.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/fs/nilfs2/sysfs.c b/fs/nilfs2/sysfs.c
> index 5bb74a45ad..50876541bd 100644
> --- a/fs/nilfs2/sysfs.c
> +++ b/fs/nilfs2/sysfs.c
> @@ -78,13 +78,17 @@ static int nilfs_sysfs_create_##name##_group(struct t=
he_nilfs *nilfs) \
>         init_completion(kobj_unregister); \
>         err =3D kobject_init_and_add(kobj, &nilfs_##name##_ktype, parent,=
 \
>                                     #name); \
> -       if (err) \
> +       if (err) { \
>                 kobject_put(kobj); \
> +               wait_for_completion(kobj_unregister); \
> +       } \
>         return err; \
>  } \
>  static void nilfs_sysfs_delete_##name##_group(struct the_nilfs *nilfs) \
>  { \
>         kobject_put(&nilfs->ns_##parent_name##_subgroups->sg_##name##_kob=
j); \
> +       wait_for_completion(&nilfs->ns_##parent_name##_subgroups-> \
> +                           sg_##name##_kobj_unregister); \
>  }
>
>  /***********************************************************************=
*
> @@ -1055,6 +1059,7 @@ int nilfs_sysfs_create_device_group(struct super_bl=
ock *sb)
>
>  cleanup_dev_kobject:
>         kobject_put(&nilfs->ns_dev_kobj);
> +       wait_for_completion(&nilfs->ns_dev_kobj_unregister);
>         kfree(nilfs->ns_dev_subgroups);
>
>  failed_create_device_group:
> @@ -1070,6 +1075,7 @@ void nilfs_sysfs_delete_device_group(struct the_nil=
fs *nilfs)
>         nilfs_sysfs_delete_segctor_group(nilfs);
>         kobject_del(&nilfs->ns_dev_kobj);
>         kobject_put(&nilfs->ns_dev_kobj);
> +       wait_for_completion(&nilfs->ns_dev_kobj_unregister);
>         kfree(nilfs->ns_dev_subgroups);
>  }
>
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.43.0
>

Hi Yingjie,

Thank you for the patch.  The changes look good to me.

One note for future submissions: running scripts/checkpatch.pl on the
patch reported corruption errors (such as "ERROR: patch seems to be
corrupt (line wrapped?)").  To isolate the cause, I checked the raw
message at
https://lore.kernel.org/all/20261207155107.3474802-1-x-professor@outlook.co=
m/raw
and found that the submitted message has broken quoted-printable
encoding (with literal "=3D0A=3D" and "=3D3D" sequences and line wraps,
likely related to sending via outlook.com).  Please be careful to avoid
encoding corruption in future submissions (for example, by sending via
git send-email).

Acked-by: Ryusuke Konishi <konishi.ryusuke@gmail.com>

Hi Viacheslav,

Could you please apply this patch directly to your nilfs2 tree?
Note that while "git am" reconstructed a clean commit in my environment,
the submitted message encoding is broken as noted above, so please be
careful when applying it.

Thanks,
Ryusuke Konishi
