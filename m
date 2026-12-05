Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796508925;
	b=Mn18963NxHx20JPhznbk4wE/itKrzoLHdvsLCkH1vzLxlU6aUT6MXRVwkOwUg/HDKQLi
	 pb+foTY9gtgvV2L0yVFwUnbnGAco2K6bwbWtL1iDE9xYq4zxfNl13g3RFIquHknvhd0Hr
	 LgdKpjXtRMl9O5kE6qc4y5G4wZssALGQZWWOfIs4WP8LyMEwai9gRBAsrg+4lhN8XTXPD
	 GYniCToBjOnsMhSTz3jbJFpvLeLC096z4uomHSd3wvnL0IGWzcIIZxRkfbARaDLZi2gTL
	 SrtHtyhhVOc3xq3pq/u1MnQ+8aQ0ptbJPgg5YT3o0WVtJgLRVWoM3fnMlv+08uwdt4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
	b=HIHVZ7G5ocgSTpYg6NiKVuJhBXSeWaaomWuikFDTZ79AXvNfeMBlZQWRR9hABwpS8p+D
	 BWcpVdi3kwu/RUHBXZGzlLK9IhXTWdpbv8yTJzuBwf1A50WITprSQ33kSYaTdKut5EAGm
	 VRoc47hcufcimNpRyF9D4ph1G9nkTkdEPeHik9GSJJbrvizVvU3vW1hwj75ga4Mo5/7Z4
	 H9Kz1IIaNsu0BWLb1bNql1Hp1DnTr03kceG6PzSwVh0lLTHbv+uk2bKze/tiqNS2imS9G
	 ZfcQOy6t63tbpb7J0R8X7kBYnzcsSwrSSLaPGYNtBZ72TN8FuEoyPlNHBRFRpAlqM3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A101606A336
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A101606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso2616761a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796508923; cv=none;
        d=google.com; s=arc-20260327;
        b=r9pVPoSBHL1lU4DqRyWRB8blLbw4V0fAI/6i5fUP3Y5llxncBUvM7+FQDz94vT8SrC
         +ryrzTfxAQ+17wqQg2kWO2nsgwq2Crbs6wJFsyoHJG6wEA+OjVMXJyovhavtsF5oNNJ6
         CKIcK2+TsFiRp/8IVjLtsjPx8kvpI5juWpjabA99cD4q3XFECDj8h53W26ojbM4bsUwM
         hmPuD9CWdKavBQ9fgssQS68yRQz/+SWasrAyQ1M9Bav1JcuN8vt8n2TBfQXPSw+HSs1C
         nmn8UAN2uokD2T/5c3pH3nawUFG6X0KjLcYH7y2hfb6Xymi1XfksGm+Nta3NwY5h0ZgA
         0zIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        fh=zKULu31FLfhG8pOLQDUmht69MZ4dqklHowSLDUUICoU=;
        b=jT/ybi8KhNuZ5+9FDi0hrXM/fTZbDKHGDvIz2KKjCK7uBR4ecKXv55ls3nQOjC/aBJ
         kvtRuqGiFo5jHfIN7tVLkvyTHf81ep19L9yRM+ebR7ti02Vco5AopJBvDSN4dRmGtKtw
         yOgZ8HhOf+Lt4DvbpuNfU26PS7BYQ2Bhoy8X3S1UbI10cYsW8sD0zbKDqUxsjp/VtQMB
         4NuAKEsbhLaHoi1t4ZPVzDA9/+wLhGR+zEMQMq7kKFjGUJ1h6uDqlO96rG+EGqsGyAFO
         ORyk6VOdCMln3oIsSJxUhEVMibxgFpmz5RlXWU85n4CioVlpCfu2rFF+jgFkPIUj6oSV
         885w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508923; x=1797113723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=nXivDgd3Vm7cyhMY0g/kwqEhYT4D0zdsM8UgK+9l/pBrhV0YVWOVJJBiFDhPAh+2MI
         L/KCoihm/WEjYkWT4w0IjCriLZMgytTUImIO1xDngE89BFa+RU8Ei5oWqQ/3K+y7eAbo
         6Gvi3N1/SjViJ7l/hmLo41OzJzpQfmj3/kelQqnHMSf1lVbtZYq+zXGXLBWIMfTtMBvY
         Qutx+nUI95Y4aVkrUwGUef90rOKoi+1PRYEtJoVygdtJI7Z8ZABrYQggQHkYjPCo+42o
         8qxNVS6j97a+4j1oYTTdwGODot2e2pjtyeAqxnwTwigqY4VI4PBQ7m1hLeGA7dPhzGic
         KdGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508923; x=1797113723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=gcbR/UbvTcUFzyHhCKufOp+XriwcN+5nE3m9QuK8g/exdyrOe8qbGwzBAqQV9Mh15o
         1/ZiTH2B+VOHpae66XTwg0tfTt2t31u+g2Bsm4h5XP8E9s5HClvuQAPQVqfU/SZwaYoJ
         oALIb0PYKisDgRcs88bm9qIpbZv+NY+Mn+7ErdVpWFeWuklukvAy004j0eNY3LlFTVGV
         RIQgvIjzZIUf29LaFGZ3KAvxcdsSWuKsDn83Un/ZpWFQ5x1ip+/j2Ltg/wWUna7fUOGw
         3Obft79Lh1bwECODaVnFmiyLtj3TCbjKytiQyQM1wYwL013BikH3OIZVqkVTnl9aUzl9
         FAkg==
