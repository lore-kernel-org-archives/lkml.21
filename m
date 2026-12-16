Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444226;
	b=m0Jt+HZpgVYZZ+gs3nWd88Zb8upCLFQBxrJ8slexprOOLjg02jQSf4hLR3TEUnpP707Y
	 f2EKJqCqMThxCn9L1UPdt7MxGlRE63AsoYiGVAJhrLqQgpQpB6v4p5gYeCwViCgSA3K0N
	 9K1eKtIL6VwtQzNmV9KUQ+T+qtWFbDsFw6WwSGrh49UVFra5Bxn1Dk8liCuyEwDOuPEvu
	 zFi0qdRsteyhMCfJfYCHeO6T4ZDxRgMRZiROcHlsspHY2srO28Exuh1t9NwvKCExDhday
	 zfbkEuGlXzZGmszaZmmX4FFEsdtQcOT0e1Ut/JHJ0knW1C/kI06CivqgIZxSlrnPJzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DI3B3gIJV0MP8j5n/8GiNtfvmUPhTJANi1BfKIsfC54=;
	b=IEQ9RjVPn4CnJeRbwa9EeeJU4dSxv5IME+tCdnn74ZgWctl6cmgGXJTPYrMK9AfTe43r
	 9m9cc225IzNPvnXR7dGDdFBq+681tR7L12jJS4SlBFLrXWKpcSCa0g30r+IY4ruQotcXd
	 eVtHW42pJ9cB46C+DrdBCJqWS9PMLnEJ51wupHaxAbP3vC+TGafNjhJdasaG+iQG9Ltr1
	 dIJv5TFcB9mVOZRCLkpL7Dq6vILfzXiDSOdubTNINCH6LnLvMcKmCGpKVaVYwZyaskEr+
	 mZTQoUO/hmMMnEvYInwsZSVSIJ27op5SGpi1A+IzlnxJNS7fIY1atCfHCj7q4bhSoBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n8rTerMV;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E88860A381C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E88860A381C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n8rTerMV
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f146d5607aso11825ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797444225; x=1798049025; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DI3B3gIJV0MP8j5n/8GiNtfvmUPhTJANi1BfKIsfC54=;
        b=n8rTerMVKpBfiXmW8Gnt6EfVFAk2ow+nO89re3nu05Yu7oElQoaJWPITeY3lYRK53g
         bSbN5nY9MIICBzYnBjKnYak6dX/EE5gtdf67fbSNeoZhBkTzEVW6vZZtGeVhdzmANHGe
         ZZgotQiyvTq/QcZMWGndchwU/dn5U0ugEOR6xi96xAdzsrWc6PE3nPAqVCUIPQuPUMBV
         h1bfEoKvFJ9lhQDi1g3xMWYahnnVRzc2T3eL/fs1801B/Kf60Dh/4kAzZHU0CWV3Aip4
         Mmqr4mT58/x0z5txKi5qN0Wak/l0h/JiTQJV2mItsitTaYfkIOJSeOlEqhsVtxGE7c1S
         jr3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444225; x=1798049025;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DI3B3gIJV0MP8j5n/8GiNtfvmUPhTJANi1BfKIsfC54=;
        b=j0XnHY53IrO5csLgbgxuw1hAa0cx5hgRpzpyshKj/Lrs+0JhCyS67qwBzKU2kes0CX
         hdVzUBN6MbPWtvmsv41ZWyNh8rlYpC+aZ61DcgaQqhqCYlx4Q7KsdqNTfkcNIZGoEgMH
         QmCaYWYd8LIqH3o/z92Q7NHf0R5tGmjzRDQ6Lzgjs2FSNPaDf9at7b9T8sbMoa1RLukZ
         RCBr//VIQFtFOf7jePKn49I1LyJRTYANiA+fITsCigsMIUYRWv4bJAgszpjXegz1CdUl
         LjyUlPAOtQ0jUQLUJxZwreFd8LYZD6LvuQqEAQ++zb0A8ZpvPNAJWgMIt5WfpAi09Dc9
         ksyA==
