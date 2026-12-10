Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896066;
	b=Ai2fPS/hHO9uhGWtbxRP1qMmuX4XneQY4eFzYB8z7IVAyCOpzMjzSDpd9RD9wHCj5pc+
	 7Jfl7qiocPAzx9em9/T0sRNgEpOFbIJqQnKciAWDls4OO8kM8BI0Z8nul4DdRJWXbeaMF
	 pXEgBKQYs4Y5j9OZtXT1qZkMWh1F3rb3QIad7+fovhZICqCdNb4fepyGpLPrAfsxIGMuC
	 UwZiU6wv4wb3D7idZuyzx2Nq+Cc1Aij1+fwHOhujw/F7LEiOzeAkkN8PvaWFtTcMNEkXI
	 lDsI4T0MuRd0rZ6A/klYzKx2UJDLbZ9nInt75eakCs3eEJeJjCXA/w20vilTNFfPOxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896066;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=l27eegzYWCQbdeoVcCgfFz7gCMRpTDmFKD9irOrtjn4=;
	b=hb8WAbEPzCUBKnefS1V2LyjsMnbsHsZrfiXl5QBVNiMAE7CcJ4EKjUaCVLaGrZl9kU4f
	 lRll8AHCb60gynxMnXKxS2tnLEVzSA6NvIZWe0+wqR6OYkwGvfDfq8Bds+wKS6DDkrOyn
	 RBtYFpltXK3FN9XjPe5Gw004mAt0Ei/LgJU34R0J3j4QW/uRNUFJhxgdpqcyxdNDHHQYF
	 sQ1fJzjIYzoV3ulS0Lx6/1pEINl93aQavmOFwCPtW9GEabh1XYZl4Odh+zEmPFr5WWJD+
	 33IMyCpMUVb4mbnflAAWTHXQVg57vzANbZHYkxnZNLVi7aNE6QtKIPiWjH+fG4jcVNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BjeiVKr3;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88138606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88138606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BjeiVKr3
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4C8101476;
	Thu, 10 Dec 2026 01:47:37 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4F4973F86F;
	Thu, 10 Dec 2026 01:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796896060; bh=u6sXAh9Q4SOcVPUbB6g6yXNF2RegmAF1JxuoOiuzWCM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BjeiVKr3SxMV5mkOe8EWM7QIxnpdUEi/MQPMKp7ScATUM1gwXpztRgd/uW2mWsLdk
	 +o58VALozkS95JdoO9p7wyTxtrkXYWjy8MUA9yyB+jxGirQLBVrs9jsdM6zohl/J+e
	 XdlMKa5P/Uhq+tgSef9tkSY92wNAjTV1UDDfRlOk=
Date: Thu, 10 Dec 2026 09:47:35 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
Message-ID: <axp1Ny1zqFzmAPIv@arm.com>
References: <20261209092740.1055831-1-fuad.tabba@linux.dev>
 <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
 <axmg3oYcGYkp9Z0w@arm.com>
 <CA+EHjTx2FZWr8Swg4s5_pWaRPhtGBKu6e86TLjjP1YB9_76CGg@mail.gmail.com>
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
In-Reply-To: <CA+EHjTx2FZWr8Swg4s5_pWaRPhtGBKu6e86TLjjP1YB9_76CGg@mail.gmail.com>

Hi Fuad,

On Thu, Dec 10, 2026 at 06:55:42AM +0000, Fuad Tabba wrote:
> On Wed, 09 Dec 2026 18:41:34 +0000, Catalin Marinas
> <catalin.marinas@arm.com> wrote:
> [...]
> > I think we should limit how much we include in the vdso, or at least the
> > compat one. Something like below (claude helped crafting it and
> > testing). Not a fan of the guard in asm/barrier.h but we could introduce
> > a generic vdso/barrier.h and include that instead of asm/barrier.h in
> > the vdso code. Anyway, the quick hack, without dedicated vdso/barrier.h:
> 
> FWIW, I built your diff with clang 23.1.4 on top of mainline, which
> now has this patch, and again with this patch reverted. The compat
> vDSO builds both ways, and its disassembly is unchanged from mainline.

Thanks for testing. I'll post some cleanup here after the merging
window, it's not urgent now.

-- 
Catalin
