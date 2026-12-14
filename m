Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238357;
	b=1CJxu+34hw+EVUZuYSocWSftweov24dReycbfrOL1jdOU44LFtTEvbl6nSq1KZb3Be2L
	 UzaBkHl1NH/khdtIlobjyrY+ZBtwK/RShCiu6vNiggwP2u8Oe6ww0zzZKm5B/u2p3Op83
	 JXx7EY9cibGyItSKscP+nhaVDa6hBpmuEQchQeANUuZTkaM9BLQWPBA5ypOET/N7f+U04
	 BJ8bPrOKEQcZvKygyQfe9cb9ruXq9c2pQ9XgR7wvdW8ZCP17HQ/gq0NbMvseQ8ItlXgvM
	 vKqgZzXeJ8wT5UPKBj1gqBfKAQdbd4Q0uQ/T7OUau8o1hkDwER9dsgFGT6tHJdrRXhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=emf+XS5QAaESooIVmCER42JI+/xFWzwvISiDdLF2ySA=;
	b=PA8zvdDn9va2zm8g3822L3IApMwCnobGb6y0D1l7N9LARakj6BsUgwDd0h03fRpfOmCI
	 lN9euMTdIbGtxZl+7Q/TKwmiHakQAN1XnW3uvzdVU2HEYkibwIKXDo6+CR2QBB8gwCuns
	 ctz5R+o/Tynn4gzSxTqM2ISTg4fTcOeyeqxquZTy7kanm5OtflH+sDb7te5nzPwCya8wE
	 ugJt8i6G5TqiU1xQPZVHAub5nXlHFkbkxNBKSzuzUODFH+kyul8UwnZnKpWk76yxynntt
	 1lZaXmv1CbcDvf2AdIZF9iTKphFJ+ywP7vlNirSfJZLXLAcYI1CVKBqBYD1irlK/lrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z/LHXYtT";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0DC606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0DC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/LHXYtT
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c527383d51eso456940066b.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797238355; x=1797843155; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=emf+XS5QAaESooIVmCER42JI+/xFWzwvISiDdLF2ySA=;
        b=z/LHXYtTXViThsxJKQJx/GIXB3whdq2aSORJ1H4FNohiILOn+2+sik356ZNOT4Xshb
         nB9D+pzoql7qZk+g9IppFr5DLw//p8DCLQlSl94PVDkjCI4t4yOcalcCRVne2jR78n33
         beuEpsmigR4Dh1MG2nh2n9uPirRNq3mwjETdEaiqaT47IeQ+LO7DAqbe4PGkqu7SpbFo
         SQYSP6doKUYCjxDFKGHVtlMulrQItv0uG2A4SvbKsvxSzeV22XJI8SYhynJ5ykYzy/+a
         kZy3XhsRY5u3qTNIM+l4Nm1JYXWDvpqqi6CETpi83YdPuHvwCnMw2yGTm/NNMl8/49bT
         xuKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238355; x=1797843155;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=emf+XS5QAaESooIVmCER42JI+/xFWzwvISiDdLF2ySA=;
        b=23HobYp7MQ7TIx7aI5lDpWTEtCyi4Lqgn89DriDbG7mMLPaJhfNjmkcOx13ob76oFC
         ylIpQCNDSUallOiTAdrziPj8x2uEkiJpUKPTU7ermdfI7XsdDlszQRJlxPKAixXF42X+
         hZ7f+Jdxte/l7bxKQqF7zIlIVL2i8IeRn0RE2Oksh3OPikGbQTsCnbOICQNDFFFZu+ZQ
         2HyRFSkwU/8aLdC5TW2LFigx5+QAdfqwtDBGnWg62OX8Xdjf6E/626gYG0p5s3cI6cxF
         +U/Od+dbKpO3s6x66e5RNe4VhpXS1JIhbFrfxlRx9jVAETb6yOrFQND9cXQxPyWymCNr
         yIvA==
X-Forwarded-Encrypted: i=1; AL+hErFm/zlZtyJtM1t8dq7bEOHDqC8MxisHWhBg725YRdsiZXpOEkHuOb1aknzkjxNUj/TCSKwn7Rj6Vf9t0To=@vger.kernel.org
X-Gm-Message-State: APuU4Z85hoKcGsJ2K7Mmyj9gSmgKlNhxbZXgJwj1GehhB9YpZtHyY08v
	o9CsKt81DN+qO7b/6Rsfn1euw2aS+svd+EOo+UYFXF+ev/+DjCxbjHPA
