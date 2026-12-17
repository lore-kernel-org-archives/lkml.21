Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548451;
	b=H+iHa76H43Rsr2swmrhT7N2XgN5r9lRKpqVl6MVzNHJTUz4/+X7ffUWJ3d5WPuYrZ1sK
	 yyedk/S0U3NJtMowAma0uOtuuENqFrL0dDWaddT0JuCket0LtBRHrbaazluvbHenPFZ4i
	 q/2803TU5ufEUsbXnqh3fxV021RqR4fdzfbwRIYdBej8ypBDW2vXN25zCEBUO/R+NBYvw
	 NfB7nN/C7JiFVsUOjewEtaFDrmdDkTTHwjWNNnOWfAEopU7QeMMCAMvccWJRtq4Zv0wzq
	 LAZH3UQhsVD0ipixE1cPJhW5S2vMFooqZxggDHA0VoV1H08zz1mw7IkVhv6Ab5JoAYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=o34LeG4zLsdPQknJAkVJ7dmEO4eAeXfPXb35Ey+dghg=;
	b=r4ixaryqykNL5DOA7pKgsTAI+Jz5VGkplKB74o9OSeceZZteAGhZzm78OvRUUhEKCumr
	 qA9rP4YyHbXOqcNfkg2YegdPqgKp5b17NhTWelHYqEXFNA+6Cqr+AJBdMdYxbSxf/pvSy
	 5i6fZoud1Ed0HBa90qfYg0UO9XaM8CJLXngygNmPZfhoyP8kq/5vCSo3SwDL6ruDHDXSX
	 AjiqfEsekWDxORPhAeSRORNEuoEjE7DTvx+n4bGbYXf8UyV9iGuW4lL+J9GMkLB95VvTi
	 2X2Q0UfBNzer3ckqjBoAvBh1z9rI5m0HaXMpaH30qkl9RDRlquHGq8O/7aZ2ecC1xMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TRNeUr4b;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CFA606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34CFA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TRNeUr4b
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f146d5607aso32755ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548450; x=1798153250; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o34LeG4zLsdPQknJAkVJ7dmEO4eAeXfPXb35Ey+dghg=;
        b=TRNeUr4b4WsY0howk2xtwwNGuI5GtvehQ8b22875l/YDMdPjfQ70WjVLXeNYn7y/JW
         3PRbqnMd+2o4P/DHhvnHVo0++lH3tiiyPhYQiN+/+7T+0sRQYvrWiph9eD/k7Z567s/f
         BK9qRzG4WHmzvBWnGLdn1CUjB7KOGNmhihr0Jplam5P/QK/wuTZ8rMEdbiqtKrHcesqt
         dNArnE3MEf2RlbYpjm3kbMqpau0M7AwwvKzG2eJfmXpbf+KNiu4O9YIONmpwzXzWwMXg
         gjlhnW57CeplixL4ruXMJM4KqoiJnNgtZ03Fum8AEV/n4Er9bZSuBqxnvKkdAu8qNpvf
         dh+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548450; x=1798153250;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o34LeG4zLsdPQknJAkVJ7dmEO4eAeXfPXb35Ey+dghg=;
        b=e3z6jLcU7en3c6zqpCN5V0XgIwYRa6+BgxB1sc7/wXjDzulr37cK2y2bZg8PE3lsCO
         v9+yfpFoSmOuqPIpgv7ogUziYGhF4LR7RSyFWDUYV3+5+4vQxfCW6TOVXqx4odVZluIP
         i5GwNOHpA416XLJNyk3bsbxiXVNadUakcuWqB4YR8ltsw6X60v2kz146QznYEwSo59L+
         Mugeo6FdsPsiIfcePgnGdVmFeeBwUc46DOz9Lbj53ooS496nGDVhxAhE3LmbzdmIKSss
         q9DHUYjZpVpHZQdvNj7HPAjZ+8ume5LNFFF2oPqLoYxg/7GLNlu9xm+TnCNhS+jpvO4C
         gzSg==
X-Forwarded-Encrypted: i=1; AL+hErHsM9OPZZ/idDcIpFAYTO/o9FHckj9t+alYQo2Byq+69xuR3KzEdHHByuQa0le7RbzC1zwoXHDjC0atJic=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlQgY5j3iTxvKFIoYXBRBrHkfShnWmY4J2x3ZK4P+8nN+oKW41
	nTHxLrJR+9/F92V+zgY06TqT2DNyE1oC+fF91JjLk6frzbsd9JbWxEW9XREvYZxbew==
