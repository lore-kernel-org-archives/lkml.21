Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797476759;
	b=g/B2HIXmUUssppcvnxfL/yixPZx0DS9s41UCzauWcij/2BYyOtPdHwM8pWNQ1RzB37vd
	 gdNXev5o5XN7+Vbd8JdNWJ+miEw3lq9UlkU10OF+rEmfOurNKsXXPJm5czER2Uy9tTi9I
	 plDDYxltrGBs6XcmKDqEc5Iz/Oji9UDqkVzOPZdZZSPBmO8B5y2CrQf49vJ6IRC7Igm7W
	 8rthIRWUI6F3ofx35I51kSJ4HyhuQ77XSZMNrLkGVv7H5uYk9IeTpVA7O6s3XcTZ9Z7ue
	 rsgZmCdroDT0hblhMzvj4hCGCK3NXrRxQhqrA+EpKldz05EGKay7lAjgkXbhJQZFiqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6wElejxXohXYR9JCLiCWElGNNsEYMcgirhQHHMWyUSI=;
	b=FhxczN9tK4SBcqxOOlhBt/ZLQ61wkH8LfzNAY+XQQRipH/1XGhgNopECyIThaGu+FhKf
	 +iZEzIP7Hwhg2tkJ/NECKQfNnIHVb+YzfHIz1cgGza1BzApD7LPS+53v9Zebqd4ALwo+U
	 N6cBckG19xeY1QvZ2vL/UsRupJUfSgvI5e5pQdlMxDC1Y3V7MSLIZbGM/IVdiLUj7URMB
	 rvD4AEcDnnX3+asOPyc9n/OufgC0OofT8dUkZfzshN7Y+YoiWzgf4L5L4tZm4khy+Oa2I
	 Xzjs2fBLKBq0fwfn83uGQBjO0NilKeagAQuNspywoQgQ/9o3ae/mexARMPN3yNopkUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVqs9l2C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FAC606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FAC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVqs9l2C
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so5815555e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:05:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797476757; cv=none;
        d=google.com; s=arc-20260327;
        b=jZeW/VHvoN4abiYfcr8xZWsOsos/96LNWlrs/z4KkXTSw+0wkT28ylQYnbxiXP6+9T
         Rt/7OKy9P4uPTmBQSzeGF1JZELaXmTIeLpES0kHabNt3aj69gyKKaC+aqISY0aQ+ZLP8
         PtRJDjlUaSNf1NonOrprlgpMLovogKB7UwtV8DGKctqadOFr4WLEX0PckHCH/f6Po+Ct
         7BJMLwLxZWvQF9xZKY6cIV6Fhj7fea8y9/99phZ/tArwF24srT3VMQtdSP4Tj//8tXm/
         UYYg8pOJm3PYcD94D3cx8ta5O67GbodotwVsXSmYL+iiaqBHOPJoBkQKIH/nFBvbpdGV
         y7SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6wElejxXohXYR9JCLiCWElGNNsEYMcgirhQHHMWyUSI=;
        fh=fURtxcbf3Ysfnxt3esAxAkdiQk/B1XwleOtrWMZRDLQ=;
        b=Ru5bUcoplXPYaC0oPnJ7YWvSfNLW6qGwq+dxNQytzPZmZ3l8ftxaBhIPWShrDGqASp
         NDvytlsteCX1GgE0lOTJVUiP3xSLnaDhQDF3maeG7rgCwkx1xgqDKUI/VYV5snaMXOyW
         LmpaTRNgAvILhNor3PVf8xSEteQCSz+oU71m6PpcyfWvUbLtbTAde7+jILCYP76Qdudt
         RvYBv2EDgQ7uKOBjBzJ6JCK4pUNE5uJ44xT1Iq7saH2IKfaB8Op9X1+kOFvcwBpYGoXF
         ovNKoEo/R8HIl2p26sjI0zvl7pNOTM7P6F/gViXSs2OlUJvjGVaU6owPJXc2sQGWsYgi
         NWLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476757; x=1798081557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6wElejxXohXYR9JCLiCWElGNNsEYMcgirhQHHMWyUSI=;
        b=IVqs9l2CP1T2YaupXYWZxEHXZ7R8kX5j9FpGELhZevHRkoqtWE6iTKY3pfzxxa0VuR
         hlNYjgL2bU8VaA0js35fVMdgHkZo//z1p1svNR0XFe4klQs3N7cXfuXmHojUgseE4v4T
         uoiKmnkRUuo1OeP9xLmeuNCravweQoKhbKfetXqsp9NXzM7E/IVyPyS4VBnjf5EQiAKN
         lA35tIZAXpEcWiqngLMbBFm6pbONCPuQ6+Of7WTL3YGLfP3cO6UjXBWIVO9NpVpKTKuS
         /UaYdsOsWAmtiFRen+yQGZQtYiJ/1LhJXp+GyXLTytzIK5efiTqAltu3/OtAAhYTLoMW
         GL+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476757; x=1798081557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6wElejxXohXYR9JCLiCWElGNNsEYMcgirhQHHMWyUSI=;
        b=BPpiVYbQkGELz0CuewAplYuFfjbkquZ7BZR3YPtZy5JNnIxvjHgXTaVpiNwqpzQJzJ
         ZvFAc7sg8weJML7vhVPGdCU/rgFshisPmJfzvvx3j3iFA0vwKpC1Pv9KWBdGBv3u5Z02
         e0J0L2PVTOvUSyob5+SVE06BcKXHianzXOOXEhi73uFLlXym+J4DExgwdHqDEy0F6waK
         eYL3iR7Un7RZ3MnnY64z96VhEAR2bh2vIiaxSdRKRIaVL0eGELBvKemnzsY+pknXhZr6
         0Jh/OXb1tla5QASJhmnC0vpvzv8HhUj90rCG7T7VS/pyGwMqYtI8EdhIw1HfHUuI3nql
         2YKQ==
