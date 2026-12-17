Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797477008;
	b=aOV52D3Hb/THwi9kGC62vwEq3EsASjzMY/iS8QtL8Qhg9ECzLIbWyrQQpkboITy2F2gU
	 YAtOnrBiEBMVPktokQmOBT343KxBiB5GscHzGjhMxgL2g3SfbRLz+68ltZpwulgiMDAil
	 GNEWTsQQ1cWoVpcwLhQSo2iPd1sN6/yPXU7KwQCorFYBQ1s/6i19UQQAmfXuFr/ivuE/F
	 UP3obaQ1876/ew2ZyL/QtETgi3/gJaDwkV5tZVjgeCOft95/TJBaeF8oTWg5ErhEqoUym
	 5ZCUqp/vyHxJGJP0T13xkFukcbI3mpVwoJNwECFu4eIviLpwfDAzQRbX5zrOab1wKEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FsQ6x7LuWRWJ4hstAbmuLoUcFiASFza3LH57c2DspPI=;
	b=oF2W/OJLYDyt8m75K0V8j3zLyWn0hM/HvnlBFPiV6kFAQrUfF/WfzLaIxEbTv+INrJQB
	 v5qsE2JsI6tySummzhRvVMWX4ZA0jTRld1QHd6zSvI8Oz67Ux0inLGpNR1zcroJ4xfsv6
	 SdmCRxkU988GFi/cSqCxmZvHuvkj0ho9wNeSjydXoWdXCnB4issOMi2+hSn4cdiHY/snN
	 cr2ua9HBXHtiSHaMUJhxtIDIlx9dnNTsKEbp5TZrllBAH0wf7lAizqlgOe8NprqXyxBwW
	 2x/8/chV4KTiiO55+dpAJTlerGWA2DKmMN/MolRL7445dWkwZWz5qBF3zLjeeaR6yjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aob66XFA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7177606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7177606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aob66XFA
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so1586985e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:10:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797477006; cv=none;
        d=google.com; s=arc-20260327;
        b=qK7SHiDVZCabegi7vnHUb1is39DfluEFC3SfcjRHqIpRTE1AKIkLCOPujT1ThzWDLb
         O8GxHOHDtUd/PTeARvI0SUnTTxrap2XbTf0O4IIuK1I+LC6KOHX4nzDRtUSutwtyFN2n
         61LV9p6Vso3yuPMqOih7Lb7FEGv2DO3O/X1Aeq3lS0k68Av7M93/O3JIY+Omi6LLYaEK
         UHSsZiWRvOHcIfJf/SzG87gg8/xXAiGRydhgYokIk+uzD0ZQtHRj33uEOYoeqH6j7yus
         XIYsGJMXzUeAChcz4O2of4YAHQ+U63aYCghmy+yUtkRarWXIJ4gkEU6feoiCbcqv/Nt0
         R8DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FsQ6x7LuWRWJ4hstAbmuLoUcFiASFza3LH57c2DspPI=;
        fh=JzbbCycQww04bgxxNTpVd2gGVnYxI6HFzEIyiWOgyyg=;
        b=k2zxRLqI52613qux3FS+ri5SOxcpUNrHMzhb7kDJ8k8prNNaq6zInRXCnniaB5P6/Q
         dC+WLFP0+lCDUbt35/1BqLHAftQvKuQRnFMA39BFEWnGU4LHUtoYPm6f3KGZ54JhuU8t
         kYoH/0Ws2ujo7UjrxJBRXk0LysANoEZfyvQ4V5nWbBNm33jvc5VuuuOfxyKuWJujLxPk
         N/lhBxVPCkHRV/yIoJf3SmXTMoF3uOOV4kpTOVAgKIAqdpGwFBh3C7JIvccuP1ArL7JM
         NbEQNJ7IbGs94ZWQgoLxKysRrLju0UWnUj+0kUEWOvt4vhJjL+zedJp6GZERimQnM2Zx
         MnPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477006; x=1798081806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FsQ6x7LuWRWJ4hstAbmuLoUcFiASFza3LH57c2DspPI=;
        b=Aob66XFAeiyi749ZFvV03gSU4r6m8H1ioB3ad/o1/ajyAR1LGM7B9Q2Ok18q+6i6Vr
         7SBcTmfZHA79bMBAWlysxx5ZkuQUxMdgoYMgBHAK0/m+IFPsZ704rZNm/JPxc8s1lpTK
         mhAWKiw3wX3AbwVeWImPKeoz90pUv0U01DQmhfu13CjP8bQg3K3w6zc+ylCUxQBa0z2o
         9+nRRQQ3SwBu4zlR8Ypb+4R0PJRyvPEUOHSh4G5b7S1YKRjcW2olLBiilRb9Sxa/MXjL
         bos8C757yfSnSjscfkFZU2L24Bttxv0PtzDl5LvxcPcFZnxdbkwB4368xPFq69g52ZFI
         uHog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477006; x=1798081806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FsQ6x7LuWRWJ4hstAbmuLoUcFiASFza3LH57c2DspPI=;
        b=n9e5R3BlCRgZeNlYkCvxjjEo7SBEmQUwn9QE32O7JEhag+696a/TBhpxPND1O2G776
         ayij8uB78IWmLiNT/trxUb0YcW5L1hcCBH5hKbBwCGvJb+L4GcfNpltJlxH6ySJ0pjPm
         U9COtKy5xFttcY2QL8BhHoPQAuUNZyfzmAzSOXgZRGzvdpEfPBj1nIjLI15grGaHlmUm
         +nVIVccWfFYwFLneor/+0nIRZMymoqTNSOgaPl7zZrm3Nw+WWes1+u925Rw82Cs+70dd
         40pPeQgPglESdskeaRsN3iEZd3hygJUzSWx+HvNYpDtkDdoxJ9f3hxiw0Odd6tP2q7+N
         enfQ==
