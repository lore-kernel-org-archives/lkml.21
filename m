Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328621;
	b=gWWgvY790Srjx+hspNtMoTBW3uBz6JMA34fkFD9ox6EORwUzYlhX28jFc17edkytGRGb
	 ykH8LQi6md9UgFlORcoa7ZfjJe1wIqoSOP3GO8pjzIdNlHt29//BXzHkjRBsWM3q2rc4f
	 9XUOx47M2e/G2MCkb1a1xwXCzH42oXGWYY78o3jEq88eoYwJ+QeX8w73Ba1nGote4ZEyv
	 vGNOuuReBcRqb7GtoDFVSkHe6Vw/ES1EnD/HsZINLRynuReESFN2whHt/nb2d3E6tzFuA
	 vDFJeHaRvR1u9h2nOdRMhJhWg+5/dCHAzVtSB6MLE4OpkOJAcW8DEnAzLv2jmUMlI3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bpyKHk3zy7fkvImwcTop2S7F5STHJX0Sw9+kIGh6JvQ=;
	b=beTP9nOck8hLdFd8ocdCsAAR7Tavj2ys67C49B9ORdZ6aBbhlK6PMSQmyKuqW5Zbxl74
	 JfoGBMHw9EfC57srKh2EG4uEsjSj9waiAAYPaxiyFqypmUPD72ezrWkLDQu96eN7WIwpS
	 jjzsr6rQRPU5Y0wECMXJ+RHE+P8HYNd8bY+58betA0R5p4dwXsUS0gDXr+JQNWAfxe1aH
	 jK70Dx8292CIcBxbWIBx+Tp4yI0OCa5j70xr2AZiKi6Oe0dRWbU7425nO1/NLkluO2VsY
	 2EcbSlVmt6QfOFYn3RBUZLCf+c4DlWxzAV47eHtFMtb5/Zos4bOzo4UQTWXwg3UEcNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0u7y5zr;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E106606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E106606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0u7y5zr
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so9653711fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797328619; x=1797933419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpyKHk3zy7fkvImwcTop2S7F5STHJX0Sw9+kIGh6JvQ=;
        b=d0u7y5zrMwXFWsUJiH4Mwbmwgi43gfvaVIwCiufk728xsle9/95WUEMb/+3ai/PNo+
         Zi6XyqaIyM37rRcTaTOUI6O6HOufYm3SCJMibP9gPEJVbIJsK8kFZeKaZsZDobn5UqyZ
         mU73Dy31WGPZBAdFWmfHH9PnOmlqVsXbZ7WB0JgYkIZCMzh5YnDgZp4iN0YiV2PhWXp+
         0Deg70YLOEYLv9SMWaJ91EznnkyZO9lHTEFzc+fhOyYOnMoA649HIuCV7kUQgB+xIy9M
         MnTCfdcUF6HuFvbTkfQYSzoMWKLxNip1zAncwj0R1EShdSjwM6TUsIsbgq5cuanUEXa7
         c3iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328619; x=1797933419;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpyKHk3zy7fkvImwcTop2S7F5STHJX0Sw9+kIGh6JvQ=;
        b=dkjjS2OnybvsnPA5j27pLUUOXaVNq2gy5Tr+UcmNoaWLw/GCi7lnw5VNzJ/ucmu88R
         2jKj8rSPMr0wv2A2T+5LRxZVyiODwyqqGyC29Il3PUZIBCROd/TxYcDob//6D3ePd4Sc
         4ieHw73EBdmEx0y2/V295ZC7kgpWq25QcWEnKAkAb7tSkeM6LyAgX9imdS+9fLzEtfE6
         bmjaYnI2gwJRNn9ABgg+8hupW5gGOYmVVUULFqrqIr149pO0xXRqLTHQBpQe5HgRxMMY
         YUjeL97QiS5rSRVVvQmjxZTPtnUTOOhlbS0WGpBzArsVm1xJCoTEW8qqEqNE38Sp96Fv
         hP4g==
X-Forwarded-Encrypted: i=1; AL+hErHAtPm6rYlOaIroi587xRfBckSZVQkAhg2SvHYPnCS1IUZiziLa45GoYw7auIdQCvueLJfohiz75N1ZTEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmrBWzEbyxnbGaQwAsPBvLhNKmklUsdMO0FHXEjisF6hUwAfuw
	Q23qiupHir4mp1NjUANdtweASS3H3zMIHGxloOp0612fKMi7kd+Sd6I7Jd3Rz2s1
