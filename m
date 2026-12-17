Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528814;
	b=urXjqwvKjaPsDTpJ/7/vuCgs6AIxww+t3xxsqPl4GInaGbDsnsYjQ+cmzVvXJ2oUmEo0
	 Sw3vZd6JuLCW9uOqD7MtVgs9CBlbwuuAPF4HXI7sM5tFoCHJhCwuWxLhZQTbp4sngCWYh
	 L0tAkYDPRbHY9XI/END6GxH5lD/B84U9qSleEo6uOrwfKaPA7MiB34chpe1oTFwOgdI27
	 R0UtO/lsxw5KmrQgq52aTHCHFIekWVvIjtsCEUPyDjFK7WcpJGqknI78qGiB+a0sJCKs2
	 oQnh6LUDWCoiSp3adVT8stYEy7dd7stHXAd58Z//cfSXDGwCQE7/fT8baSbWs+crU6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528814;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fPSDwvyoQTKM0bO0OXrBXzov1USuR0miqI4uaWhLDSE=;
	b=s1MUU9I5nu7rrUdtlPfUaJoNRGSImW8Wb09+SvPbmjBHrdQ+a4m83kvJZCpYq08jkvgz
	 vdGFNWb7k5A2Xpc/DcaC0Rte+DOYkK22q33vwg9veZjiguBtXSVrSWugm5uTkR2o73Hmg
	 cxe4keQ6+1gCnj4POdGlBwFMhRdx9ur6NskZKKlM+0OuqeoUTR3blw8/34j8rSZzIZ6ks
	 DEVvPhZExtQ6BCat1kFB+ksf+kbEzhC2+CyClgl+cwGVqUW72iELGfe3xecJZhjWrfwWZ
	 bYoKX+3xan6JGpGYInhgfysnW3S5rHCMlGAUqSywUcjtGxDFCFboJn163hpf/RdjEfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WYgltoAJ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7E90606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E90606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WYgltoAJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2FB871476;
	Thu, 17 Dec 2026 09:33:28 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 770333F628;
	Thu, 17 Dec 2026 09:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797528810; bh=AI3+hmYaHQ1PMzgJJaxtqsHXEaVraoMq1k1qObnm8jU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WYgltoAJ5pciGuq1YupH8KyE8XpVplO0FDV9r3cQ8s7r2lNK7s6msDYHoVCFJNvNL
	 uKkH5tB0uWrxyd8fTuay4OmsvjVijUFYuGrs06wnlDL99otYrtaZfl63P8tmHlMq1Z
	 qJl5vJ0FiLN24zYXW4s6QYPflmAPvkpO5fhKZntA=
Date: Thu, 17 Dec 2026 17:33:28 +0000
From: Leo Yan <leo.yan@arm.com>
To: Will Deacon <will@kernel.org>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Tamas Petz <tamas.petz@arm.com>,
	Tamas Zsoldos <tamas.zsoldos@arm.com>,
	Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	coresight@lists.linaro.org
Subject: Re: [PATCH v3 01/20] arm64/sysreg: Define TRBSR_EL1.EC event classes
Message-ID: <20261217173328.GL7232@e132581.arm.com>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
 <20261217-trbe_enable_disable_irq_handle_refactor-v3-1-5dd125dcbc15@arm.com>
 <ayQQW1ndGqe9qd2G@willie-the-truck>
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
In-Reply-To: <ayQQW1ndGqe9qd2G@willie-the-truck>

On Thu, Dec 17, 2026 at 04:39:55PM +0000, Will Deacon wrote:
> On Thu, Dec 17, 2026 at 04:02:40PM +0000, Leo Yan wrote:
> > TRBSR_EL1.EC identifies the cause of a trace buffer management event,
> > but the sysreg description does not name its architected values. Define
> > the five encodings as an unsigned enum so TRBE status handling can
> > refer to each cause by name.
> > 
> > The values cover other events, Granule Protection Check faults,
> > implementation-defined events, and stage 1 and stage 2 Data Aborts on
> > writes to the trace buffer, as specified by Arm ARM (ARM DDI 0487 M.c).
> > 
> > Signed-off-by: Leo Yan <leo.yan@arm.com>
> > Reviewed-by: James Clark <james.clark@linaro.org>
> > Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> > [will: Added BSC codes for other buffer mgmt events as well]
> > Signed-off-by: Will Deacon <will@kernel.org>
> > ---
> >  arch/arm64/include/asm/sysreg.h | 7 +++++++
> >  arch/arm64/tools/sysreg         | 8 +++++++-
> >  2 files changed, 14 insertions(+), 1 deletion(-)
> 
> This is already queued in the arm64 tree, so please don't send another
> copy:
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git/commit/?h=for-next/sysregs&id=9d3009259f0aa0fe2179f5e09c9c6fc5e4560a0d

Thanks, Will!

As I mentioned in the cover letter, the arm64 tree already carries this
patch. I included it as a placeholder to make the dependency clear to
the maintainer picking up the remaining patches.

Thanks,
Leo