X-Forwarded-Encrypted: i=1; AL+hErGyLCR7KrGCcQtkiAd0gZDrXYH9sWkY3FAZVeyCfO2ok8i1u2MHhbhB9ESsOFMQ3o7k1kwWyDmGKFGQ5xQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqtwlwO2zvtgY8/5KNSmFrfYncwkPsfDhEl0NcfIlNzbsDuAMe
	rM4ykKJuxpYvrCqUCo9WsWvKEQ1Frj9zdDCEuDtHP+q1R6441ySZrZ1Lvdp6XuBxTPNosb0zSKL
	EmhSTYQq8puJQYANfsTbX4bnHHD6++90=
X-Gm-Gg: AZFdTZf9WiZo9LGUv+TImPq+oj4JXdcxRyZabYJUMxRFiRRqR0VFQ5gvFKRthiJfFwV
	m7zmiqpEiQBRJDpXO/Nv+Ojq5KEeEUdsAUgXVW5m2C/Fkuuh0/uOUye0EklonIlCpu1CpqgB4tS
	wwCc5Mq3tM5BuuC11t5KmqH1Qpy6PIDtWlVC7kLkPiTsXKQVIoN2ZXfUFcCaOCWcEQneAGfde70
	t+coDW1RzvstYMeG7nTs/789olvvVbPKoaaHVky30o3BMs6BdtpGCCpdYFtP/oW9765jDgupSj3
	Yrt0AdtHMh+aUQSH7Bx11dEqCoKfOGytUNDI3zPM4IL92AH7PsDJI7wUJkrqQzTirZ7CbePVcWs
	BAkyAQd+Kj1gbycRYty1e3/kiOJBesOUsFIvwzCN5z/45INIvCoNN9GveC2PVutH6IYijgA==
X-Received: by 2002:a05:6402:1952:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6bcc125e79dmr3573997a12.33.1796508923162; Sat, 05 Dec 2026
 14:15:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-4-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 23:15:12 +0100
X-Gm-Features: Aa3M54polua73kDQsENCUFsmLgu8k9-cM1zwNi3a8stLrEqnvxJKQ1_-UgkUgwI
Message-ID: <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Move FILE_ATTR_SIZE_* constants from the user-facing
> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>
> Move old flags preservation from vfs_fileattr_set() to a dedicated
> helper in preparation for the addition of masks to the fileattr API.

This is a combination of two very random unrelated things so no.

Please move the move of flags to the definition of VER1 unless
you have a good reason otherwise.


>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 26 +++++++++++++++++---------
>  include/linux/fileattr.h |  4 ++++
>  include/uapi/linux/fs.h  |  3 ---
>  3 files changed, 21 insertions(+), 12 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index cc1621d3b710..77e2f1bc22ad 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr =
*fa,
>         return 0;
>  }
>
> +static void fileattr_set_preserve(struct file_kattr *fa,
> +                                 const struct file_kattr *old_ma)
> +{
> +       if (fa->flags_valid) {
> +               /* FS_IOC_SETFLAGS */
> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       } else {
> +               /* FS_IOC_FSSETXATTR or file_setattr */
> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +       }
> +}
> +


Excellent way to make the code more readable and break into
understandable pieces but this non trivial helpers needs a comment to
explain what it does, similar to the not trivial comment that you added
above FSX_COMMON.

Thanks,
Amir.

>  /*
>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values an=
d reject
>   * any invalid configurations.
> @@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 goto out;
>
>         /* initialize missing bits from old_ma */
> -       if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
> -               fa->fsx_projid =3D old_ma.fsx_projid;
> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -       } else {
> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -       }
> +       fileattr_set_preserve(fa, &old_ma);
>
>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>         if (err)
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 79371aa93a61..d9e89e171f3e 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -3,6 +3,10 @@
>  #ifndef _LINUX_FILEATTR_H
>  #define _LINUX_FILEATTR_H
>
> +/* Version UAPI's struct file_attr based on size */
> +#define FILE_ATTR_SIZE_VER0 24
> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> +
>  /*
>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
>   * flavor. They must NOT include flags that are read-write via one API f=
lavor
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index a13c7b32a1bd..f77e2b929f6d 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -240,9 +240,6 @@ struct file_attr {
>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
>  };
>
> -#define FILE_ATTR_SIZE_VER0 24
> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> -
>  /*
>   * Flags for the fsx_xflags field
>   */
> --
> 2.56.1.dirty
>