X-Gm-Gg: AZFdTZcZDqcNeE/9sLZ4OHq1c1W2b69RVIAzJ5uQZz6k/nQ5GAsxA1wDCCAVyHBSz/9
	00+nVShFpazc0DIUHBVghWo6Odk+FyA8R5AM7wN2XAvlu2G3SnVwb/5UCnUaucYhT0AXKihQFa0
	+67BGK+Kylk3fdFmPASOsBlP2Cx4Px02aSmMxCxJbDybmMo+vs6pPAuzGBKnFPJ/4XmJFSUKwmd
	QGnIV04/GgRnN14bGJ5KfQZM4N1znYzgxLpfDEvCkmoqeZtAUlZ766/7ZRBi0akdXvqghhwR+OM
	apk+0UcZZ4yDJH7JHebSLpQvzTJYhl0aYvRqJharG6ehUNl9Zh605xtAVv69E5KhSi9kpQh+t8P
	uTaSPKJITy37JLQYaXSNkB/Uv0BqXMu9aOdX3gw7RdFH9AoarUHNa3/w6JzYfVx4XhEFoHmmTkU
	JLu5Q1W8OwClVtxT3qnm/h+JoMlzB85oV89lDzcCGPHT5zE8cogXLjiLfDqsfEMxeYSiOL8FLpg
	7p6xRmfSI8T6q//UUps8IJEp3WbAreiFGHedELU/Yb+H46GM4pp0UF4KwZSsjdR689IPXzSy+iW
	1z4bO5bgtwIvZaY9cyWBpYGo8b/OMmDDW0ChF2xk5rLDVcSGU41Wby4pioF8nd3KNw==
X-Received: by 2002:a05:600c:628e:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bd8b92dce2mr40367465e9.16.1797328608021;
        Tue, 15 Dec 2026 01:56:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm69113615e9.7.2026.12.15.01.56.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:56:47 -0800 (PST)
Date: Tue, 15 Dec 2026 09:56:46 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Julian Braha <julianbraha@gmail.com>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 Sasha Levin <sashal@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 linux-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 linux-kbuild@vger.kernel.org, torvalds@linux-foundation.org, ljs@kernel.org
Subject: Re: [PATCH v2 2/3] scripts: use the high hash bits to select host
 hash table buckets
Message-ID: <20261215095646.171df36d@pumpkin>
In-Reply-To: <20261215-b4-hashtable-fix-v2-2-36e49820a90e@gmail.com>
References: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
	<20261215-b4-hashtable-fix-v2-2-36e49820a90e@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 02:37:13 +0000
Julian Braha <julianbraha@gmail.com> wrote:

> As Linus noted when reporting the 'make oldconfig' performance issue,
> when the kernel's internal hash table implementation was copied over for
> Kconfig to use, it also passed '(key) % HASH_SIZE(table)' to hash_head()
> causing it to use the low hash bits to select the bucket.
> 
> To keep the hash table interface simplified (since all of the host hash
> tables have constant sizes), let's keep track of the size within the
> implementation. To do this efficiently, we make the hash table a union and
> track the hash table size in the array length of its 'hash_bits' field.
> 
> Add HASHTABLE_DEFINE_EXTERN() so Kconfig can define its two tables
> with the same types as their extern declarations.
> 
> With this change, the longest bucket chain is shortened from an average of
> 631 entries to 35, and the number of occupied buckets also increases from
> an average of 6,316 to 16,382 out of 16,384. Benchmarks used across 100
> runs of 'make oldconfig' on x86-64.
> 
> Reported-by: Linus Torvalds <torvalds@linux-foundation.org>
> Closes: https://lore.kernel.org/all/CAHk-=wi_GuySe0L-uCAM2+nScCLYGBp5BLi6UUPR1gALmNM_3w@mail.gmail.com/
> Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
> Acked-by: Linus Torvalds <torvalds@linux-foundation.org>
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>  scripts/include/hashtable.h | 29 +++++++++++++++++------------
>  scripts/kconfig/expr.c      |  2 +-
>  scripts/kconfig/symbol.c    |  2 +-
>  3 files changed, 19 insertions(+), 14 deletions(-)
> 
> diff --git a/scripts/include/hashtable.h b/scripts/include/hashtable.h
> index c529caa83775..78d63eb96fc4 100644
> --- a/scripts/include/hashtable.h
> +++ b/scripts/include/hashtable.h
> @@ -5,15 +5,23 @@
>  #include "array_size.h"
>  #include "list.h"
>  
> -#define HASH_SIZE(name) (ARRAY_SIZE(name))
> +#define HASHTABLE_DECLARE(name, bits)			\
> +	union {						\
> +		struct hlist_head hlist[1 << (bits)];	\
> +		char hash_bits[bits];			\
> +	} name
>  
> -#define HASHTABLE_DECLARE(name, bits)		struct hlist_head name[1 << (bits)]
> +#define HASHTABLE_DEFINE(name, bits) \
> +	HASHTABLE_DECLARE(name, bits) = { { [0 ... ((1 << (bits)) - 1)] = HLIST_HEAD_INIT } }

