Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796492302;
	b=tsM91qL+S4oPzCpAh/jctzJ6jauNVUJNqgKuP2WxZo2ESnR9s2zpi53HREk4TAZTsXnq
	 YWYlJkp/hY1TA0fAMpnNK8DDdlykWqUAHQyqC/mZtA45uD/fHh41CpHGe5ucRLgyOxyhE
	 DDZc7l9x9hVfz1eaycmCv2CJ1fUoIDNua+xB1ktRbQl4/597ri1VGErpp5mO0Ne3xr7RE
	 cL3SDmzaIWUTtXnXoWAef5ihVQLrD910x67LdvxtGy9xZkAdCGGEKk16SA5sZCpe3nDII
	 0SWCnl/WUudqybQjSbmn0GzVKExNU0sxyvm0BFKg/BshTXP30gZAmO4Tk2E/yrJX6Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yxa5l2oKcCKjjGoidBdyqTNKpUIxazpwBWrVzn/orjI=;
	b=L1BG9pQweTv9CSUxFanc6/kaFE6veMMXzjPM5NUffT2KwxPaUvznFjjuu16mOStammHv
	 E11VvXuoRSHjid7SOcfN7wnRPraMHhQUPa74TQ7oqNwi0HKiz0CAZyUrVNc5v1VwMwwZd
	 2ph3cTYCQb3asLeonbZDEdXUwmNzPEeFJZjJkpNFcRtnsFHABlw8KayK2p8t69g86tiuH
	 MicjJQV7rIVScDoxORnbdf4VUTcQUL7aKUtO0fCMqJHqhYbWOQs4e9SKXCPE2D2/fdyAK
	 Y2jSEAOtgJbzVE7VRBPaoW8L5zQAdTssPsDDIfLOlEEUzJaJ43duFfvyBtGh7WM0ihg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0J+cNUzn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D24606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D24606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0J+cNUzn
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f9938cso2233966c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:38:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796492301; cv=none;
        d=google.com; s=arc-20260327;
        b=B71GKGMh1n1jAc943t6g3Rc19HVW4EFdP/6S+fQyZwpbQLhLyqbAs+GqGiJyJ+Ft0S
         9HnlvTblV03S1YtZWm7K3bVs7FXt7664zDweVjmaBkI9AEHa799G+8SnLVwZIajJnOYH
         YRf3+0TiB+cCJ0lszOoy0qsBP7PhO8aXx+zlS8J1g05E45uaIfjy7vKORz3yDpgdUUXm
         TomUf8Ck3tDoUP5OmRfCVDsSaKAY5C5YMht89bl7cezHgIXeqlJlzhna/JFMPg1VdD8o
         cpdm6LHoTUhhBTf1HvgzdEzYvoecBX1koBJs+QTD61z826QJMffdey9uduc6hjCkjnPt
         GPbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yxa5l2oKcCKjjGoidBdyqTNKpUIxazpwBWrVzn/orjI=;
        fh=n7N+knGGYjdsIQLrO8kikWYdJBq5WqajgxBmwNIi3LQ=;
        b=Vo+QRcBxZmdQ+5YA9YZ3Lm65ujcA70k/EbBtbyM8PRuKIE1ifA/QFx/R/XMYepYPr2
         maPLZj9LSZlq4xwMvmckVH4Cm0M4citfRpDHYCqdT+KotUZA6eEBc1gYj2djb78T5a2k
         zFMcFpi0XT6/M1LyfDvAOjR0wDCFnCRiZ3SP/IAtKPaEUd+rNZl/Jb5ZOx45aftm+3IC
         Cg3mcYYMxRKiMkYwobHJICNHWEFFfiQ2L7FxgpIsdsQURP9CyMNXWXjHcKpZ8IyOpwRo
         7cW6Itcv+EgrcG/GUMeyFJGIEHmvI9dQ8Fcga85DjfhvtDyS5Bt74Fh31GnJUR8mblVL
         I2oQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796492301; x=1797097101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yxa5l2oKcCKjjGoidBdyqTNKpUIxazpwBWrVzn/orjI=;
        b=0J+cNUzntxXZtSw3Nro9vw2dVKGkc3LafCTqsqwr3+abePQ8DjidM8/h2KF/V/Vokp
         8YY074D51fRF1Bdk/3GQ+jU2k1vFBdDLLNFQ2CRac6Xebjx4+zUSCkbNH0Fk6cxIMm20
         bbwrm2SkTE9Kir+pHJS/OM3jGVzbL8Eup40M6JLTPjrgtul5K1gk4E+1qLE9afxaMId0
         6s6188A3J/eFDDou1nSxCZm3T3+OBW3Af2t7x2vbfUnViVOkU43clWK3SuVYJNGBBaG5
         +pV2aSTTzMnfa/+Aj0G2EY3JKRhN9BG8bJ2PXeHHzOU3bgwI8AF+qdEMl8DYXCHdiUtQ
         pUsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796492301; x=1797097101;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxa5l2oKcCKjjGoidBdyqTNKpUIxazpwBWrVzn/orjI=;
        b=orRTP1qTYRNvctoG2ibdMHTnmXdxK12GGF9FpbtRVLCszl6Wbpn0CJAbNc+bJWu1hc
         pOEs5m2mhTZEixoI9RtsWiOH1C/eVUcytlKw+Q6JmTsSCw5zvkw5r7HG8dHQheYjROH0
         ipGyDFTnICL3GF7OSWsg01H4lheP32GrOz3UHJ34WDLUnQ+itU+mOQfzh4+lZyZLgM1L
         R76uPph/wc5Uw4Sg73cGkM7k0TiY4zLEq431kUo8+dho5ay8NZk136u+OC2c+iMGK78F
         rWLt7R1V78/PR8qgX3A2c+qtM8tQHhs3mQJUR66+X41kfPmXWD3eoguvFmLn2PEBEOTp
         y32Q==
