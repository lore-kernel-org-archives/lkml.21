Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759607;
	b=YQG5a8mtXM6aM7PLxI2ku8zU6XglbbHHzx67gwxpt5tl11MRy/7jNsFwAiudqH+cS7+C
	 sfpy9tb3niBVaAWjsWgSrE/kNZF6i1BPGI8S+ZGb6fBOblsgQURGLuy6P8T9x4eJOjA/6
	 3N959FK6dDL77AyU/ymjb7PfJoiZt5R86vIOcWIEqcZt1kS8myb1tPOD4fBtRe7qpxgO6
	 k6VATzoE4hbTZ1bo2eMSLy09lKfHwUownzk4UHcaQEdwTbKg2OM65JxaIfiZl89IloDuC
	 j+ln/gAQt8ACocdgkY+/X5TueDqYSMN5mVhZKo8eRJ9BJTK8Ron0QmGSDIgKXEde9jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759607;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=z/hE/AfJ4J39+CzbXAi9DPlPT1lyM0Qumd5PqQYpLwQ=;
	b=Z9D5EXkKgJBQDQWrViQhPubxuE5SmKSpOrjZSAyGuJ3z3CYiNRHDlBFqe5ssf2dcLU1i
	 0Ldj/pAl8JVM0oMCvkJheD+kwd3ItebQwkX095DqZ0/j83ILQxqnK1mLSp+Qfjx64CYH5
	 y+4NMRno1Vw3/i77k3p+MhwjUKxbzDWiLNRZ1H5FSRUxUH/lKjAnD1Ze3eeM7kbSQ7mCi
	 SO88SSXjF1LZ8zDq/jRiMaoqYE7XTcD0hI/RgPOEOBcKYU2FbwJEDLagODZOzF5J1cS8N
	 wTqON41wykeeGV36ECo260vc5idPhZwkWWZ7MxC5qEiuiZX5yTRO3EactyF2+uCjWog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YeIueVBC;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F0F3606A68E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0F3606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YeIueVBC
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1ED451476;
	Tue,  8 Dec 2026 11:53:16 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.91.218])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 021303F632;
	Tue,  8 Dec 2026 11:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796759598; bh=kS56fCD00/jkqsX7OZK0qgIqnjoCX3AbeTzDcbrAtLs=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:From;
	b=YeIueVBCtqKgg96jZGbYaKAg+GcM1RHisIh6KwG2Pk6R2VpRy3INqlPTBILJpz04U
	 9M6KO9zQXA+97DpQjuV43mT2rpJ2AVkLp4ZP9fMuX84DzZNzXukyEbrJArGwupqmpC
	 NOhlcAbVFwKh3bsy1U6GY5XB4H9ryIA9wbD9u+j8=
Message-ID: <a3f3175c-f8a4-4adf-a4ff-a6f6229112e5@arm.com>
Date: Tue, 8 Dec 2026 19:53:15 +0000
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
From: Ben Horgan <ben.horgan@arm.com>
To: Reinette Chatre <reinette.chatre@intel.com>,
 Ping Li <leeonion.muyu@gmail.com>, james.morse@arm.com
Cc: sashal@kernel.org, andre.przywara@arm.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, fenghuay@nvidia.com
References: <20261022062335.758832-1-leeonion.muyu@gmail.com>
 <2f70c83c-b009-4c55-a021-c0a31ef02057@arm.com>
 <d9f19728-ead1-4fb0-bfab-4c775c2c5409@intel.com>
 <1e8be796-6648-4e57-aab3-79f8bb680ad3@arm.com>
Content-Language: en-US
In-Reply-To: <1e8be796-6648-4e57-aab3-79f8bb680ad3@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Reinette,

On 08/12/2026 19:17, Ben Horgan wrote:
> Hi Reinette,
> 
> Thanks for taking a look. Apologies for adding the extra resctrl context so late.
> 
> On 08/12/2026 17:45, Reinette Chatre wrote:
>> Hi Ben,
>>
>> On 12/8/26 8:52 AM, Ben Horgan wrote:
>>> Hi Ping,
>>>
>>> On 22/10/2026 07:23, Ping Li wrote:
>>>> The mon_sel_lock guard class reports -EBUSY when the lock cannot be
>>>> taken, but every other failure path of mpam_mon_sel_lock() returns
>>>> -EIO.
>>>>
>>>> Encode the error with ERR_PTR(-EIO) in the guard class, so that
>>>> ACQUIRE_ERR() reports -EIO as well.
>>>>
>>>> Suggested-by: Ben Horgan <ben.horgan@arm.com>
>>>> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
>>>
>>> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1] I've reworded
>>> the commit message to include a possible user visible effect where resctrl treats unknown errors as
>>> success on monitor read.
>>
>> EBUSY sounds like a temporary failure. rdtgroup_mondata_show() translates EIO as
>> "Error" that indicates a permanent failure while it translates EINVAL to "Unavailable"
>> that indicates something that can recover. 
> 
> The mon_sel_lock can only fail to be taken if the MPAM-Fb interface is being used and the call is in a non-preemptible
> context. This should never happen in the existing code but the error is returned to be defensive against the callers
> being changed or a new interface to MPAM being added. There was previously some consideration of using a perf interface
> which would likely fail the check.
> 
> Given this do you still think a error other than -EIO should be returned for mon_sel_lock failure? If this is thought of
> as being called from an invalid context then -EINVAL makes sense but if its thought of as broken code maybe -EIO is ok.
> 
> What do you think? If you want to go with -EIO but if you want to go with another error code or think this needs more
> discussion then I'll ask Will to drop this patch for the moment.

I've asked Will to drop that patch. No need to rush this.

Thanks,

Ben

> 
> 
> If EBUSY indeed implies a recoverable, as in
>> "try again", scenario, then EINVAL may be a better match? Alternatively, rdtgroup_mondata_show()
>> could handle EBUSY just like it handles EINVAL today, by translating it to "Unavailable".
> 
> Is there a reason that resctrl treats unknown error codes on monitor reads the same way as success? Would you consider
> letting unknown error codes just return 'Error'?
> 
> Thanks,
> 
> Ben>
>>>
>>> [1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/
>>
>> Reinette
> 

