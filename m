Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757429;
	b=XZe7+DF0Cs0fa8WeI6YCNSiPQI4lCUwbgKX8eggKTtbP0Q443tyMayQRfQvNBbQ1Ql3Y
	 SrEoNEHe9K/XLnYwhuPFtZ773tfSO4FzHVDGAYIMb9y9o5E99716N08K66SNieYqzecZu
	 Ug0YfdEhuwAWkFx4deNY1OO4djErtCZCN4qydIBeNzVcxlndZ+ElGoHT38pBvkErZ0HMm
	 /36CAjqN1K2hVvij/p6N8ZM3HkaogW6qKwgK1U6svqsLS0lQcL1TuyBFBsWatrpRIEqz9
	 5g58VWOXfuWW8+9BhjeRLCr71R/38PgeaFq43qlKiNhmXs1jF04UPoa1VPTHf3yIEfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757429;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=r6x2Ol+kfCLGitWJR8eN8+k3T20yrasWJ90lGGiS16U=;
	b=MeZjqZO/iHp0yeEzwFTbIkLyKfgbRmUwbjsQibVtPOCrurCsVSCpuF9BSEpjMRcY1RnY
	 AEtsF6JMPOH3J5IDatM9S/MQrpPZQrMkssqbs9wjxk4DVDnxFuuWDyybqPujp1iI+SmRL
	 cS64CQ1R+6A76Rx1RQzyegWva3jSrAV3URVF6UK/D+/SZGQeQRgAb263IWTK0rwfl0v2B
	 1Y7KH4sYVVgpkCkEd5zTr8J/joheGSAUQMV4DggYFDVtOgoxEHd4L29+yDtNS1R9jCFpi
	 eGCv7XWzVvr/qCGfoeMx+/HaNAv06OeqrPg828kXzsqWNgJn5ySWiy4I9ux2eclfx5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ld9IVzOj;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3202606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3202606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ld9IVzOj
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 696ED1476;
	Tue,  8 Dec 2026 11:17:05 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.91.218])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C03823F632;
	Tue,  8 Dec 2026 11:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796757428; bh=OIdlUaIJXDtNs1MvfiwL6SIh3sF+GjuO1APK28EwGZM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Ld9IVzOj/2u/tSF2ba4XbRDDNQ2EvMqCHyK+N05F2mTxpGbTE+V/lin8ZH66mxrw7
	 VlVpn5sLz3XlqaFHEH7c4A/TM67H+91cXJFfyVzYeoXhN5Y9nKJOhIToJ3zZjhAfkC
	 1dqXRRQE7bty+8y/9qfExN6tEOhM9rLMcUb8tif0=
Message-ID: <1e8be796-6648-4e57-aab3-79f8bb680ad3@arm.com>
Date: Tue, 8 Dec 2026 19:17:05 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
To: Reinette Chatre <reinette.chatre@intel.com>,
 Ping Li <leeonion.muyu@gmail.com>, james.morse@arm.com
Cc: sashal@kernel.org, andre.przywara@arm.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, fenghuay@nvidia.com
References: <20261022062335.758832-1-leeonion.muyu@gmail.com>
 <2f70c83c-b009-4c55-a021-c0a31ef02057@arm.com>
 <d9f19728-ead1-4fb0-bfab-4c775c2c5409@intel.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <d9f19728-ead1-4fb0-bfab-4c775c2c5409@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Reinette,

Thanks for taking a look. Apologies for adding the extra resctrl context so late.

On 08/12/2026 17:45, Reinette Chatre wrote:
> Hi Ben,
> 
> On 12/8/26 8:52 AM, Ben Horgan wrote:
>> Hi Ping,
>>
>> On 22/10/2026 07:23, Ping Li wrote:
>>> The mon_sel_lock guard class reports -EBUSY when the lock cannot be
>>> taken, but every other failure path of mpam_mon_sel_lock() returns
>>> -EIO.
>>>
>>> Encode the error with ERR_PTR(-EIO) in the guard class, so that
>>> ACQUIRE_ERR() reports -EIO as well.
>>>
>>> Suggested-by: Ben Horgan <ben.horgan@arm.com>
>>> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
>>
>> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1] I've reworded
>> the commit message to include a possible user visible effect where resctrl treats unknown errors as
>> success on monitor read.
> 
> EBUSY sounds like a temporary failure. rdtgroup_mondata_show() translates EIO as
> "Error" that indicates a permanent failure while it translates EINVAL to "Unavailable"
> that indicates something that can recover. 

The mon_sel_lock can only fail to be taken if the MPAM-Fb interface is being used and the call is in a non-preemptible
context. This should never happen in the existing code but the error is returned to be defensive against the callers
being changed or a new interface to MPAM being added. There was previously some consideration of using a perf interface
which would likely fail the check.

Given this do you still think a error other than -EIO should be returned for mon_sel_lock failure? If this is thought of
as being called from an invalid context then -EINVAL makes sense but if its thought of as broken code maybe -EIO is ok.

What do you think? If you want to go with -EIO but if you want to go with another error code or think this needs more
discussion then I'll ask Will to drop this patch for the moment.


If EBUSY indeed implies a recoverable, as in
> "try again", scenario, then EINVAL may be a better match? Alternatively, rdtgroup_mondata_show()
> could handle EBUSY just like it handles EINVAL today, by translating it to "Unavailable".

Is there a reason that resctrl treats unknown error codes on monitor reads the same way as success? Would you consider
letting unknown error codes just return 'Error'?

Thanks,

Ben>
>>
>> [1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/
> 
> Reinette