X-Forwarded-Encrypted: i=1; AL+hErEDYwjwVscTZSeU/Rp1zpyfGWYiH0U5USdtygT+/xsbaGr2nRp42b283Y79kaQPBq6ur68wZq6zw/jxOyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq5pn/8OJG/QXQKABv+lh98Ipzy57jHCXXNndjT/PrJIFvDour
	8obeKzn2ZGcb6bYj4aKQ2cpMplGMn3NjcGHvNvG0FqVSTWzh/HVvLCveRPV066h7KQ==
X-Gm-Gg: AZFdTZcKIYazRd1kmPCAZgxq9gChMA/+GXVhuvrD2c+sgQI5i6vgv98VKMOGnUctyb9
	YkxBhHc7H7kkUhZX0EOPQQvjmbCNDeR/mGUMynKaUNo4ypQQ+ji+2EDmNUiJSeYZsR8o5qbP72c
	2EBRJ9eHOuE0+LCHCJeOOH4n7XjtuqMYoTqGNYWNaUjZuHmSpmY0rcS2yKG6nep1T1xsB1xttpU
	SHojfI+khes6lC9JJfByUroD+obHKAFdzQdMNmcavJwsHrC4y2MqZ32bwEF96ue8MkQL7s3x1pv
	IOyCN1f7KR+S0ISgAhgdkz4edn5Ekp68/WY66jTSqtzQuvTFFF1z877H+F8PYp6raNbNI/wlyaS
	eM/xQxcZFgIWnW48IgwKSwtz7mw5Oip+cVLdx3WH596iFfn+xwFlpzM0Sp2FSO+0COH9Hf0sF9p
	CsbLJqmfuVJwrXPhHhCiz1w89hDt1+2DNIaSKItoS2qkdOBCd8uc6ZQqI2HlLaNVowVAZp55r02
	Yuw755DOa2D8osH5lRTejNdMpbX1n3VV0XlHOU4A3TqZtW02rdMx/unJ3z1pwDKK2SK8pvo4f5M
	joWnIZ9iwD8fkgEkOlAPyHGHUGnaTVUZR81bBxWBTQzw/kYeS61NM9aDG8rFys6DCiD78z90lHH
	1qEP1DZFJp2uMbURjLoMvEcWvnGtUY7sSc09S8wlhZr+JStF04ZDWs/POn+SXadwdFZdfzEh75g
	voM48LhxzlkLUxkKzgyCaQidCfAU1APiYgm8yoAWKOE+zJSNmsvNTfrUHiHuIZ+2GRzWKwduObw
	kV8eoFrvjK0HqHUyv8=
X-Received: by 2002:a17:902:f549:b0:2d0:1aaf:daec with SMTP id d9443c01a7336-2f53decb28cmr308665ad.9.1797444225028;
        Wed, 16 Dec 2026 10:03:45 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b957a58032sm3285318a91.14.2026.12.16.10.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:03:44 -0800 (PST)
Date: Wed, 16 Dec 2026 18:03:40 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 3/3] rust_binder: use KVVec for procs in ioctl_freeze()
Message-ID: <ayLSfC5BV-9iKOVk@google.com>
References: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
 <20261215-binder-kvvec-v1-3-ff0fc90293bc@google.com>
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
In-Reply-To: <20261215-binder-kvvec-v1-3-ff0fc90293bc@google.com>

On Tue, Dec 15, 2026 at 02:32:26PM +0000, Alice Ryhl wrote:
> `ioctl_freeze()` currently collects all matching `Process` objects for
> the target PID into a `KVec`, but a process can open binder arbitrarily
> many times (up to `RLIMIT_NOFILE` / `fs.file-max`), allowing `procs` to
> exceed `KMALLOC_MAX_SIZE` (4 MiB) and trigger `WARN_ON_ONCE` in
> `___kmalloc_large_node()`. Thus, switch to kvmalloc().
> 
> Even with `KVVec`, a machine with sufficient RAM and fd limits could
> technically allow a process to hold over 268M open binder fds and grow
> `procs` past `kvmalloc()`'s `INT_MAX` (2 GiB) limit. Thus, switch
> `procs` to `KVVec` with `__GFP_NOWARN` so both warnings are avoided and
> the allocation fails cleanly with `ENOMEM`.
> 
> Cc: stable@vger.kernel.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---

LGTM,

Acked-by: Carlos Llamas <cmllamas@google.com>
