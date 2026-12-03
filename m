Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314532;
	b=seEloEiErgJ02q/57GKKnl4UkHO6C+Dlh6ADblb9PF6RkyiyAQL1kP4Cde7RtYuf2vgj
	 NYqcefv3PXqLVO6JgquQTQkbpodGUVCGdOSyJKZoJXOGOYO3RAtlJiFL8rz1zCyJd75gJ
	 R9jgaDUFAbC5XYvfKv0Su/K7kKcZuDV+tdHSxNpj96OFEhN+uCqMGOTI+5iEuWaXloFiJ
	 Se87Jx08y2a2efkHUDFPIV5hDXO2cQxrWA5qIxkZup3aWAJI1WajU6tBcJ+3hZ9XHAKkD
	 MjIPTJxNOgsMPiubk2tLnhxtpY3FGtkwlSzPujJclpKKx1GBeNX0aoe0oxmC8Q4nFMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314532;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DRpDHX+syiTyUsrwkxwjahYMQ9/L34uTQ94Iapd+ZT8=;
	b=S4Aa3WyhurMdr/8p6lguEG57fY9vlGh4+fZFdn2qEAWZaewMrHoP3Iep5DVM2ER+Yxvy
	 VR75EfeiV7Z/T+AFSs77ZkfioknX6cDr/7ll0UvP6bo47VtnsB1vPzbkLmhVX9arwolnt
	 SP6sCxX/P4aK/nWamHF6fzjoVvnkojoUs89ElZj+fH3rzUW1C/ONToOzlo5IxePKiznJr
	 ehYTMXkkJqcpSEwIh2dWCmChGycQbSt5dtrxPjLlmR2wElMMTCzrfgnAtcTMtdoblLnXl
	 U08n0X1ouxNicEeRqJNNdMKVafSd3GXGidXX/1GrghHg36ldATwNE939DAyWxiEFPFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vV918MRb;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0F01606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F01606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vV918MRb
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B8B011477;
	Thu,  3 Dec 2026 08:15:26 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.91.231])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8ED793F86F;
	Thu,  3 Dec 2026 08:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796314529; bh=Amm8LnsSWZdj04Y4oySh4HNSd7UgJu6dijno1yBcU64=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=vV918MRbXQ2pEPpSprGdG4hUPMd16O2uB0JhyoxPZzO6cJs0eSul4YWm3tBzcLtaQ
	 1LgeTswmBMvLcRiHdMdJLtud24bFoz4JhqIkHvdAut+5ey0rsBUlvpoC/ce/4REXHW
	 ins5dQIWo79PP42t7egEdJI0RYJhEtNL2g5AViQQ=
Message-ID: <c02a5743-281e-4581-8acb-6f0071fe4959@arm.com>
Date: Thu, 3 Dec 2026 16:15:25 +0000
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
Subject: Re: [PATCH] arm_mpam: Free error_dev_id when destroying an MSC
To: Ping Li <leeonion.muyu@gmail.com>, james.morse@arm.com
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 reinette.chatre@intel.com, fenghuay@nvidia.com
References: <20261027111914.850854-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261027111914.850854-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ping,

On 27/10/2026 11:19, Ping Li wrote:
> error_dev_id is allocated with alloc_percpu() when the MSC has a
> per-CPU error interrupt, but is never freed. free_percpu_irq() only
> releases the irqaction, not the percpu allocation. The msc structure
> itself is devm managed, so the leak survives its devm_kfree().
> 
> free_percpu() accepts NULL, so MSCs without a PPI error interrupt
> are unaffected.
> 
> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
> ---
>  drivers/resctrl/mpam_devices.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
> index 48adc49b833c..bff0b5da0fe6 100644
> --- a/drivers/resctrl/mpam_devices.c
> +++ b/drivers/resctrl/mpam_devices.c
> @@ -2423,6 +2423,7 @@ static void mpam_msc_destroy(struct mpam_msc *msc)
>  	list_del_rcu(&msc->all_msc_list);
>  	synchronize_srcu(&mpam_srcu);
>  	mpam_pcc_chan_put(msc->pcc_chan);
> +	free_percpu(msc->error_dev_id);

With this the msc->error_dev_id is still leaked if the probe fails. As such, I'm planning on taking
https://lore.kernel.org/linux-arm-kernel/20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn/ instead of this patch
even though you did post first.

Thanks,

Ben

>  	platform_set_drvdata(pdev, NULL);
>  
>  	add_to_garbage(msc);

