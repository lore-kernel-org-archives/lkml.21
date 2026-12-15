Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316024;
	b=tZbQelBv4yvtF5sZhCNSR2F4mimcMx0rGHywVN6XqJhtRqa+rfO9OY2WZJNTwocq1oC7
	 x26smkGNdLsMFS3UgxU9ovsEv0m/zSs4e9oHs9HT7nBD6JEPlf94X/sqkT/K75PBrUpV2
	 NXOAOJo6rCwU3sAvCkf3zjtKqtWj2KBV+d6hkFYQ2YgMW7HLRBcEh6d4uc9WmsN0vTiT0
	 x0DX34iM8szJ2p3oi2RpThisW2OCqpfEkGt1hgjXkR0AKyNqKSZv+go8EOTSIWD0ZbLfT
	 4wsxH2EmzWtEsryP/yCwUK6+/pMWLTfBcWdt+fn67FNohxZykV/tHxnF5OJkY6quX3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316024;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=gA1WC7WsdngJ5Y2rIiyVQUidL3K86x0oaS5yOomSuSM=;
	b=4OCfyHDxT93LqOMBdJUo2bbMxN6IT327ROW+gZhC2tesC4uXIgRJjOpl2MKcjLNYc64T
	 TDiiveN7DLAEtuOJHpXE0AaTymKi3nSWPCGGIpcFI7Vq2QfWuLNsFPa1i9DJu67ut/bfb
	 zIHzWKvNgv29/5gB3AIwdNZEunxRR/PifXYXYuLvH4WxH7RA35QbpfB4lZwyfpOnuWS6c
	 m/pyWNTlPbYeSKeav53iXHv0YszHqZS4B/q+GWaWCrdKxcF9M6woVz19eNnYLoMyz5HF7
	 rEBWbshFK9wehR4JoWRaoPYQw9VZEIMSEqEhwhgDwZA1J5usyu5WjSb4DrTH/n/RLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=QMfU4IOI;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FAB6606A31F;
	Tue, 15 Dec 2026 06:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FAB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=QMfU4IOI
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=gA1WC7WsdngJ5Y2rIiyVQUidL3K86x0oaS5yOomSuSM=;
	b=QMfU4IOIU3hgqmj/rltYL3QXyer3fRzXNflU4XrF6JE88Zakd46u4NQNQXpr2vao/BTd2e6dh
	5rJ+1uF1rUMHvBDwLEGuNxTIKjWQR4eRHTZa0PKOTB4p89d9UfPeUWw+xTEM48W6KnmtpoyzTSY
	3AmkYU4pz3s96axhgaXcIAM=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jpRqy0wVDz1T4Fn;
	Tue, 15 Dec 2026 14:25:34 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 5C0D54056E;
	Tue, 15 Dec 2026 14:26:52 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 14:26:51 +0800
Message-ID: <09faa06d-6d9b-43c0-a417-abac3efe9b1a@huawei.com>
Date: Tue, 15 Dec 2026 14:26:50 +0800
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
Subject: Re: [PATCH v9 0/8] fs/resctrl: Fix some resctl bugs related to mpam
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<jic23@kernel.org>, <zengheng4@huawei.com>, <gshan@redhat.com>,
	<fenghuay@nvidia.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-doc@vger.kernel.org>
References: <20261210034738.4151622-1-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261210034738.4151622-1-ruanjinjie@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Hi all,

