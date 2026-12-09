Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806107;
	b=oOk0NAFmD4YFZdLvlWwF82ms41WWLI9KaooTSx6ZffiWb2IM3f1mppfI1QwCwmlm2K9l
	 8J4FtvrR0DeCbg6NyHV1pf132x9iTpb/yC5uJ9oWg3WUOyt7Vys1EHIBbJwTxw/6u5f0k
	 Y4Sne/reCO0WLkzKjMsPTDGioKnT2aPDIsDU+ehcHe8IfaWbytIEQoGr8rC5U4qEZxROy
	 HplPxvbExevbrFpBIb0NSuRld/VBgQEF3wzBHHdBkCgIr6seuUvCPBsk6OesPnQrSteXd
	 SRSiQO1rR6LDt1UBc0KdvzYK9GVms+YSyTKaXI1ARJ203HxczLCa9wiVzXnCxjY5+jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806107;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ea8KBTOwmn8HILFDQZtHatrZvmDp13dRtVftJmoE8t0=;
	b=cwXMI80Mmbrm3n9bnzXEnWp1bL55I+BgFXGUv/sdcfqQYa+ZLnDBJ+3BwOh3G/bbsfbO
	 0qudY+80Qnf5IRKAJGgBj39htupBwRPZ2K/oVoVPMdo32/6s8XeXAH0uLOEKWlnACamia
	 dvSDa1K4sqRyzPhyjJZxGbRWEx4dai1yfS5qNzWQ/VX73+mNMoJrgKkSaRsa74eniXRYP
	 5JPn2lpDfzYXgtrZxeGeJr5dQ4Rvb9eVDhASrAz65moqXFzw99tZLcXf8MwPy9/gYdLP/
	 hdqBkCpNPE7NBGTLbVsCBs8adqjX1yIQVOYvrW8vAh8jzN0z2YkhgY7axIZ2gJNt6gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Z3alHXRW;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9214C606A339;
	Wed,  9 Dec 2026 08:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9214C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Z3alHXRW
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ea8KBTOwmn8HILFDQZtHatrZvmDp13dRtVftJmoE8t0=;
	b=Z3alHXRWPCgxeVx35omNXFgc3QYVymdCCxoLirFFQeQD7PLKqON8aGpE4N0vGtTOh7hVQ/UKn
	0emSDrKu+WzGN/G7M9TkPnbXdY6XLTe2C77/WAP8CPn/DERrLQTcQeUZem74MvSBZLb4iOfkzUj
	C3dulLP8C4YXs/JiuAPrCDo=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jkqFm4DvhzRhrZ;
	Wed,  9 Dec 2026 16:46:52 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 81A302011D;
	Wed,  9 Dec 2026 16:48:21 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 16:48:20 +0800
Message-ID: <471bf2a2-02b9-4ea4-8b35-3922708d523c@huawei.com>
Date: Wed, 9 Dec 2026 16:48:20 +0800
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
Subject: Re: [PATCH v8 6/8] fs/resctrl: Allocate the RMID LRU list after the
 CLOSIDs are set up
To: Reinette Chatre <reinette.chatre@intel.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>, <bp@alien8.de>,
	<tan.shaopeng@fujitsu.com>, <gshan@redhat.com>, <jic23@kernel.org>,
	<fenghuay@nvidia.com>, <will@kernel.org>, <zengheng4@huawei.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <20261208120853.4042454-1-ruanjinjie@huawei.com>
 <20261208120853.4042454-7-ruanjinjie@huawei.com>
 <8c25dfeb-f4d8-4e38-a5b8-24c0cb20e925@intel.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <8c25dfeb-f4d8-4e38-a5b8-24c0cb20e925@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)



在 2026/12/9 9:11, Reinette Chatre 写道:
> Hi Jinjie,

Hi Reinette,

> 
> On 12/8/26 4:08 AM, Jinjie Ruan wrote:
>> setup_rmid_lru_list() runs before rdt_enable_ctx() and closid_init(), so
>> the CDP state the mount enables and the number of CLOSIDs in use are not
>> known when it builds the list. Nothing between its current call site and
>> closid_init() uses rmid_ptrs[] or the free list.
>>
>> Move the call after closid_init(), so that both are known when the list
>> is built.
> 
> The changelog reads as if this is a bugfix. setup_rmid_lru_list() does not
> need the CDP state or the number of CLOSIDs yet. It also only builds the list

Yes

> on the first mount, so "Allocate" in the subject and "when the list is built"
> do not describe the later mounts, which are the ones the next patches care about.

Yes.

> 
> tip requires changelogs to have clear context, problem, and solution
> ( see Documentation/process/maintainer-tip.rst)
> 
> Consider below example, please improve:

Ok.

> 
>     fs/resctrl: Set up the RMIDs after the CLOSIDs when mounting
> 
>     Every mount calls setup_rmid_lru_list() before it applies the mount
>     options and sets up the CLOSIDs. The first mount allocates the RMIDs
>     there and later mounts reuse them.
> 
>     On MPAM the counter of an RMID is selected by the CLOSID it was
>     allocated with, and the CDP state decides which counter a CLOSID
>     selects. Checking the RMIDs against the CDP state of a mount thus
>     needs that CDP state and the number of CLOSIDs the mount can
>     allocate. Neither is known when setup_rmid_lru_list() runs.
> 
>     Set up the RMIDs after the CLOSIDs, in preparation for putting every
>     RMID in limbo when a mount changes the CDP state. Nothing in between
>     uses the RMIDs.
> 
> The patch looks good to me.
> 
> Reinette

