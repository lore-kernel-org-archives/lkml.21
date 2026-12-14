Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231319;
	b=nlGZ7QHvhBingeq1Mu41BMvrgsBo0iUOP9oFLXpcEhMbSujcqsT8WwPJT+CCyl9grrLc
	 ksyBRh0LYmCy/A2fXJmZOdsW5oTZkyVxcPRPWvh/hLkLKOx3SLUA4K3tqt2U6fBi1tBj3
	 24k7hFk0wJPY2GKcbJ42nX/c00+XtM7WD27eI8c2xyV4TtBKfPiWLLDcybANDdgy0Xa+a
	 fhnnfUDQ++m7MbQG7uhfv89Htw8wrbbfm4A7YxZBO5PScAy5n8shh6Xhb9xJfoOuY/JzZ
	 VVPT/z2+DYYTw2cTJwBYtVA0yybyLIrBJy8znO86Jf0vQicecdf4cjDbCDzCquPApEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231319;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-OQ-MSGID:Date:MIME-Version:User-Agent:
	 From:Subject:To:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0B2I7b+YJ5t6QLZS0wi5ONaAglSK2X66c+gSc2ZyYvY=;
	b=vTDOX4Tf0RDOsntNXCdgkqv3LhmzTzKiWvzmjhB+zKevBhAa6Yv4ECQQrXWDMu3yPMfp
	 dOr/kTlY2PuH5d/2st+ioyLjKZAJTLczNlTy1zr5EznEgmZ4bD80tKJNATC/4Yq0lt7BI
	 H7CzeaX6Uj0yyTLIKlG5EH4biw/KtAT5ivtz9FDNi+zN7bYDWhlXq9VrRO4YPjIMruNvW
	 sx/pe9qEBEbc23vd6u5kx+kcRtwrGBlcqPnAVzoiQ0rBHFFMNXmdxpFzOfjXWEu09vUOn
	 hUl9F2IBsOyCRMpE27N7VeQm+keeupRwv2RyZ4+I1yqi1t1429A4o5wIxKIxgUYvlTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=x3b2qfoI;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBB9606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DBB9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=x3b2qfoI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797231316; bh=0B2I7b+YJ5t6QLZS0wi5ONaAglSK2X66c+gSc2ZyYvY=;
	h=Date:From:Subject:To:References:In-Reply-To;
	b=x3b2qfoIvv5y49um95MI4EeibYv50A715ao4kA6JxM3rgFYlsTUPgV8fB+hJocDyZ
	 fj/5j9BxxUrjpLzGhN4kGb2X1w6LfRt4zpX6kAH4nZHTgcMtZs2iKLJ3H04i5o7KIK
	 UlOCTww0SdBS5vlnFUdS6sJ5gKPYty+KzlgNFH9k=
Received: from [100.125.153.207] ([139.159.170.67])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id DCCA20AC; Mon, 14 Dec 2026 14:55:12 +0800
X-QQ-mid: xmsmtpt1797231312tfpso4yp1
Message-ID: <tencent_160CCAB1DD8A499AEFC40FE2C26D8014EA06@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLmyMCnm3AfQa3kq53j/sngXyL1u98TYH8lBJ2WLWj+k5lcAZysr
	 3BuTvHit0x8YEFd11gbltu/bs1nxgV6PI7xlduDBGxTYlfW6kzCXoGMRTKNSt9dhdcxa2KbP7EuY
	 knkHwZ5mWnmBqojnc954ng0XJI5pRovZO+ujSpY65Og1Il/F8bILuNbS1AoPcqb+EjmFk83BGBFa
	 N8gYFrYZAC+iwhHDAUpcHk1T+xiP/8taDhhP0Qegy/yOIA/m+EjO6l3NlMu8RbbdzaVC3V3weihb
	 zxDK6a4hnJnTB9oIqCIZ3On4CgowicdM/wrYR6iA1tcDQXyHAKszfU3hOGbHDYq4oaZ4aIOIWxUv
	 +r1bLqismBkjtdRUSj8NCcuTTqhALDXR7U1AeMpmTBmAxV+fHegVRZN2kqUfC7hF62sNn3iQptA1
	 UnRMSAUM38IBrB8ZuGwUW/nOhhFhF/akDyM0+WpsJxzgQADQWUI3OgDqtLe8hyOwd3XBRxmdkv2K
	 ELJDHHWT3h10hiZxYzghtWJOkBYXFKG5KmiFMLNCwipxm1XOL2zbITytRL9qrd61hP5JXtuXEAtn
	 XSPEep7yMBQZgAnify4BdRMBO7fzLHdQsbGfUMc5RkrsWjGgq1M2D9NV/VD1XGPZbo6EVs5W/1dk
	 81ZWXwOIAeFvzUAR5n7tqFZtEKtmpa8wWaYTXrlMLGJyfTvh/QDXcK/Bsl41IUf/eUPXP7yKULbp
	 vtHV4kB39fnS/pkpU1T41LZrmhUH6RymUW10dToDj6cN5zTlZeXTR/KUGAaF0UQuH4fzkAeZGRCs
	 3A1ye4wS8qP2DEZG/pWeZAZ2mqT5xd8vT9SK8Vp4QGH1Epxav5MdjwpIreO1iE7PS3KwaftSZfz9
	 3s55FBsXeiRjJawyMPwtzso3ghrXgRgg8NSgePRBFRolmtHqgb2xMQaNQpPJXrozQDTOIaFjDl0/
	 NcrUtsKSaTPxDWWeAca4YGcbZDM1BaZUl4h2cx26lk2i2Peoqpdt4RyBWA+XhMUfpwTG2N2Cfslk
	 78Pfn4gYhx+nr6rd5bBZ85MVa0djuOODtel9uPoD07ennyohJmeWGkwOILzbcKD45znQ7vWYGFue
	 nonhAcnQdVlSuXC0twnMLMdEJV4DunPYTIOx+xjlrtIkXN5At5hDdFAqvYUhgJkg6m+gVWObRKic
	 95Q7A=
