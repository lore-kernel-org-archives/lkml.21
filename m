Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234552;
	b=v3U0F0uJxdliWVDURSzMeBUzC9g08NoM0sDVnHQPBZvLIheT7qTH09SiGHSnWPgzXu01
	 uALfr7O9qE4mgrm7sI5lTH5KpPDporZI2XqK8WuK1tFuwNTSCjK55GV+Dq6ueMB20Ezu/
	 InmqTxzGIDBPkqkFtu5rRL46931V0MITMlyX0JTdyCkF+/cF1ZSNoTQUWmtLN982PTnUB
	 lY1l/NSUq9UqES6xz/SKLCvXD2ddS/A5VfexnHU5PXoHSj9lQWGaVeJaizU6bkY/yDC/0
	 os3BHroeo94WmTfFwCOE9UKV0DUkgqaZMblWAbCW4MRHirhhNYbCGY/S7IM/LsEu8KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pNAnJESkPWfkITlo2v6e4Qf8wOkdie4ngUtKFBrAaV0=;
	b=iBQ1rVxbm5nU91rf7C2WDC4NlWuk4R+atSPQcfpS67Xjf19/pDmsrlzE0jwK1iVSt7t+
	 e6nJGLfv98ilGoZhStCnBbheGQMLPW8HY+4C5Zp3mom4bHhAatksf+pOhcJ99Oibs8lyK
	 9t3cSGxcQhq0kn4ywYJLSJwnXCZJUDQrbmJK8pYtx+hSjxDS49WmLYfMPWZwYq5qK6c7y
	 8JbwrBVGkVfDxf6gxfhjoO+KrOOsWKu7M1oNApRNSj+pDyHgBXE15gwnloNHic7wqpjCT
	 hRpyIcjO5JL9opH+CQGAZEUXbf0Yp/qUcYaCp09Y1H78e4WSpCVxhCk0IZvSC2m6hmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hh+YAZE/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E7A606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E7A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hh+YAZE/
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so120011315e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:02:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796234550; cv=none;
        d=google.com; s=arc-20260327;
        b=lkVVwpNFQljakvnDb7R/nM+0eMRTbuqTbIoLS6W4AyJO7dpRVBfclJppXQl40t4B8m
         R65GnT02h+77aJt/Qsvloq8Vq0C9YUdEHdEeumaZI1S5SMLeepYeh0zPZw0nrTbn2kZs
         HlriAPza0OO4vXK94oCdexwRIuk9bLGpsFqBNhghss+tD+VrPRlT8Q3wCvUpWcp/CawO
         4FaXbjmpQQn3o56j20F3uLIL9t3coqluYtR4eqKt8OX5lrPJExzUNhrRTha0RvR7fymZ
         sjYKCkRQhlfPlEI3xWTTj80z6yrDbtd10kTSVRNf1gxwIFpui8Sn/fRCc0LuNjGTUsvy
         sN3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNAnJESkPWfkITlo2v6e4Qf8wOkdie4ngUtKFBrAaV0=;
        fh=4k2h5HlketKzLJqj8BkfH6bfirMhjIfBoMnW97RFZsQ=;
        b=j+FI8edrRYZpnZ9ik+hhCE1JZjU5tDYThRBVtnhi9gl3JMaBHVHj3FQc6c18Mi8VEE
         Q6digHhs8DUMbiz8HjlMNrIscqT7AiTk+FGgPMREXBJcNmwCe81Z70pDaBzoRBgF7L7K
         ZAQpcji81+YQQUxfSxSfsmYRx/u6Y77RgLWM7Nf94mvbrF9ERHIOEsDsnh+wjz0fY00O
         L7xP7TGBX77FgxERXDGZDA51iB63fpiac+S0999lumlenim/TVKBG/iICdzteH8JlIcf
         xPmUuTB5UmfcXDPtdDPLBfJp46abhZji3STioYX8nUdgghjMdcas80/vFkBgQPW/r0CA
         BsFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234550; x=1796839350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNAnJESkPWfkITlo2v6e4Qf8wOkdie4ngUtKFBrAaV0=;
        b=Hh+YAZE/fgk5zG7ZFBagi99n6JkBDnPPiK8qfiCruMI3Rvuij4+vw2TRbJSIYHl9Te
         z1lWv/rr4hY0J/LpHlBB6Rt0+rkGRYv1SGUxQPPfRsbCJ2g6FcHdBiRcOJq1vEeh9vxu
         KWmrbWbLEQnAYg1otQQBPP5klxfYAscE5CKwTAhJqRlj6cs5vYp0SkC9jewqv2AmUC84
         9sqFB3Upx6xNoArrJRdcDNJFbv/TPDoC/RwXBDCm9HY64LklwzkXKPGxf/SeMZSBh8XL
         /KsYot/ggdAwgMSdyxJsuO5UVahkiTNLvJbH+Pvgo1EdBqf2ZNAbsC/NZSD453JUOtR3
         N+ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234550; x=1796839350;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNAnJESkPWfkITlo2v6e4Qf8wOkdie4ngUtKFBrAaV0=;
        b=uyjP+D79VPXYtjO15Oulk5m65DS0YY7wec62IsjaA7ay2wDNraeVPwS6iAYtY2uNTp
         KwD4qhkOv0WMqY0nUoBB2Ojej2VfuhPPaRPOGpOhN536+mS9e6c0orPaxVgox2jD5z2g
         HkXiPJkNOO06npI8TWvNUUoSqLTPde6UscIyvq2GMD08R/ZykJ1F86sJNyYk+r+daLuP
         LFhiFroL9fX9AwNwIKdedYgzkxvDOOdakpQLVxLilyAqqcX1njYEzAiSYQq+1hf/fh5X
         WBxJ74s4dXOiTMyjMijMpvn5CJp4z7A+ZnLst8NL1ZXJlSYxAe6dNI6/1f2Slfmi1DlJ
         WiOA==
