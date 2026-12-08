Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748539;
	b=ot/rNODVoc+uWrqeqZQEzM1vZFW1ybfeSDBq4qTi3k/mfd/IN9gaDH364eTFf5t2anNJ
	 4x/WSV+vv2tCzg4M1ocEN+Uvr9LM/dkwqXlz+lQNVs3jMZhWYoVjyV3gVpov4iYZ2Ujn5
	 ENfcouNa8pyU+MqipvikoMMdcugZJP0IoRVD7lPd7K91XtDh7FJSjSbHsVb23phdybM+s
	 K44j3M5tXLUI66dI2alXdS4vBd9Z6dZ62zCo3ocoCiBx/7vSy3rkigss0UrgSM7uZrWKL
	 NXBKVYNbeghVRlrS2WwqLWTLW1HloL30NToHx7SQbCuZPN4V9JmnDZRUbAaU+a2HJ1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748539;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MjcAEnSVQJ2BcsBsyddHMqOhmMNwSObfx0jShSDkNDI=;
	b=f3dlCGtUPj+eVzYPa2B64HdCnlxM+9mGS7FxybGGy7auoabFPu0beBOmQ+tnUu+F0UqQ
	 4wJ5Vvi7UNYNQLiuW46HdvHctXSjMOdArshAcc5KOxKRPn+/P0PilmA58e091FjxaNSQB
	 1BVsBQ2SIh1B+CWjy+6d3J4DvEX8GSXvLnBNCebJuLhftr+F2pUDsSoOycYi3Kjk4ZV+M
	 xsgW0exnv7yA6E6a3YT/M3DVfA1ZHa3t8RzvQu8dg7iYRrPldJN2APkJGwVY3kn/wfVbU
	 7H0l7H4eKDENAxLW9uhLZMcaDepPq/qxc8DPnz1gfvh1hvCpP9FHQlDsDKp6IR9MKUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="S/xXr+IA";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66B11606A6AB
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B11606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=S/xXr+IA
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0734A1476;
	Tue,  8 Dec 2026 08:48:56 -0800 (PST)
Received: from [10.2.212.8] (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7D3D43F86F;
	Tue,  8 Dec 2026 08:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796748538; bh=UhUOmLtK/FC/0VfABTL1N8ZBFt06019rTGQU7IQed6s=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=S/xXr+IA67EV24OLJrZFh6lpLQBVuD00zsWPT5p2ZMXp3OKjyL9gTVgHQq7zgyL1R
	 PcopyxaHtN0XuyjUx6aVsnWZPc5P4NLaWboV9ELATTn90iqVB7bPHPEOdVjm9TXvNl
	 1jiNnfjCpAObUab70sPXvxWCFAJPjo1Kj4GEARJY=
Message-ID: <b1caa332-958c-421d-8512-ade8a7698f8d@arm.com>
Date: Tue, 8 Dec 2026 16:48:56 +0000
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
Subject: Re: [PATCH v4] arm_mpam: resctrl: Use the domain's counter ID
To: Jinjie Ruan <ruanjinjie@huawei.com>, james.morse@arm.com,
 reinette.chatre@intel.com, fenghuay@nvidia.com, jic23@kernel.org,
 will@kernel.org, tan.shaopeng@jp.fujitsu.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261124074552.1701376-1-ruanjinjie@huawei.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261124074552.1701376-1-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jinjie,

On 24/11/2026 07:45, Jinjie Ruan wrote:
> resctrl assigns MBM counters per domain: mbm_L3_assignments takes a
> domain ID, a group can have a counter in one domain and none in
> another, and resctrl_arch_cntr_read() and resctrl_arch_reset_cntr()
> are given the counter to use.
> 
> The driver ignores that counter and looks the monitor up in
> mbwu_idx_to_mon[], indexed by CLOSID and RMID.
> resctrl_arch_config_cntr() fills that array without looking at the
> domain, so each group has one monitor for the whole resource.
> Whichever assignment is written last selects the monitor the group
> reads in every domain.
> 
> For example, with the counter ID each group uses for mbm_total_bytes
> on each domain and "_" for none:
> 
>                                 domain 0         domain 1
>   mount, mkdir g1               default=0 g1=1   default=0 g1=1
>   unassign both on domain 1     default=0 g1=1   default=_ g1=_
>   assign g1 on domain 1         default=0 g1=1   default=_ g1=0
> 
> g1 is assigned the lowest free counter on domain 1, counter 0. That
> assignment is the last one written for g1, so it selects the monitor
> g1 reads in every domain. On domain 0, g1 uses counter 1, but reads
> the monitor of counter 0:
> 
>                       counter whose monitor is read on domain 0
>                       default      g1
>   expected            0            1
>   actual              0            0
> 
> That is the default group's monitor.
> 
> Translate the counter ID with assigned_counters[], which maps a counter
> ID to a monitor of the class and is valid in every domain.
> 
> mbwu_idx_to_mon[] is left alone: resctrl_arch_config_cntr() still fills
> it, but the read and reset paths no longer consult it, and a future
> default mbm_assign_mode may use the array, so removing it can be
> considered separately. Unassigning a counter now resets its monitor,
> where before the lookup made the reset a no-op; the monitor is reset
> again when the counter is next assigned.
> 
> Fixes: a5ff6ef2d73e ("arm_mpam: resctrl: Add resctrl_arch_cntr_read() & resctrl_arch_reset_cntr()")
> Suggested-by: Ben Horgan <ben.horgan@arm.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Cc: <stable@vger.kernel.org>

I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1] I've reworded
the commit message to include the user visible effect and changed the subject to
"Choose the mbm monitor index using the cntr_id from resctrl"

[1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/

Thanks,

Ben
