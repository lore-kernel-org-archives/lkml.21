Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498845;
	b=QTZHolHlXPSNmm/Pq6oKq4wVJ60j/JXkc+vRMmYBop4oSOjmxl5ymlFiLo7a+WoJfz8+
	 9EbSrucqfh1pDCuKhytkB/X5j3etpDrSfQWc5ThmK+JnI7VSemheRLlkdFtoJrhCO3LCc
	 tWheyvUiRLiyaP1ak9wMgQMOkglWR333JNnzwTYuPaRY87dHRdaFA1zTvFDXIHCK57YyQ
	 On4GPnGuvQwUV05qWRlNIWuI9S9aT2Dybj68Yw9TgtI57EOmQRYO4j/BSKjqJPt9h7Gt2
	 b0ZZP040jqUGozssv20bM4mjuhs+0SH3LRnFAqeeYu/fxtHTwYa1Gb1tYHoNr0OMPqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=KPkTHqe48Da8LYXlfkxLgeQOpQmJrS8MkhfbUuP3LIg=;
	b=Fo07QZ1DfqqNqD/YfiPhIaZo0y/mMdpgFjZbneyKgQDANgrkl3WDNcFZHrDlX3tYyReC
	 RGypLyDPlHJUYlIs1kIvz753R2aelrUnDH/qSpUbILpVHQsOslFeHfax7aD6lxdIQSgTq
	 XZ+JvV6byNMJR4m/W8LZQjXQiSBVZpgpLUmqXuADDYfVqjeYHye9pgKGxCiXjlLAK/ziS
	 7WxP45jcBU6cwNwN8J59X2fi2G8e1Q77Tawz/sjrcDV/uZfCfR2wLdbU4TP82b6LC3SyV
	 xDE7IsMtYvNN9WCk5sbGoboW8zqD2zq+hgXL7kqVPXpLhBptNlmh0wXq8ggo6DbHNCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="J1yXk/GH";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0898606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0898606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J1yXk/GH
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd81927addso4137785e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797498843; x=1798103643; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KPkTHqe48Da8LYXlfkxLgeQOpQmJrS8MkhfbUuP3LIg=;
        b=J1yXk/GH9neVb/wHo/ib+5BmXPJGh4mfSZhiaKOsFJUdqGZjYR228X8yLNUhbcGvg6
         XifJHRboqvtIumKwQWO84ceWVsBJAwKj5xxrlbzgsXH786U3caqiylh6CPH2e10XpIVU
         8Sg4Kuoy3dlAHf3hzbRAXc/qPNyxC1oHP0sQxcisCaUkIZH+xOFLbT8YmjHOD39J2MJP
         4gzeFbgRe2OvvkLec2FeyglwM0h/Z7F6dlbs6Gutilyti9QI7iEJd1YiX0MhUmWzcBmn
         MmEImGBcm66tEBthmxcT1OOcmCUgtE+Q8wwuM3Z4huV/3ehJisSvJf2nul5GuXkgfzkv
         LpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498843; x=1798103643;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KPkTHqe48Da8LYXlfkxLgeQOpQmJrS8MkhfbUuP3LIg=;
        b=2m6NkloWYYx1XvoEyA6IFR3hU+/5d3HYfGKxZFmbkBjrRZQDCiCLzhrzc1vSxD6CsV
         jMvV5IZ9kr4ESzmzYZAaxIW6JCb5PIEjM9FozJTNAtuHiX3ePUR3SO6BOmhX+cbXc/Kk
         +5A6jdoQAggR5UNOKmZXogFnDBUATUvZP580XPhlr5QxPyBSEMWqdhmPhNgNHcM3XQOS
         7RjXo+kadvI0bzqfr/V6FbSdMx/qbXjKXwnSsc30XFDOf+moMzv3bo17IEbAUdpDXLKO
         1HLXWylW1VQ1v/NZyy3FjPjKlqgy0zU3RxDB1PGqJk5XIRVYwHyzFENQn9rcZkNfM30P
         4g/w==
X-Forwarded-Encrypted: i=1; AL+hErFx0sH+MiuRr7q0VkD9p9f1ogmE6qBSCpO/aUpTKzO4IoQqOIaZqGZOGG/Q2pihbYqDYgBrMOqcA4N/PCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRJlEO6+yY/9M9QPHRuML1t7JCoddvTcXr4YYHVmkZTZeF14VZ
	tphHtC5jnXufByKADmuHgok7JmyJiR1S8SCWAkmLR3JCnGObA3JpQJJckdcfNC4fDEOP
