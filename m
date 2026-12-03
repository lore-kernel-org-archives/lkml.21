Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317412;
	b=WiQeEWavS3osTsQt2o2OBXxvQ0lrLtHaJEOWvst+7PD2z6y207H/yAJ1aZEdi6MJ9T1x
	 yF9a/99gOYPbDoZDsPfainCuMYjVYRcwB6zpfbUhYKaEURdHtpqMdZZR6BetYAAd6Dzga
	 0yUm6v6j793JkuY+67AUnSlyDMIkBVF9avJgZPQ1roljvptNWAy3CeqmhtZOo1FCxELtM
	 E/z4ppgPNlvABtl0h8ic51OG6814vcTJ3PztKaOP84nN4c8dI18ltu3UE2D11OEjU0Nve
	 keG1BkEKcFOfsXJ49dWWz+KFR3KeDa31gPaOHeXmON9BlI6/wtlJDU6xILPRoBp79oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317412;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=P1kQmA7EvNuEiZ8nGuUqCUsyLgZJPHJVVFHWixEGaJ0=;
	b=RVbykMp95Z/kDJeQRlfwmuuNZmJLxMCCmFbsH7ZkEME1dC6u+0hziE5lxn3atLDGEZBr
	 4Jmd5D1KDIfRt0WmlnownXstvmfVBnyAjHdmm3Doe5Jh9RPH+YyJ4xvQEI3ilRLGKj77F
	 ibUphpVlJZJkp5FF8MUh/BCy/zsAFtRwaz5QQb6w71ltfxMjjRc4C3tXZdkJu7O7fV6m8
	 V7WJLpKRyCh54u/Wt3aQvNeSwDnKdUeaeHmdPPMyUU4VYMO8A3u8tgkiCdEVevkH8IIXK
	 oP7WlStcQ1SUo7XISTL+L5e8cJUNWUPQpanxaMvjhel2rT9Nu0BAsBhZWamvM87zjbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pq5b59UC;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B256606A681
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B256606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pq5b59UC
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D7BAE1477;
	Thu,  3 Dec 2026 09:03:27 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.91.231])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1FF553F7D8;
	Thu,  3 Dec 2026 09:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796317410; bh=tyGEd4T7C28/FZFnIblHtvvfMCqpU8BYyrjXQzb2bWQ=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=pq5b59UCGRcTdcF082Hu20Rr3miisuNOn7ygxf3Q8nlKm3Y87jv/yLljN+6vpZ1Dv
	 Us9oVDZlBJyZSsxWiCKNwikqCwgoou372FN8yZaDn8X5EyX0UUWJJ58rFps02YEBCV
	 m5b8cgzUfFZ5uYadK6Qzb5uqzGIbY04OVLWXX7bg=
Message-ID: <eafea8c3-589a-444d-9a2f-24a882456fb7@arm.com>
Date: Thu, 3 Dec 2026 17:03:26 +0000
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
Subject: Re: [PATCH v5 1/3] arm_mpam: resctrl: Leave CDP off when there are
 too few PARTIDs
To: Jinjie Ruan <ruanjinjie@huawei.com>, james.morse@arm.com,
 reinette.chatre@intel.com, fenghuay@nvidia.com, jic23@kernel.org,
 zengheng4@huawei.com, tan.shaopeng@jp.fujitsu.com, gshan@redhat.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118113532.638039-1-ruanjinjie@huawei.com>
 <20261118113532.638039-2-ruanjinjie@huawei.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261118113532.638039-2-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jinjie,

On 18/11/2026 11:35, Jinjie Ruan wrote:
> Enabling CDP requires at least 2 PARTIDs. If there are too few PARTIDs,
> resctrl_arch_set_cdp_enabled() returns -EINVAL, but only after it has
> recorded CDP as enabled, halved the monitor count and turned off the
> mbw_max MBA control. resctrl then believes CDP is off, which leaves the
> two sides out of step and the halved monitor count and the missing MBA
> control are not undone.
> 
> Check the PARTID limit before anything is changed so a failed enable has
> no effect.
> 
> Fixes: 6789fb99282c ("arm_mpam: resctrl: Add CDP emulation")
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Reviewed-by: Gavin Shan <gshan@redhat.com>
> Cc: <stable@vger.kernel.org>

CDP is under CONFIG_EXPERT at the moment so no need for Cc stable.

Thanks,

Ben

> ---
> v5:
> - Add Reviewed-by.
> - Remove the unnecessary stable version.
> ---
>  drivers/resctrl/mpam_resctrl.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
> index 5468367776e2..aa3b3a093857 100644
> --- a/drivers/resctrl/mpam_resctrl.c
> +++ b/drivers/resctrl/mpam_resctrl.c
> @@ -210,6 +210,9 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
>  	if (enable)
>  		pr_warn("CDP is an expert feature and may cause MPAM to malfunction.\n");
>  
> +	if (enable && mpam_partid_max < 1)
> +		return -EINVAL;
> +
>  	/*
>  	 * resctrl_arch_set_cdp_enabled() is only called with enable set to
>  	 * false on error and unmount.
> @@ -239,9 +242,6 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
>  		mpam_resctrl_controls[RDT_RESOURCE_MBA].resctrl_res.alloc_capable = true;
>  
>  	if (enable) {
> -		if (mpam_partid_max < 1)
> -			return -EINVAL;
> -
>  		partid_d = resctrl_get_config_index(RESCTRL_RESERVED_CLOSID, CDP_DATA);
>  		partid_i = resctrl_get_config_index(RESCTRL_RESERVED_CLOSID, CDP_CODE);
>  	}

