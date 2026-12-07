Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612292;
	b=vNM3oKJ18WT8YfJKlWjoa/amy8ohzpHVYmpcQUqvyfa+oEunJ4RS1xl2uL+9PSm7r9wo
	 qSk9t1NhGCNyEfJ7nL+z4P20iZRo0dVZ/mcWhfjaVw0WVGtf6L3DzsU7iJGctDcuQe6dv
	 iszqNrp6YXpOcB5gaONvhm6IzaZGUVqgpVika8CG7vOVBZOSTyyQfT6hkGxynJu9cqlVc
	 /yleMYd5m8UJpxelwpNJaJNuuptumKD5cbb0L3T9zITGDugivy/QbdGldeffKoCjQ6QR9
	 yEyUSLTRcKQTnLbdtj86MhXq3JdeA/VAmb24S66du3kYArjrSQqo7NXIwxuYire1rpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
	b=AiGlEAwh8VZP1Sp3qON4ncgL2r2A/2vsd0SQjaNK/qYvHhQFJlWhT5oaBvEgRt69VBWg
	 BZrGKTmZzJr693KPg0kLafiFAIymwQfLDZ9uRfa4k1Bu0hNdD3I181pYjo7TyYV46pjB3
	 GKtOjTFN4yymkM0C/ideqoZ3UGqL4neSSUqCG6iuXa5ucvUZhW0XNAD+StNo1d5nOzJHh
	 uV361QajnpLF3qNVD6UnzbnLJ3f5dg6nF85QeunpDhhDNgMbVj9uT4vsrnn032dCju8j8
	 USCV3ObxFRQygOMTUlTk+A/ILLIjEBGqcoXyt0RLzpgcFe4QE41MlWvd3KOT1SsgDzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JlQiSnFg;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C1A606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C1A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JlQiSnFg
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-170135e43c7so7100038c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796612291; x=1797217091; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
        b=JlQiSnFg47loE7XOhEBTjf0AjYb/s5/57FgJcBigIy1WBoaFgls6T8iszOqZWG0gpi
         kT8EWDhV5b+ktNDKEZb3xquLOI5nqRzlFretf4Qs1670cd1LAQByhZhB0ok7J37UAyn0
         zwv5SSDuRv4QJqypI27ODlOIJNETevWX+Khh8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612291; x=1797217091;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
        b=qC31doVU78f/2jw65MvrZ2THgiw74eA8D3EoBVgC6+XC5YuHFH254alfnP2dB99g3p
         G6D61/9d0ENPeaxxOLkLxjI06/LkUG6HtM1kYYxlXYaaj9yD9FCvbjSgVwXc5wQNQZDt
         mRbKfo+xsM9PS/utQ5Qbb9tXneTZjAEqEV2VtRqjExItOdIDFv80Cu36AKut+XC7ikI3
         D6uAF9vkN4O+3Tko+DXgChI5ADP4fdJXBzfL6cr9fsafaBhxsYPimk0rGDFtkius56ur
         zBEAASSBvcIrnsnpf5XuiUvL+F8WoFu2TcWagWP07H127KojpnTYWC0NvHRhwCzuFjkA
         iA5Q==
X-Forwarded-Encrypted: i=1; AL+hErFUj3HQg4HkoZtUB2/FZwaP7tBa6OawYfIq8w1psiOJZaUS1XxWZ7WRmGKxRT+fR0S3MoFsZwHeepV3Ivs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CBEjGZNkwUYnWo3SN9FnlL9iRKNJWGDQG3DVqx8vLIfaVWt0S
	IpkULDGGgj9p8DH7VofR7p+8b4VGwMNrEK5WJEcUu5SPE9oyUx3/A7Na0JNdgE8EGQ==
X-Gm-Gg: AZFdTZe+ZovSepKDUJut6YrZpql19F9ePlaujXHGOev1mCnXSVR1zFI8W2uH9uMCpUT
	Fk+KhbaxLhm0QDYa+pEjzP6MjeQZNgcbb13ZcQ9AOUqNJ6L1pqZn/QcA6J0u907TL8gv6rq9MOd
	5nNsuXfcyEbsdXjwIscga7oztQkfIU/uSagLc83GiA6vIZ+Xj+VMd/D7W6BfFYqBA5/fjrmiGNb
	xJYnqXGbSgulLrU835yxaZ2CixZvuf4wk7XvBRTVBKQjwb34PM4z9FHjCfKQb4YQi8sy+Drd77/
	a1JKnGa5tbSzY6Rl1yE6ps0Ozb+9f2e8VCpiDB0oUTPwQESD4+x58P5+xlzEt0eelntBUWXCGxb
	Q0GycM3ChtrnFQijxZdDQ9o5D7GXIcPbE37KDJp00xtDAw/UtFgNhEBo1JKuCjiVSCr1oRZvM6w
	E6/+BDIpzPn9s3xZfZZn9GaVfZ8urSL3f7sCKTLVj0rnGx9cNsNL6h+TAkmhsRhh4gPJtoocJP0
	FEXTkyQ9pJQbQoZyjqcPSuszKjKfgN1ayS/s5Y0iQhG5xZvh7GvyxFr1m2NmXkhPMSnV2J1IdV0
	AqNXakSH13dqOfzUZjUpQswORfmTITJdKAL9gwz303HDSipOdxbasJKcHStwGOJ/40Iu
X-Received: by 2002:a05:701b:270d:b0:1b5:32d7:7d73 with SMTP id a92af1059eb24-1b5d710bb33mr9853377c88.30.1796612291287;
        Sun, 06 Dec 2026 18:58:11 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm34601597c88.0.2026.12.06.18.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:58:10 -0800 (PST)
Date: Mon, 7 Dec 2026 11:58:01 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-alpha@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
Message-ID: <axYgcgKnVdGxkv2M@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>

On (26/12/02 18:33), Michal Wilczynski wrote:
> lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> than x86_64 has general-purpose registers, and tests for an external
> dictionary on every candidate, even when none is loaded. On the 4K
> pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> replaces.
> 
> Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> up the hash chain search without a dictionary": input without a
> dictionary gets its own copy of the search, without the external
> dictionary branch, which checks the maximum match length on pointers
> it already holds. Output is unchanged.
> 
> The pull request is not merged yet. If upstream changes it, this patch
> follows; once a release has it, the next re-sync replaces this patch.
> Note the change in lz4_deps.h's description of upstream/.
> 
> Link: https://github.com/lz4/lz4/pull/2216

Worth noting that this and next PRs are not merged upstream yet,
as far as I can tell.  Do we want to wait until they are merged?
