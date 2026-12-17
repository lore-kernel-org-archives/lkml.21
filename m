Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536055;
	b=DdlNL/R3ZPslDs6o5zZhPtlVTT3LY+l7MSkkn9u77Bm5Y/q9d9ZxQUoI3ZeNAlY3YR1f
	 ig1rTEK3dBYGTEDHHFzn30ADNhJnPiMWX6z3BVUTJDFvFMY0HZ9IOzk9uEJOGH9L0R/Q+
	 GHfBIgYUAc+ps652nxs9O53LjVMDto695B4qwwc260c3muueQsDDoYbTv2fM2VSot1wRy
	 KExBQdX6hb5zgeodHXUz6ARkxXQLAMk4TOPmSmEDAPGN7aWWPZtaACGqufOQJcs1XVdCt
	 yE5LPqeEUttJJBOU4iNb7occCRHNR4abVfJYXXRVgj6Y/KOQkG9R6m1Tmx4hK/BLgKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mQXatBnYhVFMDjkwXZaC4RmfvlNGjRQp5pSC8m1Tz2I=;
	b=gv6NunIv1evfNE9fnpgc7fAZraDPKg20bTXREJFRJRMRUrBcvrFlFL4XrgaN9IatVhTS
	 1cBC3IjpSm4B5mLWFoWe/m/sBAU76oNNDKqa6oFdMH3eumybf0Tt00MgLH+kn6VYwtb5D
	 s9t4AiLMICDSWmSBxhl9uLHOwH3/ZtIierP9V6/cHbqHaAXVf4WqHhkSmCODVTApA7COe
	 HLVOndBn2JwAf31kLCCiHXExDjjllIgiHCrHBZ0fbDC5Ut76NuRkaBeC9REz8GLDUrAUU
	 rOG8RsCIaYJ0EJ5KQ/P9/rvwlVUEjNBEHPCAagy+acG4cCgLBO2rrIITzUivQDk/mAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QzOH2cLY;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25FB606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F25FB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QzOH2cLY
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f429e7f22eso7075ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797536054; x=1798140854; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQXatBnYhVFMDjkwXZaC4RmfvlNGjRQp5pSC8m1Tz2I=;
        b=QzOH2cLYQdW8FhcEEnqphOEsdZT48rL5YZrPTCEpopMucpmdTK3zRrznjX+oZaDx8K
         X+0RKPjAXU1zHq68T9A0tHR/BmRv92FC2wDoxcygtqCjn+YyKiSwHKGwZWE2c+CKalp1
         8P3Xv4Iv7k8AgY+Vp9QYVINerWES0PnKxYAnMxbMSoreVFofqHLOCViems/q1ljZo5NS
         WmbaT9Zr4mybL4xgHgAyaGTUrVLh8BXgFbG054IamQKjbnH/Dnwl7nrEWHBdxDkJs9oq
         0hnBZoZEROpP9hGfGMell/l1VGgLTu/+XozynwnI34lBe63Nl7IqB0d0loQKfBHU6gkq
         mEPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536054; x=1798140854;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQXatBnYhVFMDjkwXZaC4RmfvlNGjRQp5pSC8m1Tz2I=;
        b=0qxIrfKc+GYziX+pksgaP5wQS5yKVMfMgEL34Y+FPt5ZLw5Wvs+udK/MQu0plnSYQP
         KuGsL2NHnb9Aa0haa2OrdSpfHqpm6dL+hvqfkm2BWJsp013Ktd+F2xLTnrZHqpAHrSmr
         PJWiEtdQtNxH7r6LT1Fm0ZokCzRH7CK+1vxqKznLrJv/PTnAH4NxDMkaqz9UOE08WS2Q
         5+vTtXtBQmh2ztJVjucdYooiU2xbmgMKUifbbNLnBDvUR17W/gEVekBnbMxrtb2Yc8tV
         UmbYXjv1McJABbQcutSD4TH40kYIVO8hqB5T3GFgikDve0MqZS4FGwm5ZPoeEjptRybH
         atbQ==