X-QQ-XMRINFO: NI4Ajvh11aEjG0djKXVhv+DczKGHT2Pn0g==
X-OQ-MSGID: <24a29ba9-5ce8-4cd4-b752-d8d1eac2fd0a@qq.com>
Date: Mon, 14 Dec 2026 14:55:12 +0800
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
From: Jinjie Ruan <2118537295@qq.com>
Subject: Re: [PATCH v8 8/8] fs/resctrl: Recreate the dirty RMIDs when the CDP
 state changes
To: Reinette Chatre <reinette.chatre@intel.com>,
 Jinjie Ruan <ruanjinjie@huawei.com>, tony.luck@intel.com,
 ben.horgan@arm.com, Dave.Martin@arm.com, james.morse@arm.com,
 babu.moger@amd.com, fustini@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, bp@alien8.de,
 tan.shaopeng@fujitsu.com, gshan@redhat.com, jic23@kernel.org,
 fenghuay@nvidia.com, will@kernel.org, zengheng4@huawei.com, x86@kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261208120853.4042454-1-ruanjinjie@huawei.com>
 <20261208120853.4042454-9-ruanjinjie@huawei.com>
 <2561b791-4f54-4b99-8bf4-c9252fe78b01@intel.com>
 <b192c0ee-f841-4dcb-9697-161d67c630d5@huawei.com>
 <e6b6f9f9-759b-4a06-aeb8-394ab9972c10@intel.com>
Content-Language: en-US
In-Reply-To: <e6b6f9f9-759b-4a06-aeb8-394ab9972c10@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/12 03:19, Reinette Chatre 写道:
> Hi Jinjie,

Hi Reinette,

> 
> On 12/10/26 6:59 PM, Jinjie Ruan wrote:
>> 在 2026/12/9 9:19, Reinette Chatre 写道:
> 
>>>
>>> - rdt_get_tree() sets a sticky flag before rdt_enable_ctx() when the
>>>    requested state, ctx->enable_cdpl2 || ctx->enable_cdpl3, differs from
>>>    limbo_cdp_enabled. Nothing but a rebuild clears it. A mount that
>>>    fails anywhere before the rebuild leaves it set for the next one
>>
>> Sahiko pointed out a bug here, if we do as below, when mpam
>> CONFIG_EXPERT=n is in effect, in a cdp mount,
>> `resctrl_arch_set_cdp_enabled` will fail, but we will set
>> limbo_cdp_rebuild to true but fail to do the latter rebuild and
>> limbo_cdp_enabled  will keep false.
> 
> Good catch. Not only when CONFIG_EXPERT=n is in effect,
> resctrl_arch_set_cdp_enabled() can fail for various reasons.

Yes, mpam_partid_max < 1 mpam can also fail.

> 
>>
>> Therefore, a plain mount after a cdp mount, `limbo_cdp_rebuild` is still
>> in the setting state, and rebuild will place all allocatable RMIDs into
>> limbo. The subsequent `mkdir` call will fail with an `-EBUSY` error,
>> while `cqm_handle_limbo()` will hold the `rdtgroup_mutex` throughout the
>> scanning process.
> 
> The -EBUSY is related to sashiko's other comment

I mean the v9 -EBUSY review issue.

https://sashiko.dev/#/patchset/20261210034738.4151622-1-ruanjinjie%40huawei.com

> 	https://sashiko.dev/#/message/20261208120853.4042454-9-ruanjinjie%40huawei.com
> This still seems to need details from MPAM implementation and decision from
> MPAM folks about whether that is acceptable.

In my view, MPAM CDP switching is relatively infrequent—only transitions 
where mount actually changes the CDP
state are scanned. However, CDP is an expert option, so it would not 
normally be toggled repeatedly.
So this cost looks acceptable?

