Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013805;
	b=d3AP1t5MBMf2UzT6NZh62yBwg4sm3HbFdVYncRcJ8tc8xXV6RaqU99wKVJXHR5uKxKgY
	 OX5ehuGF0nrieOr/dT+8OlZQazmgGzAWkC3+6sQujdc/LXqAfG0Ttxl/g0CNNvm6Ng3P3
	 ImqT/iGIKBNC2Eo5Lx57dEDS17z01tHVfpOcCvkAO4kMdJUmWN5dGW9wc3X+mZNnJ9SXZ
	 RBb1+8+UenhHqZGBqbmEc+yr1jeLsdaMUV0D5ainBxiLSD9sqdbpj5woCwFx/DZtvaOL6
	 OwmdR0b9RPoe2bDjE/sh+n8Ct+N+sFdY06QSJsm9ENEpDMCxZnOTw/t8y0CZANPUInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013805;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Xu8beRFCgySojCCbcnVHrc4W2s7QAVX77GsOS75g6Cg=;
	b=dkKXhPw4vlQhgZUJbzT/0XXW5lE9qjFh/S+blbVU/x7cDFGFR1X1W5uy0pMsEMkJAEcw
	 76L0Z7TnF+Vs8ED+ivOT7O9NUrCOi9v1kM1141vlNBV2UMPlKQQVGM7T+XAXSsTltWBW9
	 6VwOLl5ldrLxmi4amOWMPicAWtOHVQ6y4hj73F77/rSSSlrWaXhKl29fNXwPzwiKPc53B
	 ZoJ6Tkdh2UR8IzVXoMYpt/7ziak+t6vbuKJysvsPgiUCfdaKzfwYv3Q15VVcOWJLoOni8
	 wGDZdlvoaxwnEBouXKciUt+CwTKpphPOguWP7P55JZFQNRVw16HrEJ5ImO8kq94NaiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qecXtzmf;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0067606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0067606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qecXtzmf
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C931B1575;
	Sun, 29 Nov 2026 20:43:19 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DFC743F7D8;
	Sun, 29 Nov 2026 20:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796013802; bh=8W61PpKghoKe3VY+hgUdMXB0rTHigLbi2PnusNrfRg4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=qecXtzmf3frOBWqZNvx29cEjlCvHUtpaHXOFo/kME5/KOQkV+Lw+p7OisQMn850/O
	 N3G5ZSULnye1jyJEQT4tbawcDaN1PLAxrNKELI5BOD0wm2FsIVcf0sZwvII1sZc6SF
	 JBBs5f17k6tQ1h0JUw9Hi+P9ksUXFIBwEDmY+5Yc=
Date: Mon, 30 Nov 2026 10:13:19 +0530
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Daniel Cashman <dcashman@google.com>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64/mm: Limit ARCH_MMAP_RND_BITS_MAX to 24 for 42-bit
 VA
Message-ID: <gedlae3zajr2zxq2q5llklbukyudrupz3nnvxrtpqvrhyxlyar@76cqk5bdcpy3>
References: <20261111042027.1541604-1-anshuman.khandual@arm.com>
 <awhyxoPzCmO0grrN@arm.com>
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
In-Reply-To: <awhyxoPzCmO0grrN@arm.com>

On Thu, Nov 26, 2026 at 05:56:22PM +0000, Catalin Marinas wrote:
> On Wed, Nov 11, 2026 at 09:50:27AM +0530, Anshuman Khandual wrote:
> > diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
> > index 1075bc661833..8d8b1331178a 100644
> > --- a/arch/arm64/Kconfig
> > +++ b/arch/arm64/Kconfig
> > @@ -300,7 +300,7 @@ config ARCH_MMAP_RND_BITS_MIN
> >  config ARCH_MMAP_RND_BITS_MAX
> >  	default 19 if ARM64_VA_BITS=36
> >  	default 24 if ARM64_VA_BITS=39
> > -	default 27 if ARM64_VA_BITS=42
> > +	default 24 if ARM64_VA_BITS=42
> 
> Why not 23? The comment above this config entry was meant say it's
> calculated as VA_BITS - PAGE_SHIFT - 3 since commit 8f0d3aa9de57
> ("arm64: mm: support ARCH_MMAP_RND_BITS"). However, you changed it to
> "... + 3" with commit 51ecb29f7a65 ("arm64/mm: Define PTDESC_ORDER"), so
> you may want to fix the comment as well with this patch.
> 

Sure - will make it as 23 instead and also revert back the original
comment although as VA_BITS - PAGE_SHIFT - PTDESC_ORDER.

> -- 
> Catalin
