Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698447;
	b=ezDlcjAqYygJ8d54ReoaKZf5Oe2rkoBc8pLaybOFWs/+8CgnWLZgNV4qjAkf3NpRr2gf
	 QICHXe6ZTGF7Dm0PobNkbQZRLJOkXlKrlsSaeGnJ5krWtI6/KqoEDtEwia33bQQeUpuY3
	 zIDRc6zkRP4NyRsKr6wWSuAU9/5kpyUnZ2lCVD6nDH/9+PmLDFrg8mO93rxfM/PJfHJf/
	 UUkg2kCmcUheAPTSEa2EVe99j8MP/4dOdr6WHlCyQu8jG2r/TJ4+Ss4XACi6FcIfY8i7h
	 T3K9Mv5OWjQVoNF1weXhMS7AR42yo7sHlQ6zxu9izT5ybu4aQ+lsxyRLmtzrULxbRbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kvjjFTC/UaSBLDbQ0DhINOtbiLosTvKuoeGea3N+ilI=;
	b=2TVPeJNi+zELri/YPnf0MSFai8Kc+VvwhkXYjTwn6H2t3lqC8GuuKMdpVu6oTxr40+jr
	 K1/JUI6IZ7T0NoqEymzRBYBfLBv/MM3ddJ1zfZ+o6zDiX75231vlx2rU29N854hj4StGZ
	 ciERUWtWBtS0a4epNg4lz8kt5PLMDLgz4FJ0uUwFgfPCxFXxoL5QRw/qFzSXIZVRjDr0y
	 zJ/P+m5MYOjXN5K9qeqdmztHymXNZJ/TTJGnPw6wBmCOyrW0mYomtx+cAE6ZT0Yv7iZkX
	 saG6fnrb2NEZjr4bI5BWyDP01M26TXqCYRtnL+Pgn/2rxdFtio/zkWwUjeNZ6ghKxXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7x1Rz+d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2291D606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2291D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7x1Rz+d
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so3486975e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:54:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698445; cv=none;
        d=google.com; s=arc-20260327;
        b=HetSLboKWTBv6CFEB9one7N3B1h5Roq8h2bYHobB/wvGRZMfKiupA2/oFnKLrUNiW7
         kiWbYTlM11mV+09jEB56Jy0ejzEPmDZt5RQ0lXsJoMtUsj91KWVkl38DyJOqqfkS/Y4w
         ghf63tnU95OnY8XTOJhNjQ9WKpQFCHI0bibzKi59tgJyHbXdpXyR4WqPwcwhi/fgUFIn
         PFn6fGa8EtIBn5MidW8sIIqSEd1XukQEOHQ2cHDPX9BddkYkAkcHmcB9h6Ixu9R2wCmf
         m78viOAhL9Sgnxk8StZLFZ6BSpb4FmYyL/8PrRydcOUe3JTVOUZ7hsWC2Z0SWOtc394p
         zWaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kvjjFTC/UaSBLDbQ0DhINOtbiLosTvKuoeGea3N+ilI=;
        fh=gSehDquuTUDT1Kj6CNh0k3Uig1Uu8LT89aVWXndvPa8=;
        b=Hf4B9PNgstBODptXc7PGpw8pyU1QhOL6nU0cLx7VDTVN6QrMFmMS1lTAkWR6Veadr8
         ZCRoRGIAaloR4R/pHKyA3VNzJFz+pC80ibTaBZLuUno7NIN+JtNJxcU/ga8zvEt0B1go
         U0uuuLULHLX7DihCYgf7ERPeSaNuSDVGKp6gIwVvesc09Qji2u2gmYc/S81ZVE8fzYA2
         zdVXwlHM2reXaOTiAyxiXDTBtKBsn1NvzeMSaJbTpXJz/e1uNtFjczeCpxVX6VPS16M9
         pBxVDTqlgsEB5WAFkLRUyML0Ab/tool9VaOUB3BjXCPd+3J6x7GbxML665nJavwzTRFj
         rJ9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698445; x=1797303245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kvjjFTC/UaSBLDbQ0DhINOtbiLosTvKuoeGea3N+ilI=;
        b=M7x1Rz+d+AaHKjYtztc6cbec414I45fVx/1oP0ayB0io3VBbLifDvXLtHkk1HjCdR4
         g0DWPOmulZhCjs2EbAVv5qzrqTziqPys/DKBO73t9+T3HXprQvuyT8qDPeF+SCv3cPr8
         rwiS+VxhS17uGWqzO7U/xTGpxh67OzhjNCypk49whxhqWxN1Qs6IfJi1qNZefSoLAG58
         8B3g2dA2DX0u5L3J0zpm9s+2zJGWSCEt9LBfTwKaCbn2OpuaOsW5JOx8uGWptXbomcVI
         Xb+SDtm8JeJ4TBOwIL1W+QLOIEFm8bxZFBZBVfkKGDKMrzj9B0ogP1jgjAss2J3SGfwQ
         IHDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698445; x=1797303245;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kvjjFTC/UaSBLDbQ0DhINOtbiLosTvKuoeGea3N+ilI=;
        b=JoUVeTIk+r4sxa2ExfCEgzz4ReZo3ugD75J3SGB7Mb/JiTzZKX58eDMzOwYioCiLbo
         oEt8o1ZJHaMQ5+dKAqkfOuC5M5HGFv5aw9A9g71CvpjJXTv+y4N19VExkAgCdYAnpyWj
         eLiYXZ3xL5CsLOsaFSzbrcVCQfBS15ZTImEzKpjkTe37baFE0uIcVpWAT1ccblb4DkFV
         /dTTy6ebW/Irhh0zryo6iN9gQ0uvGDUeyDshGi/9+dbTT4iUL+V8mFw2H8kwB9Lr7k8Z
         Dm+ya7V0Y7ad8TwuxCQazi/sUMjGAb7tiLJosdQNAqYd7TDYC5PIYjgPF6SV5MujtsL1
         7jTw==
