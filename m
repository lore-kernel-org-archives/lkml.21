Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855582;
	b=5b6xEzAiL7zjh5Z3Fx+GiJ94i6WshkJfWY1F1gzKid3OM+7tuimVV9gR5zoLRDVVKxCB
	 0Ll63mzqrLax6s0dWo5TJcJRisW9KfWj3Zo4DaKmMrWGqhX72k+xChG9T2y76JQYT07ka
	 K0n3j7BlYEaeXjiVBqEZ6cDgLJ7TJRQb/lKuZ2E9fLPUCHvB1n6HgvZhsgCImIn6CUT75
	 pe3onJpN7xrRcgjbkyh9n2NanFQS8MDt375QlgGYm0Z/kNByWsAsxDM4Vr0iB43B2xikg
	 R9wb4cD84f3XZLlNLkhRRLtDBXqAZw/jc904nKElYiUeYisHVQT+7MpxLNGUe8JK/+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=pWzTAEJGY5EMxXz1q+ccPZQzIZb3++KcSVySh08nEmE=;
	b=fQEsAC8cO4458vhYxP7FZD2KlAmHz2ykDotdyjFnvXvJ+uDybYpz9dABbUInzLMhRIa0
	 7cMSlMUoFclluzie5oKRBVi0dPiXyeIP9e4L9BTi89r9Qre/xEF5+qg7rvbWLdVG0R/Nm
	 sSoOlGXh3mvwuQcrv7ZgoIxyi0w35Qk5139tklgsF1uUuaVvgfcqY+ZAqwa3qXlU9gYyO
	 Rawzb7h1RmbkU//bruM6CXZ/M1tdfPabkk0M8hcf9LTSaqkz/49RfSi5JxdS3duwS3Ylb
	 9K1+ttyY8hJXD0VkOShmLkicHUaFeocV9TsbySF+hG/3YpXqoGr4wcraUKU4cFwsWZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K1jWEpuu;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F42606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F42606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K1jWEpuu
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so3032786b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855581; x=1798460381; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pWzTAEJGY5EMxXz1q+ccPZQzIZb3++KcSVySh08nEmE=;
        b=K1jWEpuuOETOYoRo+3bA2lR6gFkc955D0zVh+K7ZMf/LMrzOwGd1SDFuB7RFYa4BkU
         e2kSriY+6S4Sjo03xAhulnu1/DoxR3EiwfFOQ3kYmxTrBk6KKMQhwdc1g947AVXAH0m3
         tSjv0peGXLMXIb8N+7oDgcIWeQflfWt6qPvteQu8YRRdanLwT2UkmBBjtj6Ga+OqtMrX
         gzlsYtkoJUU4+6ePzfMcv3Rg/tzTuHqymXK5mmQyQ8KaL9akoKGzf7J1jeK/2K5KiVSf
         3TmsgqyVqF6AkeeVGSq6+6Agz0mu6otH3sMK8ebWhhlgZSRAv9EclCV2B7ZRYbyOis4D
         vZ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855581; x=1798460381;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pWzTAEJGY5EMxXz1q+ccPZQzIZb3++KcSVySh08nEmE=;
        b=f6MP+4yJqyVxgEfeKdgXTiahJs3tWHyViGaIq9zlL7a5/wd42RkmQajDqPzAF3uWWe
         4CSRbGkGPZgfFZdbeNjYQwSZyMMdxaqm4mEARD3xFEmnVPQg87wHs0+om8wYUB3vh5sH
         yYER2fGfmVLr6ZW7NO30YiNFbVHCviZsH8tXRU+h+WWGXkKAjoRd8IqFe0yCGR8uarpA
         q1wt6SfdhES3TKWYvs0ud/vC+qA9Ly/LgC0hNs9hUXZTrczJbR8lh8EiWcGI0BWVifzp
         9ye3QTodv7bAwHmEUGJpbIPKRJfUahizd7XdEdVhp56G0YArn0PPCYMNniRH6/SN0gj3
         ATLA==
X-Forwarded-Encrypted: i=1; AL+hErGtA2KwGGXKwpouR3E1mda9oRzgnegLnpkDX+dv7kzRfjmNRvhRUDOaiyvvolQoVdi+7OhVbLm8cKYkyxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEGgQsclpLcYIwR9XH1ibjTkruB/BdKUAZd02qbBU2e87s4pdZ
	WuTcAe6PeivfPqYcV4Y1KLhoQbE/l9JWWS81DicB6zUFjZOvMDhTPBSo
