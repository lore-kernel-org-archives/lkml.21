Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848770;
	b=OmOp7XjKUmlpUZBDnh5LxPx+miYyNNQvPdQhaSW/4nbVPqlXbGBAyqBFvBfthMe+XahK
	 V6mjmeOojLtqEH12igXQIdzJhQzHfoLuJQrZ9dT0SXtw5WragQxxuNLw953bULgaKgmZC
	 0i2BcFU2f4VM9RKMXJcoKaN5sip65PxKVWFZOK3IRuXzLN8kxxJgmL42y9eaWFGKWXxrt
	 4F45WKBU0pPbnW5dsjHmE1mJ8wXAKWwOJAxUSwe7LlHl7WHD5ZdX8hn3zJTbN7Ba2NkOB
	 Kb88GxJZwpNgvTTfCDMBbz2JTBDTVwxf0Ju3ANYxikD3FDZ5P2keCONWwNfnmqqZEjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
	b=Uqh6vrvxCoaIzszzuBw2y3LG+auhOITTJGRCH/MVM/fUpYSEFF8WWvD0U6iNzJJlClkk
	 O8cvw+TZP7PtjNJsIgPQi6YyEnkPO6cW81ZUPSrwDS4c7ZXexk2ELmJPKogASc1z38DlR
	 HXPMHluJgMpuPilR3DFu4BOFC8ZuosWgcsVtxcmLGC40BHzgo1GUORQh4cNHYKVc0F94J
	 8Ex6+z1lZOb1mvWt2TkG8aSQVwsRxf3KRXGyqqQWNfkWmLql//YLriwt0EYMnXty1SgZU
	 Z03jOFwkQlA3MIpjiSF2JyMMMZ0vTJ2JkVmeUR/o4Dbeyp52r5Lx1CaCrsiajNGapzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bT/Ry0dV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4396606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4396606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT/Ry0dV
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef905a6745so779386f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:26:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848768; cv=none;
        d=google.com; s=arc-20260327;
        b=jWE2OGuqRglIuYpqcxm70IEEElruzqWUKeNoOJZ0n7ayn7Ht5fk8/S0iq2bkJ/nIJY
         mjDRus/uoEGIUvwLGbkjixYRmyUhdo48OoFhuwHnemGDR8q0sG5s+woa/eNZEIxz6B4C
         um2j4y+2zQBZW9I8Wcri+6zCd4a9t8UbafV6G47ukhkFBZJs6xSi3cQwp5h2O7IM3aA5
         YMsIwwJ/SpVZYNuO0vCHhfoO5NX70TxlSblMr5Ei7V6F2v5snV+w7QneGyEefLibFD6z
         HPQgGSfMzMax3kaKJTG/TZN+uJ/edNdAhzPYMIN4PjGAHY6W6XGlKp+iqEGJgxJWeHnU
         C9gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
        fh=ErFmLBVKdDdjmSjMB1YhjiU1vMMLN11mR/Yfvzb2iYc=;
        b=G6FJZ0N/kQ7ZXdkMNBcTSt9ladNWJ3xclKkf7kb2M+0yO5cphgkPWGti4kkpXTQ2CJ
         AzLFHZUg4S+2ckOYGOqVv4cERLAZ3UFKAnUfKtsRvK9wsA+eX05GXx9xQBHZENkpBFD+
         qRryxLE9tmg6M7wBH3UcC8JcJqYCn8Ed264UGzmNZ6WEa8UmyEW0Lodd5pAFGglqD6F8
         Kq8BxW+j8qdH1zmuY5ZzUCtVY7mmENyT9AKICfx1QbitJHJ/7+4eRloXJ0kh8fy7StKC
         dp0XQis6dt/S7u2xpEi/qyc2qsxX/a34ME8lqYXB0hPPz8maQGocBshPMPJ8KMucOUt+
         Y52w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848768; x=1798453568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
        b=bT/Ry0dVnaKdS3CyQEdVts7Gov0R97REOyVh6u8qeodCCU7a8I7LWRzlJBH6VzMArd
         Wu0Hf1R6XNFoIe2UQJOwa2taha+AE9TU7qyv5jxtTnvxq6K8Oao2ibPcIeUErABCnuI+
         U/Mg33F7up6FG0QZifz2L6L56dlR5xBr+Sb4PwSEgnf9WVR7Yr7r5s8yhCpDOESPkqEG
         +iS8DW/tWIVlXERu2C6erY4hNCwgr38shL3/T91Od7yW3Dxf51Pt4mwjqdVKfG07dXdV
         ly16o3OKcEIvvp9aIJ8x8KDtE4P57aO/muxoq2dKcMdx8LCM67qo745maaDe5RKXMWYv
         EGRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848768; x=1798453568;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
        b=QEDAKwXvkQlI7aF0KmBfXiWN+pL2rv/dAm903nlNReTfecXI9Tzhqmm+Ig1K+eM89a
         oneTg3qoBoouKTBlIc2ZQaTy5Nxq1BdzrTCRtjIUmmW7jGiLknp7hWO/FaZ5kQLg8Ghd
         nvWzEcuvDnN0gcmxAMxq95MF7KnH9FjSLEb3gp87cHiWVnn3LZ6BPoHYN6mAFKnxvmCD
         CWsEaeirEOUnbY8uX3PQJvkBJoGiberBrD425sc69eEy6dwtiZrtTZTJjDMKpEfJQolm
         rL2+OghXR/bTp+kZOYSxhXX2iF7B/uYtA9pNRcQpYxflngcFArKuD78OUmw00S3P/j3E
         FLGA==
