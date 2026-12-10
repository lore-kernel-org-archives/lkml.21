Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934523;
	b=JGcXVYjMwl7gIk9hBXiDMGW3zRPhI0E/vv9U4QTS5AufULBt6HKxeWZ5Z7XtS/bNd9/K
	 vvWmBmO24m0cNUI+S/rgvHtg0EPafCY2m80rt/d5/djcBdzIMNVK0aZI+ec/jLgq4gUoW
	 eO2uF4npMnRY+CiqeR8vZp5yFTEGNGyN3RiW627wGptnfyFrcZaevRhX0ISyKErvgN8pZ
	 6h2tFVT80mk6hfTlde5AIQJmUWfBglBjH78mxDcWORe/fJ4KPs+IGNJlXAwexog/IC4+6
	 R/kB7Q6K+fMq5073CxmNaqIqlh/zgLT2wtgYPGwtH0f9aNndqHwCL9JCWV74WLN2nIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Tgiwf4Cpo2mqZzr75UARTfbgJaNNyrKj3vj2fLqiJ5A=;
	b=tzqU0vsEqogkoCqFTbtcGshgkfA6HxXAkNbqtUoSDWJK4wYHbWoQcF6JfmxbuN1Zltfm
	 gxugP5SBrzrxxeEz+plrRydH0TW9+ofRjAFUNqkh6jZfUnK08pYoY6IO3Se5tSDy/ZnSx
	 O9d0HpcEXroueWKysYdlI/RbO/36Zr0uZgVQhBdPidFy8WmF/rKM5bnEPUcbKAiwHKBcd
	 2hpa/CwCSzS0cDEZIf0s7ZF4GX1dheKLRhc0C+uDH/8fz9bcbYrIdn89STizMgaQ6xj1r
	 E44GORISjAtel5uvrJ4AMswyFkZlSZWEa1L+reqFqFRi1I8yE524ghn660vvZ6NxbEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=iYIh2wG+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BC4606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=iYIh2wG+
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4d5e645d1so1370717b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:28:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796934522; cv=none;
        d=google.com; s=arc-20260327;
        b=sXQlXgFXNU5HHgV7+FPV4+cdACpJUOi+rGyMUyjsHLgXX0VjNGd3a2uCx9I+kVZHm1
         CGYDBgADnr1/8JlAqkb3KJR9bbhmb6O+reEKGlkAy02lQQbGwiJs4qpbjxXFuA5QC+Vv
         g9d7FJjid/XtgTqAtfJvRK5l/QdA4AywiG3rr7U0Jx0AD+JxWTKdwcwBMgl45F3NHxVT
         o7wOrp/P5gH+9UPljI4OVQO2+KAmfUVGs0OaMPLtgPAjBhA5fScLdscbC2aWA+ZbLNdu
         OcUEwlOQG3RljTYK0PkXep9IRSh5+JylGQ5WV0oUf25XQ58RqQFBob290DkTWgO7wtqm
         8lug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Tgiwf4Cpo2mqZzr75UARTfbgJaNNyrKj3vj2fLqiJ5A=;
        fh=WtsFARC2Rb8lfBcY3aX9/Z0YBbaEnRwfEe9/qO6qDmw=;
        b=dA+GFUSswxazsvTUuKQqlyTFsKdInHSrB5cNYDXzOaju4TAN+JSYdj8Z+okzRvTIBp
         rpshzkL5VZXnEYdd4OhycC48+fxQIQ/bWp897hZIvyxVZ7+Gv5pl85FGlckVq/AqfknA
         Letk4Jo23iCR7YRNkaOHtzDtA2Oz/pkY95CT3rX2LkPZ9sXvtZRDn9Wst2KGKKlMjbBK
         lyrJFIuZ0gC9L8AL4NI/8NKbYXAd1YFAJDisdSqL4N55xePd81+JNKeIxOcmAn/oysSN
         aCfneaT/eDlbSCR+iUH5gWZGKJPhmcC06Ua70qYuEHOAnx4oqibLH02KHSwlL2nZR25c
         nGyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796934522; x=1797539322; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tgiwf4Cpo2mqZzr75UARTfbgJaNNyrKj3vj2fLqiJ5A=;
        b=iYIh2wG+zaKNwInFIBqpyHI2KHgX2fJ/THgKQRbETI1vcCc0yWKxq5/xFf3lBVvJru
         /VWjt4QV1SmAF5uGS47JqXbmuctY2a5ZHYqpuG9YEBy3JxnCB1yHZUSLNfK8f4QDBfRe
         N5ZXvioMDL8j0n6160a1UcNedBRL05nHZHRn4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934522; x=1797539322;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tgiwf4Cpo2mqZzr75UARTfbgJaNNyrKj3vj2fLqiJ5A=;
        b=v9kzihMQgb47Wc1rcRTTJxpdV3t091R3eJdcVltD3uSYbv/1SYBYbLb8R55ug4XAY3
         daAcizgxKWxsptxC9AR9XtIB22d3kTTiT/pzK14ynZeRZWWmHGSJDPjky4cVt+0khed1
         Uw9CIxVESNh3cH8PFMpdnc95iD/VkfjmlOQsL0/4VIMHHbufYP8wsB3emvIz6pAtxE18
         UeAicUPuc99XG7o3zV8NM2aK/izQ5fyeMhNlZ3o1p6911ORM6pBwSAXXcH5YJfe9RrMK
         P7hUuRO6wL8KvIFaS4NnW0a5LiJUOE2C+2gdRC2iTW/KyPOVb4v9X8ZW6EdsQTjSZoll
         8+0Q==