X-Gm-Gg: AZFdTZdaXb84cY+yd8bBn+UJ7uDL8psCi0unNDj8yS/bxBl6pgtQw/lOZSzA/IoFzXV
	J/nezpwCe9r17aIQ2MplUVmAkBod91O2tha+Rp62k8+41Q/Riv/uI4ePDMz1AzTD/w/dEWfPQ05
	avaGaBNW+ctbpq82uqaTMD+ST57jFmpMhAx8Jy8siDdmhgar5acOGJHt03WU0LE/eCwi3mTzuzR
	ohK+nV0NpIkl+TbQeKGfj3lYzCkChGs+GQP6qXlF1tdSDyk5oSsUl8ierf+KFwOnjnmDZ5+kwL2
	6N8r7RRsktdKKgvxX8S2eQeyK2SE5FIA0Ys9dxcYSELbuO+rVQxLcyaynizSVYQ6C0uhbMcp9p5
	4x+rgohqX9aeKoMbJELw9fUFZSESI1LuOEcnrzSI7g6/9IbpNbB3wOmNAcHoas8uRYuaFJDWpqd
	dlMMe3g5vnh4yuLNbuEKRCV1S4DFqHkEXB0HK5w12FJo5xbcuN1uDIT/Hsq4KYdqfzGUeQOeoY3
	rHoi06wwyF+xHwFWOTjkPJwj2dWcb8HOhkcuhEw1p87Soc7AhiA71hNGfVwh3Qvjamh/NBxD1bI
	l+J4strJL62JXAPxPb8xzK6NIkdB5T5D+pbOovea//nrYTuLgB0IpIZe2GuLbdva4QkoKjhznLE
	ocZE3E/LshpN/HWAhrBi5wcApnqdFbqknPnBUGO29Ydd36XH55cpizh9xxKQOYSm7IoAb1Gv517
	iCc+Au/QMvdHHGseMAiLLwSGp9oqx81ttXtuOPHYTf+TyTRHoHQOmcrOxgvzmynee1xJ9PO4uXm
	wXrWFt7aD2RdoO0WTXS
X-Received: by 2002:a17:903:184d:b0:2f5:4c3d:de6d with SMTP id d9443c01a7336-2f56cffacf9mr72915ad.18.1797548449302;
        Thu, 17 Dec 2026 15:00:49 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae66ee7sm7645557a12.5.2026.12.17.15.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:00:48 -0800 (PST)
Date: Thu, 17 Dec 2026 23:00:43 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>, gregkh@linuxfoundation.org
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
Subject: Re: [PATCH v2 0/4] rust_binder: align userspace ABI identifiers and
 error codes
Message-ID: <ayRpm13gXXt7GPmk@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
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
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:12AM +0800, Shengqiang Zeng wrote:
> These four commits align userspace-visible identifiers and error codes
> with the existing Binder interfaces and corresponding C implementation.
> 
> Patch 1 makes binderfs report the BINDERFS_SUPER_MAGIC UAPI value.
> Patch 2 maps copy failures in three ioctls to EINVAL, retaining later
> validation errors from set_as_manager().

Greg, could you drop Patch 2 and apply the rest? Or is a clean v3 respin
without the patch prefered?

> Patch 3 reports an invalid transaction-size sum as EINVAL before any
> allocation is attempted.
> Patch 4 reports transaction-stack protocol violations as EPROTO,
> which is visible through BINDER_GET_EXTENDED_ERROR.
> 
> This series applies directly to v7.4-rc5.
> 
> The exported patch emails pass git am --whitespace=error on a clean
> base. The same code changes were previously build-tested on x86_64
> with LLVM=1 and CLIPPY=1 for rust/kernel.o and the Binder directory.
> 
> Link: https://lore.kernel.org/all/2026121152-glamour-hunger-82ae@gregkh/
> 
> Changes in v2:
> - Remove empty lines between commit tags (Greg).
> 
> v1: https://lore.kernel.org/all/20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com/
> 
> ---
> Shengqiang Zeng (4):
>       rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
>       rust_binder: return EINVAL for failed ioctl argument copies
>       rust_binder: return EINVAL for overflowing transaction sizes
>       rust_binder: report EPROTO for transaction-stack protocol errors
> 
>  drivers/android/binder/process.rs             | 10 +++++++---
>  drivers/android/binder/rust_binder_internal.h |  2 --
>  drivers/android/binder/rust_binderfs.c        |  2 +-
>  drivers/android/binder/thread.rs              | 12 ++++++------
>  4 files changed, 14 insertions(+), 12 deletions(-)
> ---

Thanks,
Carlos Llamas
