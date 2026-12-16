Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398619;
	b=3VII5A5XlR5d6b9FsItqWXOv0+ATeG7Zj56IvDWUwaFPfVUzhV7vWfY3Z72j/PBQMW68
	 /58ZfWhFncNH4QSmIXnntv6KB5gVX4J5ikMqL1lUQoiTNxwxLskrvDMmw+hMwq6VcdFDX
	 qbWr4OXsuAgt9SgswdzwK6r4/ZqrkPshq47cog4db3D637sP9s8tC5nsFOhfTLG/ZLuKh
	 uCztaVSWMOhdRsYe73l9maWZXK1Lf9AHM3PH31aqdqsrQVxXNUtgy7D5C3/N5YEineKkM
	 C2xM2bbmQUFn0nvau9mlwJLOr82IahkNzQfyACq2FYXsmqbMlvjVym4jxUbJA+9T0pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=6Fq+yq2e97xg3U4YUUJHwWxCiY7lGdFu1VZbrkbu93E=;
	b=3KwLDQM21bbFzhLq9GMnkHNfKa/agMGi9F+xcNO+y3e4hvPQg/e49PfpyGC03d5bal7+
	 MflscOhqoDgDlNsMX2cPMGdK6Ng8wO1ShOIqZLvRrJNf+0Xf6A+KAGzzS2SGVzP1oNTvv
	 FSnYdLQOrhB+HVHsSBCCcSbqvG6ZmQO383uBK9BHIHg4v50LIlWEqW6klO2Fw/2xjkI88
	 XKH6TQmOi9mRttA7lzIl3tAK/SwWFTg3d2u5XOeaehU2DcFrZ1n6kOK4RA5UhdFk1ADCl
	 kzwDnm8+t+aaIJPH25hHP+9UB3saXvKwSdh1JMcaDToDjF2htuvjP8ovrCzL6ZsYRNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZYygUIuc;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4846C606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4846C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZYygUIuc
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a2a394335so2265685eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797398618; x=1798003418; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Fq+yq2e97xg3U4YUUJHwWxCiY7lGdFu1VZbrkbu93E=;
        b=ZYygUIucfvkPFno9Irxkk+/LroEheNXnKrUhWWuqDNtMhtCdDVdMtbZu5UGXJj4psY
         YkqSv4/0NeHLrCh+jZ9+9DX8MB4aLCgLURcGFIOirJp+Tg8Q1J9y0lsw38TXjkejirKZ
         hHzzdSuElKaHQedBv5HE2Ze744KUhQ0DFYO8s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398618; x=1798003418;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6Fq+yq2e97xg3U4YUUJHwWxCiY7lGdFu1VZbrkbu93E=;
        b=NFZleZk/Z/8AoiIB0PaxGaq1au4IrVj8dbpAfWshlrFbr/tvOE/4uqPMM9Lc/SBKwi
         bDkH/3vmztUCSstdpMj8BtjIKpnWZIlLE2bJwM86UGirxUP/WFFV4gO+GFzQzwdbIWyA
         ezEyw/5WBLzvlP0XamTBuVRM/Nak4eBKj7w+RiG0l/TuUlWOOn2RtlY62RPkIRyXQ8fL
         NQaRGpNFOxxtPVZ8zyLs0iNFcKh5xpJ5DnQgAy2zJFWIbRjaoHuDPBmmuqwRRcU0ZiS3
         pOtw/QxQGUzip06pwozd+WWJ88BB20g6QNFJ3oOZVLcW5Ppgw6HQknCEk6hmlXGk3HHq
         pelA==
X-Forwarded-Encrypted: i=1; AL+hErGER5PQDkaoYPi9N/VTKBAI/GCb5jWGGd2LEnP/rph/vbJSYBvAiBmBH/+OWycQX0FdWBpJ5t4scp5Gqdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX8afJC1FP/2EWS2f1oUN+q0H1hfpkkyJbpIwqcQkhGWElQ807
	j+hbjphnZataxR7ybom+1I4dcvNHEJZm562GYq6DG78CY4hgDtHBgdBw0Ja4HJsT1Q==
X-Gm-Gg: AZFdTZfifXBYmsp6sCEd6L7NWt040DjbzfGJTTiG9jCCZD+QUcv3TyU5hYxqfEr1R8P
	vxIdXidR3qMlITXnw2MJ3hOLcAiK4i7UBAWkTzrc9DJXUVwXWLwvXXMd/48tPwaM7xv4eMQFDlf
	F/pjctDcWxIectRb/v4oXuEIzxZ2EYLz8Pg8/D9s7MUi9B8f3L4+mVSjsyqPcKfbLogwOAPIgXt
	YvpWMOo7WwdRVLIpytAvZ91+HoCpYM0KI6KgeX261oUkLYGK1YdM1OfNXJmZVXCu0YqcJfw/SRg
	Z8ZfRxpxLb6T4rzscGny96q9kpRRgyeCfKzcj9WTLwVfijYsPmyRW9EfWKzqWt1BIvLPW+Stm54
	QTpO0iNLGMfCr8b1IY6EO0fz44Cc4dR9mX5oaGI2P1IiJupenVrUoQLN+iUMBJquKsLj0cxISVe
	wb1BdrOkSf2iT4fSrn3P4GPzIzQeuhF7HoO6D541T4bAZ3+GWkEagHb+/T7Zq0Wm7m8MDHQ5jVw
	O2nKOtvcdARofUVXR5Iz185GKgAPM+WmREOiUPbs3g7mf5oQQlF4D57pjaEcXMBLo/u2dlH62RC
	6omVpfRJM152I7Ixb73dv+L560OneXMF0tHRh0AelZ3fVqhshkXBHXNLdrdz1vCtsSCkGFxXn6C
	3UU29jEpsOvTudQ==
X-Received: by 2002:a05:7301:5f04:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-38a576009admr1364330eec.5.1797398618382;
        Tue, 15 Dec 2026 21:23:38 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:ae99:68d9:847:1034])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm10087341eec.27.2026.12.15.21.23.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:23:37 -0800 (PST)
Date: Wed, 16 Dec 2026 14:23:32 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Jens Axboe <axboe@kernel.dk>, Johannes Weiner <hannes@cmpxchg.org>, 
	Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Yosry Ahmed <yosry@kernel.org>, 
	Wenchao Hao <haowenchao@xiaomi.com>, Wenchao Hao <haowenchao22@gmail.com>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
Message-ID: <ayIfzGPpvuSbJUDM@google.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
 <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
 <CAGsJ_4wZFARtw3rNtqCbN7dzt=vPUeM3sWeLfLz-hGTg4+Q18Q@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4wZFARtw3rNtqCbN7dzt=vPUeM3sWeLfLz-hGTg4+Q18Q@mail.gmail.com>

On (26/12/15 06:29), Barry Song wrote:
> On Fri, Dec 11, 2026 at 3:21 PM Hongfeng Chen
> <chenhongfeng0212@gmail.com> wrote:
> >
[..]
> > +       obj_to_location(obj, &zpdesc, &idx);
> > +       prefetch(zpdesc);
> > +       prefetchw(page_address(zpdesc_page(zpdesc)) +
> > +                 offset_in_page(class->size * idx));
> > +}
> > +#else
> > +static inline void zs_prefetch_obj(struct zs_pool *pool,
> > +                                  const struct zs_handle *handle) { }
> > +#endif
> 
> Please avoid this kind of microarchitectural optimization unless you
> have separate performance data to justify it. If it does provide a
> measurable benefit, it should be a separate patch.

Yeah, LLMs really like suggesting prefetching and I think we should
just ignore such suggestions.
