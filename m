Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822317;
	b=LJ7bH1l8KIE1Hbtn5HSQ8M0kzQZqwdzXHZdTY68pxPDbcHJAe40+3MtzP0iu2OZgoQWf
	 brHWdYYep4KYu6IyVmlQ2l6SCsTM9mv5ZGGgX3rySgKS8pp0Kcd62cV8ZzJdrmm3I1kda
	 Wb+R9U6ehzOlC0UmQBixzyqBs1MsUAw0M3E8J8mlVfuxeMUvMzlfonmWul3hLK9NsbMqG
	 37FvQdXiZRSGpROxVIHAdEV1V2xNBcMF0EsyHIpWpDc3suhj+crArD4VZVzymEfL0FSyA
	 E4i1S6R6SEJHlDYXjIKNV6FrK/SjP525XRU+TxZ0T5HnC1JNY+hsHp43fzQCzdCLglw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822317;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HPm9KaBXIt2Lm8UO7NVY7FX8QmD5vh9P5h9+yrSnJY4=;
	b=D/CMv0I7abUMIWcHKo7YbcYIICVba1o88xDgvRXo1d5d6s9wCOl6q0t6U+SIg+6RyEAL
	 zpoo1DFe0xK0VR0AcuUGuU2APKtBXwVcN1nhUBCSdy4ieZ8V9sSJQBrPip+k52DZARLU/
	 LypgaXJVw3LX34IezSzxi9hm1PovQAKsvjW9TyN+KV51oLQre6WTsXHqCGWPpHQmEg40K
	 EVEzpIh43wAwJ3OXb0V0p04cf/WNdNcCvT9BWFfWokg/jrvRqqEGb5iWEx6ehx1jXisMG
	 7glnAZ4pD/O1zcLlFDi8a+nCF/N8faWudPAR3B4VfwNBKdU/yGxnOMaf81hZHaVw4LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ijyYH/Tz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3433606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijyYH/Tz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 911461F00A04
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822317;
	bh=HPm9KaBXIt2Lm8UO7NVY7FX8QmD5vh9P5h9+yrSnJY4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ijyYH/TzBorFZ/t2zXevprYuyGqkxMU0f3Q8JwE0A+Zico/3pHFDbrJ2yVfItUwK5
	 YSyFlOa/5Yl0AGoDJxD2JTx8tsYW1EhH1oYkOOH5Cy5xWeCvXFal+5TCyp4NKi0jtn
	 8UObSyAk4WLS76ObjZeQoaQqJKKIgGaww/rgfXR1KWDqsfoTuKHngdPY92IOWYiFtV
	 UwAx1TNsXIxjkJgryEhKhW6EMLc7nMppN793lj2MrcHHXvLiNNX1c2OLX+R3XFrD8V
	 ygeESwba6GOHgWY7N8sLcwrKFztx77FD1fBgxOjhyI+gY5wM2LDCr8lyTK5mpC5kwp
	 6OulCOZ+OqdMg==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so607977e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:18:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEI8Yss7lOWbdvlNji/+MDC4O+OUwDuBrKleIr3BkVl4hkg5fkdU2XCUjMFsJ5RIxCdrUwTswBAiMpaZwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzDfNKwdCjR1PESRii43q3k/2+Vpti3baM+t3VvVO+58iShEok
	gsnnWzQy3bGFckwuGjPuH1q6fE76DNkS/Epi2rxesfCELHuz7IOwBxcXPlrXpWsuOGuJVAjSyvT
	onJxrNvFZUPqcgeMGBeKDUD96+vf9yAE=
X-Received: by 2002:a05:6512:b12:b0:5c1:4f6f:564c with SMTP id
 2adb3069b0e04-5c3b4c4441amr748925e87.39.1796822316047; Wed, 09 Dec 2026
 05:18:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208195732424zyGzfhOMSB4-jQm4y2Ac2@zte.com.cn> <20261208195742041QL-je2BSMR-AuETz0bZPy@zte.com.cn>
In-Reply-To: <20261208195742041QL-je2BSMR-AuETz0bZPy@zte.com.cn>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 9 Dec 2026 13:17:59 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5hBXMAVr3yPO3xWCKx0AHH0FTH12rhsE1uy-9+7JvntA@mail.gmail.com>
X-Gm-Features: Aa3M54p0nm_cogfHHA-8SJGjuFQRLWnAvMk6EHMWUtB4MiGVBBdUunuRSnivruE
Message-ID: <CAL3q7H5hBXMAVr3yPO3xWCKx0AHH0FTH12rhsE1uy-9+7JvntA@mail.gmail.com>
Subject: Re: [PATCH 2/4] btrfs: return a NUL-terminated label from FS_IOC_GETFSLABEL
To: shao.mingyin@zte.com.cn
Cc: dsterba@suse.com, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, neelx@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:00=E2=80=AFPM <shao.mingyin@zte.com.cn> wrote:
>
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>
> btrfs_ioctl_get_fslabel() copies the label to user space with the length
> returned by strnlen(), so the trailing NUL byte is not included.  The
> FS_IOC_GETFSLABEL contract is a NUL-terminated string in the
> FSLABEL_MAX-sized buffer, which is what ext4 and xfs return, and callers
> are not required to pre-zero their buffer: the bytes after the label
> keep whatever they contained before the ioctl, so a caller that prints
> the label reads past its end.
>
> The same problem was fixed for erofs in commit d6250d49da4d ("erofs:
> include the trailing NUL in FS_IOC_GETFSLABEL"), which describes the
> uninitialised memory read.  Fix btrfs the same way: copy len + 1 bytes
> and, in the too-long case, terminate the label at BTRFS_LABEL_SIZE - 1,
> where the byte is not a NUL either.
>
> Fixes: 867ab667e743 ("Btrfs: Add a new ioctl to get the label of a mounte=
d file system")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

I will push it to the for-next branch on github soon, thanks.

> ---
> Tested on QEMU x86_64 (TCG, 1 GiB, 2 vCPU, panic=3D-1) with a 512 MiB
> btrfs image created by mkfs.btrfs 5.4.1, using a static init as PID 1.
> The init mounts the image, sets the label "LBL0182" with

Again, too much irrelevant information (qemu, x86_64, 512M image,
panic=3D-1, btrfs-progs version, etc).

> FS_IOC_SETFSLABEL, fills a 256-byte buffer with 0xAA, calls
> FS_IOC_GETFSLABEL and prints the returned bytes:
>
>   base:  4c424c30313832 aa aa ... (7 label bytes, no NUL)
>   fixed: 4c424c30313832 00 aa ... (label plus the trailing NUL)
>
> Both runs returned the label correctly and printed exactly one RESULT
> line; the base kernel left the byte after the label untouched, so a
> caller that does not pre-zero its buffer gets a string that is not
> terminated, while the fixed kernel returns the NUL-terminated label that
> the ioctl contract (and ext4, xfs and erofs) promise.  Neither run
> produced a kernel warning or crash.
>
>  fs/btrfs/ioctl.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
> index 570f794d3fa2..813ed284683d 100644
> --- a/fs/btrfs/ioctl.c
> +++ b/fs/btrfs/ioctl.c
> @@ -4148,9 +4148,10 @@ static int btrfs_ioctl_get_fslabel(struct btrfs_fs=
_info *fs_info,
>                 btrfs_warn(fs_info,
>                            "label is too long, return the first %zu bytes=
",
>                            --len);
> +               label[len] =3D 0;
>         }
>
> -       ret =3D copy_to_user(arg, label, len);
> +       ret =3D copy_to_user(arg, label, len + 1);
>
>         return ret ? -EFAULT : 0;
>  }
>
