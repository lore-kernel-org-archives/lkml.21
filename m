Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833784;
	b=ZT3yBg0x8kXjgcLP+inCjf8+MgcRlSSXy+YWxpOAUTQERXnlvp0hjSsIQG2uqy7v+ACX
	 pliBaf3o+nJD5qZcuJntg7FCC4Xx6wg/TF6ICSqv3zZu9xskOMueWBS5KY/KUOoQATGFm
	 ioFbn1DBSq8wYI6SuC9OLJ/w0EvNwCULDVYAuoy+qeGZunytXcBxA4rliy0Bfkm8UML6R
	 ffwi2RERndrzKGDPGHgWnGQ2nH2qPH0JRLSu+XGMB8i5M6S2boZZTVfiM3i4nDMbMvUlb
	 NuoIlI7cBFpC/A8o5Hdq+R5V+445PDKVilUiBq4bBUicKXsuctIjBF2cSh2zCTL5KNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833784;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9wGohv5DzXoNztaKXbo1JGV1bGutJ5zKOOFtchUw/BA=;
	b=AyJbIIXWujaSj/FGBWYVcM4/3S0IVAw+O+KDzboXcn3qpI15hY/zIRmG2W9JYMXodJX+
	 PkcTTkf/IQsSFazIIt740sgDuSPYRWVY9UB3cZ4ieIONg59zpiPyxl/hB+5Dg1i208uJ0
	 uU0WCN4hBRQtY+9BYSLmznRpQh68wx0Ti3NymnZG3ONNcy1zvxn2BsKNoHhzusIBC5YI3
	 2gGFPxTK8H2nbblLl9YJNexS/KwJVtREmlTIQO8I3m2inmHgHodCe91p7aiHXul2xa0wy
	 bWtHkb3dq1JzV8dI+oYDv81DdOioNDJ0ZW+cNLVf5aFSHeL9T3MpgUt7fyd4v2j88ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZzdK++SO;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 107FB606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 107FB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZzdK++SO
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8327E143D;
	Wed,  9 Dec 2026 08:29:40 -0800 (PST)
Received: from [10.0.136.87] (M0PRX50XMG.cambridge.arm.com [10.0.136.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AF8153F871;
	Wed,  9 Dec 2026 08:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796833783; bh=OiJ11N4fBBSndgYck0WeMlAersvqGcggo8Cj2wRAsws=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZzdK++SO/OadpUXl6H3LKtjwNWL5Q0o11vS1AfNb8dfXO4UK0grUlukmeHzDkxkjJ
	 w8ETF6mE3C4Mohif89Vpe24FEam7lnur+ung03pyJP7gJ9IpqFrb14d36AZ6zsUyf1
	 DvXuE1VM7ZZ8zA0YOobO7yOZ4WoQLVwJVUgQ5KTg=
Message-ID: <3e813698-e720-4961-a53e-078182a793d0@arm.com>
Date: Wed, 9 Dec 2026 16:29:40 +0000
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
Subject: Re: [PATCH v4 00/13] irqchip/gic-v5: Fix misc IRS and ITS host driver
 issues
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>,
 Timothy Hayes <timothy.hayes@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Jonathan Cameron <jic23@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Fuad Tabba <fuad.tabba@linux.dev>, Sashiko AI <sashiko-bot@kernel.org>
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com>
 <877bhkjkh6.ffs@fw13> <axl6sflO_1AuzuOM@red-moon>
Content-Language: en-GB
From: Sascha Bischoff <sascha.bischoff@arm.com>
In-Reply-To: <axl6sflO_1AuzuOM@red-moon>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09/12/2026 15:58, Lorenzo Pieralisi wrote:
> On Tue, Dec 08, 2026 at 08:32:37AM +0100, Thomas Gleixner wrote:
>> On Wed, Nov 25 2026 at 14:40, Sascha Bischoff wrote:
>>> This series fixes issues in the GICv5 host IRS and ITS drivers.
>>>
>>> The ITS invalidation serialisation fix addresses Sashiko's report of a
>>> race between event and device invalidation commands [1]. The other
>>> patches fix IRS allocation and routing, ITS table selection and cache
>>> maintenance, ACPI coherency handling, and resource cleanup. The IRS
>>> synchronisation change prepares for upcoming KVM callers.
>>>
>>> Since v2, Fuad reported missing cache maintenance and L1 invalidation
>>> when allocating an L2 device table, as well as unsafe table cleanup
>>> after a hardware timeout [2]. This revision includes his L2
>>> device-table cache-clean patch and fixes for L1 invalidation and the
>>> host ITS timeout paths. The L2 IST timeout patch is deferred at
>>> Lorenzo's request while he reworks the approach.

Hi Thomas, Lorenzo,

>>
>> I wanted to pick this pile up, but stumbled over the following:
>>
>>      1) All but patch 3 have a Fixes tag
>>
>>      2) Patches 4,5,6,8,9,12,13 have a cc:stable. The others not..
>>
>> That's confusing at best and I have no idea what's the plan here.

Yeah, sorry for that. I'll repost these shortly with what Lorenzo 
suggests below.

I'll put the current Patch #3 at the end as it addresses an upcoming 
issue, and leave off the Cc:stable and Fixes trailers.

> 
> Sorry Thomas. I think that all fixes should go to stable and the non-fix
> either moved to the end of the series or be resent as a standalone patch
> so that it can be queued separately - whatever is best for you.
> 
> The series needs to be resent anyway since a tiny change spotted by Fuad
> is required on patch 9.
> 
> Thanks,
> Lorenzo

Thanks,
Sascha

