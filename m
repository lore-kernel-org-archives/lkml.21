Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676558;
	b=22sMkiFf+DC/a5ymvJ4clcmrSPslrwV0ObMsQTBv1Zud13zKuYk8KDMmYYF+nbrKAI2J
	 q3nYtF8kXZ48hg87n7vYG7IybFUlUoyT7XFJMvziEqtD4S8pDy2U5fK/bor/87yQkjZ55
	 Q4WmujqhlbqRKG4DdIib3Eu9e8q16vT56fyHkAQ/C/rr25Lw16OoqZsg+3vawfC9g8RRi
	 e7NUUKLoR10/BqeWoulcHo2LBFsJRmu/YFkZN6hr7WkFt/yrP9fNcA/weUPd8VRLsJO9q
	 SGQ75EhJA5xlzKZgAdErQL4/1SxPRhDI+sKiQKlIBxcvG8srXyE8pyvbcJDquEyc7mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676558;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/8JWrte19tuuSN1XgA+ohrdE7n24Y9GkNaa/ZG/W5a8=;
	b=rpw6nZLIo8pofgupCwVpKzrjfEWpVIIiqORZUuzomwPpP9jLTAb8DPCkqXak1L6njJ+K
	 UFUnYRlsrmUlFWuoWrERJCcI0bM287y5AhjJKOuKGmyg7k2A9YW7txTHI2I+IsAxR2SWw
	 5IPXmPRG8rfN7pG+nm8ewDVzMoRro3fuQZhSm/YMHCvx7yWmcyawfzR15opVOTRRHxwq9
	 QFpCP0OIgdQpgY+G2EqCgbV19jwaOsIhdNrzW8FXtgmC4NlxJdeK9yVqTDeZ82deyZKRA
	 7EY2mzFFbdRlGFcgkvzU1Cj7kxeSOYR5bABJTKDGcFQfsxcSGhlk77xZ89uw1U9a5LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lAoW3ZIa;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7469E606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7469E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lAoW3ZIa
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 97A361476;
	Mon,  7 Dec 2026 12:49:12 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.80.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 570CC3F86F;
	Mon,  7 Dec 2026 12:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796676555; bh=bET/pUPuO3tgbvBxUHbWPVaI1egCIOHqHE97z5krleU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=lAoW3ZIaBW2Z8BVkNbkDFUrWZd5HHHxcfC2bFgNXCet+0t5IvdDABtgPiQk6TK/Dc
	 233L1fjJmy6FD/UQcZxgmkF0Z2ai34K5jE2EbucpneXwUC6b7WHOpXrQeePkUXI+pL
	 L87ItO9RZ/QWYerEmVlewYgUGUHPusuuI/e52zFk=
Message-ID: <256df57e-2cdf-48de-9a9f-91514a65aaf4@arm.com>
Date: Mon, 7 Dec 2026 20:49:08 +0000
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
Subject: Re: [PATCH] arm_mpam: resctrl: reset a CPU's default PARTID/PMG when
 it comes online
To: Fenghua Yu <fenghuay@nvidia.com>, James Morse <james.morse@arm.com>,
 Reinette Chatre <reinette.chatre@intel.com>, Will Deacon <will@kernel.org>,
 Dave Martin <Dave.Martin@arm.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Kevin Huang <kevinhuan@nvidia.com>,
 Shaopeng Tan <tan.shaopeng@fujitsu.com>, Richard Cheng <icheng@nvidia.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261207155635.28851-1-fenghuay@nvidia.com>
 <fb92024c-ec80-45ec-b6dc-742cfa1abd64@arm.com>
 <f4591c49-fc81-444f-bfb0-0a0fb157a60b@nvidia.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <f4591c49-fc81-444f-bfb0-0a0fb157a60b@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Fenghua,

On 07/12/2026 19:58, Fenghua Yu wrote:
> Hi, Ben,
> 
> On 12/7/26 09:06, Ben Horgan wrote:
>> Hi Fenghua,
>>
>> On 07/12/2026 15:56, Fenghua Yu wrote:
>>> The per-CPU default PARTID/PMG survives CPU offline, and
>>> mpam_thread_switch() installs it for a default-group task. resctrl puts
>>> an onlined CPU in the default group, but mpam_resctrl_online_cpu() never
>>> resets the per-CPU value, so a CPU offlined from a group with a bandwidth
>>> limit comes back in the default group still applying the old group's
>>> PARTID. A default-group task on it stays throttled until the CPU is
>>> explicitly reassigned.
>>
>> Oops
>>
>>>
>>> Reset the CPU to the default group's closid/rmid from the arch online
>>> hook before resctrl_online_cpu(), as x86 does with clear_closid_rmid()
>>> in resctrl_arch_online_cpu().
>>>
>>> Signed-off-by: Fenghua Yu <fenghuay@nvidia.com>
>>> ---
>>>   drivers/resctrl/mpam_resctrl.c | 10 ++++++++++
>>>   1 file changed, 10 insertions(+)
>>>
>>> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
>>> index 5468367776e2..63d3846b4e3a 100644
>>> --- a/drivers/resctrl/mpam_resctrl.c
>>> +++ b/drivers/resctrl/mpam_resctrl.c
>>> @@ -1803,6 +1803,16 @@ int mpam_resctrl_online_cpu(unsigned int cpu)
>>>           }
>>>       }
>>>   +    /*
>>> +     * The per-CPU default PARTID/PMG outlives CPU offline and is what
>>> +     * mpam_thread_switch() installs for a default-group task. resctrl
>>> +     * puts an onlined CPU in the default group, so give the CPU the
>>> +     * default group's values too. Otherwise it keeps the policy of the
>>> +     * group it was in when it went offline.
>>> +     */
>>> +    resctrl_arch_set_cpu_default_closid_rmid(cpu, RESCTRL_RESERVED_CLOSID,
>>> +                         RESCTRL_RESERVED_RMID);
>>
>> Why did you choose to fix this in the architecture code? To me it seems that, whilst this is an MPAM
>> specific bug, the policy of a CPU coming back online in the default group is a cross-architectural
>> concern that should be managed from resctrl. How about calling
>> resctrl_arch_set_cpu_default_closid_rmid() from resctrl_online_cpu() and dropping the arch specific
>> handling in x86?
>>
> My previous patch is like what you are suggesting. Only concern was this way will change both x86 and generic resctrl.
> The current patch is much smaller.
> 
> I will change to the previous patch based on your suggestion.
> 
> Another thing is: do we need to add Fixes tag and back port this patch to stable? 
If yes, is this the fixed commit in 7.1?> 9d2e1a99fae58ce992f147bdf83b5d9089f70b27    arm_mpam: resctrl: Add plumbing
against arm64 task and cpu hooks

I'm never quite sure of the fixes tag policy. The commit you suggest is just adding arch hooks whose implementation is
not being changed here.
Perhaps we just want when you can start MPAM with resctrl?

fb481ec08699 arm_mpam: resctrl: Call resctrl_init() on platforms that can support resctrl

Or perhaps the commit introducing the hotplug handler. That's less relevant if you fix it in the resctrl code though.

09e61daf8e96 arm_mpam: resctrl: Add boilerplate cpuhp and domain allocation

Thanks,

Ben


> 
> Thanks.
> 
> -Fenghua

