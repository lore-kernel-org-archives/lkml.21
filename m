Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272726;
	b=GeOU/Ax2s4kFsQwTzzTcYwG++NaxeJQdgEmz/dfhdIc/o3On/OT611oUXOcBB2WBiuWg
	 Xg6PpC6Wul49yVzPwX8Y9mzsBArxtlGqiMZRjRXUCH/XcyqwssfcXS7D24a/u4w1ax1m2
	 p9OpDpEA3qpdo79fS7uxmaDMtU/IxwC3qu+PHjQeFEOm6eZow9L6EwVYL/mYs9P+j3aND
	 AsBPBdZ5/w3e4YqssKgLFixFMoIIhzI+mo8FCHHbbVLXeOKcPnq6yWcZ2cNrO7k4Ee0yq
	 JqjblGH7v8dQ5yJmc9Yah18BOT+N2ErmiaPxP+QpthOX5jauv3C9Vn15YiSbAU4rP1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
	b=Rla4J0Va/ikXuLrkx0c692OKTZ9kdfzKeBVQ2JgqTGR6raD1wCmtmjRv8M6E38XhqexH
	 J9PhrLvUT6J1R1Kt1XPz+glcbhKgvCsL2GoaKUhxUNYmrjuBZyOsUDpdwIHrTFCgtsWd0
	 OZ75xiMpY0fmlO+LWFiLx9WuZ9+Zv+MH7waxO8IyjTQxeuY71QAVfnX3acyV0e/Yyn3WS
	 zNAN9JJE9ddY4fZOgQfIMMoKEDGvdtKbZD9ReeO2PIvmVzn12yVSm/6lwNybEd9lJD8Rr
	 K+ug7CF9246WvIb4IoCQzQAalITFt0FBoSy3enV9CdUXHZTQumg5oPZ+r0HFYJG9woA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Djg9Ytvy;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85153606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85153606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Djg9Ytvy
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1a8a56f40so522870a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272726; x=1797877526; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
        b=Djg9YtvyCibzjlpdXaxtdeCc1Ef4IymDDXSg26MgFijbX5zUlqyJzSmDTIJ/wWek+w
         WecHiomGaYN4BiZuXsdONh+yeyzbUO3v5IQgN+W/9FfMTKcgSKi9NbnTv/lLxHbn4uaE
         fekzZOQ2IiKxsXPTcTUt4xmBpR7fHdWvVdVtJ8U0B1c735ScwP5H0R/TYsoxku8FvR+6
         pNIWfR6D0mKE0lXBK4u0p12YGQnZMgwoLBcL5UNUDtPP5/Z6yv0ZOUVQwXzNVd651jW1
         zHQiwegwKCN7AXi7KrD2YykUrqvmNRBnzKww4rmCxoekf4GEn9XnVBZbYsys9JVWzpVK
         GQgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272726; x=1797877526;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
        b=qWhVUZISRrQ59M3nbpPHWEdsSqalRUBs+naHnN54uN4Oc/jyIviZphBKV9bcbwXwpu
         i6avmK+guR8h1HXzKl0YTTofwARp810DyydX0oWf+fz6cXmtTJ2NoCK9Irf7o68Ddy02
         pXNXKqZhpO2PTf9PrLEFzbEr17BlBv27CNTSS7afrdS19AJRJR3U7O02Rrnl5FX0vDE+
         P3P0vk/RSXnGL+3jXkcBj+ggAL6rzHvLyp4cHTFNuG7rjPBqt9EfbnCPOx0DwI+5eKmI
         KKtlNxg61WCvb8qvtRQ58pUCG7cSccKV1+0BILrWH5QIG8/EVSI4bI++9O+mxe+AhwcK
         jEEg==
X-Forwarded-Encrypted: i=1; AL+hErEUxwNnDbvioaMqkDCVTILqHw+I75YWJoDMG+mhuiHOGgJ0qJROKmxHXdwcCQVi7+zth0oQB3KCa9bTPGU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/49VmYKxS3222s9y6RhPNqq9fNrhVyLBgTQOxnyqLwXOdalgJi
	xp9LMpih1wJx362sB5avFoTemM/gf/M6H66zbsFBMTZsNq2DwUPbz2br
X-Gm-Gg: AZFdTZcCckFzgn9B2xlTZM80pHO8atJT62xjEAMBXUlgVVrJMjalLLRROyI2JWQnEyf
	8/SdWbIk3xNJ38MDbKndMY//SuGeCF7czaJKWOxjXnvdBDjLHh4LCO2vxBIDbioPa7q1Ge4Ax20
	uFSMrTaPSPljpXyQhLbIv0zjOFG8NUfuh0B4ofG82Ow0VhLCuetlYH3vks7bNPptRTS4ihB6lqb
	+kHYwXResexeMrJ/3jaAvESOAMKdx8Mvie8p8qcyXN1bcXXLJaclPKw/DW0h/zRO0mwfQGo2/5+
	C3X+ioa1MIinA3TzHWkygmnB1yKWRwxgruYK4M/Kxc5C7HDZkeF+KRq5lIC1dFEWVoQWExg/19T
	GH/CTsF22jUn09Tm2m5Yb+1PHHoaZKEuVAwqVLOgUe1UK4E/aP6AJK7Mrvh9xjlg/ZBVj+DSpHb
	Xr5Sx6wiVZ77EbKe9Fko2r0oYqgtAnwPNLw0Zvf/roWqpDEXl8mexDdKbB0Uj1acYjgQbK9I4+R
	tADAuOQ65nPZqdmOYBj5fQo/14P5DwC9+jJeQBmdAC+9cVRDsJ8ZU283QoMFAC/zxxZwJcLW6Y5
	NnnWQr1+8RZkOrObD7fbi3ZOWuM/U0onUQW3OjaZrfFJ2bXJR/0oro7OnsUKfZqF+OxK+lPXt/m
	iZGitDk3/+cTX9AC4wDoF//zZW5YzuvQ6e9Snu5lVH4jHRDjIzHxUtfPlK+UaeA==
X-Received: by 2002:a05:6a21:2d98:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-42341815de5mr6873212637.43.1797272725864;
        Mon, 14 Dec 2026 10:25:25 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH v2 34/43] mm/damon/lru_sort: Initialise the stub
 access pattern at boot
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156668.65.8932680672245043091.b4-reply@b4>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Ard Biesheuvel <ardb@kernel.org>, 
 bpf@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 Eric Curtin <eric.curtin@docker.com>, 
 Greg Marsden <greg.marsden@oracle.com>, Guo Ren <guoren@kernel.org>, 
 Ivan Ivanov <ivan.ivanov@suse.com>, Kalesh Singh <kaleshsingh@google.com>, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-riscv@lists.infradead.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Miroslav Benes <mbenes@suse.cz>, Matthias Brugger <mbrugger@suse.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
 Ryan Roberts <ryan.roberts@arm.com>, SJ Park <sj@kernel.org>, 
 Vlastimil Babka <vbabka@suse.cz>, Will Deacon <will@kernel.org>
In-Reply-To: <20261201015240.1017259-35-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <20261201015240.1017259-35-ericcurtin17@gmail.com>
X-Mailer: b4 0.16.0

Hi Eric and Ryan,

On Tue, 01 Dec 2026 01:52:06 +0000 Eric Curtin wrote:

> Define the pattern with DEFINE_GLOBAL_PAGE_SIZE_VAR(), which keeps the
> plain initialiser for a fixed page size and otherwise fills it in once
> the page size is known at boot.

The DAMON change looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
