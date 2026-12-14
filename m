Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797277829;
	b=aarHHxlOPCionEmdZWHuTre2BsoNcsePfYRst8txeiHVMOJ6mp0qoqF+9sqLMOqqs2nj
	 MtWMH2NBvTyLZ0EX2VGFhRzRqDG3Xr6/2muwObNE5beOrDNK4q0hgEYVVUm7/sZqmO7UF
	 bOxm/TfbS5ip+dBPAbhAIbliSR4U+fiw1QCx0a9F31GjEzAWfS+dk7rO2jLGDN3drkVe+
	 OQau6MlCHUnBMqa6nkEgNDAUCCrwwwuO61mZ2OE1hI2DqDZ5MPBtdrK6YR4M+vQijbGL1
	 mAB2jZL+SOGv95bPtz9PQ2AcwBqNoMSpXWKOws5BdzQIN2X0bFl4ms9+H69YUbY5/WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ATMDWR6CaBPLnzFvgwFxpVzhJkPGhH7weaUUqP6OPtU=;
	b=DnsM1PiEHgdCqrTjenPtHFCfhz7UqPb1kpBVVCPb6MwwQwZUF+QmDdOIE621+YUuA64+
	 AuJhTNzCvfVRL4ihVCDUCItXuRhDPG+3AuVHRXGwF7h6eQnKDTSkWoI+019QndFm3jOWI
	 /ZAm+B8cdG1NKM9POCoawxyMte9lkaBCRNExUDvKt0t3Zk/MXqJSmIAhZciqfKhg07lWe
	 dBgwNGqc7dYhEvoS2yV7mCxGtoxCRS4nG1WcqTnb7jpqdXaOPznnGzSW0JutMCRDn6jMG
	 eWPumtcz0x9MjQmtTRkKHjhxcJsNG5/nZY7didKSBoXwYnORRP+TcvhXZsqVp6diOdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=V1XnKAES;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C5F606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C5F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=V1XnKAES
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b10d24345dso33685217b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:50:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797277828; cv=none;
        d=google.com; s=arc-20260327;
        b=b+oAVDuWj+/ePbpompIRR5IaF00LkKg5GOKj1A2921Y15xird2YH4FghXKUGqNstSj
         oxmyDJM+tF6Iz4VVoleH7yn60wrOOhIxO4rm9EqflVfdRxxTFdWpPjGB4fth2cqRTlfX
         G3u+Oz2neaQIZFIriMK8PrZSIz+r9w4tvwgPH2IxKW2zhIpqFaPCbVvGpGpeP5cpWu9t
         0X1+wE6ZhMnAOCXIDPmHswMW5r2K5SZJwDi/S0ZXI7lL58+VOdobX67QkngqxQHmHaDB
         CiInxcegOvoUEzkApxI2t4eAFOyDy7EU7zke5P93sIOckuxv858ikgcW1sEGQQIUAJUT
         XpaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ATMDWR6CaBPLnzFvgwFxpVzhJkPGhH7weaUUqP6OPtU=;
        fh=xKQ3JamlOD54b1hbZ4lZthgw9JPDFGYY/ExJGguIg1U=;
        b=ge5eGAd/Uu3AaYUgmEdniUfS2utE38STd66BEPq0wYqsyZIA8yxLNXfRmXZnJzX4jz
         yuhHusXUuBsTyk+Yb/YRdXtQ07w19egVVgfRf4hbUQRxvyWSoEbkLPHKTzlIrLKz0OmI
         K+j1tGd5udMdDVvro4gXheo3qBYZd9wqfCaDk6p6v0lzErnk/tdMn/tDBEKj0fJZ617t
         eJ1xzh8ZPhRd1auWfQeE2zPqHbvm80NfDcfs/tRtk6ZRoGKnmrGVdO4RmH8kmLAnOD1b
         eGKf12BzM/PZYaJw2BSz/w4w69DvVuhKRNfBSgfroeMYPwNfw6pGF7J09DmWz7NAYtV+
         loVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1797277828; x=1797882628; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ATMDWR6CaBPLnzFvgwFxpVzhJkPGhH7weaUUqP6OPtU=;
        b=V1XnKAESBaCl8V5GcVME951xBAO5jWYTEG1DoiXMtqJWhzItG3i0tkfbpRpprKWWL/
         NxUBtM6srLy2UI9V8Ckl6fZG7LNuF6SfJzOmNZZEH2Bv9w1m6iPc39YjKqNexTO5fYJN
         2OGL2pLcjQ9/ukFg/eEZJKkyBaDez29LWE3V0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277828; x=1797882628;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ATMDWR6CaBPLnzFvgwFxpVzhJkPGhH7weaUUqP6OPtU=;
        b=Wqb7p32dtVEWAch5wK/L8d7TpF8cynmI76+4Lu78G2XqRg4aMl9cyRrIomNjZcjHUv
         woGs48BQXvkRv9K8PGWEMWqNAAqWuIqDpkeYK1/2xZtgS96SMq/HyCZWZLURAZ+Hi0R5
         bEH2sakF2SLGkKPcRtdRGbSXAzdz9LqB+wJLTToYdMBi0+ee7KNT/JBxiK3X2CwM61Dn
         JCP+wsjTTPTt1iwCy8CbP0M89F04jcTA9cy1ztZldsxD2qVKKSEGuJRFP7WxgDsJFp70
         O/KqlndFLyine1OKoKlNYY9LnxP/ayTsfVu+rhOGsfAcLKkTF8fB34ObNtGFs1WQy4er
         ZDzw==
