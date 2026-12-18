Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635794;
	b=Cb6NrdG2wfSkgSNxY34K2bmBYvIX2nmrNwXbJ+z30Bkc7+EGRPpqANxWI2RPWafgTb6v
	 RRlub8MQYKQKXs9cXQODX49kQj2lQPO0OAdOBjAa/ucY/K3/jVqBHHNEN+XfeaQB8sn2O
	 o7cza7XfhHFBvEtuqkldZKo10HWuCuTFCp7OhgC0ZhNZwxDHz8xJq8TBoPCZVqi2soiHr
	 ZmnJjjAjvt70hxiYKi3toIn/v/m1KD0lAxQtTlPY6G+LNhW39H/vYPR42lVfHn/CgdYj7
	 4H6KPmAA9U0sFV7wA3l1yCAtR904oCbElo3p1ouVE3Ti3s/CZKUYh9OEjeFOP18+szQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=3fN2SgIOTmps0XALup0fCuQUmu4mtf14TfBKSljkgQg=;
	b=QF1iGn05S75yT+taAe5HPLCSfD5pu9hzQ5IE2cD9BFX5l763/qwXaI+IZYf53GSI7xSG
	 JlkxCsMcAaXzk8JFICGkikMii18KH9t/TLeIDdHaPQ0KBopoSZbHSV6x/iKad06sZGgx+
	 qYm2uDbuMPaDZIQWeqK3laxojyaeA/+InDc4Vs5PuvTihcalPkp7fbBhHeI9Pjj+pH/Ei
	 uSN+c+jbQD7zReRQy7YGReT/KXlxxgwKfOfKhKDsfPMj0QSciVUQo3Yt3P9NFGvTXr7uI
	 KVaG+wBa4aPmf/DAMyDnZHEOzCMh5XNRVsnvoL2m/MCXWOf9UYAcwbVfWKlI1h1CHbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k8LpwnW8;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04120606A6A2
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04120606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k8LpwnW8
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-680b9ae988fso2474848d50.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797635793; x=1798240593; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3fN2SgIOTmps0XALup0fCuQUmu4mtf14TfBKSljkgQg=;
        b=k8LpwnW85tE4CilwC3ETdsiowDR67OlulbBnsL6431SfgJQ2lr044kYAT2A4euuy8s
         U0RClqmK/2e6gZh5WXwxUcLgwca4CoiW55zJAhVm8YBiJgvlcsMIdQRhNvgmqVthjxts
         z0fNVBTj5ytnCxdVLyCCfgF3poWPO3Ai3nWfWSZdBgTwkxEE2NAjmaZhwOsIg1ycbvIX
         Fdj/9W9900cWjXlnerYNsIV1QuRPw/x96sIoZhvFgc2xpylQf14KBx/UnISOvptUfNiC
         4s1Mq+6pHr52R21ToWL1xe1T9qATfX9PcoJIkH71H9/hPMChrNpT18xo2nKSL1/8YYAh
         zhtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635793; x=1798240593;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3fN2SgIOTmps0XALup0fCuQUmu4mtf14TfBKSljkgQg=;
        b=TFRkutG0VI8PSj1UxbElnzPUwa8A1Z8ZgBkNqwaxPdj494MgIjSQMhWucWBbkyzAHR
         wR3/kXUx1ceSKgaR3XkfKjjxhU08jd4VTwaEVumrskZs/x/peLuK1Fa4YMnf5UObLCxF
         pXmF42QWcUU2GojYEZN1ztB7DKQSfMu7lXxPnIfLxUnsVERWFVewJHRzwn8P+uvQh5p6
         ze1ruTir6RoQZuttWTs+1SybfsOuDdzZ7NhCDyx18mvLmBH8AyH9x1edwcfjaS9brsGZ
         ZXx2qWI+9qvq9XfNWYEu0O4v5HMM14WQhCCwJNnpX/dYCdJlK/8UD9XIk9A+2PnfWtpN
         hlbA==
X-Forwarded-Encrypted: i=1; AL+hErFj2LLEsQf7UfP2/dk6o3N8GorZgcjnkd9VIg1+xV7UPk5yOZHmmSSliIyGVx7Nx7WZXrSGAe3I6EWtEGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN55PG1WJcOjmnov2YX7BzJmh7GBFUG2gtwQhQDT9qDfI8FPp3
	zJX96IpTPndyTb/x137ZN0YzohlOe5pAe6qdowcTqd07l1x02ZSD38/CSxXkFYOqm+4=
