Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533940;
	b=vPS5sjNVFOzpPB+bkS18UOk53HTWn9F14mgkxPRmAq4yznxkrvv3Zn9UN4p42YBm5pGD
	 TW4SL3JVKSwENrYL1o0YKJnkw3OeJsX3EAAlP0zPMAJZR7lA6/lixgm7aNHH9dwMFtdyH
	 2VBWUUJXXZiQhk+hA+NTUTI3Ka6Xjj5HWMrqSS593GW0Fti86KcGGKUkiKGYytL272+lt
	 27+AHgKq5iY628WGVwD+pDpWnTI0RxbqEzlHsDlGkUBpUqQuqusD0CFJ8ety/PRvc5gKx
	 y1hHZ4mgkpTk802+vUMg8ilj+XFl12Hjy4Cq6XjVxkzZdecT2VbIDtXX9/pLlUvLG0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SpFBV2twe/B9dpauOgXPEC4ouYoklXCo5X3Fg5rDO6A=;
	b=dIEBpPqR0/PdJN8HSHbVi3wIn3HbeBTdzUO4wt1nP6UnPF+vQ9BXfms41HfncsQJfBvd
	 fibnUG5mVaBwBvO7GudKJGENBQ91U4v3tgYUevMeiN95SFWm/mX1D10UtJ6Oa+Sipcw0t
	 ezRSEy68yIqNuiCUfGlyLCVeSc/Dwo9kLkzqHwR3wRADOhc4/BNwGO9WKH69BEfXfWKv8
	 b8DAXSJWNHaB0bLScvo6//3n1i+LwmshH7o7d5mLWhMI9Tew7urPVcXnBxGg9lowWN0I5
	 B3kuQyl/waANuxd4HDt2Nt5rWL2IyDK0YzSic6SL9T43rU7r0+jxVvnsjU7teNeMUyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eohYoPgd;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF2A0606A6B6
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF2A0606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eohYoPgd
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so4255ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533939; x=1798138739; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SpFBV2twe/B9dpauOgXPEC4ouYoklXCo5X3Fg5rDO6A=;
        b=eohYoPgdkK5NNAMXWwhoCTdLvu3eLXCHZTDmhvYt9oMEZIoaoWmyjN6VOcaSiF5f4e
         zXtCLtF9nLaNXy9V8PkIGanO3sIgboIqqc39f9wKSQtwYhAbCbAhGxXFOVpyiBjSG5aD
         viAIxV+xwDnLUXulJPq75BlpJ9hv64upsjkTeZ/tlPQZNdCIJi9X/L3PQtn+MSuAx/ha
         Iz+hFDDRRpoyMQrGMhIm8bHTWlYyAGvEx8T+sAUungST5TKL5Em6F3IqcY76q9rTxS+0
         XvjXG5R5vCHU/cACkW0wjzwS5ZZC2w/FntiXi/VouKgfyHzPx+wvTcQ04XYnRUxMnlSh
         AkOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533939; x=1798138739;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SpFBV2twe/B9dpauOgXPEC4ouYoklXCo5X3Fg5rDO6A=;
        b=DMZFL8NMVwFkPchBO2jc1Xo1Vkkya1bvWY+XmuuJwU14aIsIcZE4L0lzUFMctnbGdh
         QliqnonBAUBVJ5XSrxx7zh+XDlqkDnERMuj+kOx0LmZE2Jph7iOLS/UlaL8rwPKyMoey
         xz8RSUAnGIlvTu3zd5wmnh/OshML+F50p+ITUYlHgUDrL01KDOCFDJB0bLrrqu8pv8ti
         /YHdxpZyo2gGQs2ayGE1umauIdSsc3r6e+/5EQsQKGa0g59LSLdfAF3MSFTg17pnUorx
         c8rz1gSVEkYV7Qxj67lAnGCp8boTZW6XR3t1vsufuhY642YMePJ4YnrNmetqku+SnlUH
         EV6g==
