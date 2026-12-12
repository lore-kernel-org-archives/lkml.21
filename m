Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098142;
	b=hmPHkT8L29BkMMMX4M1DQV51WZrWoRwyb71u4JmMo/qtHBZDnEXE0aKQ1+kKkLu3rUWb
	 jtjhkPUo9DGLNPf0wd051U2/hsF72Vbbeypzeyzp4AmZaU3ORde7DEnaC6/51zx/d9Ljt
	 FPWKX/KLStkhe0SrKlJAcF8jbJ4KijD4O/EkNcAIeRLVFPPrh/b/9k1QKNK2PSFaxhQqG
	 ycVDn7RA9GPsZrJApaUoSxLiC5MTgM3CZRq/4zNhWBskJfjfAdTpNhyLXOH4SJRcLqDjX
	 8BXPdsu7Y3IJ7b/TaiNz9jvG8w8JNvA61nro6v+a7NNbokEyjiwAxjVrrWzj0nt2b2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=28D3elyyTYg6ErG0Azb6kBw6Rcdi39tFnRewzin3xuE=;
	b=2ZstGvlIWqi9Cw123ebKnR6pSsAzlPBmHXg+n/TT73z4vrgwV414f0S1+JMUh41eFwU7
	 mjqV/OUAXR4ZBcG0aJtwx+T+eZg2v8BVArofFlS+W1avsiC+bSFNss0nPmBQJfsoKMQOE
	 KBh5Hs60DbcyT4r4saNSc9UreXCltv91CZoVYYh50rJy/M448DfNSa+kYNrJrw/lPQcPV
	 GRmrMAT4McTrTjiAHGrsaiSXrfFgSLoxSfFdYHSdUcMu608HE8DGDeHyxHPa5+q6/WhqF
	 lYk57My8jbi0d5z8ZsJ//1nCC+MySlLT0mr+dNnlheFoSENWLKb6W9pjQKeE2MeeMAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oKlOLPfw;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4F9606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB4F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oKlOLPfw
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386d1859e1cso1528446eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1797098141; x=1797702941; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=28D3elyyTYg6ErG0Azb6kBw6Rcdi39tFnRewzin3xuE=;
        b=oKlOLPfwy6fNvfEP/CNKRmkUgP14kLGuxRI6VvLVSBlA8gWLZ+Dr1szHMr2Jri37ZQ
         kfh7i3PB3BDHnmXeOgoOltayB/25rrZBQcoLu4w4FnZ7HWRV/CFilzlP3GpBNCEYZygD
         EvqAu7nWHSE0qZM0I3b9XQKp8Mr3RN4+TlanP0GvjJwfxIsuELzhv3UpYk8zykC7/0hN
         r2aZlGLySqjIDU5ui3KBJ3KMsz/1a6YSRf8sc8tn4T7L2M9VExrSZNAwWB18P7qXW7Wa
         ut3FZX0+Is11vHt/3l+1xDG2VOwKCunDPoh/vjh0caiYxq8VcwAUhlyAzRdwyUVgeevq
         Tprg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098141; x=1797702941;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28D3elyyTYg6ErG0Azb6kBw6Rcdi39tFnRewzin3xuE=;
        b=pGgTComonHRgUU4pSlMNiiEETiSvyONYWL/nhuNNzNhzwaTujfSvn3BPchTTD87jKS
         8BVs3hQe4T0EKB+saXtjnvmmYH1izdYw090MIkefoGWUK+M6XQdgDe6yeHyvFTHPnQtS
         ef3yV8j/eR6wYpCICqcXFAWokEkNbvf2N32NWU5D1hq1XmrOyEK6xKHzZybkHZnIGaG9
         +ANNhTPSS9PJIekk0VEkdbre1P6PkjeaAfB9jiNkFRhyPbWjr3GizqX3/W4GMjlUjryK
         jcbbw9ME0FGaUdfWjgE5SPEGnUT5cogOdswznvID/KEzbJTooebMdwcOvb+F7v5ZY2b2
         /puw==
X-Forwarded-Encrypted: i=1; AL+hErHVrygvnoWm4c0+zLmuQ4du3snGWSGi88i8/b0nQRWgK+jb1HGbupT45iE7vcAnrAVdDk4EUncaoTUNNmQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zx77PUVm8RA8nWzUaC9kbolJEKnxKEEeu3MoNQJ4KajtjjCf9
	PzyZk2OlT6B4jOiBi7sVB2gPKSESm10BP8fuc+xx/0tL1EIwilK80Vlnwc4V0FYYHCA=
