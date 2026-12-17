Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495488;
	b=aWX+IUeKq7WtX7xkYEKwkvRpcr4L78omJfI9gdTUwUCZsIhPmQ+p2RtouG8EqhrFBbVD
	 dyFzGLU2axygC2uReaklqiWY/YeCqmerJUOGUZ4GkHkx682zoo3Tu6fowQ6ldJ16Zwg4v
	 JSQwMA5RX8cPNmmmLFgbKa+vYNYzZ6u7PDmtc6EA8gwx6BBResf9/SVc+3teOeEaYdA6C
	 YcWGXxQzv9V7gOYBP3Qmn29TjGkv+Dftb65kzuyNBeolrTapEdZ8ovKsUKqZrmtuXmGKJ
	 nxQWnUcmIaC+PWMqqU2br7IVWEHzdaXd/P/yrlYFxTfIuBzCPEb/K1r9fGz6/xHlxvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=b/PRandkMPriEJk9BUeTh7/tHGq23iNVmDCJsmI7fj8=;
	b=LqVz4rJhwEGfiVfq1oqLbQ1uDifSwMumT3hHepHrPn4HnEyZGcPVH4SMmTAWNmfmkEZr
	 +IWotxjI1m5AuEmSUhEu8D5AOUt4A7Ol9H6uOY9dAC+MSpNb0IzOrLNpHCrKdeEmXexeh
	 9C7q1fagQRWH3ZWzxQjhFHnH0FP4+vq8/waIDfJBA+wJIs40YzzaKHOdDmMTW4SQ5iTnE
	 zKIBDYmFSXOwcyv2wpPFz7yO8nt5qr5YiSnnHQLM5ao6v26WNuyNjVpURaK0X+kryObjm
	 pnN38O0BgwwOvF5CeNKNAP2zpaoNOLZL4JXyFen8XmmvoFd7knLqZoaBEGnFBjRXnDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GKzDqV8F;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E906606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E906606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GKzDqV8F
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso444656eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797495487; x=1798100287; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/PRandkMPriEJk9BUeTh7/tHGq23iNVmDCJsmI7fj8=;
        b=GKzDqV8Fp4n3h75vkueFsZcu4D9ZN2YfRTbe9Y2XLcj++d3j71HEqbgJnpyauPbazT
         vY33VS6GtfUk+fm7lsyfIE786imZOzufXW+bgCX1/ZHmrC+CLmTlj02m9PAXn/D8nGGd
         fW5TPoAsqF+y83GT6pRZ8hOZk374IBvMWZbj0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495487; x=1798100287;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/PRandkMPriEJk9BUeTh7/tHGq23iNVmDCJsmI7fj8=;
        b=WjZw8ssV8YkwMZWMISPDCQ4NrF1UonLajStXJO3Lx6cwtbGXevKu7mpgOSUnrICNHO
         3yjHi3/WSiQsgpS+W8fFIsoj92MvOhJJ7h5Tw8CSXSWPIhzvvxl/QZw0Qh//COGms3/S
         +68GllWjKRWpArQqJiEDTzwpZxsh/xaAfnZ5U7Ehh+4dQTsTjuTyHB/YX7MyNgSd2RXX
         fj84sx2y01eJRxu3G5lFlZ9U74s0OpDwiV7pgXzezjJgMviPzPGIxiJtZ5enOvn0Pyq1
         njX2Lq+rTCmUulaDX3PeALd55X/JYFUXY8zUKBWLykas7gsKvu9yNTH09tJoFEeV3DIR
         dx6w==
X-Forwarded-Encrypted: i=1; AL+hErFnaWVUYDc/N2mnIgIQC7+Fy+j2/bKPRlPoPTpqq2rIw3jsY+8ZuZiR/P3Cu9BLX2WsD4X8kOZRkm5v9Kk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaQocNrdEpys1pqIAp1MtADrPtK1mwZ2HbdVjtwLZPNmeoGA/X
	xh+RFzkfDg9uw9G45KUwAnte+TuSUoxqcDMgYixFw6GLCkb2Bl4tNRWRuGE3jg7gsQ==
X-Gm-Gg: AZFdTZfigzDrJnUz09LazcZSGza36e3xBMWFTcfrrmQ5BCfmSIdtr09xsvHnGbQ1iiv
	C3k7oFer4olx2EFPGera4wlrpZxAc1k/raEawjtmzP8Bm0qPKt8XEgwRlYXz0Yf8uU4LOHXpGWL
	+Im7mhlGfazzGvILrP8B3mku6jH5SAzeF3MsxEIkX3a4qQmCqAn02KFWkBL/IjckJ7Fev8iqMQw
	bO9ubV+7sOtfYREvM6mMURGbasX6Y+1vZu+/Km2An4/14ZtOGzPCcatxZ6zUoG9WLBqIOArQwLn
	sSf6UnqCFhXgO5zEdRGUI5F5BO+NnpGvJOvSRuJV3S5WgrLYTJTKs+PIkVesBhDAJTpnui/y4Cq
	kPf58qCjmZX+0Ngp2wEwVQAdWNP1wkhq8DduvmYxqFfgHfTma6a83Wku48mmQrmzhieuQS/ZF9S
	v8SOOOsHKo3NoE8ATFirdwwRnHwNYKtJKy+aShgXBRwPq9JqPvs6L0RXI166royX4eWoANxx3/S
	4YRDxC6ItQBpC71gPoJcKQcgx4eEnxYXz3It6YbutaLIOIM8LVKY7j4uB5jC81jL0snJECozePk
	LkutACpHlhJytPF3/ce21d7ruddrf5yQBhxbXVC2+d09XNQGkroSU7nmoq/S0RwLkLLVoHFPihS
	/DR61yohOuWUE78Y=
X-Received: by 2002:a05:7301:fc07:b0:38a:37d:d600 with SMTP id 5a478bee46e88-38a65931d5amr2749941eec.14.1797495487305;
        Thu, 17 Dec 2026 00:18:07 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:d977:9565:d36c:70d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm5181688eec.25.2026.12.17.00.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:18:06 -0800 (PST)
Date: Thu, 17 Dec 2026 17:18:02 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Minchan Kim <minchan@kernel.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Barry Song <baohua@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when
 freeing
Message-ID: <ayOY0_tqWVyBpEWA@google.com>
References: <20261211163954.2782889-1-yosry@kernel.org>
 <20261211163954.2782889-10-yosry@kernel.org>
 <ayIjmOQFqxfKdU8x@google.com>
 <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com>

On (26/12/16 08:44), Yosry Ahmed wrote:
> No worries, I expect people to be busy around this time.
> 
> > [..]
> > > On an uncontended single process with 16 interleaved size classes,
> > > sorting adds +8.5% overhead, trading part of the single-process batched
> > > zspage freeing gain for the multi-process contention wins above.
> >
> > That's painful :)
> 
> The previous patch adds a 25-29% improvement for the single-process
> case, and this one takes away 8.5% of that to improve the
> multi-process case further. I don't think it's a big deal. Anyway,
> Hongfeng is trying to collect more data about this.

So in general this is an interesting approach and I'll be supportive
of it.  zram side batching is a little different, because of flat
meta table for slots/entries, so there are some implementation
difficulties there.  As of how many entries we can batch, I think
on zram side we might be hard-limited by MAX_LOCK_DEPTH constant
(which is still probably plenty).
