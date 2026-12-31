Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742118;
	b=yBt2td7Gu3kXxtQt4xkhqQoGdbI/fmZTMG8Rfy4Y60zFAnENUruAoHqF5MO7YOzkO9db
	 jnSURP6QpUld5R6E9NFJQNPzFLGJLt/q8tTUuW9wH42GPsVxzQEZct4NGSg2bjObgMyp5
	 flOlP20wdyyLwki6EgBddun+uHLewR+2AS84kytBbK6BEYtQSif4Gsjz6DOis7N+WSIF8
	 CA4QgMuXAGD+x3e/fu6L4EmiT9DfrQXlODtft9LYi/XXLRYM61vOq+gbc4DiXMIUdttJy
	 oF5eLET/oXIlD/8bo9CfJYMxiEkiH7V8MeP7flEQ4+TkOhYF77XwkNMPgBA8x6AV5NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742118;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Myw39BuByy+vMx6TjWmMbw7yZu6HIoiMYC79Maof2Dw=;
	b=QWDBu0ojTFs9VJfPaoC9ICQU2ltvHWXow+hZc3qK3i+HLw2ozKQJ658rECY8g464arcd
	 uRktydeEbrt844hobAzVa2VXfG6dQG4cj+aP09H7R89FptYd1OuHl0OGLbDtMAxlESK0g
	 Vnt7mJxUIqq34/VtWnoB2Hjsy4B68/eYfmnmrl2wKl1dOZ3NhWBuz4uUON9dNGtoN77X9
	 Hw/W9DS8vqGuOGOG9sZVT8jUN9U14qsOL2OS1R6+/XDUsQyMLHCeqZtWdnmN1fh/fbkXx
	 zIGzJ7lOZ+8DR8GueQeJLmcMasFUI+0/C8mUgbbFIjY5ojgYktCHsxVSFHMokbwFj/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LibITBGR;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8DC8606A68B
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8DC8606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LibITBGR
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 566E0497;
	Thu, 31 Dec 2026 10:35:14 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.83.112])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B8E003F673;
	Thu, 31 Dec 2026 10:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798742117; bh=7uT3+c4C4VfKpWJKqZS7S3qf76faUmZMhkQhRRF5yxE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LibITBGR1FkCfJO7KOqaeAThJENrotlwCBJfg1XDPwucPQhMVbznR6uMMaSoCbbb8
	 WV59AbwPvAeNwU3xxdqrhGiDHaK9bRv8UDoM8HtqRxmVbTFk31S7tCacn5L7Jl1E0e
	 et6UyUp4/ZdTqrbWFHarknW1wkcS2smR9kW6PB6M=
Message-ID: <bd3a67f1-2f67-425a-b0f0-be54491ddf8f@arm.com>
Date: Thu, 31 Dec 2026 18:35:13 +0000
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
Subject: Re: [PATCH 1/2] arm_mpam: register native MB_L3_MAX control for the
 MB resource
To: "ping.li" <leeonion.muyu@gmail.com>, james.morse@arm.com
Cc: reinette.chatre@intel.com, fenghuay@nvidia.com,
 linux-kernel@vger.kernel.org
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <20261216035201.2924164-1-leeonion.muyu@gmail.com>
 <20261216035201.2924164-2-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261216035201.2924164-2-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ping,

Having another look at this and I've got one more comment below.

