Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446223;
	b=Yri8DD5xoqcGtt694RoP5SnRgAg4IL5Gf6UrLWHxMrE/yVbpvrHl9W/7VYfbBEY/y0zB
	 sFXkBgqgO0/iiuNEEpPCI6STMY5l2GntB5TUJsHOplnuyIC3xvt4s8eZaGpVP4nUN+nh6
	 5LV1gbJWV5AmtQtkaPn8cqCzev24wBXjvYLlFKNXY6v7Mex7meLDFjSV3QHoX5hlKTF3l
	 wIQNbO5bB0vOFqCmnXheJq3H9TgzcqYOJu4wh64klc56ThhBSXkHGeDnWlMkGj9P7k7EU
	 IINWiPf4uIivem1f0XW1PC7yNPkVJfb6Gn1Tb+UPeAB0uUqMDlIa6S0et55MYbz1RUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JxCleyticfxpwLIAvxO3CgAyCrwV0QrlPf9rJbKVgHI=;
	b=N06aGP5S08HgBlmcWaISOKcsX9BNnDb/F9JanCE7DkgKFtoy3xHWE0siq+ftLF2Pnp2S
	 injwuVcjJwZ/uPGpJYFQsnFVc0upKCZaTmASjMrFd1g6uBSjfFYruW0UuHNl8yo762KnM
	 L8ZcEaWWrd3WuPBkIYXOrDwc+c/0OPNbhRxcm1cxECZ8nzf385ae3hs6XRtZj/r5UqJdC
	 m5RWP9k/+Op8IpJ48ZU45W/Tm1k/z+bVfjoXFDxCYXGWCJPpq0vqAFSOXwMXRRwNCKh4j
	 3TiFi1itCHVpcg1lmmoPgY3jlMhzMi6PWNfscnXjlI6t/9kXWL0kJ7ZYWS8+TeZheVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V8mgpJRB;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B423C606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B423C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V8mgpJRB
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f048bc09d7so15395ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797446222; x=1798051022; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JxCleyticfxpwLIAvxO3CgAyCrwV0QrlPf9rJbKVgHI=;
        b=V8mgpJRB1yZkdELddzCInTLxq6bOKnqX7mUpMQT1ur54M6w3oHAdHoclGqkHbwNjON
         8rkMeDLq9kvHgLiCqZxNZOhGJbe/JbTnPt8EbnOdrmqnMo0IONraMpsCTFjRiRYiXCTD
         loyAujK0Qw9MCxi3xgvRCiJmugQmLRKmtX+0kTYYva6qI4a9/hRzC1A0Pgvnm/vdLoQX
         RNxZQmUAh+RGszr+zSMElIbqQsViZW9Dq3cWYzqaMrdAIWb1HwrQqLnJxrDaTjZw1l8a
         FTYbk3knBnDWTknC+FcuXCOeiHe62lb2TWKr1HoW9MhuCOG1QzNoPd4kJXrkr9ZtRGia
         XmGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446222; x=1798051022;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JxCleyticfxpwLIAvxO3CgAyCrwV0QrlPf9rJbKVgHI=;
        b=jJorpzXSmPJJWp8BvHNt3041ZY2Ns58DfEJFwg3gu9MASjKQsFNCS+C/htF9lvZKtC
         w9Uz0GAeuOSKsBJyunA+F4PMEQXBEpJrGbZ4URzEQrmg67AsARSqf9Wt26pMSG407W/J
         w8EzaiTzLzBFz5JVtJeLbci0iAxVPKmi8Lp7i+xKNFPBZfih3TY59K2F8UGWlkC+Vwza
         hUqGvbHM2IyyiyLBgOtYjMhUy/p+JAT2F9HuSqpoH30TDo155SIq7+GYZ6tYp2r6eLsG
         utPavwyFI0HtW9nGti3+JCV9e0klt+auZ0nhcZtwu6vM0aoJM7ozfgp3Yi8UMvifGrhr
         5Qpw==