I'd use the designated initialiser { .hlist = {
You can also use HASH_SIZE() here (as in HASHTABLE_DEFINE_EXTERN below).
That also means you can have a common:
#define HLIST_INIT(name) { .hlist = { [0 ... HASH_SIZE(name) - 1] = HLIST_HEAD_INIT } }

>  
> -#define HASHTABLE_DEFINE(name, bits)						\
> -	HASHTABLE_DECLARE(name, bits) =						\
> -			{ [0 ... ((1 << (bits)) - 1)] = HLIST_HEAD_INIT }
> +/* Define a table already declared extern with HASHTABLE_DECLARE() */
> +#define HASHTABLE_DEFINE_EXTERN(name) \
> +	typeof(name) name = { { [0 ... HASH_SIZE(name) - 1] = HLIST_HEAD_INIT } }

That is badly named, it doesn't define an 'extern' of anything.

David

>  
> -#define hash_head(table, key)		(&(table)[(key) % HASH_SIZE(table)])
> +#define HASH_BITS(name) (sizeof((name).hash_bits))
> +#define HASH_SIZE(name) ARRAY_SIZE((name).hlist)
> +
> +#define hash_head(table, key)	(&(table).hlist[(unsigned)(key) >> (32-HASH_BITS(table))])
>  
>  static inline void __hash_init(struct hlist_head *ht, unsigned int sz)
>  {
> @@ -26,11 +34,8 @@ static inline void __hash_init(struct hlist_head *ht, unsigned int sz)
>  /**
>   * hash_init - initialize a hash table
>   * @table: hashtable to be initialized
> - *
> - * This has to be a macro since HASH_SIZE() will not work on pointers since
> - * it calculates the size during preprocessing.
>   */
> -#define hash_init(table) __hash_init(table, HASH_SIZE(table))
> +#define hash_init(table) __hash_init((table).hlist, HASH_SIZE(table))
>  
>  /**
>   * hash_add - add an object to a hashtable
> @@ -58,7 +63,7 @@ static inline void hash_del(struct hlist_node *node)
>   */
>  #define hash_for_each(table, obj, member)				\
>  	for (int _bkt = 0; _bkt < HASH_SIZE(table); _bkt++)		\
> -		hlist_for_each_entry(obj, &table[_bkt], member)
> +		hlist_for_each_entry(obj, &(table).hlist[_bkt], member)
>  
>  /**
>   * hash_for_each_safe - iterate over a hashtable safe against removal of
> @@ -70,7 +75,7 @@ static inline void hash_del(struct hlist_node *node)
>   */
>  #define hash_for_each_safe(table, obj, tmp, member)			\
>  	for (int _bkt = 0; _bkt < HASH_SIZE(table); _bkt++)		\
> -		hlist_for_each_entry_safe(obj, tmp, &table[_bkt], member)
> +		hlist_for_each_entry_safe(obj, tmp, &(table).hlist[_bkt], member)
>  
>  /**
>   * hash_for_each_possible - iterate over all possible objects hashing to the
> diff --git a/scripts/kconfig/expr.c b/scripts/kconfig/expr.c
> index 27278830de98..26b0a64b5cb5 100644
> --- a/scripts/kconfig/expr.c
> +++ b/scripts/kconfig/expr.c
> @@ -16,7 +16,7 @@
>  
>  #define DEBUG_EXPR	0
>  
> -HASHTABLE_DEFINE(expr_hashtable, EXPR_HASH_BITS);
> +HASHTABLE_DEFINE_EXTERN(expr_hashtable);
>  
>  static struct expr *expr_eliminate_yn(struct expr *e);
>  
> diff --git a/scripts/kconfig/symbol.c b/scripts/kconfig/symbol.c
> index 87b88b6feeaa..c20cd000c273 100644
> --- a/scripts/kconfig/symbol.c
> +++ b/scripts/kconfig/symbol.c
> @@ -971,7 +971,7 @@ bool sym_is_choice_value(const struct symbol *sym)
>  	return !list_empty(&sym->choice_link);
>  }
>  
> -HASHTABLE_DEFINE(sym_hashtable, SYMBOL_HASH_BITS);
> +HASHTABLE_DEFINE_EXTERN(sym_hashtable);
>  
>  struct symbol *sym_lookup(const char *name, int flags)
>  {
> 

