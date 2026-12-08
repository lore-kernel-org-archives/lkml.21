Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698409;
	b=n3K4QrkiQDzkvJy9o5CMOfZ9QjcdqWs3ybkc+sbzdF+tdC4JEfSxHAbAPalu4okUhTZp
	 52BurGBqLRk/EEmgzafKl9pm/eCMtq4Tk0pnaST2D0NwB6Zxn9jCGjSz13wmkGDXLMJ34
	 ig5ZH28NQb9loy6Hgix5IR53bl1ITDkJIwMAEnCl8t8f3MnnRCzM5iWrK9lVYkVvGShpo
	 og0mrmIN2AGiu2QrZGxXa2r6rrLx6qwTM7fucdqgfBb55IPw2lyhV0ZYfrz4PxZSILBV/
	 T0uEaEQBFF6s2tClT2gva/E4BZ6BtKmv/Y/hK54hAEHrHA7lxRWT4KEnM2ImAYhXrhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PxfXmLJ7qGMfv7RpzfzC19Q8U7asBL/zxasb1X+XUGk=;
	b=K67Wk2ITyWhLscpVOJGIo1/ZzCC5F9PJsJ8AqNJqwHiyYx1xEkd6J4grlmxsh0rNTmes
	 6t+sEiyzhhKee6TfW0JM2fLvAivtWfaFbFliykPtTbEpiUtrgvlXdapM5vUmBTL3R+MrG
	 YnN+ZxrznPCdBE3NuzdjE5LupLl/2KVJBmcrbalV9eBBb+y9HiiHxGEVUuuMzvNMxA2in
	 bhai4b7VaLd6NN4J9zKOchYC8V+MYgYQKFMgByEaM7NxlYGqLWDzXiZ4989nZEgilIhEp
	 js4QUboUs1Qf9gftVpLSYXBC++3zEveOCDnacU1UhU8HbXPBkRMv6iIc1Srd6gdBI2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUyzuxXv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7437606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7437606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUyzuxXv
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso3101425e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:53:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698407; cv=none;
        d=google.com; s=arc-20260327;
        b=rhpP7wNVr6v58A0SQaz4oGfmew1gn27zxO3o2E6jhhl8LF+91r74z11ECvlNGXV2A5
         1Rkx+fiX2ytuPKJ2E/seAt2PVrabTxZu+g+X6dd8DL//hYwP74dmZhMOCQYIyMU3ZXfg
         X59RlUR1Ypx8qugXKOGk+Zrmuq+qUmD4BCwRLD2ueckiUbUecmzE3uWJDzrwQ7Hh2W/z
         TafQPVKStQI1QXAOudvsoXufsVvDIuxB1McmvKThf6jHN3yHqFALnTQe3Mnh0E68QhWF
         AvhHK2Lr5JHi0ZxnUvdFDMcc90DtgFY5/cwREApe7QmYiO9xwNn0gz4EJz/FB2U17St9
         4BNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PxfXmLJ7qGMfv7RpzfzC19Q8U7asBL/zxasb1X+XUGk=;
        fh=gJ7O/nUz2VHsnbDLz7lZ5BIIpfc3aDpDuCz49saKl9I=;
        b=Z2wBifEsM7IbwfIQzlW+FGEHkDltNYVi8LAFHR6IgCxU5cE1FAkh4W5A0lOzu7QjZV
         gzJfoQk8A2DNACkAr/cjF1jwItoThT+DAiN7SAsuphZqj+zmp7ssxVxXGRdJ6fYTpukL
         ehegKGtA7BKaPteTP1+l+5ULenwdkHpXc/+ZYQaAACAKHDHxa3eRhojjUsVrWRf/zc07
         7gmD2VZF2jdSL7dq9E5tCzTM44d9/3Bz/GhJmaMn8+7MH7H1ENqX6PlRrPLvrY8C6KPR
         BMHZ/OOxJQneiEz9I8COHkIFfIOZERquhVJoGWsaj9ASSl4eewgyfqMEpOVyOmoMzYnt
         Hr0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698407; x=1797303207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PxfXmLJ7qGMfv7RpzfzC19Q8U7asBL/zxasb1X+XUGk=;
        b=WUyzuxXvQvGowOdjGw4/2bGW1BlmWDM9jQ7CiZaMy4LKLjL5t36n2tn93xfYLjG2dV
         hXVoBlrzNyL2N5bKr+5Xo4ORtvdHQBZE+zcMvta0o0kILvc4kex4bciztnEW1kglNO7j
         XDyilBCKVat2P1jud+VvAW93SBtmRVt7wGHDjPjXEyjxRgnSzeljEaqGG4pOyrPY032s
         pNYdsmKxpAOGq5D8Yzkc/jdgUQEHqcmUw1u4GfSR3o0gGboyaKcEX0xi9bNTCUJKggij
         pSozL5EsYCfhK19a2h6aqR6lJOCA87YtBtrlrABOBieplvAdIe8NBhqNJjoosuHRiMfD
         VAeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698407; x=1797303207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PxfXmLJ7qGMfv7RpzfzC19Q8U7asBL/zxasb1X+XUGk=;
        b=oXwBjLO2ON0By59V29lQ/T7U43HpRFrxx2Rioe2UDGaDnTWhcKjZVmrh+AJibneQRT
         2zHpbYOAu2/n3BWmHinVyBUFTGEgSZVRqUlGhQ12yqkWquhDd2yYIVYkbZXiodS5MGGt
         13vrRxAtTTknrzVfNz45aQwiOcmE3+t1ELeHJbFVxa29wZhUXXW8qctAlqXMX/qhlTtn
         FVh/e1G9gqunYOEVarJpFhazb964+jHvoeFN0iVPjWAyJ+POpPzxWn6GS2GJGmkgcIgS
         FD1h/39CQmuz0XWnmwP83rhFrsg3Hd+tlkKwCAvSOQ2LHc34aFdvQLxPWzcDY+ydoe3M
         giOA==
