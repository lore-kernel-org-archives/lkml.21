Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219797;
	b=Kxhf4CjvAiRJ5JKouoFml1IVufMu/X/bWMc1AumnZdE53/OJJqdcz5CdSppy8ssIdFNt
	 qbl+88V3T0ys9LzT1AYbhSlIBE7PrcjBH01/T2dFlgk/z9dJXI5A/tlq5Hpc8nVThgC2N
	 U3pEr7i/pZz4cbM7E0+sJo7hNbApPZNJHCLlcxp5uAhNs0GPgqs8LLO4rmiKShZK55+2O
	 uNbunyrHDUQfOkW9Rt0DbhrQjP/aqv+g/H4DlnH8TCm4Pq7Ft9rDJ2A5qG5qudIOUUrHF
	 zvii/Un0ZjCDEilRKFsjI4t1Oow1RP57f1GeaCbBctUYvnZB6/vG8EOzhE4mXjkOkcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cy//C7BHG8TQTNU71RxNYRGPMHSbl8PNXuL4KcqW7IY=;
	b=cJP4S4oJaozDF7wEkDJ3KtIr4yBl+Neej15wZ1/ZHdhJvDpQH5E/fZsqe1xX/xZD2FNg
	 cqyibEfCbUlQoqttvhYUy38wBuQC15jX8Tj30mChecf70UcLz2NPkg3zdUwPqQ5s9zve1
	 uX1BkvIXdypdrI4Bjo5W6ofTW2EkTuNaGG5qLvACvqlCx/60gaebFsJyknTZDk0QACS8F
	 XpKqzcfphakgZmZHvJG4LeBEiGEGobuSquraIAxiFPj3omRJvTVFQKp3cy/5zVAIK1wIh
	 61OAS6kKTY3Jxp75wTy/SmwsxrsHzqvgofYAEui9RgSoaO34/u7HvjO7KeKi5wHN5TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjeXHC6o;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3151606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3151606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjeXHC6o
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f07a960666so25560705ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219796; x=1797824596; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cy//C7BHG8TQTNU71RxNYRGPMHSbl8PNXuL4KcqW7IY=;
        b=TjeXHC6ojagvdOT9toHb+LWXvJJGFDUpUkyZb4DvSps4dCL2ITyG6XNEbTc8qfpy/c
         D6tzZ+y/gIIng7kGX9yIq1I3q0+4+wjaSQjmJImQ/4/Y/Vrc1vVJheCk2oOkEnPljcfr
         uIJ6c3F2BhloZwq//jwEqeUcmkgbUD+onR/3HfO7osAIxuIB3qePU6l+AkomsCNJRWhC
         4i1DX6XOb39b0PLlcbFT5J1Z1J/UocPs7dV1UkjGuU+1vFl/4J+yM47JkLFE3Bu9sw4l
         277IyqGo7Mn2P6OpYzEYBTrstB7rtuesdXBoOWqqw0Ai7ZNEz4Q5KJX9iHIInhLoiyg3
         vEuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219796; x=1797824596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cy//C7BHG8TQTNU71RxNYRGPMHSbl8PNXuL4KcqW7IY=;
        b=ufmBXtD9d+Q6UbZEJy0nc7cge4zlzozA/sr5UDqwQOkbods/yrAdPHPm+PncPkeF0o
         ESc9KmEtt77CzWpKYnMyHoyFFHS/5t6QyR/syLy/us5o/b934Mv6j1U/Rj4fyfqQsxLD
         WB9+HOYKTyRQmq6PkzjE90ckWkcmuBXu1w6MSbI5nV5FFSOtBYUbEYlnrJFXYm1yqyAg
         J3WIdu98yHOMustaUKtkd1lKFkIES8N3u72HDl74dcOj+aew/ejY994ZpwevNLEhl6Cd
         MQOtFSa2ufx6Zg0OxbQOd0n/FHHGwe1ATpdcBi9/PZelRnC6C8NTOZZfzdNjR32Ket8p
         CfqA==
X-Forwarded-Encrypted: i=1; AL+hErGMZvn6Sgy4uZ2FHFvtjrxn8sdMSKDzz4lRNT2J+05ApiiTGqpZQutjYHDgcIRR8ZNy33IdtG0sli0QLnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYiOfVeJ4K+kqEJXEMgXsiOq7UehXZkIUUFzTs7vMD9wLbefF9
	C/cjuhJHIuj0bkHHIXWjZdERuRkFaIwTpJ1uo26pkAMYYVOvlz5qjsHD
