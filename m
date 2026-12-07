Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663189;
	b=cLRQ9CBhIHeIVxzVlv0apKbNehD1z6jmaq1VkC2qbOSMJr/GpU5TmG52IjM5erOJkSmp
	 B5QKyCBRgUZDimY57XE56H7/Ye8lc+Yqif2n4X1hWOMY6jEGA1JqZrbwSckmRLPbwj2Kp
	 stcUEExFSDPI5ox2BYhtNXaMTNfa1N9R+pduK6aBXRe61Ajh71SJg39XyTRacnf1ZJtJu
	 ZQs0x365wTtaSUEhvY3L6J9J55CL38BYGlCh9UHoU0TeX3wIuPeGVj2ouMMr27EJPv2cm
	 WOA9obcz64TvoR9ViAhOEfG9UL7V/kEW5qhV740sq64gcGniNsLCn/7EEfEbshLuPzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663189;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kcVemmIT8ZCTFBMOwCxFJTY9WxrDnb6UcAvMWvV4g7c=;
	b=eafnrjw0NVIzGS9LjSxAuJJ0ZEahpgy3ArS1sJ8QERqSUrlPBOW4WfXGNVlmwVfkhGZH
	 0q3OxtR0C5hzcKwhQmtB9dvVvFAYCk6lxNELRydsnU3QD6ed5Bi303m6mBHdSxSQJtUKq
	 O9VlwjUmaaTb1mSz8Hn8/gqaltiYhvzXH9QcP1vhtwHVmh3PCZ08AQG7qW6Bk9rAipZfc
	 5LeCrtuZBcN+JwRgik4UOFAz/JESdGeNN6eAcyIr9ojlDs7bmc7JEIbhmQ/jwXy9ikgc5
	 SHQ0VJle8ymx41XPizVZANCcmbYZx11WHQV4lmFgC8rJn2FxK8dym7lRhBuAL5/rehg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NUZlKCcQ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 975A6606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 975A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NUZlKCcQ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 426091476;
	Mon,  7 Dec 2026 09:06:24 -0800 (PST)
Received: from [10.2.212.8] (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4E88D3F7B4;
	Mon,  7 Dec 2026 09:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796663187; bh=Om/T3GWaoo0+pC39TF10jninnuL5q/aL+uINJ08cFfw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=NUZlKCcQCeyK6Ae5iIKzyhVmA0W1A4s9ycTSRMK9LEi+M75fk09XLsTZpGXvGYH3N
	 cj4sm0NCZr2+mtg6SvkQbyIAs+ezntdyA/Wzwq8Ew/jQ/Sf2PJUOKnlwrCUUrv9/d4
	 Ah14jIbPQAtU4P1ZqW92fJ+7ZQzQ+J5P2PaEwymk=
Message-ID: <fb92024c-ec80-45ec-b6dc-742cfa1abd64@arm.com>
Date: Mon, 7 Dec 2026 17:06:23 +0000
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
Subject: Re: [PATCH] arm_mpam: resctrl: reset a CPU's default PARTID/PMG when
 it comes online
To: Fenghua Yu <fenghuay@nvidia.com>, James Morse <james.morse@arm.com>,
 Reinette Chatre <reinette.chatre@intel.com>, Will Deacon <will@kernel.org>,
 Dave Martin <Dave.Martin@arm.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Kevin Huang <kevinhuan@nvidia.com>,
 Shaopeng Tan <tan.shaopeng@fujitsu.com>, Richard Cheng <icheng@nvidia.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261207155635.28851-1-fenghuay@nvidia.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261207155635.28851-1-fenghuay@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Fenghua,

On 07/12/2026 15:56, Fenghua Yu wrote:
> The per-CPU default PARTID/PMG survives CPU offline, and
> mpam_thread_switch() installs it for a default-group task. resctrl puts
> an onlined CPU in the default group, but mpam_resctrl_online_cpu() never
> resets the per-CPU value, so a CPU offlined from a group with a bandwidth
> limit comes back in the default group still applying the old group's
> PARTID. A default-group task on it stays throttled until the CPU is
> explicitly reassigned.

Oops

> 
> Reset the CPU to the default group's closid/rmid from the arch online
> hook before resctrl_online_cpu(), as x86 does with clear_closid_rmid()
> in resctrl_arch_online_cpu().
> 
> Signed-off-by: Fenghua Yu <fenghuay@nvidia.com>
> ---
>  drivers/resctrl/mpam_resctrl.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
> index 5468367776e2..63d3846b4e3a 100644
> --- a/drivers/resctrl/mpam_resctrl.c
> +++ b/drivers/resctrl/mpam_resctrl.c
> @@ -1803,6 +1803,16 @@ int mpam_resctrl_online_cpu(unsigned int cpu)
>  		}
>  	}
>  
> +	/*
> +	 * The per-CPU default PARTID/PMG outlives CPU offline and is what
> +	 * mpam_thread_switch() installs for a default-group task. resctrl
> +	 * puts an onlined CPU in the default group, so give the CPU the
> +	 * default group's values too. Otherwise it keeps the policy of the
> +	 * group it was in when it went offline.
> +	 */
> +	resctrl_arch_set_cpu_default_closid_rmid(cpu, RESCTRL_RESERVED_CLOSID,
> +						 RESCTRL_RESERVED_RMID);

Why did you choose to fix this in the architecture code? To me it seems that, whilst this is an MPAM
specific bug, the policy of a CPU coming back online in the default group is a cross-architectural
concern that should be managed from resctrl. How about calling
resctrl_arch_set_cpu_default_closid_rmid() from resctrl_online_cpu() and dropping the arch specific
handling in x86?

Thanks,

Ben

> +
>  	resctrl_online_cpu(cpu);
>  
>  	return 0;

