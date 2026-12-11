Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001712;
	b=jVDPbKgnvbHlit8M9hb8wCjwrVf1WTecliSeMy7fxyc7Y42vTRfGi48+cukeJiQ3/4U6
	 NmiX+OfxfkquLJX9Oa3ljEkJf1bLydiL3ax72zHPiIzFGsDcwea8XAp9RyxAsAaoE/JER
	 9GXD2zY+AwSrQCU3g5kgKJCV1HCVjfZxEWCKiK66+kJ6WQ+uPgA52dmhh/AJipZevQ5kt
	 frdcoBEsxnow5neVO3TBTW3t/VaaVq7k1FK4C7xFd9bfV49Q9zC4T6o6/dkuiJ6r/o5mi
	 5YckPueuybs3Hk7rcshA8WKnu4uVkRJOFInqNjytX6FhspkT3tH1RvTjPVUVI3uTIMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001712;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+LBj5n3BEMNcW2WS6l/t49Y1iOdna1oViV01HgG2wx4=;
	b=nxpyRZFZGyaY+qB01+tOIir3WKIXnXCK7xujGXKcXn77dPa+C0GhkfvrNkgiWVE+S7eb
	 p0GK0JVs3e6ezy/NpFwD902DG8PAplh74yBUE1XiSuRzscgeS54F5LlybdrKQHEDBhJi6
	 YKUCwO6+vPvEOqiJDzD98jDu+LFwlIAfJUYLhWAXEd3tC6g11gbyOuINRa0PW66hhe1C4
	 ZxnE2cxfP31jEtst8e40DxXFhp6fU83lWj0m1IkE2uyeoQuET9hNe4CmRJXwP6zulvACv
	 /MzjyCY1+ZDmxC46VMOElqQrjLeOe/Qv+ZBhpj1SXD8mWENaQCm/KzkQNGqtAJPFJ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Rt8FUZxi;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F117606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F117606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Rt8FUZxi
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1AC0F1476;
	Fri, 11 Dec 2026 07:08:27 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7A87D3F7B4;
	Fri, 11 Dec 2026 07:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797001709; bh=cS/2V5J6Rl3yBfgvMysPeaEtZkejC18k403V2nPX+u4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Rt8FUZxiFHfXMQesQBfXBUrSHDHY53sxF7DFSRGKKzf4Zk+xtXDfhtyJdBPNT4RQw
	 /gbumeJZRktDaIGdrgqSWRQ5Lvy9ISVRrRWoxPdlnmLRIOlgCEA/e4iD9ssneiKuh4
	 0q9EWh9CkfcskEkd+0zBkcs/Agx5BAoh3iYGJijA=
Message-ID: <197ca584-4470-4646-9ecf-9704d5bd98b3@arm.com>
Date: Fri, 11 Dec 2026 15:08:26 +0000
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
Subject: Re: [PATCH] amba: Fix driver_managed_dma check
To: Ketan Kishore <ketan.kishore@oss.qualcomm.com>, joro@8bytes.org,
 will@kernel.org, Russell King <linux@armlinux.org.uk>,
 gregkh@linuxfoundation.org, rafael@kernel.org
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
 Will McVicker <willmcvicker@google.com>, driver-core@lists.linux.dev,
 Marek Szyprowski <m.szyprowski@samsung.com>
References: <20250425133929.646493-1-robin.murphy@arm.com>
 <5798db8e-4c26-4208-ab65-16ff3ad4d446@oss.qualcomm.com>
 <a2eb7bb0-7e45-4492-8621-2ed7aba4177d@oss.qualcomm.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <a2eb7bb0-7e45-4492-8621-2ed7aba4177d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/12/2026 9:27 am, Ketan Kishore wrote:
> 
> 
> On 8/27/2026 3:43 PM, Ketan Kishore wrote:
> 
>> Hello Robin
>>
>> We faced this issue with amba_dma_configure race internally as well:
>> Call trace:
>>    amba_dma_configure
>>    __iommu_probe_device
>>    probe_iommu_group
>>    bus_for_each_dev
>>    iommu_device_register
>>    arm_smmu_device_probe
>>    platform_probe
>>    really_probe
>>    __driver_probe_device
>>    driver_probe_device
>>    __device_attach_driver
>>    bus_for_each_drv
>>    __device_attach
>>    device_initial_probe
>>    bus_probe_device
>>    deferred_probe_work_func
>>    process_scheduled_works
>>    worker_thread
>>    kthread
>>    ret_from_fork
>>
>> We raised change for this based on already merged changes that fixed 
>> the same TOCTOU race for the platform bus in
>> commit 95deee37a123 ("platform: Fix race condition during DMA
>> configure at IOMMU probe time") and for fsl-mc in commit 152f33ee30ee
>> ("bus: fsl_mc: Fix driver_managed_dma check").
>> Link: https://lore.kernel.org/all/20260825-iommu_races- 
>> v2-1-49de6de71357@oss.qualcomm.com/
>>
>> We later found this change you raised which was never merged.
>> Can you please help to revive and take this change forward for merge.
> Hello Robin
> 
> Can you please help check this or provide some insight on this.
> We are able to reproduce this quite often on internal devices.
> Would appreciate any comments or feedback in case any improvements
> are needed for this patch.

Oops, sorry, apparently I somehow missed this back in August...

In the meantime it seems that Marek has ended up writing the same 
patch[1] and submitting it to Russell's patch system[2], so hopefully it 
ends up queued soon.

Thanks,
Robin.

[1] 
https://lore.kernel.org/all/20261116095110.1490284-1-m.szyprowski@samsung.com/
[2] https://www.armlinux.org.uk/developer/patches/viewpatch.php?id=9530/1

> 
> Regards
> Ketan
> 
>>
>> Reviewed-by: Ketan Kishore <ketan.kishore@oss.qualcomm.com>
>>
>> Regards
>> Ketan
> 

