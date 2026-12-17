Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499080;
	b=fQkefpWkSZqzD8VbHxtDsTT58SR5O+7HVlUq8sTQ6UgBBt4CkD/diUEYtn9txB1nBNEN
	 kfyyYeq7NoGvmOqwrrLvm2C+D13G3af0/S4SF46K8RPJkFn8QOE7/+njJrDnMpOhe/266
	 ZW9q/y4MhrjOWiVlt/1k5bM95GTLQHnVZJglOqzHLtL2n6OBXnhnVywRN/+gQCfdmcW3V
	 fbQv0uscZMKrKYePeECcNqRv8+rSegmiwXpXD4yYNB5eRWFH54fRr5gwMnr6FB8Jk1EUK
	 lzT0wiWe9dUE5TfYB1BbMQ9BEQy79LabonFFm+QJK4IVG5mF5jHeowipfVjw5gpknvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ASGKPRvbseimDMRWi1waRTvpg/xXfndyYm1frdHr1vg=;
	b=TOUepdibJLWN5gGv200+viWYSQEkEyqZMFbYlWQ1phrs14uY9YhKDwCoHP51CBgD2jGp
	 cXDYCCTL7cauepY9EhBuOrE0QXB97l+TYIZ19lZRQHCYlBO0LhySF4y+wbsB80aAfZsz3
	 YO+Ms1vLLdN/5tAU2JV2cLBu/BaRe3u/1DsrYNj5zkjxNlOnWn7nGoq2qCBv/aE0M3VWk
	 XkcfLHog4B2zWKuQmHIl1nrl8mL7NCQHEVgUWVOCjAESYPixzENbMWBIGHEvVvBi3N1E2
	 Y7xDriVnkqNtrv0TF0AsIzN8IQukzzs9k0zf5q87nySsp2SCfefOVqO+Mu5ye63S12A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dRFCTL3a;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C13606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01C13606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dRFCTL3a
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492f0a1b685so411604f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797499077; x=1798103877; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ASGKPRvbseimDMRWi1waRTvpg/xXfndyYm1frdHr1vg=;
        b=dRFCTL3aihvUoyENUPvCwKj9b3Bh6q2AMMRy7jJeHWjOjpt9FQbGhkr7q0dZpGzQHI
         YwqJOxhU9BlNf+hsOK3kAbaJNefYSTQ6s17vzHKE+XyWW0tI2YKatgjTG0Mm5rc5Rjkt
         QbkbdvryGbnXsGbPDSRCRj/VvvQnBfSOtGNOl8DVO/tXbnW9fKdKbu75DCyn6ZvSGAjE
         WUyZ01jI7Zr2sl8gkVgYCmgWaVgWCS97W2kJtu2gHJ/deuDETTboZmH/GcvY/OlVu2ZA
         DVYCg/amA7Xija620UYmr5DkgFVQxWzV11u0yHdT13Po6H6kEER+V1d9DXi0NEa+JBa7
         481A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499077; x=1798103877;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ASGKPRvbseimDMRWi1waRTvpg/xXfndyYm1frdHr1vg=;
        b=1qr6hMcVd7suxTXbHwQL2kDIVXH6RuWdEvB2xo+daxQgdLEfr1AnTQdDVY7NPYLpVh
         BsYEVLBXEh6DwH34el4Lwm1HrHtYzF2oilXXEcpUpuEWRohsw+aB+a+Irv2r1Cb9Q1P2
         YL01yv6Bk1jEhWXkgI3fqMPmoyOqsoAwxJSB7AUOu1svuN8SEdmok+K9kb/lHYTP5C0n
         OWB8CCY1cH7KDCbcI9klswKQ27C8L4V1WU0V8VimNDmymcpapmPo428tm4M+T1xBDXSh
         MAITJyVPsPmKigP2Azxed4R9ld96e+lb6hiQG4iu+5bJCxxt+1Ac5yCgE7ik/B6T7eEO
         54EA==
X-Forwarded-Encrypted: i=1; AL+hErFyu6WCmhocqBnhnA0qliaXdOZdacCzs4s/kiaqMqYHZMgplTiDes4gPGyzIIzyEPfmrphKlTd2iOEbvxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCXkMsxMXeBv9UTufQ3/ziFZnItyfmjI2T+Eh9fPx85aBwFKw2
	f4h2a5VWm3INTbP+v7G5+xztD9QdElr1GE2mIbYetY/C3TzCGr6v2AWU9bi7dQV1NFOa