X-Forwarded-Encrypted: i=1; AL+hErFMcmfQDw+LNouCMhZQBRZA8CsxhKT6xKkh46TyQKJSmEakIdAwzx5wjY0W7urSU1o7MfScOiuXv/a0DHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7+sErfa8+Kqn4xRnI/JzF+fArM/gBoTsUSM9v4q7QkjCPdSDb
	Ej4SbKRdefHx/ihG5OiSr84ejJHjRFs9+D4DdB7XSqsF82dfYTterkHzqwqg0CjvUtlDNmlMEN2
	f1yQQZv8AkhyRHYBHkFIzbgg1PyQw70FnsJ7vh4YSMg==
X-Gm-Gg: AZFdTZfpLmcEvKhaIxa4cnC5xJtUQNgpzWNoDEElgr+2aWnc/nwkJ6qDile+30SjMgT
	Da4+Tdln3EVLitsnDtui9ewahlIDjEod8bAKPslf9A9+Tj4dZP0axtA5DtYcpDVklno5/s+M0Z5
	zF4aHHQ1m+eGnXUSHp9E/xLBlurW3pvAFnisa/2yzk5lwNJSIr7NHMppnDQUkmfxme/YGz5yUI7
	kNM5P47V8EJLftbSC7Q2aTylDDGkPWWYmAfI1Uz8kaUdRwakNrcI1fLNRxQJDHUQY/3OukWxRxt
	pFfHh7bN8MGFTwE8UNOYkCiPNLEEIgGUU88WoCaiMKSBWysH8Vf6rDGhS3ALSVZct7hgA3cagVI
	yzqCLOKOR2C5iWZzrLEPnc8IpbNoN0+RLgie+upYxql/SAXqnSvxdOVkTI9U9HWMjHvqDrqI=
X-Received: by 2002:a05:690e:4785:20b0:67d:a4e2:eccd with SMTP id
 956f58d0204a3-68067e47beemr2072968d50.101.1797277827927; Mon, 14 Dec 2026
 11:50:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com> <20261214182919.602130-14-irogers@google.com>
In-Reply-To: <20261214182919.602130-14-irogers@google.com>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Mon, 14 Dec 2026 11:50:11 -0800
X-Gm-Features: Aa3M54rwe4IfxvdNh-XFibLpUrNl2qU9ttWhLNSZwkdCdDIviDhsClR4JcZyzcc
Message-ID: <CA+w=M=Qypn3dR_8CbeNpVZdDgDpBBpvxtyPuTJTL4-Sxfpx1zg@mail.gmail.com>
Subject: Re: [PATCH v13 13/15] perf symbol: Cache and validate symtab file
 when loading lazy names
To: Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ian,

On Mon, Dec 14, 2026 at 10:29 AM Ian Rogers wrote:
> dso__load_symbol_names() previously rebuilt the path via
> dso__get_filename() and called open(filename, O_RDONLY | O_CLOEXEC) on
> every lazy symbol lookup without verifying that the reopened file still
> matched the ELF binary opened by symsrc__init().

Thanks for v13 and for dropping lazy-by-default. I ran the perf script
workload on the 338 MiB binary again, since you asked about the pread64
count. Here are base, v13, and Namhyung's v4 DSO data cache series [1],
all with --lazy-load-symbols:

                    base         v13          Namhyung v4
  time              1.9-2.2 s    0.78 s       2.0-2.2 s
  max RSS           182 MiB      170 MiB      182 MiB
  openat            1,223        3,686        52
  pread64           891,775      2,444        891,182

Output is identical across all three and matches eager. Eager RSS is
unchanged at 332 MiB.

The big win is 14/15. Nearly all of those preads came from the alias
pass. Keeping duplicate exported symbols lazy while reading the
remaining aliases from the in-memory string tables fixes that and
drops RSS by 12 MiB.

On this workload, though, openat triples from 1,223 to 3,686. 14/15
keeps more exported symbols lazy, so more distinct symbols trigger
lazy lookups. 13/15 doubles the opens per lookup: an O_PATH open
followed by a /proc/self/fd reopen.

13/15 also rewrites the same function as Namhyung's 24/26 ("perf
symbols: Use dso data cache in dso__load_symbol_names()"). His patch
reads through the cached data fd instead of reopening, also avoiding
repeated DEBUGLINK re-parsing. 13/15 does not apply on top of his v4.
14/15 conflicts with his 24/26 too, since 24/26 changed
read_symbol_names() to take a read callback.

In my opinion, the two series complement each other: his 24 removes
the per-lookup opens and your 14 removes the alias-pass preads. Would
it make sense to drop 13 (perhaps keeping the is_regular_file() chroot
fix) and rebase 14 on his series? If you still want the FIFO/symlink
check, the data cache open might be a good place for it, since it would
run once per open and cover the other data cache users as well.

I'd also second the procfs point raised earlier: without procfs
mounted, the /proc/self/fd reopen fails and lazy names show up as
[unknown]. Perhaps dso__can_reopen_symtab() could return false when
procfs__mountpoint() is NULL, so perf falls back to eager loading.

[1] https://lore.kernel.org/linux-perf-users/20261214000421.407395-1-namhyung@kernel.org/

Thanks
Alireza
