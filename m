Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781858;
	b=VrRkycZeWnE2E4uGIaCzXgdzlSA/uIjvGLzFhMVyKD6qKQSDi+VQHJz0yVqy8W3kEtOt
	 7WSiVIHWwperP1eeUCoAxm4zrzvVDXmHpyWHy6PJeZfjZVNPoxsApxpp7yNp3HmdmaqyK
	 UYLv+vRKdybCGBpbXSlG2OPu5tB7D0hthHL/ISZ+v6PdeZkPmY/GNGW6ipExSH5Mal4Ef
	 K/3w2lDFUohwl1P55ekW8UnPg1zQT/D3BOXmgATlFa9XYknp4AN8fSj0iuKQ3kF1znECv
	 TNUE2rOU5Oe5/50HmN0JyNjKG7GCNg3GKoghMDcMqI+Y1ytDNR+jGZCwkwpmHwyGmxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781858;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=paR2Y1nmRWjWjCdIRbv26gvIDl2BC7UPKVT4Nf8cJaA=;
	b=Iwect41pmPMWST+EFep9dpDyWOf8VDc9Sy1mP6oYGFdBUuy20HnWH1j39UpCYToVOAFA
	 B5pthx4Ef8+WHzIvf2Q9oDIIIFo6RWaQPoWcqRs1GNtkT0dXjBlyKF5b7NnOxDuA+D8RL
	 U1GBWJ1DZo5s/wjajnTfmarU2IX+HjVUzOoeOQpuaPnagR/+6nXFfbZ1IXDX3kBWcSFDA
	 thwKnJMvqR6IdKBiN4YU5+UGLQDW1Di0cE30CekzJ7rTP0CzsMdstDIvkSjwKPWv9fMFC
	 cJ2IuPsFadjLnj7A5lY63otsK4EZRPAgbqUTXS5QDDFnaUW+gozquN3n50hJTUWEdoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mjLgC8EL;
	arc=none smtp.remote-ip=91.218.175.41
Received: from mta0.migadu.com (out-41.mta0.migadu.com [91.218.175.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D41A606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D41A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mjLgC8EL
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=W2YFb/hBE8xSYVJHcfITfOr2IpS+C1BUM0XFQzVfves=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796781855; v=1; x=1797386655;
 b=mjLgC8EL5A2LGz4XleNjQ9xnPT54NsVrCGx/ffDruI+MdyjMxMy8rR53nNUBey4ChZUDtLgV
 yEMvVkmBXlTyOhspj78utebkRvAEmEyZB0TqX2cfN0She8pCjcfvJYSZErFEedgugNzxcRoe/12
 eiBLLD7LJYRxZmvNXWrNmi1E=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id baaf88e60cbb2de9;
	Wed, 09 Dec 2026 02:04:15 +0000
X-Mizu-Trace-ID: baaf88e60cbb2de9
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 10:04:02 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] x86/crash: Reserve crashkernel=size@offset at
 1M-aligned offsets again
Message-ID: <axi3EnKv1hFL4aIt@fedora>
References: <cover.1796675686.git.chris@chrisdown.name>
 <6bb98c3aebf7c7fe676f688283f05a595ee3ebea.1796675686.git.chris@chrisdown.name>
 <axddnIkRAqLNROH-@fedora>
 <axh4x0v09kkbZT4C@chrisdown.name>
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
In-Reply-To: <axh4x0v09kkbZT4C@chrisdown.name>

On 12/08/26 at 04:38pm, Chris Down wrote:
> Hi Baoquan,
> 
> Baoquan He writes:
> >Wondering if above paragraph should be put into cover letter or
> >somewhere else.
> 
> Sure, I'll move it to the cover letter in v3.
> 
> >The patch is good though, it adds back a corner case of the fixed base
> >behaviour. I am also thinking if only patch 2 is good enough to unify
> >the behaviour on all ARCH-es, but not specialize one on x86_64. Anyway,
> >I don't oppose patch 1, and will see if there's convincing reason added
> >to make it necessary.
> 
> The main reason is that it's a regression for x86 users. Up to v6.6,
> x86's reserve_crashkernel() asked memblock for 1M alignment when given an
> offset, and only used CRASH_ALIGN when it searched for a region itself.
> So a command line like crashkernel=256M@1000M that worked for years stops
> reserving anything once the machine moves past v6.6. With only patch 2
> they would at least be told why, but they'd still have to go and change
> their config.

OK, I remember I intended to make the change because I wanted to unify
the bahaviour on all ARCH-es, further to simplify code. As you can see
there are a lot of cases handling mixed with different arch specific
handling about crashkernel reserving and kernel loading.

I am fine if people complain about it and change it back. It makes more
sense if it's met in practice because several years has passed,
I haven't heard any complaint about it until now. Anyway, I will ack
your v3 becasue the change seems few.

> 
> arm64, riscv and loongarch already used their CRASH_ALIGN for an explicit
> offset before they moved to the generic code, so x86 is the only one
> where the conversion changed which offsets are accepted. In that sense
> patch 1 keeps each architecture where it was, rather than giving x86
> something special. As far as I can see the 16M for an explicit offset
> wasn't discussed when x86 was converted, but please do tell me if there's
> context I'm missing here.
> 
> I'll put this in the commit message for v3.
> 
> Thanks!
> 
> Chris