X-Forwarded-Encrypted: i=1; AL+hErF+MlqOBR7PhBDlYqw5ECOA1aoVhMs47Yv5PdB2BKaMoFL1cMlyEa4P2UO+nnbYZ00GIfxTY/YvqvlV0Fs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uXCCWci6GMWEkWvvr+mpuj1qzYuEJ76e/ebMVcuolp6f4Qoqu
	ASedd+QGeULio2SDmSZAz9mHQZDQBIn9uRgMykT1ZrQiVwWKGNqW1QukG0h9HsjPbolzkTVw/tn
	hH+epjYBh/QXQUiurY2YQSnVBzRgwNdqyXbHXyBEMug==
X-Gm-Gg: AZFdTZe9MiQvzuacTfXxVNIP5Po0jOt589UxXYDCk3nEEaM+YGfidUURw2tJ/rpc6ET
	2a7HbzKTU2zM2+i5hxA4FIOjpOL3yksvxxXugxdosSySqSOfThxL6oVUnNTo8naWUOWuNEgYTTI
	pt+Ngwh1BdLcBnk05Ju9dH2yH7rv2HMPfKNpztwhfX8k9oDNWorRFJwvu6B8tZgEQ4QM5qLC6ql
	NvGOrqdbxhb0F5fmliAEBF9134m+Wmj4hxkczJN2IpkRsteCtF1SOVR/dBA+b9DL8E4dKOCAgi/
	EhnFcRTlvcps9tU2j5m1sR0H9Lf960qsQ4Z6kXi5bd59GsXC736zp6A7toGckEKnQDVC2Da0dcG
	zhb7LokV/fqK++U7671SKWkyavYKvVRs/Tpr1p4XNrGrzH7mSoO88UyN2jbbnTBL3de+EIA==
X-Received: by 2002:a05:690e:1914:b0:67e:d3bd:d29e with SMTP id
 956f58d0204a3-680500e9a89mr233666d50.92.1796934521604; Thu, 10 Dec 2026
 12:28:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210074926.84472-1-namhyung@kernel.org> <20261210074926.84472-25-namhyung@kernel.org>
In-Reply-To: <20261210074926.84472-25-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Thu, 10 Dec 2026 12:28:25 -0800
X-Gm-Features: Aa3M54o69AqvcapqG_ySBmffAVw__9CCIFbDnSOLTagviDXc022VFn7TQS6KZrc
Message-ID: <CA+w=M=TXNvqGZbC9h_SkxvqJPozGci5XPnp8=HhwMBYFiJDp8g@mail.gmail.com>
Subject: Re: [PATCH v2 24/26] perf symbols: Use dso data cache in dso__load_symbol_names()
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 11:49 PM Namhyung Kim wrote:
> Because callers of dso__load_symbol_names() hold dso__lock(dso), using
> the locked DSO data helpers keeps dso__symtab_type(dso) protected
> without adding a separate mutex to struct dso, while keeping the symbol
> table file descriptor and read pages cached per binary type without
> interfering with dso__binary_type(dso).

Both callers, dso__resolve_symbol_name() and dso__named_symbols(), hold
dso__lock(dso), so reading symtab_type once there is fine, and the
_locked helpers keep the dso__lock() -> dso__data_open_lock order from
21/26. Checking dso__data_size_locked() once up front also means a
failed open costs one attempt per batch now.

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