X-Gm-Gg: AZFdTZefOb+TK1htv2rYIpH8F2cusIS3SB227t812ymvdLThfD/HVrvcP4qAI8Kxjxj
	OP+gLL7kMw/8xmgea35E8hndbAv3oS84Y5vAPZAciCTgBUZxrMNfHmE9cHWM6kJ/pCjf2XldJP8
	lH3QE4/5eAykyDsVIqcMoxJt9DPMOzVjJVHd0ZQpAC8em+5j/M5Imt4ExF8aZrgnI70WgwjUQNh
	BhD2ApNA3wkzMCwxSkVGMd3xKBQp5yhNoDb+m+WnnKr9bLA1bm4DAJ62BFTo8W+38tFG+xaB9/6
	qsUZsIvgOl2gTA0MZc5VfV1G4r3XIlUUHts84TNqy/UdISB6YxOEFT4jgTTfy19zReItQl1q2dX
	QKy141IR+I+rDC/YuWr693z6kuBTGbmyiZCCZCsaGHeWJWwX8I7caG/Gru0YvWLaBRPk1OXM+hQ
	OlhLxKyYuNDA1w9/yx8vYxnVuF2ONHeZhD/OWxT1RdRNyUyTN0Y08+xrW5CCGNYbITJeh+oFwIN
	hXEtd4svEZFPkmBG/+eoefHKlgrdijWwhOtN/g/0EEAd5yqL6fAaUBhkX7XUifYr3j7Hl4BIa79
	Y9cOWU2NA1yNwFLBStPV99hrJ6mAA1b7qQoMkkbIfkJtkMjp2bINYQT5/FlUjmJzaIV50R+msw/
	ySCnUthRVwNGF0hoVQ8T5cKt8HHxJ9MwJ0RMi7VxWSBknXsBkgTcGu4syH8pd0aOh020Ce8aDeZ
	nGzQ==
X-Received: by 2002:a05:600c:3110:b0:4bd:a137:ec20 with SMTP id 5b1f17b1804b1-4bda137ec52mr8989745e9.26.1797498842988;
        Thu, 17 Dec 2026 01:14:02 -0800 (PST)
Received: from ?IPv6:2003:cf:5713:9e00:c5a4:667f:7303:bece? (p200300cf57139e00c5a4667f7303bece.dip0.t-ipconnect.de. [2003:cf:5713:9e00:c5a4:667f:7303:bece])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93499b26sm46759585e9.4.2026.12.17.01.14.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:14:02 -0800 (PST)
Message-ID: <38c4871c9bc995008fe966b876a9a2c6e6dac127.camel@amutable.com>
Subject: Re: [PATCH] fs: refuse RENAME_WHITEOUT if the caller isn't mapped
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Christian Brauner <brauner@kernel.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>, Seth Forshee <sforshee@kernel.org>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 10:14:00 +0100
In-Reply-To: <20261215-b4-rename-whiteout-v1-1-5e646a093c03@bacik.io>
References: <20261215-b4-rename-whiteout-v1-1-5e646a093c03@bacik.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-16 at 15:17 -0500, Josef Bacik wrote:
> may_create_dentry() makes sure that the caller's fsuid and fsgid are
> mapped in the filesystem, but vfs_rename() only calls it if there's
> no
> target.=C2=A0 RENAME_WHITEOUT always creates an inode though.=C2=A0 For
> example, on
> an idmapped mount, a user who isn't mapped can rename a file over
> another
> one and leave a whiteout without a valid owner.=C2=A0 Then nobody can
> unlink it
> until root changes the owner, they just get -EOVERFLOW.
>=20
> Check the caller's ids for RENAME_WHITEOUT too.
>=20
> Fixes: 036d523641c6 ("vfs: Don't create inodes with a uid or gid
> unknown to the vfs")
> Signed-off-by: Josef Bacik <josef@bacik.io>

Hi Josef,

Good catch! ;-)

Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/namei.c | 5 +++++
> =C2=A01 file changed, 5 insertions(+)
>=20
> diff --git a/fs/namei.c b/fs/namei.c
> index 895dfe2a9ef8b..78c8bae0c00ec 100644
> --- a/fs/namei.c
> +++ b/fs/namei.c
> @@ -6231,6 +6231,11 @@ int vfs_rename(struct renamedata *rd)
> =C2=A0	if (error)
> =C2=A0		return error;
> =C2=A0
> +	/* The whiteout is a new inode that the caller owns. */
> +	if ((flags & RENAME_WHITEOUT) &&
> +	=C2=A0=C2=A0=C2=A0 !fsuidgid_has_mapping(old_dir->i_sb, rd->mnt_idmap))
> +		return -EOVERFLOW;
> +
> =C2=A0	if (!old_dir->i_op->rename)
> =C2=A0		return -EPERM;
> =C2=A0
> ---
> base-commit: 4ee2c390d71c910f9d981bd18b895e6b85f572b4
> change-id: 20261215-b4-rename-whiteout-824271c706e1