X-Forwarded-Encrypted: i=1; AL+hErEKm21xAEGpIdRDh1aUWTMWiUE30cNK+6/av+a/uLVHIJ714Z014iBZO/EhARKlonau3iX8zLXeYfBAoyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxvvOqgipe+cPTkcSYAW2yNk9NdLd/rac8P8xBL6gDQjnby1NJ
	ezqCVneR1Zf9g6Nv9kFAZBg2U/rskQDhzahqpn60vnjIdjbATBi8m6wzElpMV9wlQhGixQDyWfp
	9mYWnjhpgWwF0o1aITndgFmteIUjzQOA=
X-Gm-Gg: AZFdTZeARfNfog5dG1f5MO1ajwyRW2avX3h/INcCKKOtfNFdaTqcyCG0i5tgBthCAhu
	C9qTwHc+1nu57bM5oDyWZBf28roZ5Xx4Pxo91cPwueCLaegr8cmYvj/iJf69QbOrz0zclaQozjh
	QWpimfVTIQ186WALlUan/iMCE+Ihr/9FS/RmhbpcGyEnUGLY5hDxnLXrpjkoDSJJL5gPlX3acDl
	0scMePcH0K8JB8EgIj9Cm9qtefTNJZI33XuADwEnnt+I7u382PatWc6uJNPjeHlmQrMIKFFM2za
	rewxLCgr3x2casH70Ec0XXqBImRvSzhNgH2dYe0d9YA3Vbdt+gGKL7FfLbakUMqSzNHqOJ5iEsN
	WYlBetTFNF6w3lrfTRKXLL/6x0NZRnWy+ep7rrP0=
X-Received: by 2002:a05:6000:18a3:b0:4dd:a1ee:20a with SMTP id
 ffacd0b85a97d-4dda1ee026cmr2769291f8f.0.1796698445358; Mon, 07 Dec 2026
 18:54:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207111801.3397360-6-chao@kernel.org> <20261207111801.3397360-7-chao@kernel.org>
In-Reply-To: <20261207111801.3397360-7-chao@kernel.org>
From: Zhiguo Niu <niuzhiguo84@gmail.com>
Date: Tue, 8 Dec 2026 10:53:27 +0800
X-Gm-Features: Aa3M54qHVxpY6u78zCGASBYUoxQZBj72Li2WyD9BwxMUw4CE2AiaLVmR5A65Kxg
Message-ID: <CAHJ8P3+qi0X_sY1aQk=RPMo8dmUZUs1BKX1J4_ZyF2hKX1Pr2w@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH 2/5] f2fs: fix to zero post-EOF data on disk in move_range
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
=E4=BA=8E2026=E5=B9=B412=E6=9C=887=E6=97=A5=E5=91=A8=E4=B8=80 19:18=E5=86=
=99=E9=81=93=EF=BC=9A
>
> From: Chao Yu <chao@kernel.org>
>
> f2fs_move_file_range() may extend dst's i_size, but it calls
> f2fs_zero_post_eof_page() w/ writeback=3Dfalse, so post-EOF data in dst's
> last block is zeroed only in page cache. If the block isn't cached, e.g.
> after a power cut, stale data on disk is exposed:
>
> 1. write 4096 bytes of 0x5a to dst; fsync
> 2. truncate dst to 4080        // [4080, 4096) zeroed only in page cache
> 3. checkpoint; power cut before data writeback
> 4. after recovery, F2FS_IOC_MOVE_RANGE from src to dst [4096, 8192)
> 5. [4080, 4096) of dst reads 0x5a
>
> The same happens when moving to dst [0, 8192) from a src w/ a hole in
> [0, 4096): the hole is skipped, so dst's last block is kept.
>
> Let's call f2fs_zero_post_eof_page() w/ writeback=3Dtrue to zero it on
> disk. invalidate_lock is held, so neither page fault nor readahead can
> bring stale data back before blocks are exchanged.
>
> Stale post-EOF data may also be left on disk by an old kernel, so it
> needs to be zeroed when extending i_size anyway.
>
> Cc: stable@vger.kernel.org
> Fixes: 4dd6f977fc77 ("f2fs: support an ioctl to move a range of data bloc=
ks")
> Signed-off-by: Chao Yu <chao@kernel.org>

Reviewed-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
thanks!
> ---
>  fs/f2fs/file.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index cfd5ffbfc324..b15b556f4a40 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -3618,10 +3618,11 @@ static int f2fs_move_file_range(struct file *file=
_in, loff_t pos_in,
>         filemap_invalidate_lock_two(src->i_mapping, dst->i_mapping);
>
>         /*
> -        * Zero the cached data past the old EOF of dst, such as mmap sto=
res
> -        * past EOF, before the move extends dst over it.
> +        * Zero post-EOF data in dst's last block and write it back, so t=
hat
> +        * stale data on disk won't be exposed once dst is extended, even=
 if
> +        * src has a hole there and dst's block is kept.
>          */
> -       ret =3D f2fs_zero_post_eof_page(dst, dst_end, false, false);
> +       ret =3D f2fs_zero_post_eof_page(dst, dst_end, false, true);
>         if (ret)
>                 goto out_inval;
>
> --
> 2.49.0
>
>
>
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