X-Forwarded-Encrypted: i=1; AL+hErF/NcFW5Egvefj27RLYzd9UBMOksaxrt3l8XJrNo2gFHxf+PKKqGI4hI4QdbBg8NNu7g7Cra9jq/qs+DB0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Xfv+vIR8dUoUWaraYTNtG4zAfS/JqmGrEyYI5Vw/1I6i185jF
	p113Rxfg3atBzuQRdblEyMNUf+pAcVESwMHb56rfpfGo74BU9ndNnCHKj9aHYoG/l+yxACK7F81
	pG92ReDT6XXd2ljClsUO56YQrby41KIk=
X-Gm-Gg: AZFdTZeVB8+aYpLGYStJ4Yj1/bIcgGU9yc+H1Os8RPVrzaPx1EJoquvnzaECuCZHQtK
	EmJc11v35sYbQL9ALr0MKjVUmYsS4MbcQS8IGGd01t0J0VahVehC9B2aMNPO4WTxzGAc5iYXgyP
	qbQ2OBjvoD6rmnRWv45Y6tSP8SrG4i83dORJoI6yrouJNkxW5SiFWf2epMYdOeTEfAV3Ljokedo
	B4jmMLn+fI+5tq/H8ddW7dc/9sFyWGtX+nbnwinpi/G88cp0LPx7/yZr5EzhS6T3snx6Hw6ndUS
	oiMgKpwQX+/aaPrA5KvSQnr5tv+LgWBx2jEYoSKpW8QUeCqBX65Kgb0nMX1UH5ccd3YnpjYX94C
	aQTprtiGIwYRvADp3+tOHmLD2GaDAVxOu4PUMJ6zw56rZaYtI9Pb/fr3urV23msyK69MEBBUubb
	PvOy5AwRJEmtQG8VOngi7YwrgyTPA1
X-Received: by 2002:a05:701b:42c9:20b0:191:a5b2:ef4a with SMTP id
 a92af1059eb24-1b5d7239171mr5621458c88.28.1796492300821; Sat, 05 Dec 2026
 09:38:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205132700.3482493-1-zhenwenliang@google.com>
In-Reply-To: <20261205132700.3482493-1-zhenwenliang@google.com>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Sat, 5 Dec 2026 18:38:07 +0100
X-Gm-Features: Aa3M54od2B4heswIIz5z44D089jKCrKdIr1rQSTPpbMrH3PO0D4S8uDuCuUZBa4
Message-ID: <CAGudoHEjY3htJnV8d-K6YsqC6YRHibpmgSXisGMOJfKSdpYsag@mail.gmail.com>
Subject: Re: [PATCH] fs: order the i_readcount increment before the
 break_lease() check
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 2:27=E2=80=AFPM Zhenwen Liang <zhenwenliang@google.c=
om> wrote:
>
> A read-only open increments i_readcount and then calls break_lease(),
> which returns before its smp_mb() when the inode has no lock context;
> that check is an acquire load, which orders only later accesses, not the
> earlier increment. So on weakly ordered CPUs a racing
> generic_add_lease() can miss the new reader while the opener misses the
> new context: a write lease is granted although a read-only open is in
> progress. The lease side is already ordered by its smp_mb().
>
> The window is narrow: the first lease or lock on the inode, a read-only
> open on a built-in filesystem, and no barrier from LSM or fanotify hooks
> (not audited). Add smp_mb__after_atomic() after the increment.
>
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
>
> Fixes: 087adb4f0f91 ("vfs: dodge smp_mb in break_lease and break_deleg in=
 the common case")
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> ---
> Compile-tested only (arm64, W=3D1). smp_mb__after_atomic() emits no code
> on x86, so only weakly ordered architectures pay for the barrier.
>
>  fs/open.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/fs/open.c b/fs/open.c
> index bb484b0..f3a7596 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -957,6 +957,8 @@ static int do_dentry_open(struct file *f,
>
>         if ((f->f_mode & (FMODE_READ | FMODE_WRITE)) =3D=3D FMODE_READ) {
>                 i_readcount_inc(inode);
> +               /* Order before break_lease(); pairs with generic_add_lea=
se() */
> +               smp_mb__after_atomic();
>         } else if (f->f_mode & FMODE_WRITE && !special_file(inode->i_mode=
)) {
>                 error =3D file_get_write_access(f);
>                 if (unlikely(error))

Semantically the patch looks good.

I think generic_add_lease() wants a comment denoting what it pairs
with in the open codepath.