X-Gm-Gg: AZFdTZeI+0LLLgIh5slOBUB/30Icv/gy/v+sQc8+t9ugPqzJW5xtDZQHZqNrl0Drchc
	ZVrGW9B58kMpHicxHUWGeTJ6bYiGFX3AXyWYeeUXP+xVLvSEZdUwixzi/PI1yUtBxICyqt84CD1
	fx49kkk3krsRWlbWSboFB3TAF6OcW6zCEPzKV67mzYrajhMbPRL7SqF65cXQlX7cvphmZ3K2cO4
	VB2ONtta6yu8rqi0sGthnqZXsWytF8wt+oXGbOKyN5KcK51EtACin1cpBiAt4H+vFAFnFfVrpHl
	NskPzX7fPAM5Z4B07z8SND/x9YYJ6Wr5QztQqwoId2bDwUoPEIwQwoRg6lHvT8Jt+hgePruR0j6
	L6UeLBcuUrl7KxNC/9LSxK2E0lt1RzsQClxZ9POOX/R4vdU/GH4bgYOnBQf6RnVlAw5WNYabGMf
	vmG98Y5oFKz1HKlceNzAun5/OvUBkK2ycxbWoa6GlgUq8Onjf7yU9NwpVVRHVV+Bwcb5sFINT4x
	fkEIzQVEPOJeExPOBVdrrPB+VkVQD0pxphCwIIgJEM372cn/IlxLJBdncckS/gwynvAIUeP6K1p
	kql/CFD1BhLxbuBeHJ/IXoMywpJCAXKij3rJOVeD2OFO+PSuehmQR0azoqbXE3D/Og==
X-Received: by 2002:a17:903:18a:b0:2ed:118e:7fa3 with SMTP id d9443c01a7336-2f4a92d7b88mr40666755ad.39.1797219795928;
        Sun, 13 Dec 2026 19:43:15 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm28333615ad.16.2026.12.13.19.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:43:15 -0800 (PST)
Date: Mon, 14 Dec 2026 11:43:09 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: kernel test robot <lkp@intel.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Linux Memory Management List <linux-mm@kvack.org>
Subject: Re: mm/khugepaged.c:735:52: sparse: sparse: cast truncates bits from
 constant value (80000000000000 becomes 0)
Message-ID: <1dfdbf43-2081-4b55-baba-644c39c89e7d@gmail.com>
References: <20261213110650.vnxiuV7u-lkp@intel.com>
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
In-Reply-To: <20261213110650.vnxiuV7u-lkp@intel.com>

On Sun, Dec 13, 2026 at 11:07:57AM +0100, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   09a36f3815fa2b8b490d085bd52abe1817fe9b25
> commit: 9ee6e52616a3231a34236220fb901675fda40291 mm: move drivers/char/mem.c to mm/char-mem.c
> date:   9 weeks ago
> config: arm-randconfig-r2304-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213110650.vnxiuV7u-lkp@intel.com/config)
> compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
> sparse: v0.6.5-rc1-360-g56b9aef7
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213110650.vnxiuV7u-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 9ee6e52616a3 ("mm: move drivers/char/mem.c to mm/char-mem.c")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261213110650.vnxiuV7u-lkp@intel.com/
>
> sparse warnings: (new ones prefixed by >>)
> >> mm/khugepaged.c:735:52: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)
>    mm/khugepaged.c:1738:52: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)
>
> vim +735 mm/khugepaged.c
>
> [...]
>
> :::::: The code at line 735 was first introduced by commit
> :::::: 05620419776ab07f1d057bdca5be846f263df1fd mm: khugepaged: skip lazy-free folios

I can stably reproduce this issue locally.

It was introduced by commit f2950706871c ("ARM: 8108/1: mm: Introduce
{pte,pmd}_isset and {pte,pmd}_isclear"); LKP points to 9ee6e52616a3 only
because that commit modified mm/Makefile and triggered a full sparse
scan of mm/, while 05620419776a just is the commit that first introduced
pte_dirty() in mm/khugepaged.c.

I have submitted a fix patch to fix it, as follows:

https://lore.kernel.org/linux-mm/20261214033359.1231222-1-vernon2gm@gmail.com/

--
Cheers,
Vernon
