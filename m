Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748875;
	b=J4SQLGRr5z4L9xJO9xxv5fNwGaP1f4YXIH52DmP3KrmAhBfioYumv2a7I0sc6YuyzWOd
	 96CQbfUxXaA49uB37hjd49lcx2dNY/EVpCbghVYwaN+Yvg+PeZlLGY0djeVnHiEIQP7M3
	 eRPHwPROohN0DjOnp+jxzy97s8txSyhqYzqtH9/gslGVejHvv3Va8FDdHtCe0rLArbTlG
	 w/AjpFihauTFSqOngiv+Ad+pIgz3tohr3bbfe9xsZC9A7URZ3o7+b4Y6NWRFSdhYqyvVb
	 j2/JoOFnOHRFkJ96U0G+7+2tFLzfNOSMpn7UWSI9yczrNQMhRO4AptZHO0MjLSQ2ExA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748875;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tSQyGhbkeew5Aenn6N9aSycZ/YLXJDriDDq3ZS76zw8=;
	b=j5ZwrGlW+BFm0rU1b0jZBTsfy6r4LmAKBhU1okp3YYsy6dl+wuahF8tclYZETiJcvtvw
	 /gbU7Y3aP3JrDVauKOSySIcF6cskwalTvz7ChawtRkJJg24U9HQ8CNEf3WtWYYVj7DADU
	 jT3QQHhCIezPs+kToPI7vaON5VYRzbG/F1uYQoeMtB2H+GoE0xxP0AgePjjRw0/dv/LQ6
	 lwqDeSnKf7uDbBX4cBKpEKw4nLxmGeuDQUxoQL7ogf4/1KGCPdW03oLZ8vU9Dw4+OSbhD
	 1nCyb8uXEqEdHwCpMgn1cCgVMoPmcS1cUAgM4RZLfyQMORt7INQdTCeSk2SFuVgrfCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TIO5lEHs;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3204E606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3204E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TIO5lEHs
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B9E3B1476;
	Tue,  8 Dec 2026 08:54:31 -0800 (PST)
Received: from [10.2.212.8] (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AFA523F86F;
	Tue,  8 Dec 2026 08:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796748874; bh=rLseUv7Fj0CcHeix/Spwr9KX09BPmv83DCCh0j1DxXc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=TIO5lEHsiPEa6WNTtZX1SylNHE9z8t2uzJCZK9nxpq2pZJRoUdLZoFfAV3O13vLXH
	 7ZXptaPQ0UBy/KeDc6aL1FOQLAZN79UeNO6hp3WlXe1CkT9kGfa/2QmGxIx4s/4u/q
	 0oU2wYGtKqeFHtiZ8DPZqEcrAxTgRCT57PMEIDeo=
Message-ID: <1d2fc1c2-b310-4495-862b-887cfe7b2c73@arm.com>
Date: Tue, 8 Dec 2026 16:54:32 +0000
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
Subject: Re: [PATCH v6] arm_mpam: Use an atomic counter to schedule
 mpam_enable_once()
To: Ping Li <leeonion.muyu@gmail.com>, james.morse@arm.com
Cc: linux-kernel@vger.kernel.org, reinette.chatre@intel.com,
 fenghuay@nvidia.com
References: <019fee57-8984-4bd6-8912-ec9b1718eb08@arm.com>
 <20261013130334.337468-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261013130334.337468-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ping,

On 13/10/2026 14:03, Ping Li wrote:
> mpam_discovery_cpu_online() scheduled mpam_enable() after each MSC
> probe, and mpam_enable() walked the whole MSC list taking each probe
> lock in turn to check if all the MSCs had been probed.
> 
> Count the MSCs that have had their hardware probed with
> mpam_num_msc_probed, and schedule mpam_enable_once() directly when the
> count reaches fw_num_msc, the number of MSCs reported by firmware.
> MSCs that were already probed no longer cause work to be scheduled.
> 
> Reviewed-by: Ben Horgan <ben.horgan@arm.com>
> Suggested-by: Ben Horgan <ben.horgan@arm.com>
> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1]

[1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/

Thanks,

Ben