X-Gm-Gg: AZFdTZe4kzuizUWXJ799TTXRsO7++HFHdg4UYz7C7AgJEzeuxNp5PBgVV3NZRLk3yTq
	8LUzxoQ+3F/G5t5qEvPravpVdW5Pb4vFI3st9TRJoj/mg883y+hlCeNNlpvY9kVuFjfG3Cw5oxE
	ToaG5s2ZXXxAySsStzGxqolfZqjaXzCUiDN3DocLfGGC02QxJU52ZdVJkCUvAnbF9x08bAZioON
	A2uj3ou74EW0ZiTBfqAwjxZ7sgZ7zS3T6eqUmI3MXXTieePP5+d/e0HUMP/inWKEknssWxMo0yy
	4OB7efFiVHi6lDzH2q/tvMb10UksH1L6NF5nrXgpxulWpKmY53FSw/lEyKmQ2xXVfag6ndkZskl
	kUTqglYuKjawESNiTgjHFClUi7blI7JeHIU+gF43eECAeVwclwmENCzUt2WNLW+imm2ixYWNJpQ
	djPKX3RGqhwP7h29Gn9gtKq0yudNL9/qmDZRMbb6MfOcfO9sO9OZqFceWXYbmR6SZudmjTsdg7p
	JEUglw5jYqw0onPCDXgvJo1c+CMRU1T6r5nIJ6FKsczH9XoTp9ojhlhntWWk9sdrmUijd6s9ktP
	mXkshnByO7LPZrE5I96DqGZAXbcCIoNG/8PdKTNaloRnGytNbKGURiG1rGa9Z+Tw0HYQStSjhgL
	FNYpDle1wIPfo586g32YK73T8+IA2eYdUgBP9+G/f2na2ty7Jyx4c9FHfXTSZavuAbChp9aTOwR
	LIF6hpmYgcoDw+tpE+cKmgH/lpYdKJRlBYbwza4EZTqtiSgAZV5+LWRE0H
X-Received: by 2002:a05:690c:6991:b0:8b5:ef4e:98b0 with SMTP id 00721157ae682-8b8e3440991mr687257b3.84.1797635792844;
        Fri, 18 Dec 2026 15:16:32 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4b80:f3c:6853:59f? ([2600:1700:6476:1430:4b80:f3c:6853:59f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm1391847b3.2.2026.12.18.15.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:16:32 -0800 (PST)
Message-ID: <2105b88987149626bb652e371e2ad4159ded562c.camel@dubeyko.com>
Subject: Re: [PATCH 07/11] hfsplus: report the direct I/O alignment
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Chung-Wei Lan <zwwe1f@gmail.com>, Christian Brauner
 <brauner@kernel.org>,  Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara
 <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>, David
 Sterba <dsterba@suse.com>, Namjae Jeon <linkinjeon@kernel.org>, Sungjong
 Seo	 <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, OGAWA
 Hirofumi	 <hirofumi@mail.parknet.co.jp>, John Paul Adrian Glaubitz	
 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, Dave
 Kleikamp	 <shaggy@kernel.org>, Ryusuke Konishi <konishi.ryusuke@gmail.com>,
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 linux-fsdevel@vger.kernel.org, 	exfat@lists.linux.dev,
 linux-ext4@vger.kernel.org, 	jfs-discussion@lists.sourceforge.net,
 linux-nilfs@vger.kernel.org, 	ntfs3@lists.linux.dev,
 linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 15:16:29 -0800
In-Reply-To: <20261218101202.241119-8-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
	 <20261218101202.241119-8-zwwe1f@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-18 at 18:11 +0800, Chung-Wei Lan wrote:
> hfsplus does direct I/O with __blockdev_direct_IO() to the block
> device it
> is mounted on.=C2=A0 Report the alignment that needs with
> generic_fill_statx_dioalign(): the logical block size of the device,
> for
> memory and for file offsets.
>=20

The values are right. hfsplus_direct_IO() calls blockdev_direct_IO(),
which needs file offsets and memory aligned to the logical block size
of the device.

The same applies as for HFS: my iomap series converts HFS+ file I/O to
iomap_dio_rw() and removes ->direct_IO from hfsplus_aops. The helper
then reports the DMA alignment of the device for memory, which is what
iomap checks, so this patch keeps working without any change. It also
applies cleanly on top of the series.

> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
> ---
> =C2=A0fs/hfsplus/inode.c | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git a/fs/hfsplus/inode.c b/fs/hfsplus/inode.c
> index aed0866499b2..13837b4cb7ef 100644
> --- a/fs/hfsplus/inode.c
> +++ b/fs/hfsplus/inode.c
> @@ -358,6 +358,7 @@ int hfsplus_getattr(const struct mnt_idmap
> *idmap, const struct path *path,
> =C2=A0				 STATX_ATTR_NODUMP;
> =C2=A0
> =C2=A0	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
> +	generic_fill_statx_dioalign(inode, stat, request_mask);
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0

Looks good.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