X-Gm-Gg: AZFdTZeoiFvIogqfmgwjKq6MAFz3XX33pfHYnS8ZRJP5iUSkph8gtCikD+jh/+quKCe
	9udtmMrAQNrkQuIyD71Ghz51s0i956oLUilyzUwc2h15P7rMvOvDfHXaYfGlsUoVwDVe/YNymy1
	IpSOoBSaRDQeKUJO1mJCFmBQi6Ht2lEv8xW40wHH1T7crMDIx/7uUCVG45yjXC9AFQ0vyOVnnZX
	7YA40CBV5TbE6CtseYkrkEhQV1ESS+ck3JaBLYTRRMwHkEzUKMpx0wiugBQeVeK3dOaiYTZiWsf
	EjwfE5swASRkdpDyHuWNwc9do10JTSWFZfoYavHhthzewA4LO9BgPsXN6UviBr9433UrWU4Umx2
	ZKVoERzGROj33UtoTu0TTsoXJGTUA29UqwdX0bZ3aSpbxwWt9pzB5DYlCH7wWt5ohcVkyrJkV1J
	LJ6jfhgHRQ89loyPN0Jet+BGOfTj2vXrFiCVwrHsiX7rY7PMzWdbZKQDaTsCurOSiUSYWt3XXeb
	KFaoIoGUkwc6jmCsHHk2PzGPwB4YHoAr+FQ4X1BvArDQei6Hv4d7aD/1wj+Wg6C7cnBFQ==
X-Received: by 2002:a17:907:3d15:b0:c25:5159:6a25 with SMTP id a640c23a62f3a-c55e958ab3amr454463666b.6.1797238355164;
        Mon, 14 Dec 2026 00:52:35 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b8631sm148342866b.61.2026.12.14.00.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:52:34 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Mon, 14 Dec 2026 09:52:32 +0100
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Baoquan He <baoquan.he@linux.dev>,
	"Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	LKML <linux-kernel@vger.kernel.org>,
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
Message-ID: <ax-uUDffJGQwyyB0@milan>
References: <20261213181635.2596444-1-urezki@gmail.com>
 <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev>
 <ax9q5EhIm12jEM0_@fedora>
 <7413ccf4-eb42-4d89-80ea-e72a033b82fb@linux.dev>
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
In-Reply-To: <7413ccf4-eb42-4d89-80ea-e72a033b82fb@linux.dev>

Hello, Andrew.

> >>
> >> On 2026/12/14 02:16, Uladzislau Rezki (Sony) wrote:
> >>> __vmap_pages_range() may fail during installing PTEs. When
> >>> __GFP_NOFAIL is specified, the attempt is retried without
> >>> clearing the PTEs left in the previous attempt.
> >>>
> >>> The problem is that, next attempt will trigger a kernel splat
> >>> if PTEs have been partially installed within the mapping range,
> >>> the __vmap_pages_range() fails and the retry loop never makes
> >>> progress.
> >>>
> >>> This can be reproduced with a map fault injection:
> >>>
> >>> <snip>
> >>> ...
> >>> WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
> >>> CPU: 33 PID: 2091 Comm: vmalloc_test/36
> >>> ...
> >>> <snip>
> >>>
> >>> Fix this by calling vunmap_range() to clear the mapping, flush
> >>> the caches and TLB before retrying.
> >>>
> >>> Cc: David Hildenbrand <david@kernel.org>
> >>> Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
> >>> Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> >>
> >> We are still discussing whether __vmap_pages_range should perform
> >> its own cleanup on failure, right?
> > 
> > Yes, Uladzislau mentioned your patchset. I would keep the cleanup at
> > the caller side for this fix.
> > 
> > __vmap_pages_range() has two direct callers: __vmalloc_area_node() and
> > vmap_pages_range(). The latter is used by vmap(), vm_map_ram(),
> > vm_area_map_pages(), etc. Moving the cleanup inside __vmap_pages_range()
> > would change the shared error semantics for all of those, not just the
> > nofail retry, so it needs a separate audit.
> > 
> > If you want to move the cleanup into __vmap_pages_range(), that's a separate
> > refactor and should not block this one.
> > 
> > And besides this is a real issue, even though rarely happen. It's
> > reported by AI, David collected them and distrubuted to maintainers for
> > urgent handling. You can continue the rest of your patchset.
> 
> I didn't know the background story, so I missed that this is an urgent fix.
> Sorry Ulad.
> 
> If that is the case, I think we should add 
> Close: https://sashiko.dev/#/bug/linux-a99dfd25-ba6c-40a4-94db-2046a2d97d70
> 
> Reviewed-by: Hao Ge <hao.ge@linux.dev>
> 
Could you please update the patch with Closes? Or should i resend?

Thank you!

--
Uladzislau Rezki
