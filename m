Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792316;
	b=XQsgI/iDdVIjjhWMh0Qjg8tlN01m0ZNTRpfDD9j3TX+oA4jSQkPpyWMKG3EAQ8tshrCH
	 1RFWP3KWGZDKT0PeLM3wNVVQhXgxVTFgtIublFni3D8qycdp1CKKhycsT/zKJwCvhqDz7
	 dv5za0lEItT/CBqZNBy4XnlPOxLGBm3cm+eloTDS8FaVOM7qOedvRiWSC9UddLV0v/fwv
	 vVYuGO96c1S7tBX+7V/0R9JPlIIeanC1oKmKWPt375VNqBLsQ87YYeN03LIt4rYxfAond
	 Xnhe56Smv5KrokVfR8vB42R64bPO2KJRGqz2Zl8RWUwlfGUNpjHVT8APTVDlUgGN5+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=jf2Xm/snG2WxX2FQR4E+vzUUZDjvifXrNFL9WNRSXuE=;
	b=w11M/yEeWtodBO6wNVKAs5n1bi0xsIsHC39n8s5JIXRUR/8Eh3sBibKstDF0Y1XGvy4v
	 AvkS2/uJGB4LQuWk7IT8EXNs8hdaxyoS0TxkO806H8aWFm44491Tmbe7XsisCI0Fe30kj
	 VwQk3h/RLPKzfQYL0UK5Hzdn6dKwd4Oh/GRHcuIs1iC01+FN2u+2XIPVt9ZFcHYUeKf48
	 hNqLFu2+llAWTGfZ+lD+10FFbf3hW4WTNy9hLY30YyP++np+jbLtI2bSt2rKdTnBrTj3f
	 w7MypqAZFUbPTzWPIKjfNy/1Fw7sT20GCYQ+ad2Pb2o9MOB/sX/zRsE4jrBE66pej/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PuCW+4le;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC4B606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PuCW+4le
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so262972a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796792315; x=1797397115; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jf2Xm/snG2WxX2FQR4E+vzUUZDjvifXrNFL9WNRSXuE=;
        b=PuCW+4lepZZrekWAP4NuGn9r+GRUWkWJSnH7geve6CJo+rvwzXbKqk5M5qP407spll
         4Sa2kI5ekwzbpuu1AFH44aLmAVYyNp2/FfhqXv/PW04NghVCvurivrrUAjvSVIBiZlo+
         k9ozMBwNL7uf3jEgLZfS0NpSIjrJmKzNVJ2Xg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792315; x=1797397115;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jf2Xm/snG2WxX2FQR4E+vzUUZDjvifXrNFL9WNRSXuE=;
        b=O80IMWx6iSbyqIzquS+ajiD5UZOfnY2VpUr3r184w/1kBvvFjKf42o49zGyojHMYW7
         f+QThEvZ1QMlAE8OV/3fpbhQFvu0szgI4MEqhkUlEuD/M3z8BjBE6SEG0f5dkb9ObRtD
         oDu27/COrkM0oD/rFeIFxeB078G5iwrwZm6D1uzqivKD8xMPYPIaAdVvzWWl0ptO0w65
         kT+JQUtaEtoJKTfvhF+0YDz4J2igvlgOnn8QuJSb4ldmCfF6ughOe0UMKrpzZumC6hpP
         tN+N+OGW153k2p2cMDVjVkCQfIjfQ490NCGCfoObw9fzNav0liI5/u6jmIhFW28tdiuY
         GMGw==
X-Forwarded-Encrypted: i=1; AL+hErFpzCwECv3mGHzfvHAjcJeTXPj9QDm2EWxzdTnS5mC01ggFT5P3tr7iKHRbnAUvSqagKc0iNxrm/4fqOZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHk9ByBrgTJM2gncu5XRNZbZFHVFGg+iW9L2XkQdNQd9tuRwqCx
	bgbQUWCDp7xOuuM1Dm0oxafnGN/drFjZYQ9azMvRVnB5fpLGjdSv0/tzEpImZmbKyA==
