Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344803;
	b=UodbYPXC4scDpl1wgTD3DxWSiqQJZ06ppDfwid2+58yiRFK/R1exn0ZSzE8USBrBKt6q
	 omiQ3HY4kfRRHrVioYl0mXUPSt5j0mJdnyBFYI/0zDwBkU+5pRar43+iwJDA1NhtIuGpr
	 sRTxZNpR2/LzPX5nvcpGq0nIe4khBiC5+VEXzbrRX0R2dEruRc95INK8eY0Mw+DufQd/5
	 LXmgV3FHmYeL13ISf/2NhIZyo3D19U9XQ42l/dg6vQXqjol1mJy8t0DwkNPxWSgSSTt85
	 nfBH4NLM5+vq75s/5VETE2sX/U+MLNqB2ZwqjMm1AIfyGDpWfLRrMZ83dVYxY8MXuag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3SLG5zFNM8SmxM+tGYV2Evukw1SLFWmK4mTMAb1+ayg=;
	b=EVgYWs1R2QZL7/ldS+vov4tYVtfE28Od9O5S1YUsLtgpzb8HlLogOmGQIYZtbqtuuqDX
	 z78DLgpuEiShB0BktrE4hm1RLoX9xkxXZIDMVHnnobrNc9l3cDqf9A3dhRrXlRLqIaIq0
	 056j+3nAXepwt3a243mRuSIXzvh1ALpG04m//f2dWyD+cW975IAKWF0bXLYHXHk579Kxf
	 yEh2Q6sF4Ys2vKHx+4SRqoJ/nW103YgCmtgdfH7XmzQ8342NsLqaZIFGsRfm1ww6flAI/
	 WeqcP/J2Uj5CMU1s5U0lMHPTNOYEFP5ovKHRLtOMpYJ9vVZktI7pLifMkryT1koTy+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jvencGB9;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4BB606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB4BB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jvencGB9
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso240865a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796344802; x=1796949602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3SLG5zFNM8SmxM+tGYV2Evukw1SLFWmK4mTMAb1+ayg=;
        b=jvencGB9R1ezwcUw7pHVfpw7S+slkda9CncSTXGuGtz8ekUmR+LAgNca58paOag6Jd
         exHbLJnPiG3p/5RJEAzilzyz52BWmJbDx5/VKHC3uwKjcOG3PH9hqLBSxlz7VDLCJR4v
         8d6Iow8mn42oPpwbIGa1umVlR8NZpqJO87Gl9WSFcWRY+1WNbwQa9MZB9MqCMMpFzCu7
         PLi5bUuh2YQyCkPYT6SiOcpYuJG8sKUQUi0dnZ8wrh5fe9+2wfZu5kpzKzdGbSCmvDQh
         b0hu6mqcZtlv3IOSyJHvYgP1hBkwBz8bG0tbCLXh+cE9ItnR4HuwU4A62IK7MF43RgWo
         c3Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344802; x=1796949602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3SLG5zFNM8SmxM+tGYV2Evukw1SLFWmK4mTMAb1+ayg=;
        b=NcHq6zGc1WPsHZeJ6jhvPR9CgBk7LMwzIkZxAT2/uujRLMltfCpDe6seeNIcuwv4ML
         KS2Ajx6VE8U5EvYM+izBHTak+qrtv4CCZftXL9EoC6jFlPJiLGxWIbBTsL9FLz6lELlR
         vtlRRRITbfaGzCIlIPBm032I1rn45uFqFm6fD8ejaaHeq380wUEn2AOPAt8m8RTUpuqp
         WK6CGSB5ry1qAt4O8xZfmODEg3NPLgMZYz2PMgHnSb/U788wawKsL2rVVUjYuIfcZZfm
         orbP2TU8BiSOceMDDc5itSh8Sps2o3SkRNOeWe/G8olCEWKn6h9xWYvGsODFYystEnT6
         kpFA==
X-Forwarded-Encrypted: i=1; AL+hErF6HJBkEt3GJjsMkJgGmDkFlPtjfyB6iHOoaBvy8Y/t+K2w9pmm36NuSiJJ2tXDjJQ1A74ZXqBooBw1jgk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aajccnlOwpwOguX3iVJ8p9xqL4ywIufwGcUZwkmgs/MJUe7QG
	q5zTJQyxh0VGXcNvcvf3MN2WyhfghCd+7aDREmW/JGWte68arJELlfWF
X-Gm-Gg: AZFdTZf/hukz1IkU+r5XgzBcLgtebnhx2iR6/VKLlG28Cdq6EU8t+US3IDS/03yvQkZ
	EkGfZ69mYVIEAH2R+r4GNjS6X5ER9Z1MUsoqiNVoHSG1INseCIfByb5YUjOpIVEhu7QNhFCTuJX
	ktqqnKN3nTQ4TLJHi+G7CsreOQpGMC0q1bjLjPq4tsgzfpSLimu0uAlBZcnZdupLTrzgp+LPxi8
	AIRPFiO03aKQuPxQWxq4kpwtEMZCcW/gpa1efZbGOj1Wn9oKDGH9a3vSY/WXxPclp0znH84idUj
	MgaPaLK1Xpee2lqGAdslAGTY0vYVfO8OwAj4NAXYBb1TheZ9+u34aXnSm3lHPg+87zpLnz3giRi
	VvBQsJOULKuk0+tawOllbQ02WetFnv1BZ9+7OtWh3zBvXYIa9VG84V3wpv3I8bCJooLhYF+uiBV
	f3Vb+BvSAA6Y4iw+W81tlH0Pt56pOI1+GflUpyoFGzh5opi6xSTj7USZFuV1xjvuyylllLa0dG8
	CoY4CpoToi3h8jaM/jRF3CdbRmkt5w8qOB/8vr97svrnSRZRuqmVKVQOatHIqxTIDmKqxc1VjCq
	Yu0Y7pFF8lXK79iaNsALISSnpdwBvkxwuLIM/STbH4t8mgpEh1CmwnaqDZ7Xj6zQsN4WLA==
X-Received: by 2002:a17:90b:56cd:b0:3b5:3606:f7a with SMTP id 98e67ed59e1d1-3b5e054cc77mr237039a91.1.1796344802038;
        Thu, 03 Dec 2026 16:40:02 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm6641634a91.4.2026.12.03.16.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:40:01 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] devres: update node debug info on in-place devm_krealloc()
Date: Fri,  4 Dec 2026 08:39:19 +0800
Message-ID: <20261204003919.2280818-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axFVq1Fy8RH4T9wt@ashevche-desk.local>
References: <20261203005704.3066960-1-ericyunlinchiang@gmail.com> <axFVq1Fy8RH4T9wt@ashevche-desk.local>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 01:42:35PM +0200, Andy Shevchenko wrote:
> Do we really support shrinking for realloc() in kernel?
> I am under the impression that we don't, so in such a case info should
> not be updated. Please, check this and confirm.

devm_krealloc() accepts a smaller size and returns the same pointer,
like krealloc() does, but no memory is given back. My changelog said
"shrunk", which made it sound otherwise.

The patch only changes the size recorded in the node's debug info, so
on its own it only changes debug output, which is not much of a reason.
I wrote it as groundwork for letting KASAN check devres allocations
against the requested size rather than the rounded-up bucket, and I
should not have sent it without that context. Please consider this one
withdrawn. I will come back with the KASAN part as one RFC series,
together with a concrete case it catches.

Thanks,
Eric