X-Forwarded-Encrypted: i=1; AL+hErFX6lSLsxadtYUNsA6b6cZGu5d/C8eSttexa1oZ4iP2VRxrvflTThuB8zgloTowLrimNkJL6TYcHiSMHTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5uvnyGZvHdaZzlTiDDNtdtWS2CzleBg3BvsU8RmYHe1x55gaL
	EXwdZgcYMWOXE1O9MAvR8Fpc6sw5XQl+PfboGTTjgKJgrZ+93JeVLX4Ul+fQbRsIJQ2ahPMK7JU
	513GlTmngeqT4AbCULzpw7VLm0gf+0Yg=
X-Gm-Gg: AZFdTZfN7JvuNBRbiwcxxTu3SkPnef2Qp/DloIFz0I550hvacjRXs3HBSuxSM4MVLZx
	6EHWxJD5qpYV3VNnn9jU/j1m0XuNpz2lW6b3tocFJtnqFXVnwgEOjX9DacnsBzTE3AHtwQSo00A
	aVvzWjTGjco+0nzPEzEPd/3wSsy7md8HyiMmlyPDHP8WiVNpWlUI4zuWLoSrTlX3+H90GMCsaOb
	q+HvKvbe4v/MNVVGDP7pL2De1R+HVKthWoy2GWMhLlfIqG/98Z2GoA5PbCL1llzFpqT0wKWj+85
	da3Go7rIeUvCvzgZgD3Q8/DENdxS4TLMuaqX19drzFaqktHRgbjNIYJSIRwmSARdD9A8W3omo+n
	KeYd02hgdlo0BjTR5PKpcuMSkbbjanVUWB8HIqCluMB0UaBHANID2l1apQXcs/VLmlIL9UufTAp
	kx0ga82w3aRrhiisnwBdzBmFkBGXhubTBrPHaB/ewMDxktdtrjZQXEKT/YuIAKAfQBkJIsaPPvF
	ZA=
X-Received: by 2002:a05:600c:524f:b0:49f:ce78:356d with SMTP id
 5b1f17b1804b1-4bd9e0ea970mr8208475e9.30.1797477006304; Wed, 16 Dec 2026
 19:10:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211163954.2782889-1-yosry@kernel.org>
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 10:09:54 +0700
X-Gm-Features: Aa3M54pqIRt_rQFgnXpIpwBY55yL9w7dqBjiGIszre-DBdPMmYJuj8DG9_VHPTY
Message-ID: <CAKEwX=NqoBOKMWZN5T9XmDQ_t5L0KgrNSvbtxawgvV4pSN=VyQ@mail.gmail.com>
Subject: Re: [RFC PATCH 00/10] mm: zswap: batch entry freeing
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Barry Song <baohua@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:40=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> This RFC series speeds up freeing of zswap entries by batching multiple
> operations, both on the zswap side and the zsmalloc side. On the zswap
> side, the biggest gain comes from batching the LRU deletion. On the
> zsmalloc side, it mostly comes from batching the class locking.

I've always suspected these 2. I don't have the trace anymore, but I
think I saw some production traces where these 2 are the primary
source of contentions on zswap side (obviously outside of zswap the
other locks are worse, but still...)

Thanks for working on it. I'll take a closer look at your approach.