X-Gm-Gg: AZFdTZfbrXy3/miNvwlXctu6JkaGDdqj6jpmaCwj1dx5yGa4mayW93MQ2QqxyS5O6HK
	6LsXSVW58GvkY/TJ9v817DKCz8j5ZDDInlNSvUjZwyrHUbM4wEA0N/K5DReszW3AxtEtj281XSd
	5iH9Vf/MObuV0jWDm0MVwCJldbjhE7uwuMM+SbcrMH/PLPvZpSMKgfxni5KVcP0pkpDpxE0+8GJ
	JsAG8W3k1b+itznREKGL1CVDRUORty5/hI0TdBniXIeCKYQ2flA54cA2RjanhuI2SkJPw4d0Ie8
	1ezCFb/gx7dfn9j0g/Vg4inVStrQxpN0wOkzyfoCT6tcIwOlrLMZdILXV0FMwdKzZmUNgOvtWXr
	hFzvC+oHxGQoc6jnFkEOIGQn72Niq+M0ptejTGfsi7VgbzqDIOykipRURV2WCkq7fVwhqAobWQ/
	PZ+DiITftw+yzcxKTblOARZa+uxgNjJRMJ30Ns2nSIT0oisBGcMQzTF7DjciL6JyqfKWtbR02XD
	xMwxr5yvbQNwVs4n/IogACj1TEin1qFfosrw8YeVGlJJPYDSBek4W2LZpRIStjQLV4LnThRY2oA
	XeB/vHsan/82IesPRb5+G0Ow5K/5O4bgLCcEa8utKvdbfTEM8j2d9ma2
X-Received: by 2002:a17:90b:1dcd:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b9b3865df9mr5374596a91.9.1797855581053;
        Mon, 21 Dec 2026 04:19:41 -0800 (PST)
Received: from smtpclient.apple ([103.124.106.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7109560a91.1.2026.12.21.04.19.37
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:19:40 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] bcache: replace smp_mb__{before,after}_atomic() with
 smp_mb() in btree.c
From: Alan Huang <mmpgouride@gmail.com>
In-Reply-To: <179784542788.438758.17042713057077932918@otcaix.iscas.ac.cn>
Date: Mon, 21 Dec 2026 20:19:24 +0800
Cc: Coly Li <colyli@fygo.io>,
 Kent Overstreet <kent.overstreet@linux.dev>,
 linux-bcache@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <4696E313-35D9-4A88-B9E9-28265986AF8D@gmail.com>
References: <179784542788.438758.17042713057077932918@otcaix.iscas.ac.cn>
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

The barriers are not needed at all.


> On Dec 21, 2026, at 17:30, wangyang <wangyang25@otcaix.iscas.ac.cn> wrote:
> 
> smp_mb__before_atomic() and smp_mb__after_atomic() only order
> read-modify-write atomic operations; they provide no hardware ordering
> for non-RMW atomic_set() or atomic_read() on weakly ordered
> architectures such as arm64, riscv, and powerpc (see
> Documentation/atomic_t.txt).
> 
> Replace both barriers around check_state->enough / check_state.enough
> with smp_mb() to match the ordering intent stated in the comments.
> 
> Not build- or runtime-tested on hardware (verified patch context
> against current mainline).
> 
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
> ---
> diff --git a/drivers/md/bcache/btree.c b/drivers/md/bcache/btree.c
> --- a/drivers/md/bcache/btree.c
> +++ b/drivers/md/bcache/btree.c
> @@ -1994,7 +1994,7 @@
> */
> atomic_set(&check_state->enough, 1);
> /* Update check_state->enough earlier */
> - smp_mb__after_atomic();
> + smp_mb();
> goto out;
> }
> skip_nr--;
> @@ -2084,7 +2084,7 @@
> */
> for (i = 0; i < check_state.total_threads; i++) {
> /* fetch latest check_state.enough earlier */
> - smp_mb__before_atomic();
> + smp_mb();
> if (atomic_read(&check_state.enough))
> break;
> 
> 
> 

