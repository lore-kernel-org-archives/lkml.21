Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806454;
	b=IR2GY0rmmqmta/3cN+f4B28D4b3ihd7sGpqIAJm/DH68zMRngmjeAdJPu15OK/kuHKmG
	 3oLVL36JrIRjx4jdfw1W4gpdg5k6VkhAJDj6ifNUh7zAwqSoJFCcIN1yYsDHro5nWDbzl
	 0TwyxMuOlV6R6dC4UaRCS/eVcc4+hhpE+za7Np3qqD1+1gU7ozzkVF+gsE1NLZXPANn4r
	 LZTt58BDZFJO623Ab8VDh8QqeRr7+5o+WglcoSMtVNjsIW/pFqMoPzMbuworlLpPgdWPV
	 BZybcrtJS3SP+TESkM5NFOYsG4YPJYYOUByxeFZycXO+cmvAZqOTnY/XZ/WZZ9ePRkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806454;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=RWMUHXUkSzvaAO7m5D1miqFfk7cO5weQj6VLndp6L9A=;
	b=ryBIzc0vbT0nb4XQZ5eFbFFEqYHMbyiPcDDSiQgK/dH+kJkKRlov5tehpsraZJdLQIhi
	 MuoIiIv8JyGWTZKkui3VBm14UEfMu015zQOyT8SnGXGn1INBqKmxaE0OBO8JN0eTblB/+
	 Wv41bq2FuLYXTv6QnRAwIEU+QoAPGAzVGfANDkU3UWb3JgypjpKImMQop213G5RB9meoJ
	 yVn4mWbwBsI34azNX9Uz8473tI/EMBWCpc2IDHH8b+p9JIrDYHieIQ/BYzSK/a1kfMhIS
	 jqKE4CvIlGHjHTMyLa2OcKO/wOvvXyMDeAN9navI8fG8cmfStPb4yIaKpEXiASzReeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=aFlDQKuf;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBF3606A31D;
	Wed,  9 Dec 2026 08:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=aFlDQKuf
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=RWMUHXUkSzvaAO7m5D1miqFfk7cO5weQj6VLndp6L9A=;
	b=aFlDQKufaYQRB9RQOgkWZg/2aZcwHvZ0t9IooXSpO86XvfukTj8naXhs/nzDDFb0EMJHo0TLX
	4SHFXthbYHLAYchVsHIDJToWwt5Xp4KHeI/kczxFvGSPOGpL1I5gC/xPAflJ9n6ECAEzLGfmdRm
	rbWe3gqUPuBgRBUa8zhKGCc=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jkqNR0Vt3zcZxm;
	Wed,  9 Dec 2026 16:52:39 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 53A034058E;
	Wed,  9 Dec 2026 16:54:10 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 16:54:09 +0800
Message-ID: <35632060-6ab3-45f4-8422-0dc65368e11c@huawei.com>
Date: Wed, 9 Dec 2026 16:54:08 +0800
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
Subject: Re: [PATCH v8 7/8] fs/resctrl: Mark an RMID dirty without arming the
 limbo handler
To: Reinette Chatre <reinette.chatre@intel.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>, <bp@alien8.de>,
	<tan.shaopeng@fujitsu.com>, <gshan@redhat.com>, <jic23@kernel.org>,
	<fenghuay@nvidia.com>, <will@kernel.org>, <zengheng4@huawei.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <20261208120853.4042454-1-ruanjinjie@huawei.com>
 <20261208120853.4042454-8-ruanjinjie@huawei.com>
 <5a9036d4-cfba-4b48-963c-8e39ace84151@intel.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <5a9036d4-cfba-4b48-963c-8e39ace84151@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)



在 2026/12/9 9:12, Reinette Chatre 写道:
> Hi Jinjie,
> 
> The subject does not look accurate since this still arms the limbo handler, no?

Yes, just split them.

> 
> On 12/8/26 4:08 AM, Jinjie Ruan wrote:
>> add_rmid_to_limbo() marks the RMID dirty in every domain and arms the
>> limbo worker on each domain that had no busy RMID. A later change needs
> 
> Please avoid "A later change" in changelogs since it requires the ordering
> of the patch series for interpretation and once these patches are merged
> they may change order if backported.

Right!

> 
>> to mark every RMID dirty without arming the worker, since it restarts
>> the handler itself.
>>
>> Split limbo_add_entry() out of add_rmid_to_limbo(), symmetric with
>> limbo_release_entry(), and leave arming the worker to add_rmid_to_limbo().
> 
> limbo_add_entry() pairs with limbo_release_entry() in the counters it
> updates, but it is not symmetric with it: limbo_release_entry() moves
> one entry to the free list, while limbo_add_entry() marks busy bits in
> every domain and takes the entry off no list.

Yes, it is.


> 
> Example changelog, please improve:
>     fs/resctrl: Separate marking an RMID busy from arming the limbo handler
> 
>     add_rmid_to_limbo() puts a freed RMID in limbo by marking it busy in
>     every monitor domain. It also starts the limbo handler a second later
>     on each domain that had no RMID in limbo yet to give the occupancy of
>     a freshly freed RMID time to drop.
> 
>     Putting many RMIDs in limbo at once, such as every RMID when a mount
>     changes the CDP state, needs them marked busy without starting the
>     limbo handler for each one. When they are all in place the handler can
>     be started once, without that delay. add_rmid_to_limbo() always does both.
> 
>     Split marking an RMID busy out of add_rmid_to_limbo() into
>     limbo_add_entry(), in preparation for that. Leave starting the
>     handler in add_rmid_to_limbo() so that freeing an RMID behaves as
>     before.

Thanks for the review and the example.

Best regards,
Jinjie

> 
> The patch looks good to me.
> 
> Reinette

