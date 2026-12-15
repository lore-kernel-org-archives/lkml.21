Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374469;
	b=z+poNxpvLR5Rg6zObB6SwCYl7NB4PWaSGvU/ykmymM93emRtPg28hV/2i3RQusiRu2Mg
	 IvENl337jPo9a93q2OUHFfHsy//hgf/QbZewNerVh/Fgp6ULjKpRGdcSmMofc++E9fML7
	 hXAxpuNHxTt/dXu/9eSWchYwKHqPed46Y9PhtK49ujtkxwdF9lZ3ByrfPV4EUtb+5NgQx
	 vW/4KbP/xZsMc2qpKu44HOFbQJDqXiGREFO2RRByWa3I9/gXERbdlvQMukhD2RMA95dxf
	 5loEWxonYj+w37YmIsjb9gQ2u3I//4aEgvYaoKJpB2liR49ssD6iFm1HEGfIq0yGM/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374469;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nW5KFcl++cZbSAieyCv38Nm7+Val52UY+JXW/bL9Wt8=;
	b=STpR8uVSJLHpTHXsHOixYohKi7Fye+iA7gKKwapeV8FqmPOycE5V2AR8CfjO4WuyT9PY
	 xzjbtNJWWZN6Z2U47byY0XFryTbS9p+XyrqYo2sGDHwf3zBI1leXiHSpRali9Yi6FURNX
	 byBcEsOm++vnmUKfO8eFKUzpmK8EywcwyvoLnPvnyicczbVOHM5JA0VT7MnoFeK1XDTYm
	 s6p2RICHrrrl5NKdIw5UZ8rOyN6VH0mPtJ2PImdxPJhA3DNVWziZe0n/149Wty/SPyRwj
	 Wkjn65e4XlU+zHOpb9uXbKhcF2spP6064b4vImNuCo5UViQm22xQCvSqQxtOcHY3acw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eu31VQzm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA4C606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eu31VQzm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 429C31F0156E;
	Tue, 15 Dec 2026 22:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374468;
	bh=nW5KFcl++cZbSAieyCv38Nm7+Val52UY+JXW/bL9Wt8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eu31VQzm9LlWN8Xo43FoeZq+BeEfSfXo32QqK26FmMbHXOoJTcTsb17W+K3zFUq5p
	 nvJpYWH7phL4GCYmR4dziedkwQzu6jK/ATK3tpog/5MyAtX245U++7pFFksgs5oPMM
	 +Q8rUBydGvuIHBAe4T9/GiVND5CygQON6An6Z0KltwoNiydCY6k3BW62ZzEYY6MhXP
	 kYwNrWOSnVNtpDHxrJHkvqIkVzBRpOAS1e+rb6WKAocnfVQ1ee60AH1MRngZpekOyz
	 ht5y+SuBqapEgUjPCHOqzpda0vjNIleI7mJVfzZJ1nSnXWU2AKoTwhzNecicsVgV6P
	 giD0Gi4IRgzGw==
Date: Tue, 15 Dec 2026 22:41:06 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: x86@kernel.org, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Kan Liang <kan.liang@linux.intel.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jiaming Zhang <r772577952@gmail.com>
Subject: Re: [PATCH 0/4] x86/fpu: Complete the removal of cpu_has_xfeatures()
Message-ID: <20261215224106.GA3719339@google.com>
References: <20261206051225.298193-1-ebiggers@kernel.org>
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
In-Reply-To: <20261206051225.298193-1-ebiggers@kernel.org>

On Sat, Dec 05, 2026 at 09:12:21PM -0800, Eric Biggers wrote:
> This series completes the removal of cpu_has_xfeatures(), which was
> originally attempted in
> https://lore.kernel.org/all/20260901145740.42337-1-ebiggers@kernel.org/
> but the actual removal was delayed because a new caller appeared.
> Patches 1-3 address that new caller, then patch 4 removes
> cpu_has_xfeatures().
> 
> Patch 1 also happens to fix the get_xsave_addr() warning reported by
> Jiaming Zhang.  (I know it's debatable whether it's really a "bug", as
> it requires a buggy CPU or hypervisor.  I'll let the x86 maintainers
> decide whether they want to add Fixes and Cc stable to patch 1.)
> 
> This applies to next-20261204.
> 
> Eric Biggers (4):
>   x86/fpu: Check for missing CET_USER xstate component
>   x86/fpu: Check for missing APX xstate component
>   perf/x86/intel: Remove redundant cpu_has_xfeatures() checks
>   x86/fpu: Remove cpu_has_xfeatures()

Can the x86 maintainers consider applying this?  Thanks.

- Eric
