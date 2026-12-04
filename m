Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402798;
	b=yGljqhtBCobe79MxDJbwzRunJgSTSNER0ltFqoM3bDzHSgz3nQH9GFopC5avHb+71Q9z
	 o2mOtXfwBdQ/0h/3A54EtiEvbIar3LRmtbfyIzMnfxo14Leep6cvlUzpnoWX+UncjYOrk
	 2ptBdWnE+/fDbrEXsx+cm8QckphgpC+ZkUBQ38z0uIE8yUeG55RaI6Dhr449etjhyf8ob
	 83MqiEyrWnZlG2eZQ1i/YZSTItrno6JLSrpFTBupfldIQjmmVvR7z5jPm0ft7rwZoSsG4
	 4QNABlKPOMOOeRvjGVg2lQQUTcJoaK90giSShWC7RsyXYl5OYYOk/fkGPffGrTW481Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402798;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=eZvP6rFoPSp1Vg/ZAFOjBcJAjY1Te4MeUi9wXAhm1Kc=;
	b=jaaARZ9+LeFe+kUsB+yGyEyKh3+dL6EncoEe4z23FCwo5JOWUbYsL7z6pbUoOE6DEnE/
	 r/muzq6pHLyFp6pVkb5utTnNro9BLlXE6Ve8O4c8fXM+803qMJZpC+Ba9Udwn0UO0f/7u
	 szDnWHK1IEYkm73aVlY4byFjYywB4hODkbmLQ/zq4piDp6GgwIddIGZisZiwtgoDhJ/6M
	 m++0m8/JWjPz+7yAJejss0Zll1LHSxeN72+08ZOOQcLs8ey/bWkpDengAWiHK0CETWv43
	 MM1Vwk8G7wlzU5vjCZxdyG3CVSRutN5bnIxW1TlvnVctxS8VCLvhBczj/cgfuW17e9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AdzdtZxe;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E479C606A334
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E479C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AdzdtZxe
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5BBB914BF;
	Fri,  4 Dec 2026 08:46:34 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 059CC3F632;
	Fri,  4 Dec 2026 08:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796402797; bh=WgfteHrzPjwVkouNYF3P3UF9+aGjCFApCbI2W1Pw+UE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=AdzdtZxeQmyWULLkc15Zgs2LcJFLWEUz6xjpoFcO6btvR3JhyG6wgYkWghEsD+PRH
	 EvjCZsTCRdLYh0GB0Bl9qtJqWB1GesyQpVwdYSzaLIgU9iIWyKZj89PRKZv/YnOW9A
	 I5pVfEj78JBlboIhy+YspbDBsnLWNUYYABmwdw2g=
Date: Fri, 4 Dec 2026 16:46:33 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Anshuman Khandual <anshuman.khandual@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, will@kernel.org,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Daniel Cashman <dcashman@google.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH V2] arm64/mm: Limit ARCH_MMAP_RND_BITS_MAX to 23 for
 42-bit VA
Message-ID: <axLuaaPxp64rNIWk@arm.com>
References: <20261201034834.700673-1-anshuman.khandual@arm.com>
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
In-Reply-To: <20261201034834.700673-1-anshuman.khandual@arm.com>

On Tue, Dec 01, 2026 at 09:18:34AM +0530, Anshuman Khandual wrote:
> The existing ARCH_MMAP_RND_BITS_MAX value of 27 for 42-bit VA (64K) pgtable
> configuration allows mmap() randomization range which exceeds the available
> user space address space constraints.
> 
> This can cause mmap() allocations to fail when the maximum randomization is
> enabled. Although it still requires CONFIG_EXPERT for ARCH_MMAP_RND_BITS to
> accept values up to ARCH_MMAP_RND_BITS_MAX.

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
