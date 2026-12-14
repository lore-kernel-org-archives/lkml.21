Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244982;
	b=gGf7iqQIBynRrMxnpNUCJzcySzZ0yuqf/YHk6QGc1UEzCyp92r2df7ZAAN76GpfKeLIu
	 pJOkz4F+vUpEMl9BUShcEoDJB/wXiH2u/jjWjIgq9sd1bjhnMYMsXCg5vpFZc7zLAtx8V
	 UIEgLI6LOWrPgcODypD7BvJpCAlne1kB0JRO6GXY2z7TaN0kDasxkr7Gkm6Vv6ShuaxLy
	 93IcHhcZ/p8FYHUIhqV02PIeFUNdbytzy+42ZBCkeZWjS/VldYNM2s12svh6cQtKC39CZ
	 iXgkc8O5HuvGnL7rfWv7gZlC8R2PYHhD+JKhcwYa3JKBuK6QLYoMilnBfXyKlrIGZHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244982;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nR0zDKs54RMNDwc++/K3J169O9LvJdjTqS+lgGk/J8M=;
	b=MIVmUJznXWoA0m0BjPShFXabUDAjDe48VC+LtaEWTzZO3R/yx+0lchske2ylj5IqbVOy
	 rGPcHH2lgZKFd77Wckud4bvZHAhk89fSJ4ue0wD4c1pjTktj4dDdkggmMqVUAfENsouf4
	 K9dN3AtZzk2lwDi6Uu2mvS5enVe05L7FVN8RkxqLsgd3VVrrmVvz5JxXOAOmcqZS51kfx
	 QKXRu3FFOM/34KiMV1SANLd93F79D7dgvY+BLnGBOCE4tnrPLJtllIFXW5iXmwozmcj/a
	 mAgDaUGUJZaKM/z/KGTituPdb+AnhuQ0LFrSZk1XZplINqDLlWD7xh1sx+g/5UTxIQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JMnflVxO;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3209606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3209606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JMnflVxO
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 27E64143D;
	Mon, 14 Dec 2026 02:42:49 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.92.49])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0BD313F86F;
	Mon, 14 Dec 2026 02:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797244971; bh=f/v0PJ0foHG6LnivYCgHIV8A8n255sNsQ/j5HeYC+Qc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=JMnflVxOWpgj1v2JIRtxKymSyNT6neFgt3ZCy26yijCHOJVAnkGSwtvbrQ2OF5qy8
	 36ZR5OoCTW6EdgqElNmePSwRSNHxKtV8E6u7/zm0JvjJoMqDo6PgzW21nVeFgkS871
	 2YQ1UGyotshAdfz79MX61mfjYgakjc46iG4ak3qk=
Message-ID: <5b965479-1461-484d-a92e-7d1a8e10a9f3@arm.com>
Date: Mon, 14 Dec 2026 10:42:45 +0000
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
Subject: Re: [PATCH RFC v1 0/6] arm_mpam,resctrl: expose MPAM MBW_MAX hard
 limit
To: Fenghua Yu <fenghuay@nvidia.com>,
 Reinette Chatre <reinette.chatre@intel.com>, Tony Luck
 <tony.luck@intel.com>, James Morse <james.morse@arm.com>,
 Will Deacon <will@kernel.org>, Dave Martin <Dave.Martin@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Shaopeng Tan <tan.shaopeng@fujitsu.com>, Chen Yu <yu.c.chen@intel.com>,
 Babu Moger <babu.moger@amd.com>, Drew Fustini <fustini@kernel.org>,
 Vikram Sethi <vsethi@nvidia.com>, Shanker Donthineni
 <sdonthineni@nvidia.com>, Newton Liu <newtonl@nvidia.com>,
 Richard Cheng <icheng@nvidia.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261109212937.1409570-1-fenghuay@nvidia.com>
 <10d97df6-ccfc-4025-9773-0ebe7421cbaf@arm.com>
 <f9fd7a4c-392f-41ae-b4ee-def859f4ab86@nvidia.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <f9fd7a4c-392f-41ae-b4ee-def859f4ab86@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Fenghua,

On 09/12/2026 00:29, Fenghua Yu wrote:
> Hi, Ben,
> 
> On 11/17/26 05:43, Ben Horgan wrote:
>> Hi Fenghua,
>>
>> On 09/11/2026 21:29, Fenghua Yu wrote:
>>> This series exposes the ARM MPAM MBW_MAX HARDLIM bit through resctrl.
>>> The MBA schemata line sets the maximum bandwidth. HARDLIM selects
>>> whether that maximum is a hard limit. It is a per-domain 0/1 value, not
>>> another percentage, so it is a separate control on the MBA resource
>>> rather than a second bandwidth percentage.
>>>
>>> MPAMF_MBW_IDR.MAX_LIM reports how the implementation encodes that limit.
>>> When the probed value is 0, this kernel treats HARDLIM as read/write.
>>> When MAX_LIM is nonzero, or the platform has no hard-limit control, the
>>> schemata line is omitted.
>>>
>>> The line follows the MSC, the same way the bandwidth line does. A cache
>>> MSC uses cache ids:
>>>
>>>            MB:1=100;2=100
>>>     MB_MAXHLM:1=0;2=0
>>>
>>> A memory-level MSC uses NUMA node ids:
>>>
>>>            MB_NODE:0=100;1=100
>>>     MB_MAXHLM_NODE:0=0;1=0
>>>
>>> Please advise if "MB_MAXHLM" on cache ids and "MB_MAXHLM_NODE" on
>>> NUMA ids meet the new naming conventions.
>>
>> It doesn't look to match the naming convention to me.
>>
>> I was expecting: <resource_type>_<scope>_<control>_<control_param>.
>>
> 
> So is hardlimit name on numa node "MB_NODE_MAXHLM" OK for you?

To fit that pattern it would need an underscore between the MAX and the HLM.

I wonder if using 'HARD' rather than 'HLM' makes the meaning of the configuration clearer. What do you think?

Thanks,

Ben

> 
>> Reinette asked you your view on this here:
>> https://lore.kernel.org/all/e13cf2e7-3956-4069-ac43-c65e874c6109@intel.com/
>>
> I will add boolean type for hardlimit in RFC v2.
> 
> [SNIP]
> 
> Thanks.
> 
> -Fenghua