X-Gm-Gg: AZFdTZd+FEnqfOuocQn6+5GwCaGdENG5hHghEjjd8BXoUlqS+lhK1UjCh/ATp1X6IJq
	tHkP0r1vQILgFfRbipMGw0suwRM5w0RUpI+GpGc9EIJO2oG4OA8prnx3hdnyRLjqdxIJWkwe92n
	/8FTaV0GiolqJU91JwHu3eWQ4nPtsBZ26zHRnYuZQXwIXOuudVHkA49nJtbvyVZQ+VeCxOlNxr3
	Pny28DQ0hRyt9dQyyytiUkxfwwE9dNnK3HpsHg0Ycueb6idwyYwj2Tsl1EKW3WBAwBCQr3CcU3/
	FnwXGSIPWRW/a8fupMcVAdxzTS6liUy2I58mBTN672dZpM1tfX54EkMb3ztifhIz1nFC18iouFC
	GEBXKmIY41PPp3a5QtdNbiV/koBJC97VE35u6lVY24TdbnrHl6XUqMONCaIH6pK0BZRPyqJLSmQ
	VAUsNASy0dRIanQR1SRJVABlAwygKj0u6VL+mhL6n+uwonISILxkhG6yC3nfalTyo23ZNtkzjsY
	/435w26BOxa8a9WZdj6q+4taO56ZVd3N9bXsLAExYqIG2A1+aNxXuYpaCQWa1D5WSEyLydd87jT
	lydnwNK5jUrxpJOXu7jxjzep8VwKjZVLorMKevHunYEu5IG35Ku5kREPVEGExRutM51jMgHpBiY
	sCR+wHZ5I/FyvewTV5JV+psVe3I98XDQj89pB+xo=
X-Received: by 2002:a05:7301:1924:b0:36a:79cd:12df with SMTP id 5a478bee46e88-389f4c6114cmr3785122eec.9.1797098140969;
        Sat, 12 Dec 2026 09:55:40 -0800 (PST)
Received: from MacBook-Air-4.local (c-73-222-201-58.hsd1.ca.comcast.net. [73.222.201.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm16021734eec.6.2026.12.12.09.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:55:40 -0800 (PST)
Date: Sat, 12 Dec 2026 09:55:37 -0800
From: Joe Damato <joe@dama.to>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Martin Leitner-Ankerl <martin.ankerl@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Andi Kleen <ak@linux.intel.com>,
	Youling Tang <youling.tang@linux.dev>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, Youling Tang <tangyouling@kylinos.cn>,
	Nikolay Borisov <nik.borisov@suse.com>
Subject: Re: [PATCH] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
Message-ID: <ax2KmZ9voUl78HoV@MacBook-Air-4.local>
References: <20261103060658.696994-1-martin.ankerl@gmail.com>
 <20261211225639.GA2970893@ax162>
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
In-Reply-To: <20261211225639.GA2970893@ax162>

On Fri, Dec 11, 2026 at 03:56:39PM -0700, Nathan Chancellor wrote:
> On Tue, Nov 03, 2026 at 07:06:20AM +0100, Martin Leitner-Ankerl wrote:
> > x86-64 does not define ARCH_HAS_PREFETCH, so prefetch() from
> > <linux/prefetch.h> is just __builtin_prefetch(). The kernel builds with
> > -mno-sse, and clang then drops __builtin_prefetch() without a warning,
> 
> This is now resolved in tip of tree LLVM (should ship in LLVM 24):
> 
>   https://github.com/llvm/llvm-project/commit/9682f1ea33e3f15c40b0405d03c7571465505ac1

Thanks, this is great to see!
 
> I think we can just apply this workaround under a
> 
>   CONFIG_CLANG_VERSION < 240000
> 
> conditional now, which would address Andi's concern of regressing GCC
> and give us a deadline for cleaning this up at some point.

Yea this makes sense to me.

> I think Joe's provided analysis could be included in the commit message
> with attribution to show how this improves the NIC receive paths, which
> is further justification that this is worth working around.

Sounds good to me. I am also collecting production data (the XDP data I posted
was from a synthetic test with controlled packet rates) and the prod data is
still pretty early but looks very promising.

Martin: Are you comfortable making the changes Nathan suggested and sending a
v2?

If not, please let me know and I'd be happy to send a patch addressing
both Nathan's and Andi's comments and include my test and production
measurements as a justification. I'd of course credit you and add you as
Suggested-by / Co-developed-by if I submit something.

Let me know what you prefer.
