Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797929879;
	b=nSM9iQlbTDu1REqHqkS5DjuwZKOmD40prKj94eZeN/whzWjMpHy0ssW8H4Z1WVyvRe9X
	 Vkt91jdsKOHbORt2eu0zTI2EarD3f/E3nAZCY/ZUfy4rotl8HxAwnpbCEr+bV2Mepr35K
	 p1vIHtxcFuKFKckwDHynAnMd8MrhVE97zIOnfqwfqMrUzd1rI4KSbweCgxdMdVpnhBqfd
	 CdaxTT7tdT0Es9fG9RMAvC6fqaKq2SVOhSSLwGqgIlJMUQ8gY3ukTrcWIiuZ9PANiZR/x
	 qxw92/DbJHOddI9eoi6yZ0G6ZGS7EwPSQGI3WQM5CxCx4gt60zmbozYxB1goiUVIyNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=M1xn3yaYe4Kdca1N6e0TyqkuQwqVyTj+x8HoTzc9CNU=;
	b=uhpCWo+ksz5tZIFHh9w8AeNmz3S1dd29RA7VAsFqaAyLkEKjpVBOmDfBB39/x21I1t/f
	 uF9tJJr2YdpawLPTv7AjA9OBFdyhwRO8ZX8CFLrpmnrtWbEfkQgIXrejeZcjLUStkmTYT
	 ReXQzOyPQAX23HllBpeW1sPv2ch20HRgfFD7SddpTHYUtepFHj/OkYyjk35jdIa3kDqXq
	 f6cLDwJ/OP35HJtv69Zi5pEe+OrVLynFRaCtosBPB1W9uvcv0sqTRjJ9irfhE4UH91kOr
	 yeP4gzvkAUIhg69a6nHLSzgs3XzTjdVR2aesCbf+sFvRUoxrXpkzEGllptKR3/jHTnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ou6PNccn;
	arc=fail smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE970606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE970606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ou6PNccn
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so659005c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:57:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797929878; cv=none;
        d=google.com; s=arc-20260327;
        b=kTWUufwqe7MMfJc2xb9rTifzWyhUB+z0LhuqDZWhmpKmxD2Wa+AEBF/2Xl1WP9iyE+
         QusuZRvZMg4aTlysK3ZHWcHk+oDt7wRP1CH6LHI3M+gYJqfWc7WS4W2AWfhSudh5U1sH
         HfCDZvV8ctp5B/L3LKPw9HwN1OHpw6NjcwQYhj7ksNYzwUbmgLxk1fpdKPpSEP0mmAaA
         Rq5lwIHaSFPqGgdfD4yrXzQMApn3Htbsx3JtldS4dWuqB+smqx49pJEROS3oi+iv77YU
         I9FJwihSepiWcRIdAdg7WildkSadj535pK/H6eLe3kGOcPCiv2IvkVAqOgF5Rt9CqV1S
         1WIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M1xn3yaYe4Kdca1N6e0TyqkuQwqVyTj+x8HoTzc9CNU=;
        fh=m0PCWfYjEN02yNi+A3oncr1XcvAb+WMooNjly+uxpkA=;
        b=f+LvsoM/At+YHtWJ+5b5HJMiVwqtA+kNwrMW8QBJrKYrz8oEa6a6cVuUT5Y2xv6aTp
         ikmZBkoqw1IdiXoO3c8hxqE/8DB36bkQ6G+4nuoBmEqCDdttIDItI1zoDeLWTd/LkvoZ
         8LsbxvYx+LFRAOeOiMW5rLUpUYVtEc1M7Pc2cf8AbpQTt+8Y9IC/IQ0HJGq843Fqb1ov
         qcpyHVy3rRzmU6dG/DjlVZsYVsp5V413Pt4EKhkNLVhhqTFwWG3uSpgzVlfPjqCg275f
         qw5LiDjlzgTOSBB/CKMP6Os00bMbTHpINM5pMZCDJEwCnAWt8ztF/jEXeDTykMLLRGZB
         UEqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797929878; x=1798534678; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M1xn3yaYe4Kdca1N6e0TyqkuQwqVyTj+x8HoTzc9CNU=;
        b=ou6PNccnAJpkDkMZ5xhPJd76m/lB5j/htNwdrgiaXFp6cQRnAiHI+CyASHHHJqqOgz
         OtSQ66wZOLPS10CCK3Ca2QwJVY3nhA4y/8E/RwSN8GzZfoFxxDPAULKINpqvc1me3E2E
         ceRQB0lY4EI1IbeDeB2iDZv7n5JEhVYBwJwxtf8Q76AdJ8FX9DWiQQiHzOz7Bg76ysKM
         kXQqYTIn1XmmnZayKL4MU1/o50Bs0kTSgGv4rPUPzujiB8FC8uh5CLJaFaTaDC2xJQzO
         Paiebmv/tJXWRnAhCjrwUFSwX15n/bYF9WYKLm7xCIVolGs3lK7ui2uW7HUcygOZRFFs
         Rw5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929878; x=1798534678;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M1xn3yaYe4Kdca1N6e0TyqkuQwqVyTj+x8HoTzc9CNU=;
        b=SJ47PRWs46y1OynP0szyl4khplPZqADE/tdLia/2X5QhRIMe9JRrmBBH6itDL4VjMr
         /o8dC0LYuZohIqYWrT7VG+26r4BdGMfJMa7F4dLMjnJsqWznNQWe8Vs1kqko07Zn5G6+
         glJ4z5QxdNl1lsSvLgLInlJFBn4lwnv7IyFhCwC0+eo1NpdoNoE2sgYLnUDYPb0/R6KF
         BmGR8VjtTCKqKXB/LdaIr5ejinQTfIlhRqO9EO5UX/49FF0u8SjjwmnpfVjVH9rlt6yG
         uaqAuBxhHwWki5SVoQbUYGp8/waAjfcMHiPSYgD9GBuSlJPmy3OH0EACMn9wZWgFqWGG
         EX5A==
