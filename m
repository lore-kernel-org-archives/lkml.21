Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586887;
	b=xXRsGRLIcJpr8q8wXw3XApSHOw8bDDLwrNZ4nP1e/0ZVYUh7ICWAXySwZQ3Q5txJlsXh
	 93czo5MOGYVvKPeQ6jJkNtK9zfVVL64H7j6YPFEjkhzTtPzevVy3nRw8UaoCHx+mZvcU4
	 eoD8Gw2FHLSBM9CTNIZWHyFa92J4jU4lsSxmUTnj0Z1OVi/A7kP0S0v3mrJacA/YWSjCE
	 9tVM+YCYwjfxO+X7Wh0/l6M7/cQRdDCduGsnhfoYHI+4mLu6r1ndqcSF7NxTMuBjGmpHH
	 cepM/mQOblnvZvE1gDzZrqS52SvR1jSjKxrNevvFU+ReeDyfDIVgfbNzpvnbKFyqKIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586887;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FtUq7MWReh2Ah2zM/NDsZ5pNFSdq49fiRx/w2Hvt9K4=;
	b=oX5DCgbvhUbDw4aV/PdVwZZp0UOnZvxWaRV8l6F5Bu1qldqDo4nS02m+XrYizJaJxc3R
	 FBWoGxVmRgJQn1VQlBwaEoedNCiS+DHuMK54PgDzm1fdYgIRLdbE2ng8LfND/R45FgbZM
	 lMflYi+y0JZLEABmMLKmI2VODUDG7jTiChKc8mUjZseq743TOQStHQuPBBKha+QPdp+sx
	 q1l/WtjiCyQjA+OkU4gVjZ7LTS2iAPjTaigLXcRHuLqV+c0HwAV8ghSDWmt73hgv+eJCR
	 Oh77bRCcfbD78SpnLqZrNScS8jXiESpMdWwc2bTGdoXS/DI+UiWjLvHDsHmSVXzls0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=u9AC+VIq;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B184606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B184606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=u9AC+VIq
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B1AC7143D;
	Fri, 18 Dec 2026 01:41:23 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.81.85])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0FFC73F632;
	Fri, 18 Dec 2026 01:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797586886; bh=MElMjVr7vvgml1359Cq612TdTwkB6bAJdx0KoU8HkUI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=u9AC+VIqivC7F1CkbAgpDR+L6DImmeg8TE8LajmvASIXFRVZxpM04xNkc8NvbZQiH
	 AporG65Umc0IiKyGe6LZHA3LH3SciXFXEEZcwmUyAzk+4z/Wsc+xB4PuulmQP8cHMQ
	 w4yn4aQoCD194Yw3WMQgpV7+u2JUPLA8klnQ0aLI=
Message-ID: <ce804404-6f9b-400c-b959-801a627ff52c@arm.com>
Date: Fri, 18 Dec 2026 09:41:23 +0000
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
Subject: Re: [PATCH] arm_mpam: Clean up monitor after CSU NRDY probe
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
 James Morse <james.morse@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>,
 Fenghua Yu <fenghuay@nvidia.com>, Catalin Marinas <catalin.marinas@arm.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261218034814.71152-1-jiangtianfeng@linux.alibaba.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261218034814.71152-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiangtian,

On 18/12/2026 03:48, Jiangtian Feng wrote:
> mpam_ris_hw_probe_csu_nrdy() selects monitor 0, changes its filter and
> enables it to test whether NRDY is hardware managed.  The monitor is left
> enabled with the probe filter after a successful probe, and MMIO errors
> after the enable write can also return without cleanup.
> 
> A later real read can otherwise encounter the leftover configuration and
> NRDY state instead of starting from a clean monitor configuration.

I don't see any real problem. If the mpam_read/write_monsel_reg() calls fail then a problem has happened in the MPAM-Fb
transport and MPAM will be in the process of being disabled and so worrying about the state we're leaving a monitor in
seems mute as we likely can't even change its state anymore. Am I missing something?

Thanks,

Ben

> 
> Clear the filter and disable the monitor on every exit after the enable
> write.  Preserve the original MMIO error or the hardware-managed result.
> Also clarify that only hardware-managed NRDY requires the firmware timeout.
> 
> Qoder, an AI coding assistant, helped identify and validate the probe
> cleanup.  The source-derived checks are not runtime or hardware validation.
> Cleanup is best-effort and preserves any original MMIO error.
> 
> Fixes: ccad6001be5c38426ccf45790c411467ad3c03c6 ("arm_mpam: Improve check for whether or not NRDY is hardware managed")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
>  drivers/resctrl/mpam_devices.c | 24 +++++++++++++++---------
>  1 file changed, 15 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
> index 27abf60f4d67..61f2e853c55e 100644
> --- a/drivers/resctrl/mpam_devices.c
> +++ b/drivers/resctrl/mpam_devices.c
> @@ -928,29 +928,35 @@ static int mpam_ris_hw_probe_csu_nrdy(struct mpam_msc_ris *ris)
>  		return ret;
>  	ret = mpam_write_monsel_reg(msc, CFG_CSU_CTL, ctl_val);
>  	if (ret)
> -		return ret;
> +		goto out_cleanup;
>  
>  	ret = _mpam_write_monsel_reg(msc, MSMON_CSU, MSMON___NRDY);
>  	if (ret)
> -		return ret;
> +		goto out_cleanup;
>  	ret = _mpam_read_monsel_reg(msc, MSMON_CSU, &now);
>  	if (ret)
> -		return ret;
> +		goto out_cleanup;
>  	can_set = now & MSMON___NRDY;
>  
>  	ret = _mpam_write_monsel_reg(msc, MSMON_CSU, 0);
>  	if (ret)
> -		return ret;
> +		goto out_cleanup;
>  	/* Configuration change to try and coax hardware into setting nrdy */
>  	ret = mpam_write_monsel_reg(msc, CFG_CSU_FLT, 0x1);
>  	if (ret)
> -		return ret;
> +		goto out_cleanup;
>  	ret = _mpam_read_monsel_reg(msc, MSMON_CSU, &now);
>  	if (ret)
> -		return ret;
> +		goto out_cleanup;
>  	can_clear = !(now & MSMON___NRDY);
> +	ret = (!can_set || !can_clear);
> +
> +out_cleanup:
> +	/* Do not leave the probe monitor enabled with a stale filter. */
> +	mpam_write_monsel_reg(msc, CFG_CSU_FLT, 0);
> +	mpam_write_monsel_reg(msc, CFG_CSU_CTL, 0);
>  
> -	return (!can_set || !can_clear);
> +	return ret;
>  }
>  
>  static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
> @@ -1096,8 +1102,8 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
>  				hw_managed = err;
>  
>  				/*
> -				 * Accept the missing firmware property if NRDY appears
> -				 * un-implemented.
> +				 * A missing NRDY timeout is an error only when
> +				 * NRDY is hardware managed.
>  				 */
>  				if (fw_has_nrdy_err && hw_managed)
>  					dev_err_once(dev, "Counters are not usable because not-ready timeout was not provided by firmware.");