X-Gm-Gg: AZFdTZeloW9xt0Me9Vvc/1ZnENoNk092zLPVtJme8yFtMwIxuTWKt9+fcIekF7mepfd
	ogUY582r1NwRTa3jl1H5p9atxkTnQig5yYqUBl7a4y1MkIiMoThuBTLCEXczpSjxEmJ5t4f/l/j
	9LYJL/lfoCUnABoBnEAaSVmhDqWRAFgK40dpHQQ8dQ4b2EDGde55PyvisIcwwEOUhqslPrE5VVm
	3QPg0Hqdaidr1hHlLDPjhgR5DUpm69myu0KcJGDK6uFVbB8A2Dk5h+mr07r1TyJ8xDMeM0cZO8U
	sBvqdgOjU0y+xu0tflcY0iBYM3Vs/fvZkdgi3TmIuruS7S41PVPlVyHgn91HjsmJhjFG3BJyn81
	IJUePBGKYgs1p599n9jrV5w4mlNAJg55SGq62JIJeG/gByrl36+xj1atEwPGIbDL08VHws6XnMF
	dXHY/SUt0V9Olb0GzhppI9HfrUn/baTD9lkAXbAsoUHvRcomeNiC3YmvB3aMx26zxu+ow7uNMMe
	GLDTFDrRm6tmUNpTWg3HjVns+0Y+XExGiUmlN8tt2VZ9Wt19/Cw474GPkTWJXhHCw1aLj5dhWyo
	t5z8UVEOMQ13Xnva9zXjYqqyHMsC3toZmnxin53Q30gM3fiyeQ0yNZjRIbgDD1VomSMoo3MELR8
	pvjoOpuUPcToAA6o2qppLmpZ9mD6q+xo4qTMglfSzUc6s5wcyjxm9S+rQ5fzmpBXvF5HN0WIO87
	VjK1I=
X-Received: by 2002:a05:6000:2c05:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4ec1d79c285mr2380272f8f.11.1797499077192;
        Thu, 17 Dec 2026 01:17:57 -0800 (PST)
Received: from ?IPv6:2003:cf:5713:9e00:c5a4:667f:7303:bece? (p200300cf57139e00c5a4667f7303bece.dip0.t-ipconnect.de. [2003:cf:5713:9e00:c5a4:667f:7303:bece])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11553862f8f.22.2026.12.17.01.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:56 -0800 (PST)
Message-ID: <53089fc828f01af4c49f7a94fb7844eb1eb5eb85.camel@amutable.com>
Subject: Re: [PATCH] fuse: use i_uid_read() and i_gid_read() for submounts
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 10:17:55 +0100
In-Reply-To: <20261215-b4-fuse-submount-ids-v1-1-4cc9088330fb@bacik.io>
References: <20261215-b4-fuse-submount-ids-v1-1-4cc9088330fb@bacik.io>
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

On Wed, 2026-12-16 at 15:18 -0500, Josef Bacik wrote:
> fuse_fill_super_submount() copies the raw i_uid and i_gid into a
> struct
> fuse_attr, and fuse_iget() then converts them from the user namespace
> of
> the mount.=C2=A0 That only works because only virtiofs has submounts, and
> it
> can't be mounted in a user namespace.
>=20
> Use i_uid_read() and i_gid_read() instead.=C2=A0 No functional change.

Hi Josef,

>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

LGTM, please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/fuse/inode.c | 4 ++--
> =C2=A01 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
> index 1868a9e22bc20..dcbd1c9faa1c1 100644
> --- a/fs/fuse/inode.c
> +++ b/fs/fuse/inode.c
> @@ -1662,8 +1662,8 @@ static void fuse_fill_attr_from_inode(struct
> fuse_attr *attr,
> =C2=A0		.ctimensec	=3D ctime.tv_nsec,
> =C2=A0		.mode		=3D fi->inode.i_mode,
> =C2=A0		.nlink		=3D fi->inode.i_nlink,
> -		.uid		=3D __kuid_val(fi->inode.i_uid),
> -		.gid		=3D __kgid_val(fi->inode.i_gid),
> +		.uid		=3D i_uid_read(&fi->inode),
> +		.gid		=3D i_gid_read(&fi->inode),
> =C2=A0		.rdev		=3D fi->inode.i_rdev,
> =C2=A0		.blksize	=3D 1u << fi->inode.i_blkbits,
> =C2=A0	};
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-fuse-submount-ids-6ddf451394b0