在 2026/12/10 11:47, Jinjie Ruan 写道:
> Fix resctrl RMID allocation to report a retryable -EBUSY only when
> the target CLOSID actually has RMIDs in limbo.
> 
> Split the domain-offline path out so it releases busy RMIDs without
> allocating a monitor context it never uses.
> 
> Also unmount resctrl with the CDP state it was mounted with to fix
> another bug with mpam cdp.
> 
> And do not allow monitor group move when the RMID index changes.
> 
> These fixes are split out of the v10 Narrow-PARTID series below.
>         https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawei.com/
> 
> Changes in v9:
> - Add "fs/resctrl: Serialize mount and unmount", so the unmount's drain
>   cannot cancel a worker a new mount has queued (Reinette).
> - Stop the limbo handler for the whole unmount: drain it at the end of
>   the unmount and do not queue it again until the next mount (Reinette).
> - Decide RMID rebuild from the CDP state the mount asks for, before it
>   is applied, so a mount that fails after enabling CDP is not missed
>   (Reinette).
> - Skip the rebuild without a monitor domain or the occupancy event, and
>   drop the leftover v7 comment (sashiko).
> - Drop "fs/resctrl: Set up the RMIDs after the CLOSIDs when mounting";
>   the rebuild no longer runs from setup_rmid_lru_list().
> - Rebuild the dirty RMIDs from cqm_resume_limbo_handler(), before it
>   restarts the handler, so a mount that fails earlier leaves the request
>   for the next one.
> - Describe the cost of checking every RMID (Reinette).
> - Reword the subject and changelog of "Separate from arming the limbo
>   handler" (Reinette).
> - v8: https://lore.kernel.org/all/20261208120853.4042454-1-ruanjinjie@huawei.com/#t
> 
> Changes in v8:
> - Allocate the RMID LRU list after the CLOSIDs are set up (Reinette).
> - Record the CDP state when the RMID LRU list is first built, and keep
>   it as a bool (Reinette).
> - Mark the RMIDs dirty without arming the limbo handler (Reinette).
> - Walk the free list instead of all RMID index (Reinette).
> - Cancel any limbo worker the unmount left queued on every domain (Reinette).
> - Drop unnecessary cc stable for mpam CDP related bugfix (Reinette).
> - Adjust the patch order to make cc stable patch first (Reinette).
> - Update the commit message and comment (Reinette).
> - v7: https://lore.kernel.org/all/20261126095038.2276975-1-ruanjinjie@huawei.com/
> 
> Changes in v7:
> - State that the stale assignments have no visible effect for clear
>   the CDP state after the cleanup (Ben).
> - Remove unnecessary line break (Ben).
> - Recreate the dirty RMIDs when the CDP state changes (Ben, Reinette).
> - Add reviewed-bys.
> - v6: https://lore.kernel.org/all/20261119094858.813874-1-ruanjinjie@huawei.com/
> 
> Changes in v6:
> - Drop the moveable_mon_group interface to be discussed widely.
> - Updated variable and function name, commit message, comments (Reinette).
> - Remove cdp hook and instead check whether all resource CDPs are
>   enabled and add a comment (Reinette, Ben).
> - Add reviewed-by.
> - v5 RESEND: https://lore.kernel.org/all/20261110133938.3768632-1-ruanjinjie@huawei.com/
> 
> Changes in v5:
> - Update and split the patch as Reinette and Ben suggested.
> - Adjust the commit message.
> - Add Reviewed-by.
> - Link to v4:
>   - https://lore.kernel.org/all/20261105070934.2258613-1-ruanjinjie@huawei.com/
>   - https://lore.kernel.org/all/20261105123524.2282090-1-ruanjinjie@huawei.com/
> 
> Changes in v4:
> - Fix the unmount resctrl bug as Reinette suggested.
> - Adjust the commit message.
> - Add Reviewed-bys.
> - Link to v3:
>   - https://lore.kernel.org/all/20261031063634.1678345-1-ruanjinjie@huawei.com/
>   - https://lore.kernel.org/all/20261031094616.1691026-1-ruanjinjie@huawei.com/
> 
> Jinjie Ruan (7):
>   fs/resctrl: Report a temporary RMID shortage per CLOSID
>   fs/resctrl: Do not allocate a monitor context when releasing limbo
>     RMIDs
>   fs/resctrl: Clear the CDP state after the cleanup
>   fs/resctrl: Serialize mount and unmount
>   fs/resctrl: Stop the limbo handler while resctrl is unmounted
>   fs/resctrl: Separate marking an RMID busy from arming the limbo
>     handler
>   fs/resctrl: Recreate the dirty RMIDs when the CDP state changes

I am going to update the last patch to solve following issues:

- Only rebuilding when there is a rebuild request and the mount does not
    use CDP (Sashiko, Reinette).
- Call cqm_request_cdp_rebuild() after resctrl_arch_set_cdp_enabled()
succeed, and add a comment for cqm_request_cdp_rebuild (Sashiko, Reinette).

https://sashiko.dev/#/patchset/20261210034738.4151622-1-ruanjinjie%40huawei.com

- Do not leave an RMID in limbo without a monitor domain (Reinette).
- Rename limbo_cdp_rebuild to limbo_cdp_stale (Reinette).

The new implementation is as below (Will be updated according to
Reinette's new suggestion in v8 below):

https://github.com/ruanjinjie-eng/linux/commits/resctrl-fixes-v9

Link:
https://lore.kernel.org/all/170e64f0-f0d4-40bf-bed9-b81f4f3f7f79@intel.com/

Thanks,
Jinjie

> 
> Peter Newman (1):
>   fs/resctrl: Disallow monitor group move when the RMID index changes
> 
>  Documentation/filesystems/resctrl.rst |   8 +-
>  fs/resctrl/internal.h                 |   8 +-
>  fs/resctrl/monitor.c                  | 267 ++++++++++++++++++++++----
>  fs/resctrl/rdtgroup.c                 |  47 ++++-
>  4 files changed, 282 insertions(+), 48 deletions(-)
> 