On 16/12/2026 03:52, ping.li wrote:
> From: Ping Li <leeonion.muyu@gmail.com>
> 
> The generic control framework only offers 'native' control mode when a
> legacy control has backing controls in its emulated_by list. The MPAM
> driver registers only the default percent control, so this list stays
> empty and MPAM systems boot with control_mode [legacy] and no native
> option.
> 
> Register the missing backing control of the legacy percent 'MB'
> control: MBW_MAX itself. MPAMCFG_MBW_MAX is a fraction of the
> theoretical peak bandwidth (fract16), so the control is declared
> proportional with resolution 65536 - a native schemata value is the
> raw MBW_MAX threshold the hardware takes, with no percent conversion
> and no platform calibration needed to use it.
> 
> - mpam_resctrl_control_init(): register the MAX control in the legacy
>   MB control's emulated_by, so it is only exposed in native mode.
> - resctrl_arch_update_one()/resctrl_arch_get_config(): dispatch by
>   control name; the native control stores and returns the raw value.
> - add/remove_cpu_ctrl_domain(): create and offline domains for backing
>   controls. They are not in r->controls, so for_each_resource_ctrl()
>   skips them; the domains share the component with the backed control.
> 
> PoC-quality: values of the legacy and native control share one
> mpam_config (one hardware register, two views).
> 
> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
> ---
>  drivers/resctrl/mpam_resctrl.c | 71 +++++++++++++++++++++++++++++++++-
>  1 file changed, 69 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
> index 6da8eed215c7..7717e597b975 100644
> --- a/drivers/resctrl/mpam_resctrl.c
> +++ b/drivers/resctrl/mpam_resctrl.c
> @@ -1290,6 +1290,37 @@ static int mpam_resctrl_control_init(struct mpam_resctrl_res *res)
>  		r->name = "MB";
>  		r->alloc_scope = RESCTRL_L3_CACHE;
>  		r->alloc_capable = true;
> +
> +		/*
> +		 * Backing control of the percent 'MB' control: only
> +		 * exposed in 'native' mode, hence emulated_by not r->controls.
> +		 */
> +		if (mpam_has_feature(mpam_feat_mbw_max, cprops)) {

The MB control should only be backed by MB_L3_MAX when the MSC is actually at the L3. To fit into resctrl the driver
allows an MSC at the memory to provide the MB resource when there is a single L3 and a single numa node. See
mpam_resctrl_pick_mba(). The single L3 and single numa node restrictions are provided by topology_matches_l3() and
traffic_matches_l3(). Once support node support is added [1], MB can be backed by MB_NODE_MAX when the MSC providing MB
is at the memory.

[1] https://lore.kernel.org/linux-arm-kernel/20261109212427.1409204-1-fenghuay@nvidia.com/

Thanks,

Ben

> +			struct mpam_resctrl_ctrl *nmax;
> +
> +			nmax = kzalloc_obj(*nmax);
> +			if (!nmax)
> +				return -ENOMEM;
> +
> +			nmax->r_ctrl.type = RESCTRL_CTRL_SCALAR;
> +			nmax->r_ctrl.name = RESCTRL_CTRL_NAME_MAX;
> +			nmax->r_ctrl.scope = RESCTRL_L3_CACHE;
> +			INIT_LIST_HEAD_RCU(&nmax->r_ctrl.domains);
> +			INIT_LIST_HEAD(&nmax->r_ctrl.emulated_by);
> +
> +			__set_bit(RESCTRL_SCALAR_FLAG_LINEAR,
> +				  nmax->r_ctrl.scalar.flags);
> +			nmax->r_ctrl.scalar.min = 0;
> +			nmax->r_ctrl.scalar.max = MPAMCFG_MBW_MAX_MAX;
> +			nmax->r_ctrl.scalar.gran = 1;
> +			nmax->r_ctrl.scalar.resolution = MPAMCFG_MBW_MAX_MAX + 1;
> +			nmax->r_ctrl.scalar.scale = 1;
> +			nmax->r_ctrl.scalar.unit = RESCTRL_CTRL_UNIT_ALL;
> +			nmax->r_ctrl.scalar.reset_val = MPAMCFG_MBW_MAX_MAX;
> +
> +			list_add_tail(&nmax->r_ctrl.entry,
> +				      &mpam_ctrl->r_ctrl.emulated_by);
> +		}
>  		break;
>  	default:
>  		return -EINVAL;
> @@ -1474,6 +1505,8 @@ u32 resctrl_arch_get_config(struct rdt_resource *r, struct resctrl_ctrl *ctrl,
>  	case mpam_feat_cpor_part:
>  		return cfg->cpbm;
>  	case mpam_feat_mbw_max:
> +		if (ctrl->name == RESCTRL_CTRL_NAME_MAX)
> +			return cfg->mbw_max;
>  		return mbw_max_to_percent(cfg->mbw_max, cprops);
>  	default:
>  		return resctrl_get_default_ctrlval(ctrl);
> @@ -1528,7 +1561,10 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct resctrl_ctrl *ctrl,
>  		break;
>  	case RDT_RESOURCE_MBA:
>  		if (mpam_has_feature(mpam_feat_mbw_max, cprops)) {
> -			cfg.mbw_max = percent_to_mbw_max(cfg_val, cprops);
> +			if (ctrl->name == RESCTRL_CTRL_NAME_MAX)
> +				cfg.mbw_max = cfg_val;
> +			else
> +				cfg.mbw_max = percent_to_mbw_max(cfg_val, cprops);
>  			mpam_set_feature(mpam_feat_mbw_max, &cfg);
>  			break;
>  		}
> @@ -1823,6 +1859,8 @@ static void mpam_resctrl_add_cpu_ctrl_domain(unsigned int cpu,
>  		return;
>  
>  	for_each_resource_ctrl(ctrl, r) {
> +		struct resctrl_ctrl *em_ctrl;
> +
>  		dom = mpam_resctrl_get_ctrl_domain_from_cpu(cpu, ctrl);
>  		if (dom) {
>  			mpam_resctrl_online_domain_hdr(cpu, &dom->resctrl_ctrl_dom.hdr);
> @@ -1834,6 +1872,22 @@ static void mpam_resctrl_add_cpu_ctrl_domain(unsigned int cpu,
>  			if (mpam_resctrl_setup_ctrl_domain(cpu, r, ctrl, comp, dom))
>  				kfree(dom);
>  		}
> +
> +		/* backing controls share the component they back */
> +		list_for_each_entry(em_ctrl, &ctrl->emulated_by, entry) {
> +			dom = mpam_resctrl_get_ctrl_domain_from_cpu(cpu, em_ctrl);
> +			if (dom) {
> +				mpam_resctrl_online_domain_hdr(cpu, &dom->resctrl_ctrl_dom.hdr);
> +				continue;
> +			}
> +
> +			dom = kzalloc_node(sizeof(*dom), GFP_KERNEL, cpu_to_node(cpu));
> +			if (!dom)
> +				continue;
> +
> +			if (mpam_resctrl_setup_ctrl_domain(cpu, r, em_ctrl, comp, dom))
> +				kfree(dom);
> +		}
>  	}
>  }
>  
> @@ -1869,7 +1923,8 @@ static void mpam_resctrl_remove_cpu_ctrl_domain(unsigned int cpu,
>  	lockdep_assert_held(&domain_list_lock);
>  
>  	for_each_resource_ctrl(ctrl, r) {
> -		/* The domain may be missing if its setup failed. */
> +		struct resctrl_ctrl *em_ctrl;
> +
>  		dom = mpam_resctrl_get_ctrl_domain_from_cpu(cpu, ctrl);
>  		if (dom) {
>  			if (mpam_resctrl_offline_domain_hdr(cpu, &dom->resctrl_ctrl_dom.hdr)) {
> @@ -1877,6 +1932,18 @@ static void mpam_resctrl_remove_cpu_ctrl_domain(unsigned int cpu,
>  				kfree(dom);
>  			}
>  		}
> +
> +		/* backing controls have their own domains, see add_cpu_ctrl_domain() */
> +		list_for_each_entry(em_ctrl, &ctrl->emulated_by, entry) {
> +			dom = mpam_resctrl_get_ctrl_domain_from_cpu(cpu, em_ctrl);
> +			if (!dom)
> +				continue;
> +
> +			if (mpam_resctrl_offline_domain_hdr(cpu, &dom->resctrl_ctrl_dom.hdr)) {
> +				resctrl_offline_ctrl_domain(r, em_ctrl, &dom->resctrl_ctrl_dom);
> +				kfree(dom);
> +			}
> +		}
>  	}
>  }
>  