X-Forwarded-Encrypted: i=1; AL+hErG7UN+kqn1r1Io8SniG4vtp38x4YG4msZGLQXCsMF4Mu//h1nkQQ/iU7USl3G9X3ZGURe1gGDS0vVlNl3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAmdaz5Na80n4/YfXuHMF3wA3YJI9yPLXOymczQzv7Bb+MJv8v
	dpdH2auYpXb/mvQ+5JNTTWqXmuUGi977Q5oJQh5Z29kAjNQEwSNnhN01mJ95z7hRkg==
X-Gm-Gg: AZFdTZeBSOb4RQ+RW1ERMDHeN3uGvIVlYTkQvkQCXkWY8+YVL6uwDZndEXUI6uSrMJz
	1LHNmDcA1tsQ+eij3K0M77CFO1qCCcKdvDRKT95PGGIM9s8saRvjJKy12PuAaoxO48KYcpgxeGu
	eYaNPYqUkaO/R6/uvG2OHJtYxIX4GSN32dHMyknycBJ3cjGUztFezyo+1vVUwMQuVMsMb1Hxm6r
	lUGYa9Q/hMPg/Ljh5c4qUM6LeW7ur41jhIaRdcusQHJ1V6YheGS7jRXcw+nhT7SzEvgBV3FG3cK
	SH9vIJkXhT+JJWk23CTDC93G8gyYT0CNQVNK8kdT/T+JJ5zf1z7dSn5On54lqq+fC4299RehPzy
	AbNiLMR43yI497sLj10eJCNamAMejlIjHkkRnE9aq1EupkopXWWfbjjf0D8aVZhztu49V95XvW8
	G4mVMAzJrNA7pYyzJtb05HMhaT7kRtkRiTfZQKLo520CAwXCO1VZSY516n+Zmr9wnE1kUQYz0EL
	9v9DbmeQz+7p2ie40TbF/VmlhUV2+evgZ1LIktO2urpuL3EiYZJZhtEncj/bh38O3Olivhiq/lP
	CEJHjP2OK/+I1LHTGiX9xSJ6VdgWk9Q6mV//CNqXEMw6o/e5YK4rYhRveuHpSk0xp+gnKYtSLwb
	1R7vQc2gPFD1R1kgij2Pdvpiw8cLwCqfC9095paR/8ZT3DIjti9UaPGQq9RAWRZfRttd6oY3w50
	/Rb43eY5Eg2y0rL20bdRS4WlnIL/HvOEj/cem3MjJsln0XVZIsWwPBFI2HPNxoWtp1AF/LUhRAF
	iBjmH3uGOdvlM565Qk=
X-Received: by 2002:a17:902:d2c7:b0:2f5:6142:3651 with SMTP id d9443c01a7336-2f568a5ee23mr270125ad.32.1797536053827;
        Thu, 17 Dec 2026 11:34:13 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd5csm18350345a91.8.2026.12.17.11.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:34:12 -0800 (PST)
Date: Thu, 17 Dec 2026 19:34:07 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 4/4] rust_binder: report EPROTO for transaction-stack
 protocol errors
Message-ID: <ayQ5L9hO4w5LxnEY@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <20261217-binder-batch3-2-functional-v1-20261212-v2-4-3508f53cb975@gmail.com>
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
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-4-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:16AM +0800, Shengqiang Zeng wrote:
> Rust Binder reports EINVAL when a reply has no matching transaction or
> when a synchronous transaction encounters an inconsistent transaction
> stack. C Binder reports EPROTO for these protocol violations, which is
> visible through BINDER_GET_EXTENDED_ERROR.
> 
> Use EPROTO for the corresponding stack checks in
> pop_transaction_to_reply(), top_of_transaction_stack(),
> transaction_inner() and reply_inner().
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---

LGTM, thanks!

Acked-by: Carlos Llamas <cmllamas@google.com>