X-Gm-Message-State: APuU4Z9bbt2RUSmEVrQWYtp6IVbbYSswewuC67hh72xZPOBnjJ9IuJFX
	wcUTVLt+ts02GwOtMt6iYZce8UCXgPAbRHn+HJj08/A3+0IoJkk5PlOSFi35KkCevVmqGW17QFR
	6Efg8SjDnwKMwZE706VA3/jbR+B1DiU4=
X-Gm-Gg: AZFdTZecQVLcgnTlgZo2C1u1YwmDikr6xkrWggCQpid4Irydk6t1HOj639dTTNGFqrj
	hoJ/XnTVTcpcKY6N++8GHv3pg/2D5A1faE99rCscYUSzuf/pWv+CwmFvRw5CZSBl/VE+E4gfFFi
	cPWsfZV2GoX5BrCXhdKXGufQAuvS90o1kd+5iX+WVj1Zlg5ZKg5GFZ3ODDvu17MvDLW+Ax/HQZ9
	9vmjZWFoYk4Swx7zptMcJlD6Ys/RF70/xoYPBhrL7Ib4mZxj32XqsfaiDsOWc9SAlU9s0Cr1pU5
	5csRht82PTeLEna3hMcA8aiAkLqX7dSeljHE0Jl8cGzMcJ8/B9pzYZIS57W5gWJaniVYdnndyIZ
	m6KuterX5eSkQdHsFY8kVyLlCMq8CCc0T4zwytg==
X-Received: by 2002:a05:600c:5306:b0:4bb:6ac0:6dc1 with SMTP id
 5b1f17b1804b1-4bb887c994cmr765230445e9.2.1796234549655; Wed, 02 Dec 2026
 10:02:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202031533.1665444-1-ericcurtin17@gmail.com> <20261202031533.1665444-7-ericcurtin17@gmail.com>
In-Reply-To: <20261202031533.1665444-7-ericcurtin17@gmail.com>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Thu, 3 Dec 2026 03:02:12 +0900
X-Gm-Features: Aa3M54ooV4BcrxbM1Kg9KC5eMK31mbexizIGZlCZ7P3i1aaldraQSkKuASkOGDg
Message-ID: <CAKFNMokNiowLHgz-P01vteozchuOiwqUpAUth0x5O4Q1H8H4OA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 06/22] nilfs2: Test PAGE_SIZE at run time in the
 rec_len conversions
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-kernel@vger.kernel.org, Eric Curtin <eric.curtin@docker.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, linux-nilfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:15=E2=80=AFPM Eric Curtin wrote:
>
> From: Eric Curtin <eric.curtin@docker.com>
>
> With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
> constant, so it cannot be used in #if.
>
> Replace the #if (PAGE_SIZE >=3D 65536) blocks in nilfs_rec_len_from_disk(=
)
> and nilfs_rec_len_to_disk() with ordinary C conditions. The compiler
> still removes the dead code when PAGE_SIZE is constant.
>
> No functional change for compile-time page sizes.
>
> Signed-off-by: Eric Curtin <eric.curtin@docker.com>
> ---
>  fs/nilfs2/dir.c | 14 ++++++--------
>  1 file changed, 6 insertions(+), 8 deletions(-)
>
> diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
> index 7686ca9228fc..afc05387f946 100644
> --- a/fs/nilfs2/dir.c
> +++ b/fs/nilfs2/dir.c
> @@ -38,21 +38,19 @@ static inline unsigned int nilfs_rec_len_from_disk(__=
le16 dlen)
>  {
>         unsigned int len =3D le16_to_cpu(dlen);
>
> -#if (PAGE_SIZE >=3D 65536)
> -       if (len =3D=3D NILFS_MAX_REC_LEN)
> +       if (PAGE_SIZE >=3D 65536 && len =3D=3D NILFS_MAX_REC_LEN)
>                 return 1 << 16;
> -#endif
>         return len;
>  }
>
>  static inline __le16 nilfs_rec_len_to_disk(unsigned int len)
>  {
> -#if (PAGE_SIZE >=3D 65536)
> -       if (len =3D=3D (1 << 16))
> -               return cpu_to_le16(NILFS_MAX_REC_LEN);
> +       if (PAGE_SIZE >=3D 65536) {
> +               if (len =3D=3D (1 << 16))
> +                       return cpu_to_le16(NILFS_MAX_REC_LEN);
>
> -       BUG_ON(len > (1 << 16));
> -#endif
> +               BUG_ON(len > (1 << 16));
> +       }
>         return cpu_to_le16(len);
>  }
>

Looks good to me.

Since linux-fsdevel is not copied on this individual patch, do you
expect us to pick it up through the nilfs2 tree rather than merging it
together with the rest of the series?
Either way, feel free to add:

Acked-by: Ryusuke Konishi <konishi.ryusuke@gmail.com>

Thanks,
Ryusuke Konishi