> 
>>
>> +void cqm_request_cdp_rebuild(bool cdp_enabled)
>> +{
>> +	if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
>> +		return;
>> +
>> +	if (cdp_enabled != limbo_cdp_enabled)
>> +		limbo_cdp_rebuild = true;
>> +}
>>
>> rdt_get_tree()
>> {
>> ...
>> +	cqm_request_cdp_rebuild(ctx->enable_cdpl2 || ctx->enable_cdpl3);
>> +
>>   	ret = rdt_enable_ctx(ctx);
>> ...
>>          setup_rmid_lru_list()
>> ...
>> }
>>
> 
> ack. I see the problem. Thank you for highlighting it.
> 
>> I think we could do cqm_request_cdp_rebuild() after
>> resctrl_arch_set_cdp_enabled() succeed in rdt_enable_ctx() and Only
>> cover the scenario where the mount type is changed from plain mount to
>> CDP mount.
> 
> Sounds good. One subtle point is that this needs to be done right
> after resctrl_arch_set_cdp_enabled() to record the moment that hardware
> starts doing its tagging. Even if, for example, the mount then goes
> on to fail because of an issue with another option, for example,
> "-o mba_MBps".
> 
> Considering this, in the prototype the placement of cqm_request_cdp_rebuild()
> looks to be an optimization while it is actual essential for correctness.
> Could you please add a comment to highlight this?

Fine to do so.

> 
> Even so, cqm_request_cdp_rebuild() only records the need for a rebuild if
> rmid_ptrs is set. I think that this check needs to be dropped. Consider a
> first mount that fails between enabling CDP and setup_rmid_lru_list() ...
> in this scenario hardware will be tagging with CDP but nothing records that.
> If the mount that follows does not enable CDP then nothing will be rebuilt.

Sounds right for me, the rmid_ptrs check for rebuild is wrong.

> 
>>> - setup_rmid_lru_list() rebuilds when the flag is set (on the first
>>>    mount as well as on later ones). It records the CDP state the
>>>    architecture reports in limbo_cdp_enabled, and clears the flag.
>>
>> If we switch CDP mount to a plain mount in the opposite direction, the
>> rebuild in setup_rmid_lru_list() could check and do it when rmid_ptrs is
>> not NULL (avoid entering limbo mindlessly for the first time.).
> 
> If cqm_request_cdp_rebuild() drops its check for rmid_ptrs the first mount
> can still be optimized by only rebuilding when there is a rebuild request and
> the mount does not use CDP?

Yes,  you are absolutely right！

> 
>>
>> We can also rebuild according to the above plain -> cdp
>> limbo_cdp_rebuild flag.
>>
>> After the rmid_ptrs allocation is successful, not rebuild but record the
>> CDP status in limbo_cdp_enabled.
>>
>> What do you think of this idea?
> 
> It sounds good to me. At this point just the two suggestions from me
> to address the scenario when mount may fail after CDP is enabled.
> 
>>
>> And What do you think of these names?
>> - limbo_cdp_rebuild. The sticky flag for the requested state
> 
> This sounds like an action. Only alternative I could come up with
> is limbo_cdp_rebuild_pending ... would that be too long? Any better
> idea?

How abount "limbo_cdp_pending"?

> 
>> - cqm_request_cdp_rebuild(), cqm_rebuild_rmids()
> 
> Looks good to me.
> 
Thanks for the review!

>>
>> The implementation prototype is available at the following GitHub link:
>>
>> Link: https://github.com/ruanjinjie-eng/linux/commits/resctrl-fixes-v9
> I also peeked at how the other sashiko reported issue is handled. Having
> no monitor domains is not a concern for x86 but it sounds like a possibility
> for MPAM. This prototype addresses the "no monitor domains" leak in
> limbo_redirty_all(). I think add_rmid_to_limbo() needs a similar fix. This
> is in existing code so this may need a separate patch in support of MPAM
> even though the code is older.

The new  implementation is as below,  looking forward to your review and 
suggesttions!

https://github.com/ruanjinjie-eng/linux/commits/resctrl-fixes-v9

Now this series will have following 10 patches.

fs/resctrl: Do not leave an RMID in limbo without a monitor domain
fs/resctrl: Recreate the dirty RMIDs when the CDP state changes
fs/resctrl: Set up the RMIDs after the CLOSIDs when mounting
fs/resctrl: Separate marking an RMID busy from arming the limbo handler
fs/resctrl: Stop the limbo handler while resctrl is unmounted
fs/resctrl: Serialize mount and unmount
fs/resctrl: Clear the CDP state after the cleanup
fs/resctrl: Do not allocate a monitor context when releasing limbo RMIDs
fs/resctrl: Disallow monitor group move when the RMID index changes
fs/resctrl: Report a temporary RMID shortage per CLOSID


Best regards,
JInjie

> 
> Thank you very much.
> 
> Reinette

