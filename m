Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036228;
	b=fTO7a/pOiW/qeyQknPFApsT90RhuDAqq8J1zm5x9naUUwB+YmfHJPdUCnkrhUrZ+qKPy
	 GppMu0zw8Pu4zL9kb3KQlCfmFfG8TTpOlE1EUboFub16MmlV/r7fE+UUo3CX48M23YlLQ
	 fo5z51LoDCNjJp0sl8iYa5BGogZ4dzbtE7hrWeq//DAkR9BbP+cN+Ca4gPHxiYsLVnMJa
	 wzx2MbqNgUdkMkFvY6atSOLFXZ0emj2r2CdK2seDmvV9iLiSl6gzJAtFTCkeYbHUhnvYg
	 n/hzz6d2QzAb/B7qtb6emq4nRq8s0kkiDtIYzZX0tTLe+REpob7r2GejCbJGMR2+PGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036228;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fE0WesNCVHjo80cD3EfAX4PyH5ZQNqUY5W0u86FeqUk=;
	b=Jxlaq7gesjBaVERBNuuspvgxCuyrrl3wWEzWd7RO0yqX/sOmDWUdTRn+otc6SCbIihUj
	 SPZgyZX0YhDinaRBDovJ6MpgCKogmAkiiVnLdhmCT8Md/tgq0/7mXkRQCLTL4PXlQY3L+
	 hhfbZUNUIr45nfR4mkyXGyJ2yiMB4J9GxfkyS6xhAE9Ebh33/dgWn+6osfPPtREp+KZqx
	 jkHUMZUjt0IAtsQO0qrM2no9SdKC4TqmySUKGHWiavh652ixaJZl+0WXC+uPU1JIDq2SY
	 FTRMpz9BAzd013e/385GYqx1rruztdWrrwC9TGNT3KHjAw5jz7kDdVE7XZllYMI55oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WcivCFs2;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF530606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF530606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WcivCFs2
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9002A1570;
	Mon, 30 Nov 2026 02:57:04 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 812E03F86F;
	Mon, 30 Nov 2026 02:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796036227; bh=H7p0+FYIzQzWuqlShG38leDPBXiFQosjdSKe5BAs90c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WcivCFs2PS4v3pFhele2oBwjzZCvUYc5+IiZCVcounWN91VpTRN2J4zjA4IFHBuYb
	 I/rN0/X32stiGfappzKlvPIwVHICkeqAsW8GH5WwLXti5zEU8d/7Qlzf/n9qGJ3gof
	 M6vEn823ucH/pwGNEtv3BBZc9aFKqMtU/QtdsTeI=
Date: Mon, 30 Nov 2026 10:57:03 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Linu Cherian <linu.cherian@arm.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] arm64: cpufeature: Enable BBML3 on Cortex-A320,
 A520 and A720
Message-ID: <aw1Wf8zG-vIEfPIl@arm.com>
References: <20261127151157.406111-1-ryan.roberts@arm.com>
 <20261127151157.406111-4-ryan.roberts@arm.com>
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
In-Reply-To: <20261127151157.406111-4-ryan.roberts@arm.com>

On Fri, Nov 27, 2026 at 03:11:56PM +0000, Ryan Roberts wrote:
> Cortex-A320, Cortex-A520 and Cortex-A720 advertise BBML2 and are known
> not to raise conflict aborts for mapping-granularity changes. They can
> therefore use the BBML3 semantics, but their MIDRs are missing from the
> allow list.
> 
> Commit a7ac60414475 ("arm64: cpufeature: Extend bbml2_noabort support
> list") named A520(AE) and A720(AE), but added only the AE MIDRs. The
> non-AE CPUs have distinct MIDRs and need their own entries. Cortex-A320
> can now be identified using its new MIDR definition.
> 
> Add all revisions of these three CPUs to the allow list. The reviewed
> SDENs identify no BBML3 exclusion erratum for them.
> 
> Cortex-A510 remains excluded because it can raise conflict aborts.
> 
> Link: https://support.arm.com/documentation/SDEN-2877630/0000?lang=en&rev=0000-06
> Link: https://support.arm.com/documentation/SDEN-2444153/0000?lang=en&rev=0000-12
> Link: https://support.arm.com/documentation/SDEN-2439421/0000?lang=en&rev=0000-17
> Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>

Acked-by: Catalin Marinas <catalin.marinas@arm.com>