X-Forwarded-Encrypted: i=1; AL+hErFK/EafsaaIcCoSlgBi/5OnY08YTainHQQDrEeZFI/k+HvgsxuC76MlmiaRgTjrX5DaXNTXFY7/IY7UfJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsr+w2bxeXxzebmN57q8FTR8lYurF4xxXxOHKxYPQIisjdO24N
	ftwJ0hFKI1r9ymi7WhcMs2noAjvBVgC5R6wzFGWKcrzjL6OVdEN8ISyOTZ1mu61xXml3q8uCD6P
	GuqKYMtusw6kWNb6iJ6Pd12iRyj6PTJY=
X-Gm-Gg: AZFdTZeg+DXjO2dBOw/qYufnuWrYeOTbHk/zSd0Vwos2LQU+esi4OxzpQ++xG4dCpi2
	emh5VzL9plTmxbH50AmaE9CQ44DmeaGlexi+4NUWbd8AbhoS0cWhgnZHQRooYwH4rBupFbr0pyw
	NxyHHg7QT/vtdehFzNG00/xbGRU+VOEhQKiTt5pns4hTFVB9qoS3gyUx9lMgo+CtWo3mLiStAo7
	iWFdYDgUeFZEVbJyTZjJ8e0pgSN0P++PGZGiEtko8359auiMRbT3PEl3YG/V1EnOtCewu9cOEAf
	WmDOXcR8rIbpBlX2CCU2JzNrv4lebEJXkIAHc0cYYa5Dht14S2c2yOZ0PF+M2BkvRSHI81QtJe4
	C7P9kFhG06LfSoVrzG+t0bndwIbtnkWrBIdWcJDNqtNKGCCUw0AGTOchNbIwOa9ucUQwtWQBKgD
	nfN0Wbw4MppPGFxPQVUpKPrSWmahdJY82c4tS3nLrVvyubCntrrUOsTtHOO9sUSDmpH/v24z5DF
	X011zkaE763kaE/UqkL16yby21HtBcNUvVE
X-Received: by 2002:a05:6000:2285:b0:4ef:da21:c0fe with SMTP id
 ffacd0b85a97d-4efda21ca4emr3271963f8f.13.1797848767709; Mon, 21 Dec 2026
 02:26:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220064108.9457-1-wujianyue000@gmail.com>
In-Reply-To: <20261220064108.9457-1-wujianyue000@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Mon, 21 Dec 2026 17:25:56 +0700
X-Gm-Features: Aa3M54rTTUpQRDZC--ftzz_YbWsqWsRAxqcFve-FwwcSSp9PlChnPv-3SniuwC4
Message-ID: <CAKEwX=PH5zL_xVdgUtBZx2N2bbNCvtMv+yhxy9xvtEm-4f9RVQ@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: skip swap areas without a block device for hibernation
To: Jianyue Wu <wujianyue000@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-mm@kvack.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 1:41=E2=80=AFPM Jianyue Wu <wujianyue000@gmail.com>=
 wrote:
>
> Attempting to hibernate a system with an active swapfile on a network
> filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
> dereference.
>
> Network-backed swapfiles have no underlying block device, so
> claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
> __find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
> SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
> kernel, automatic hibernation crashes in find_first_swap() and
> SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
> the NFS swapfile precedes a valid block swap device:
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:find_first_swap+0x64/0x80
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70
>
> Skip active swap areas with sis->bdev =3D=3D NULL in both lookup helpers.
> Regular swapfiles on block-backed filesystems remain eligible because
> their sis->bdev is non-NULL.
>
> Verified with an in-kernel loopback NFSv4 swapfile:
> - NFS swapfile only: automatic test_resume returns -ENODEV without oops.
> - NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
>   /dev/vda, and automatic test_resume skips the NFS swapfile and complete=
s
>   snapshot write and restore on /dev/vda.
>
> Fixes: 21bd900572f3 ("mm: split swap_type_of")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>
