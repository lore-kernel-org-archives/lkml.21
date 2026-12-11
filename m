Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979175;
	b=m0sLLxp83RIM5FWHqs1I8lO8UHV0f2AdKDbQXg06j1rbapiARhG/AjND3Lp0NK7Fpfa1
	 ogImUoJAFZwsL65pgT6Xz8x4sOC64C+PRkYMEAEYznS1nzkD+zOjmrBZ2nUk2taZeqU/J
	 v9fQI03B6o+loanqkqmiERMowLRy8k15pH64583Sx3FNyuHzZpEqgY+zHzKPepWr+CQI4
	 KNIDxreQEyLZ2V2299m7CbYInykl2wrD3Sx0zYTJg1zf5KB/3bPzPbxBzjfkrZn/PmbFs
	 IseDjy8rtAUcoSGu8+A5rwZ1omO6n/f7x4sJuVUGfrs8tHoqUWc+kZ76FBCAsZjPh6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979175;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DOGF2eYehh6hs1xk8izck/zaC+XoN0e35IhxF7goquQ=;
	b=0eDvrRwvfJ+OQ4yKGGaMnKl/hNkSrbRcD1QqujPapg/KmOUy+4k/U7/RKzjRV1j6Dbty
	 flg5N4evk3HldJWhODuQz6J5sA7oPE0IDZtRKt1rD2tv3FnzlcTRwiWcx32O+KRLHfPZN
	 LFKuN3BUcjO13smcVJ17OzPdOO7WvhXnFtPe2kp60RC15H1Gtkt6Vvgn/F/7vtKTN2WwE
	 T/4Ffhc0pLUZ2VpYPie9OWTtCCUY5Zz6gK/EPIka2UQMMxMyopkveMWuQiW5SoQtHNyGr
	 JSmbAB8l4u/IcbzoiUTxBIy1NAD3ybymHRbSh4nhDbTx4Q1TvCfa37QZ/VGORkKcGww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HM16jpq+;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3C99606A68B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C99606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HM16jpq+
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B184B1476;
	Fri, 11 Dec 2026 00:52:49 -0800 (PST)
Received: from [10.0.136.87] (M0PRX50XMG.cambridge.arm.com [10.0.136.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7EF533F86F;
	Fri, 11 Dec 2026 00:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796979172; bh=jEh1k3ibZpT5zMjQO+qRLv38DKZNpkLf7a6933EZFeo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=HM16jpq+4lOei3HrQjQTg0aJmZ2hqYmejt771yR7Mf45uL5nqm9kH/t3sgg+GpvbC
	 jLYGorhWRd5NzWQrUoIvnLA/F5Xi/oM/ujUhHzUie5LYTotSM5ACyAQK2eyIpGu40K
	 Q+6iyv1PWzJ+A17iaCL9j8a3r6en30f+K231heY4=
Message-ID: <f55b0b42-24c3-4013-80ea-370b3e2cf56d@arm.com>
Date: Fri, 11 Dec 2026 08:52:47 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 08/13] irqchip/gic-v5: Clean the allocated linear
 device table size
To: Thomas Gleixner <tglx@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>,
 Timothy Hayes <timothy.hayes@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Jonathan Cameron <jic23@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Fuad Tabba <fuad.tabba@linux.dev>
References: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
 <20261209-host_gicv5_fixes-v5-8-1adf97b363aa@arm.com> <87h5gmi27n.ffs@fw13>
 <axpqy3Exk62o2Utf@red-moon> <875wx1hysf.ffs@fw13>
Content-Language: en-GB
From: Sascha Bischoff <sascha.bischoff@arm.com>
In-Reply-To: <875wx1hysf.ffs@fw13>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Thomas,

On 10/12/2026 16:43, Thomas Gleixner wrote:
> On Thu, Dec 10 2026 at 10:03, Lorenzo Pieralisi wrote:
>> On Wed, Dec 09, 2026 at 10:17:00PM +0100, Thomas Gleixner wrote:
>>> device_id_cap is a compile time constant and this simplifies the
>>> condition and makes the code actually comprehensible.
>>>
>>> Let me think about how to deal with stable tags and merge conflicts....
>>
>> If that simplifies things we can drop this patch and send it when 7.4 lands,
>> we will deal with stable backport failures then owing to 0af298e62e5c (that
>> went in at 7.4-rc2 AFAICS).
> 
> Right. So I figured it out.
> 
> I merged it into irq/drivers, resolved the patch conflict and used the
> simplified version. Please verify that I got that right.

Thanks for figuring it out, and sorry for the mess. I've taken a look 
and the patches in irq/drivers look good, and I've just tested them 
without issues.

> 
> Merging that branch with Linus is not creating a conflict as git figures
> out that it only has to change that kcalloc() update.
> 
> Thanks,
> 
>          tglx

Thanks,
Sascha
