Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318859;
	b=urrUJFrUBe+5xJ8JJo/Z9dr/UXRA0aB40IT4dXUVWKDuS6rQutZHUk8fPu+UNiya4fWW
	 cV3iz87XmHFsPkTS2Tssf4hkewDKkKUoeHKfgdj7j5hjAAsGkplkadzXaAs19u7Spv6Qo
	 +uQAluO6TZNkb53v7EJ2KZTAEq+ALusDPeap70QYrjLwA3rYhXU3WFHCQS04TyKRYj3Rv
	 PjKJAHh9q8i+ldbdEBsVBl6cZvlWSkPk/FD/TWp83uZtnT41cQVnj/0qgwCPGXUDv3uCY
	 yV0ciX6edaRecoy8Ec726Gtg21SmLTv9FAuzMMufZU1dbO+jIAz+sPnkaNxkQmlQxsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318859;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kljw7PTs1MNgnqcHSDfLo0CtOaUM5SDRT3zj/v9/uTI=;
	b=TaDkUgku7H9+JM+KkGVuUc2iWYYRaKNBX+JOXRcP7x0P6q1i4GyjRHWaLjFbJA0pgPKy
	 hui12Uqss2yBbWZMqJL+6rLR5n7NrDDpItG/ZoqeicbS/+d4LM+uhe0fC4QXrOEecFtaQ
	 qWJBFQrKPwC9Ov+9K8/X2NtTInqcvP7OHYG1tc9vcc5k3U5/fcBD+8DhDtxMrgW2zDbYO
	 fhRFQMiQwqblK5GU3n8KtOID0eu6Rl+QEq5dNgjXcfsPj5TfPANfQqf19zwCcUInbwIzE
	 DCmshgW5Bn9irr7pXXRhoxgh5Ena1HoNSn1pM/AqIIhfe6/E340lBMeLrbcWZfQMzOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jaUU2+Fj;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A744606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A744606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jaUU2+Fj
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EAB401477;
	Thu,  3 Dec 2026 09:27:34 -0800 (PST)
Received: from [10.57.93.206] (unknown [10.57.93.206])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 43DE63F7D8;
	Thu,  3 Dec 2026 09:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796318857; bh=8KQmB4akG7t7+S8g895xXlHfWBsyCkPJfc11tJMEOGM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=jaUU2+Fj1LQqNg2r7dXsI6/RelWVn6zL+jxzpomJDnlXGEBrd1WejDeIBCIrXwNVJ
	 sNbCfuEOwn02vYqAtdZR8VCIbrpPogwRxgLMWYibTGD0m4XNJaNVkvLuCgqpOwP3qf
	 suoUaCRaQF1jH5zQ1Agzb4ehp0vbNJt58m+s7ycM=
Message-ID: <2e9c194a-7bf7-4ccd-b558-5aea8de5afe5@arm.com>
Date: Thu, 3 Dec 2026 17:27:28 +0000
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
Subject: Re: [PATCH v7 0/5] iommu/riscv: Enable MSI remapping and IOMMU_DMA
To: Andrew Jones <andrew.jones@linux.dev>
Cc: =?UTF-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>,
 linux-riscv@lists.infradead.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, tomasz.jeznach@linux.dev, jgg@ziepe.ca,
 jgg@nvidia.com, will@kernel.org, pjw@kernel.org, palmer@dabbelt.com,
 anup@brainfault.org, tglx@kernel.org, kevin.tian@intel.com,
 fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <awQC8jVJC1mQYUTQ@8bytes.org> <8e957984-0a63-4a3f-991e-836c911ff166@arm.com>
 <axGbeEXVZvpck_La@orel>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <axGbeEXVZvpck_La@orel>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026-12-03 4:42 pm, Andrew Jones wrote:
> On Thu, Dec 03, 2026 at 04:27:42PM +0000, Robin Murphy wrote:
>> On 2026-11-23 9:11 am, Jörg Rödel wrote:
>>> Robin, can you please have a look at the iommu/dma changes?
>>
>> I'm still convinced the internals could be even simpler - or rather, at
>> least more aligned into the current mechanism so that VFIO MSI cookies can
>> work too - but that's sent me down a rabbit hole of refactoring the existing
>> code more than I planned time for... So if the rest is ready, I'm OK with
>> landing this version for 7.5, and sending a follow-up proposal later.
>>
> 
> I'll quickly address Jason's comments with a v8.

Cool, feel free to take an

Acked-by: Robin Murphy <robin.murphy@arm.com>

for these iommu-dma patches for now.

Cheers,
Robin.