X-Gm-Gg: AZFdTZdS9JgI6t4IFIXNRWNHlceGSnrPxH7sKJRiDtbbaoTY/q03JHohyNyP5gUeEFn
	XRkB+GCUk2lMFxCwhJZAKnixX2PJX/iU8EplRJuyLZTwVf4FG1rbfNar3yGXdKLrcLJa6XII9sk
	nti59iNtQvSVesXQA+0g3w2praIMuLSKcPounXy4gVamJlqE1J0A+CfWu6GkjevdgyHb8Rsh83t
	Fm6VP2uFYUpomQwVt4ayEvNlmMnVFdqrdaLc7Bc8PL1ff5j85HwG7JqmuvSjL/H/UAUows0kJVf
	7tLwh2ZW9dPeHe7N2HqAz0Z6sYkOAvpGJa1pTmFaWMZY3jsUoNRozHD5Cu05Iw2rvz+N57vV5Bm
	fg/yhdBw9UIEbAQwhmvyIgV10xm+9eul9iWYmC61QYfXFj1D8VUMTrQ/btPfx8XukbYXvd8bNj+
	AyMkdjbwOvnkrFZpExXPZRWXepFKXB4tnsUL/jVoKqy5E51Mk2RR6P2pS0dZMTbtC8n3WcJkHy0
	L9Q5kdHhR71Q7uPTC4ctL0ztaY+xeGOCyQ+FEmM/SeEScoEDAWBslYtzN4BHd5tL42K6uX7Qcqh
	C3wTNq6Rql4pS+JdYK96gsC+X4TrB0rrX/BGBIrER2egXYpHsXlrGvYm/u/p/AokNkRA
X-Received: by 2002:a17:90b:5886:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b86f52fd95mr1738730a91.54.1796792315359;
        Tue, 08 Dec 2026 20:58:35 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87162b3fbsm1056343a91.0.2026.12.08.20.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:58:34 -0800 (PST)
Date: Wed, 9 Dec 2026 13:58:30 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred
 compaction
Message-ID: <axjegZk9ga61L2n3@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <axiIkDkzZaxRyK8-@google.com>
 <axi2jKUf0NQkPjeR@google.com>
 <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>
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
In-Reply-To: <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>

On (26/12/08 20:30), Yosry Ahmed wrote:
> On Tue, Dec 8, 2026 at 6:03 PM Sergey Senozhatsky
> <senozhatsky@chromium.org> wrote:
> >
> > On (26/12/08 22:47), Yosry Ahmed wrote:
> > > On Mon, Dec 07, 2026 at 08:58:37PM +0900, Sergey Senozhatsky wrote:
> > > > This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> > > > Pixel 6 fragmentation numbers [2].
> > > >
> > > > Removing the shrinker avoids mid-swap compaction stalls, but without
> > > > any automatic compaction we risk regressing memory footprint on systems
> > > > that do not run a userspace compaction daemon, and on systems that do
> > > > proactive swap-out without hitting memory pressure (no shrinker
> > > > triggers).
> > > >
> > > > Replace shrinker callbacks (now removed) with deferred threshold-based
> > > > compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> > > > configure or disable it).
> > >
> > > It's unfortunate that we don't have sysfs knobs for zsmalloc to set this
> > > tunable there instead of doing it in zram/zswap.
> >
> > Yeah I also agree that zswap should have sysfs knobs, just like
> > zram does :)
> 
> Zswap already has sysfs knobs. I was talking about zsmalloc. If
> zsmalloc has a sysfs knob for the compaction threshold then we don't
> need to have sysfs knobs in zram (and potentially zswap), right?

Sure, I understood what you meant.  I need to think about it.
Primarily the concern is that maybe a completely different
sysfs path will require some SElinux, etc. policies changes,
but I know nothing about that.

I am not opposed to the idea.  We traditionally had everything as
zram knobs, but maybe we can fork out zsmalloc-specific ones.
