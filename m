Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952293;
	b=abScwgcEJE71vKuiAPvjenunHtyDn0CDbEwfXGYde2V1UDVtL/kyJcPEVmBXuhZaZ2pd
	 6ZQTesUSAWqOjtfX6jYpttx9fFZg2uA5KCXG4UXG1RP7fiwhzLhurDGT5VlteUlp91BH+
	 JbYdmdm79l6gXjkiOXjzqyZ6jcc7fz/F1rMTWoyBQhSPzlSMuIvryHGGEt/2HAfKwHrVr
	 7ft2wytA6htVNrMsU+1HMUpnl7rBhDu69belr4KsL/NEiANS2RSxi1CLGCpFV9hqb202N
	 ePFA95aeBDZF6gpsi4hNMFXWnx87SfkmWajCZx4JpCoNx52JTDtKwZ+TSui+ckz2gxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952293;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=EHh+EcYKCi1nuNZXZGQtikJjbOu2Dts16uJleTNavuU=;
	b=A6IurLJzwTob8bopSJMRlp70wEvsiDTptYMvKGXzk+UbYFm++qtiBZhsrqrmdV0wqieo
	 52NfQNTHr6O4BMR+J0fSo8F8HVs3LHX0dvvdKqrJ/J58UwhBJr9GoNwAsBHITXBL7uhb+
	 nwWmy5OkXGXWPQh89xbgDa35APGSR19Qz27zMW4kriagjN9Ya6XEAFLm1cZAoJRYLYFrv
	 /ZDx6mzODGDV5Gllfp9HmRotvfjHPhxzTgSPKb3thdQnjReswV+jm/Pdu6QlNWKzarog2
	 TTGpoeX2H9Bwz+Z/OSDdLfjA0NAn9YcfhnvtEQBHoN0RqnPtcaiqs2iD8yH2V0EwkRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=AclSCpim;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4C8606A32D;
	Fri, 11 Dec 2026 01:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B4C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=AclSCpim
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=EHh+EcYKCi1nuNZXZGQtikJjbOu2Dts16uJleTNavuU=;
	b=AclSCpimjakEjTatXGChEXFFOJfOoJCkKLpTHVt9HUNCKH8MmTP1DGSCla610yrRwlzfAFOl4
	IlEzkM1ovyGWP0LS6m+8XOc173CpNUk/Ys9kAkM/PZJl/mt3OlcBxjEcgBd/GPNuY/Jx2NP/8QL
	jL6+M+FUeYLy96waCHP45rw=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jlsK310mMzKm4B;
	Fri, 11 Dec 2026 09:23:19 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 9034640563;
	Fri, 11 Dec 2026 09:24:49 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 09:24:48 +0800
Message-ID: <a34d3acd-93b4-448f-917c-14cf6130ba43@huawei.com>
Date: Fri, 11 Dec 2026 09:24:47 +0800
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
Subject: Re: [PATCH v8 8/8] fs/resctrl: Recreate the dirty RMIDs when the CDP
 state changes
To: Reinette Chatre <reinette.chatre@intel.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>, <bp@alien8.de>,
	<tan.shaopeng@fujitsu.com>, <gshan@redhat.com>, <jic23@kernel.org>,
	<fenghuay@nvidia.com>, <will@kernel.org>, <zengheng4@huawei.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <20261208120853.4042454-1-ruanjinjie@huawei.com>
 <20261208120853.4042454-9-ruanjinjie@huawei.com>
 <2561b791-4f54-4b99-8bf4-c9252fe78b01@intel.com>
 <f1f777aa-7bc5-4824-8a78-495c469f0bdc@huawei.com>
 <560debdb-10e5-4d4a-b657-978d8708353a@intel.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <560debdb-10e5-4d4a-b657-978d8708353a@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)



在 2026/12/11 0:10, Reinette Chatre 写道:
> Hi Jinjie,

Hi Reinette,

> 
> On 12/9/26 7:47 PM, Jinjie Ruan wrote:
>> 在 2026/12/9 9:19, Reinette Chatre 写道:
> 
>>>
>>> - setup_rmid_lru_list() rebuilds when the flag is set (on the first
>>>   mount as well as on later ones). It records the CDP state the
>>>   architecture reports in limbo_cdp_enabled, and clears the flag.
>>
>> After setup_rmid_lru_list(), mount can also fail, so we could rebuild in
>> cqm_resume_limbo_handler() before cqm_setup_limbo_handler()? And the
>> setup_rmid_lru_list() order patch is not needed.
> 
> Now that resctrl needs to support systems where the RMID depends on CLOSID
> the correct thing to do is to work on RMIDs with CLOSIDs set up. 
> 
> While technically possible to rebuild the list from either location the
> names of the function should reflect what the function does. Containing
> manipulation of RMID management within aptly named setup_rmid_lru_list()
> is much easier to follow that splitting this management between it and
> a function with an unrelated name. Hiding some RMID management in a function
> that claims to do single job of resuming the handler ("cqm_resume_limbo_handler()")
> sounds confusing to follow.

I got it. we rebuild in setup_rmid_lru_list() because performing these
actions within this function aligns with the meaning of the function name.

> 
> On logistics: You asked me a question but left me _no_ time to respond since the
> next version of the series arrived with same timestamp as the question :(
> Sending new versions before completing discussion results in unnecessary churn.
> I do not plan to look at v9. Let's finish this discussion before you send the
> next version. 

I will discuss it clearly before releasing the next version.

Thanks,
Jinjie

> 
> Reinette

