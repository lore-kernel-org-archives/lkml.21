Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718554;
	b=po9VO+6Lxsa/yG3b3pNpml4NahvzQBSl5z9SXS1Ek+3xa8VNAg6RbWAf1DJowwvfXS05
	 lI+YUJuWqzm+jBu0uC5RlrJkw8QiGnXvGdT9NSkVpSzw7DSzzO5i/hOt6aTfUHVAul3tI
	 9Jowu0pxk1ZnorvB6hB/7bfk061l2ZmzUUBFerTRx1KCQlEn22cnVcfQ28EQRAXOfMwro
	 O0o8lN7sPpfWyVOvVXITF0tyBnyqsrK97xCDLWT8Ydpouc7k7ihwY1wCkpCJfQi2+PFoR
	 xEa6Xagxls+krK5k4wW1ErkhRBmJqadJMOf4/AtgmLLeR4znXauPmTVNveZLUOszviA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718554;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ridEPcQ8K5c0ZdAxUWB/EAg2J+w3+d4/3BlxUwOTBDs=;
	b=dTVW42kYZWx3CTWUW8iZOd3Kod/pUEnSd5SakN585RY61E+5W2sJuv8vWRV0I2ayqDmS
	 6sLeEEX1H408cUTzZ0FESqSK1v08qRYOTDC4OIYyOBqJKr9O5uNIIguB1NLdsC8zgQW5+
	 j4NAeTtmq1fQT70alEKdmZfAcR0wyECXW0t2ptmGVNEJR8553Hq5gXRrPFnyp1LihMjz4
	 muzch+7uDXOmkSXi1WmoJY5AO3GQv1Z1OhXCfq498gcLSXzs1AigZOv+jgsr+oIXCYnux
	 EJ5UHjhPJfPg0xqHSdvNC9ATcAGTh34EjndWgnszLvXcBpvyfuXYiyBr6PUZcHJEElw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="g/DrMBOz";
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1E6606A31D;
	Tue,  8 Dec 2026 08:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=g/DrMBOz
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ridEPcQ8K5c0ZdAxUWB/EAg2J+w3+d4/3BlxUwOTBDs=;
	b=g/DrMBOzO7V8rho+Qy8MdEvXsoRXLNb4dUhQdJQKrsVQYYjH0IBDoqzjhA2tMxTmq0GPFUuQ7
	Hrn3yxyg9sFXPx8RGQf16BK+vWQf3LJNND+MUE/JvTerkqFp9r5qywW68HhS+Uh3zPjahhba7fI
	Mp7pDWEcvbevDCMgnQO/9tk=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jkBt35TmKz1prLJ;
	Tue,  8 Dec 2026 16:27:39 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 5590F4057D;
	Tue,  8 Dec 2026 16:29:07 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 16:29:06 +0800
Message-ID: <93d97e04-9ad2-4fe0-9566-d1e3ea2749d6@huawei.com>
Date: Tue, 8 Dec 2026 16:29:05 +0800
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
Subject: Re: [PATCH v7 0/6] fs/resctrl: Fix some resctl bugs related to mpam
To: Reinette Chatre <reinette.chatre@intel.com>, <tony.luck@intel.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<bp@alien8.de>, <tan.shaopeng@fujitsu.com>, <fenghuay@nvidia.com>,
	<will@kernel.org>, <gshan@redhat.com>, <jic23@kernel.org>,
	<ben.horgan@arm.com>, <zengheng4@huawei.com>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <20261126095038.2276975-1-ruanjinjie@huawei.com>
 <c862ea1c-3e22-424d-830d-0778f078a9b6@intel.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <c862ea1c-3e22-424d-830d-0778f078a9b6@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)



在 2026/12/4 4:05, Reinette Chatre 写道:
> Hi Jinjie,

Hi Reinette,

> 
> On 11/26/26 1:50 AM, Jinjie Ruan wrote:
>> Fix resctrl RMID allocation to report a retryable -EBUSY only when
>> the target CLOSID actually has RMIDs in limbo.
>>
>> Split the domain-offline path out so it releases busy RMIDs without
>> allocating a monitor context it never uses.
>>
>> Also unmount resctrl with the CDP state it was mounted with to fix
>> another bug with mpam cdp.
>>
>> And do not allow monitor group move when the RMID index changes.
> 
> Looking at the series as a whole, I do not think most of it needs to go
> to stable. The problems fixed by:
> 	fs/resctrl: Clear the CDP state after the cleanup
> 	fs/resctrl: Stop the limbo handler while resctrl is unmounted
> 	fs/resctrl: Recreate the dirty RMIDs when the CDP state changes
> 
> all need CDP on MPAM. Ben reminded me in his recent message
> 	https://lore.kernel.org/all/eafea8c3-589a-444d-9a2f-24a882456fb7@arm.com/
> that for MPAM CDP is under CONFIG_EXPERT and looks like MPAM already
> prints a warning if a user attempts to enable it:
> 
> 	pr_warn("CDP is an expert feature and may cause MPAM to malfunction.\n");

You are right, we can remove cc stable, and after fixing all these mapm
cdp-related bugs, the CONFIG_EXPERT dependency can be removed.

> 
> "fs/resctrl: Do not allocate a monitor context when releasing limbo RMIDs" is good
> to have as robustness but if I understand current MPAM design this needs a small
> GFP_KERNEL allocation to fail in the domain offline path, which in practice does not.
> 
> The two that stand out to me as stable candidates are:
> 	"fs/resctrl: Report a temporary RMID shortage per CLOSID"
> 	"fs/resctrl: Disallow monitor group move when the RMID index changes"
> 
> Could this series be re-ordered to start with the above two patches and only
> they have "Cc: stable"? The remaining patches can keep their "Fixes:" tags.

That looks fine to me.

Thanks,
Jinjie

> 
> Thank you.
> 
> Reinette

