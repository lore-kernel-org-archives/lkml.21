Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693699;
	b=1HMemvUVP/0vk01zjWahvUnrDnvMhM6jmll2LdZZodZW1+CH/EzGOUzkRdaK72cv1fpp
	 aCM9WC9K6uvuRwEndhMpERpzh+PsrLLWGl3erIYWxAvpsZkPzwl7atKyVrEMAOuxWNVGz
	 6fN9Mb3HrzgDbnajn0Ww0L+4Jk0kBFnqqT7et59UeuqNxwhvACZRI2GfiJor5q/jpF8aT
	 ox13hJOnOIk4hMAND1Xgx5LAzuj7viQXYjuBrZKFHQ4dLuiP7pQl9WwiPtQboJIkc6Rvy
	 RKAxqu3gOXeSH+wmt1GtsXGrq2z98HuJrUtH72/38+WL0jz0+UQKbEfcoddJsALLxlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693699;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ADbJgkl7sR5SSc/jhceDdJqAxjIJCYsN42aRFZizgp8=;
	b=kGjPyU52grkJvG2m3jvpx9KGTAKD7HDlomO+U/1VHvZw+jwm+SictV1/JrfkebpvabLO
	 hwsrj5HO0oGvogw4p5+HH15tJ4JFMHVk5fbn8T2OnRq5H30/1Y/mfDc6kz25T94Ads4kH
	 j/Upa+vA6HkeAFM+/8l3ZUH/+JlqoLZyNBO43XB2ubkpZPNZjMjVmchHcQmUo5bQlIhmP
	 DRZXtqL8maD+Jw1Q0i86hz/eqV81vzjKCbTscDFshNXb5fKloGjLlMoEJOYKlgJKjQezv
	 jYRqrevJJoIXhPO01Gz7XTYVd9EIMNKaDg/BZd8/Fo88cA/6k5wIri/KxuGwgNXN4+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sBcurVI+;
	arc=none smtp.remote-ip=91.218.175.120
Received: from mta0.migadu.com (out-120.mta0.migadu.com [91.218.175.120])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64580606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64580606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sBcurVI+
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fMOW71Y3v6hSm7RCtI4owosD97fpsJaoFJ471FWV+O8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796693696; v=1; x=1797298496;
 b=sBcurVI+qhFYQTy3xHmm+i5GgscgqrXrM5FtrY7dUxrZLZVz0KRHJEDxFwUFGr5ulSMBA7aJ
 /Fg/tjL7fJP1GIYEW+HG5gvzedc8dgjvlN1qBWP0cYiSxZew7Zt7MjgkqGZfkVhP1qyTW9vbq+u
 1b/Fnu67bpinOjSok7ThwnoI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 0cc29c44e3fe0f2c;
	Tue, 08 Dec 2026 01:34:56 +0000
X-Mizu-Trace-ID: 0cc29c44e3fe0f2c
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 09:34:43 +0800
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
Subject: Re: [PATCH v2 2/3] crash: Don't report a misaligned crashkernel
 offset as memory in use
Message-ID: <axdes7eMVnwwV0kk@fedora>
References: <cover.1796675686.git.chris@chrisdown.name>
 <aee3971352153a06f24f3c650a1d81d3c8ddec8d.1796675686.git.chris@chrisdown.name>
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
In-Reply-To: <aee3971352153a06f24f3c650a1d81d3c8ddec8d.1796675686.git.chris@chrisdown.name>

On 12/07/26 at 12:35pm, Chris Down wrote:
> When the offset in crashkernel=size@offset isn't aligned the way the
> architecture requires, reserve_crashkernel_generic() can't reserve
> anything. Rather unhelpfully, it then prints the following:
> 
>     crashkernel reservation failed - memory is in use.
> 
> But that is codswallop, the problem is that it's not aligned, not that
              ~~~~~~~~~
Please also take care of non-native native english speaker, I am sure
they need look it up.

> the memory is in use.
> 
> To fix this, let's check the offset's alignment before trying to
> reserve anything, and tell the user what it must be aligned to. With
> this applied, crashkernel=256M@1000500K on x86 gives:
> 
>     crashkernel reservation failed - offset 0x3d10d000 is not aligned to 0x100000.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  kernel/crash_reserve.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
> index d3364242e3a9..817cfe6b7d93 100644
> --- a/kernel/crash_reserve.c
> +++ b/kernel/crash_reserve.c
> @@ -400,6 +400,11 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
>  	if (crash_base) {
>  		fixed_base = true;
>  		align = CRASH_FIXED_BASE_ALIGN;
> +		if (!IS_ALIGNED(crash_base, align)) {
> +			pr_warn("crashkernel reservation failed - offset 0x%llx is not aligned to 0x%llx.\n",
> +				crash_base, align);
> +			return;

This is a good one to improve, thanks.

Acked-by: Baoquan He <baoquan.he@linux.dev>

> +		}
>  		search_base = crash_base;
>  		search_end = crash_base + crash_size;
>  	} else if (high) {
> -- 
> 2.56.1
> 