X-Forwarded-Encrypted: i=1; AL+hErHWWil3u3DX8sFM6QvApmnDCnDoQKh1Dnq9c5AgTx9RDhshFJB5797hXZUE4QlICZFCtr/5UvenLjzn1vw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QJQ/GSb+uhZd64+YeC8gLMWcIiQ6R6unD8LFLDiNY+AyhZ7rZ
	gcXeYKvDrJJpiXZYFkZeWndDfPHKwOp6LbomKHd/ansU0XYbeavoDW3Jwno76XGOxlIA62/QQPo
	t8zwjeWLT89OhS5ZFutkzN8qkKi6JHjk=
X-Gm-Gg: AZFdTZdpColI/UayLT1KEY11OWhQk7fCvbHNZF2VYE+j4QlzCytyE2oFfbUawV6I48i
	dx2mmvU/MmtIzNXcD8C8n1QnXmDUjpAvJDQ345Q2DoNIfdCRIb9sFusVSo8NWV1QU/GKXZrPqnh
	A1XqaE1hMOC9KUarCGoYwugPXD45eSVQUrKCb7mWgd8KJwzuDkpWkp2P6/zGEbPeZc+2GovaA0C
	i3V2alwU6YOhyGNB937M/7+UY25fnouOa8VXHtrvM/U1hw5zsWhusGZ8oiiVlGy2bz9FsABtGwO
	C9cFl20NDLBoXx2F97D74UBIrg5Bn1dErFDUT5UZ20ErEKMq9Ci6BEGXBUu/QFvSxE0Q/02j0eo
	APaAPmV/GTOCYk/Lvun62oTEWwUZhMz2lGxAjxg==
X-Received: by 2002:a05:600c:6c05:b0:4bb:b39d:d447 with SMTP id
 5b1f17b1804b1-4bbf10a4ec3mr130134915e9.1.1796698406983; Mon, 07 Dec 2026
 18:53:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207111801.3397360-6-chao@kernel.org>
In-Reply-To: <20261207111801.3397360-6-chao@kernel.org>
From: Zhiguo Niu <niuzhiguo84@gmail.com>
Date: Tue, 8 Dec 2026 10:52:50 +0800
X-Gm-Features: Aa3M54oKQYphvEGSGNruoJrERznYBiHamTylMlaHuXqiNhLwmrmmb4QF9T0sarE
Message-ID: <CAHJ8P3+Wqc8YRQuuk=mKePg=kqWLSMR32n9XvfpKSOxh+TsouQ@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH 1/5] f2fs: fix to zero post-EOF data on disk in zero_range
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
> Commit fda0c0dcefc2 ("f2fs: do f2fs_zero_post_eof_page for all the time")
> zeros and writes back post-EOF data of the last page when extending i_siz=
e
> via truncate, fallocate and write, however, f2fs_zero_range() w/o
> FALLOC_FL_KEEP_SIZE still calls f2fs_zero_post_eof_page() w/
> writeback=3Dfalse, so it only zeros cached page, then it zeros
> [offset, offset + len) and extends i_size, but [i_size, offset) in the
> last block was never zeroed on disk.
>
> So stale data in the last block can be exposed after i_size is extended,
> e.g.:
>
> 1. write 4096 bytes to file w/ 0x5a; fsync
> 2. truncate to 4080 -> tail of the last page is zeroed only in pagecache
> 3. checkpoint (i_size=3D4080 persisted); power cut before data writeback
> 4. after POR: fallocate -z 4096 4096, or fallocate -z 4088 4096
> 5. [4080,4096) or [4080,4088) exposes old data
>
> Let's call f2fs_zero_post_eof_page() w/ writeback=3Dtrue in
> f2fs_zero_range() if i_size will be extended to fix this issue.
>
> Note that even if truncation zeroes post-EOF data on disk when shrinking
> i_size, stale post-EOF data may still exist on disk, e.g. it was left by
> an old kernel, so it still needs to be zeroed when extending i_size.
>
> Cc: stable@vger.kernel.org
> Fixes: 5eced87b7d19 ("f2fs: fix to zero post-EOF data when extending file=
 size")
> Signed-off-by: Chao Yu <chao@kernel.org>

Reviewed-by: Zhiguo Niu <zhiguo.niu@unisoc.com>
thanks!
> ---
>  fs/f2fs/file.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index fcf326e3d19b..cfd5ffbfc324 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -1971,7 +1971,13 @@ static int f2fs_zero_range(struct inode *inode, lo=
ff_t offset, loff_t len,
>         if (ret)
>                 return ret;
>
> -       ret =3D f2fs_zero_post_eof_page(inode, offset + len, true, false)=
;
> +       /*
> +        * If i_size will be extended, zero post-EOF data in the last pag=
e
> +        * and write it back, so that stale data in range of [i_size, off=
set)
> +        * won't be exposed after i_size is extended.
> +        */
> +       ret =3D f2fs_zero_post_eof_page(inode, offset + len, true,
> +                                     !(mode & FALLOC_FL_KEEP_SIZE));
>         if (ret)
>                 return ret;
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