X-Forwarded-Encrypted: i=1; AL+hErGVPehhW0mbVZ2VNEw8dK2mpBZTkUrLq3oaKoO2uIxL8RyF3UAR4+njFI5+zfGJHAJ6o7p45xvr/I7i0vM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbtZI24xn/Ow0xvpfYqwktlu1nF8lnOzftEajTZoE90pYSVwQs
	p/uW59YWZW2YcXHn9DQahEAToW5ss97WIiLuCggtam3FM4MrAQq8ysRHDF5rGFhQFg==
X-Gm-Gg: AZFdTZeaRG5zVGOgUBLNRz852/ZNkMmSAb/O64J6KzHpC7e0sGk79h4Jy145qO+XMoo
	ZxsIOmpiq2hH4f7CdFaPr8xo8naIdLLM8O/uHtxGl6YLloJUyLosDFkskqb/MnJ4DwsWVge10y7
	dvjSvXwE2JtTMHRVhkPXJ/URJJESWgTX+c9Y85WsRLX+uv5fCWbWdS2/j20hn+00ns2wMW5PeVY
	rEBKKOr9pjc14MjQ8DmfplV3Ml1GM3mpzi38V46Dx9bcCJjc04qRa5T2wBiD4aY6HTZ4VI6L5eJ
	TZP7OQUmpk2ckJhLq1HiLiRFMmoe7HXdH1gHd1vXN3sfXIGZ0GJMMPetPvrW9Rv/Y9qRYBGbngJ
	Z3yP47EoqWZb1PYQ+sNVNF+GkqI7GdiGL6MCufT1Wdi7OjkLYj+BrDfWtmY/tzmvfLeO83rXxkQ
	DNTAUh6/id5bcmptnjXo+LVvzF9e1Az+HqIg0hiIVvYWAqRrt3REW5tEeGAX4at+yx5fN0b5z4F
	hOiz2QQojJwDf4kdeXS37h34WuV6hbkIKcFh9JigtuhALGrIKr/Eaad+dU7lZOjsBie3eextt3E
	BxugPAWxNO1iDKZFwCvpzgVvszyEUjIdNfvsnwouSuhop2Z2fGfNq1WMddU7r3pypPvFGcpW1RV
	ZJQQIKZbGFpk3WA1ypFmo61Mok+fsUXH1hlb4riMfFVT0VKVXRLLMvAxv9KzwGo1/FIL4V7PT9s
	uqOjso7FCgaTvHItkcxgn0jjXn50rrgpbtB+Wg3+OD6RQbLR4OFvp7Em07w0TH8E1TQglB3fIQk
	CGSE2TJ3g7HeA/CZh4xmYiHdNY6UTICy/STjoEv
X-Received: by 2002:a17:903:b45:b0:2ef:ff51:d7de with SMTP id d9443c01a7336-2f53ddb7e1amr442035ad.10.1797446221546;
        Wed, 16 Dec 2026 10:37:01 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm11795749a91.16.2026.12.16.10.37.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:37:01 -0800 (PST)
Date: Wed, 16 Dec 2026 18:36:56 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Paul Moore <paul@paul-moore.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/3] rust_binder: report death notification allocation
 failure via BR_ERROR
Message-ID: <ayLaSM4JYrTLNTqY@google.com>
References: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
 <20261212-binder-batch3-1-functional-v1-20261212-v1-1-4b0c320f9aec@gmail.com>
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
In-Reply-To: <20261212-binder-batch3-1-functional-v1-20261212-v1-1-4b0c320f9aec@gmail.com>

On Sat, Dec 12, 2026 at 10:42:45PM +0800, Shengqiang Zeng wrote:
> request_death() queues BR_ERROR if allocating the death notification
> fails, then propagates the allocation error to BINDER_WRITE_READ. This
> reports the same failure through both the Binder protocol and the ioctl
> return value, and prevents the read phase from delivering the queued
> error in that call.
> 
> Return success after queuing BR_ERROR so the error is delivered through
> the Binder protocol, matching the C driver's command handling. Failures
> to read the command arguments still return their user access error.
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> 

nit: please drop this emtpy line between tags.

> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---

The change itself LGTM, so feel free to add for v2:

Acked-by: Carlos Llamas <cmllamas@google.com>