X-Forwarded-Encrypted: i=1; AL+hErGtOi9Wi2Dk6E/f1+j26TXb+AZOu8cDP3tSIVlz3xWLvv1ZP/m0DqzcAwkv8lNGjHaXxC3Ju6d5QwkvU9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb7oll2/6yYHap1ZLbS7OeWdYbDH9XmdaVHsZIFivzD5P6QoYt
	NuHI6gh1hr2PVeSVtK7E6EBHoZxEYWyfgE/sbAWNC5UXxdjJDWI1UrlLY8oBO2+wmeX0TVdgnb5
	XNGIcUz7SccDUIUwCWE7ROjADkeH0ono0ye4h5iJc
X-Gm-Gg: AZFdTZc9B3GgPXmwuF8U1wVonB3KwaYS6VVv+d2u4obFdXAGpZj8xKV5F1AHERLq2hu
	xdp8VvtcD2kbp69vsJMZTYX7dk6FOcxGAx8ZTc/jDTK8vdWuOyee684tSZmbqD4C8VGBTJDJOYN
	bUgegLpL8NrGW/mR+PhAqZztMbvGHalPxT3uGbfFzw+tMQ1p47aXi+yEU5lNDfFPONwK6CM07kV
	4xqwzcZcjW3qcvlHGnwh4YCj5UGxzoLM23xx+ZVzgssFEbBtDGuPBdmZsbBmsj44K/dKC5R6W0X
	dqEn7hSw08RBbb4Rdt7x8To27gV9NYPTJiTeYGt0yHW4X3kZTYxWAMaG8GNxjBdSYMAPXCHxqqI
	6fhVfzv05JZo6v0JsvG6ywmaG37np1MjkkkH77b3HJopW7e6fkD6SK6kV2aOWGEMK1bm28miJRa
	7ON/0OlhKf9x/L
X-Received: by 2002:a05:701b:418a:20b0:151:2e62:fe6d with SMTP id
 a92af1059eb24-1c9b731b855mr1320806c88.22.1797929877085; Tue, 22 Dec 2026
 00:57:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220134402.1021531-1-glider@google.com> <oftmq5smv5qvrypgpuwquhlaatiomsl4qyhmfmsrimhqcvfphl@patxtuwrpep2>
In-Reply-To: <oftmq5smv5qvrypgpuwquhlaatiomsl4qyhmfmsrimhqcvfphl@patxtuwrpep2>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 22 Dec 2026 09:57:19 +0100
X-Gm-Features: Aa3M54oPMaSgJj7O8YljHRdSSqMs6WcgBFp-xNY95SaKcFSzrW79cCepye7qVGU
Message-ID: <CAG_fn=W6tFYVY_MJjDf6MYU8ZQJ1XsgBgm1Uqg4Gu8n+TKNGnA@mail.gmail.com>
Subject: Re: [PATCH] maple_tree: fix out-of-bounds read in node_finalise()
To: "Liam R . Howlett" <liam@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, maple-tree@lists.infradead.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> I have the same fix in my branch.
>
> This does not affect any user - it is benign, as you stated in your
> description.  So we shouldn't be sending it to stable.
>
> My patch also changes the kernel doc to make it clean what end
> represents.
>
> I've been holding off sending out unnecessary fixes until after the
> holidays but this is the second one of my fixes that has been sent out
> recently.

Cool, thanks for taking care of it!
