Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415211;
	b=3U+9Cpy+poCo5AWHEYMPmGR3Lc2IetkW0PzWhWVeQP3lP0B4BNm6NsywfKyDQVSSxDHF
	 asJaOc1GqNUgMixlChCQxoJ2UVG89yY45ZXulm7eWD7+S7eAk311nxNu7HWrnobQiJFwC
	 GB8oURiFRtZMaa15jUnASuFv6YVBLKyiGgoSHpCczfNbv+GYqfJpvcEMR9rSx/ygatZQQ
	 XX6ozP24bXfT4ySnUXjsfhb+DGbndpiV7PdtVpt5C0ZU6m6tDULJDHXN76J9rnL0mHqWI
	 +7w+tatN0696IHwAxpvnbYDZc+HK8jDi04035SArMkTbebkjrbT6nrLUFD6PlXlpFpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0wXvgEkFhQnkfAoVIT4+OMUpQBP8WlvCanfZ3wkv82Q=;
	b=XPFBQ5beZbQOgCNqJ5S/hKSQ9FAc5B69509DjS+T6mNuUpvx2fItsWXah6wUsI1iyU+F
	 QVg1GiT1qJmS+u6/gj56mDfU0jKbBOUERLxvAdkIz+xWIeP/49reiY/vezrAQ7fFkKHXN
	 lZUfoqIdUo2bE1y/jLg8ZMiCW/e2umtA8GQZzNko9j6zRKq3J2ZGKetF2wQ015P3u3KTy
	 TvG7qlOq9BY1soP3f0wR2Obl00jRKHko8pvCRsjYdBJyrd2/c+S/Ml39sdaDKbNqjWMb2
	 Pl1g/X1lVdDeIUKtUR0nUHGztRAHmfOiKduU/pzF2HICmiPcAdaPu1KdtHOi2IoIi9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PgSGPfcX;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE35606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE35606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PgSGPfcX
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so1102055f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797415209; x=1798020009; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0wXvgEkFhQnkfAoVIT4+OMUpQBP8WlvCanfZ3wkv82Q=;
        b=PgSGPfcXhPZiy34in86BalXwMBaEkt/Y11x4JbKZKJiP/gQmenjNzXthSEFCBswY2y
         AVMnL3mh1zEHoXPFRRSu8pbKQ0B5+ETYQxNV4gp0PJUmQsXE/reMs8NIQ6+N8c1VCMw/
         jKyKzZoUSTLHwCq7sOCJ3Dhk9awDRiW4E7cPZJKFZ7SecRrRyIH7NDHuJ2f6TLUvNhc9
         dyu0MZHJsUkXXoOHubh6hMc61oNMT7Pat63XkdIiMnY0hyPu49nKwVnjWP25faKklqRB
         1ospsL/5VCHDHZ6DexNlQaG0QxGOxcwLSfW+RflVojdBBcmCtTL7eV9m9mSKiKs/rHIz
         sPmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415209; x=1798020009;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wXvgEkFhQnkfAoVIT4+OMUpQBP8WlvCanfZ3wkv82Q=;
        b=MyHvT5zYL3K7Mn8shBjdOkmgWq6RGlGLYjf/pIXInOl21L+4sweQN7eP7tkx7LU1EK
         mJt/RwYVKEervtAO68GbczahIUT4Dgt2Wyyq+cdhirJf2YnivjTLVuHAwKoERdCy1qva
         a9AQp3HRFxZ9icccm+5o0EnUCwOkkl+HjtABr7+TL0Xo1clWiOacTa7ID/4i2X3ntPZW
         s40LUU3/WNeI4KEtpYESbxLxtOiGsEQuSpUTGIcTKdFKL4ov2PTwKNTPIMrzkzc8ACxT
         xd83petmUPgn3FM26nMUdTl8oARYyPnDmT6om6ImxSFMQOcZzuf0grBJ0LHzHtx8FiX5
         1CBg==
X-Forwarded-Encrypted: i=1; AL+hErG+ngNb065L39Jdt0WWXMNmxPIShIGkH+W3nOIk+xbuKma12AwXo9UBilmfO2XGwE/6c7C9N28OxkxQSFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKBEFFNU4il0892dcNu8ylM6hcb/I64vS0b42yhq2AVJoa6YV9
	loijc+7hiv2ewvAwfuetUMUByOp4Itz3G4ZkXDkaE/dwNbaaz6d8O9RyULk6YzAuMKCvTWBU/QW
	Armq195ZjUf7ekzIIHA==
X-Received: from wrry1.prod.google.com ([2002:adf:fa41:0:b0:4dd:ba26:dac9])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8519:b0:4bd:92a2:7456 with SMTP id 5b1f17b1804b1-4bd92e49c77mr35943505e9.32.1797415202236;
 Wed, 16 Dec 2026 02:00:02 -0800 (PST)
Date: Wed, 16 Dec 2026 10:00:01 +0000
In-Reply-To: <20261215150558.1359-1-kerem300yt@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215150558.1359-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261216100001.652348-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust: dma_buf: dma_fence: mark trivial Fence wrappers as inline
From: Alice Ryhl <aliceryhl@google.com>
To: Kerem KIRMACI <kerem300yt@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Sumit Semwal <sumits@kernel.org>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 06:05:58PM +0300, Kerem KIRMACI wrote:
> When building the kernel with CONFIG_RUST=y using the kernel.org
> llvm-23.1.7-rust-1.100.1-x86_64 toolchain on x86_64, the following
> trivial dma_fence wrapper symbols are emitted in rust/kernel.o:
>
>   - Fence::lock
>   - Fence::as_raw
>   - <FenceGuard as Drop>::drop
>   - <Fence as AlwaysRefCounted>::inc_ref
>   - <Fence as AlwaysRefCounted>::dec_ref
>
> These methods are thin wrappers around C dma_fence functions
> (dma_fence_get, dma_fence_put, dma_fence_lock_irqsave,
> dma_fence_unlock_irqrestore) or trivial field accessors, while callers
> such as Fence::is_signaled() and Fence::seqno() are already marked
> as `#[inline]`.
>
> Mark them and FenceGuard::deref() as `#[inline]` so callers invoke the
> underlying C functions directly without going through Rust wrapper
> trampolines.
>
> After applying this patch, running
> `nm --defined-only --demangle=rust rust/kernel.o | grep dma_fence`
> produces no output.
>
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Link: https://github.com/Rust-for-Linux/linux/issues/1145
> Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