X-Forwarded-Encrypted: i=1; AL+hErEcav8u7kL4BxLnVoh0wxI5lneUfX9lurYk+fwlbLcMvN73oo9dEfNzVrc7Fnx6eO/gIApbSzuHwBjORcY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOoOKg5VdroG3dsXYzqoyZc5y7tXYeNB2aNX5ZJ+gHmJJ8toc6
	QcpNdp3+tmGT4DONVfdD4cx7AikmMAM8nhQfaTKCzqtW4O7MnVf26eZMaTPi/qYSUQ==
X-Gm-Gg: AZFdTZf/UhBZ92RqRQI+1INyiZxscaxShlAK6C5cVyKP0ut2gaHRpayA8onj6aNcNcC
	AqNR0GddMd7fXmSAqMilYYmjVxbt3j0EJif+XceObKmeCCSQRwHMdYNAXya1L8Nei8Er+0/YqsB
	sBTC1iQbazQMY7bciOZh1AttCd/L6bzEEUVKo+jDS6iLu7LdIcLcXwTO87Vn2L0XKa5ohWekh7n
	uwi+PitWyjH/yUmhR/8ji0zgnKyS9Nbde1ZxbuhXfyDORZcXeGluHwe8zEwUtNrutV4UTzpoYm6
	+5BFyRQBOOq8hlL9J0j3ldEbNcou6dE7yFxyggYxE2EuapZfeU/UWoqDYMoQWkgRhQl7c/nm89Q
	juZbWCChRdjNOYF2noPkm+rvtvuuuAhr3fWoxXq0dqPWxf6sU7RYkQjymydiVnvr1wZtKgb4Suj
	oQnoSjFbgZ+9I34/rXj2l5p4ft/iCsEJRuNuAFun13eL3FnGABMdTLokqJuy3nnFKXAHMJOPQtR
	VUpZgqvLrkcaLgug4thrXOUSGVPQ6RVxYg7Rw4zUvBp00e0LxVhU50E8z2NxjaZXkzI43XPu32B
	qkZJNYnUgn+mK1MacnejxN89yA5ceK2rNq68vUQputwoJeEiJDZnzIF/ad0MLi8kpCwVqwYVYga
	J3xNItOQz7Fte8diG7AIGVXOHi8hdLv1803ryjRekkJFPmWBD3o8rYLMJ92kk74VGFGFkrvYDni
	u7y6+JDCgEW2hYtSqyU/nveeMqrDILY9zOoukqkLWNYcTxTFca0KeWMU298ebJrGOAOEJyu1rjl
	bXvBUFLnlV2vkB4PkudWQRmqU5pFJ/T4K71Zxww
X-Received: by 2002:a17:902:db0a:b0:2e6:1735:f645 with SMTP id d9443c01a7336-2f568b792cbmr81785ad.4.1797533938473;
        Thu, 17 Dec 2026 10:58:58 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm17991028a91.5.2026.12.17.10.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:57 -0800 (PST)
Date: Thu, 17 Dec 2026 18:58:54 +0000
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
Subject: Re: [PATCH v2 1/4] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Message-ID: <ayQw7rksMt1TIcNl@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <20261217-binder-batch3-2-functional-v1-20261212-v2-1-3508f53cb975@gmail.com>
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
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-1-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:13AM +0800, Shengqiang Zeng wrote:
> Rust Binder registers its filesystem as "binder", but sets s_magic to
> RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
> BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
> Consequently, statfs() and fstatfs() return an unexpected f_type for a
> Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
> recognize it.
> 
> Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
> The source already includes linux/magic.h.
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---

I don't recall the reason for a separate RUST_BINDERFS_SUPER_MAGIC.
However, you are right that it might be problematic w.r.t. the uapi
header definition and I agree with your fix too.

I was trying to figure out if we would run into any issues by
backporting this to stable branches where both the C and Rust versions
of binderfs exist. However, upstream makes these two mutualy exclusive
anyway so no problems that I can see.

LGTM,

Acked-by: Carlos Llamas <cmllamas@google.com>