X-Forwarded-Encrypted: i=1; AL+hErEocL1Sgbd0sp2fVO1DoCRtxaT7B/nCSzzNzwoi5+VsvfpMvCWiQOIG0C8n+Y1EdOtDVrJWIaUtkFVgxbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKToPiF7fXZL+S3jf5yicSNu3WouHPEKdBVxn60i4aBlMoPe7F
	8wiUBkG1gSl/LEFfTQW1zviBiNPyGAol+gyJZDX7n6mFmBbXMmWzDc/iAoOdgG/rR9JwCM+pLP7
	eipmV9JiHsx4xE23SQfjGTc+a8KnbXs4=
X-Gm-Gg: AZFdTZfNz4E8+eAVU6OBfKZZZdkc6l0WnXH63ucDask80zKBG4BbbPHaVHig7g1HB1m
	dDr7NiaWbHZ7VGMjmdmUnY/tY/SklcTZveY1PmlL8xVpRWlt68T3aMLlnWpSAp4G3RG/A/Mek/i
	+/UV5/bSGsdzOgs+67zlR5CmKwxS4Q9lPC9jrxXMSo/6GVSQGlLTvgcyQdT5+I0xFOmcyaYFXiz
	fZTlSLjI4cIpywJfKIrtZ/RE+HKgFaJZLN50ontQhMrw228VACj5F0gBGMOr8jTdqmydaNc+lpl
	l1u2flyRP5XSRD+2+SBaI7js1WQvQ84J20hqihI3V+HXFXuFdw6wMPHlA6vuQTWomjkF7YrzMCH
	Gvrlw9uPzVKTp7K6OfyuROUcMUtDhLGwyRyOObUFQnR9WVsYnuXXMqieaOnzLFO3Vwhq9gXHNKC
	vsNMPLpHta6G9oSsF7KyLZfXeZNoNJvDCrKwQvKXvz+A6GfjvrHTn78fc1yxqjCWSFYrbzNQIp+
	bQ=
X-Received: by 2002:a05:600c:3acf:b0:4bd:7fd6:e23d with SMTP id
 5b1f17b1804b1-4bd9e0f34d1mr8045615e9.4.1797476757510; Wed, 16 Dec 2026
 19:05:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 10:05:45 +0700
X-Gm-Features: Aa3M54qcwK0jh82s9ZflO65m4xYyth6t-2IhWZAgupP_LtnGbsXhtBlIfL4p2EI
Message-ID: <CAKEwX=MmGF3-QwOuTfdozJ_i_i-4=dG1+fkBMznvjktEjq2GMw@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, yosry@kernel.org, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:42=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
>
>  The batching framework established in this series allows us to make lock=
ing and
>  bulk-processing improvements in each stage of zswap_store(). One of the =
ideas
>  that has shown very promising results is to replace zsmalloc with SLUB
>  compressed caches and an RFC will be submitted separately for this idea,=
 that
>  directly optimizes zswap_update_entries(), where compressed buffers can =
be
>  binned based on size and bulk allocated from SLUB.


BTW, I'm *extremely* skeptical of this. SLUB might be more efficient
short-term, which looks nice on your benchmark, but on long-running
system it's really bad if you can't migrate compressed memory.

We've NACK-ed past allocators based on this criteria.

Also "binned based on size and bulk allocated from SLUB" raises all
sort of red flags to me. This sounds highly data-dependent, which will
be problematic with synthetic benchmarks...
