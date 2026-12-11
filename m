Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966561;
	b=fjiCQgIoimOR2729+nlVKNma/IU1qCOkoALbFF6dcx3Len3KOPWMmmJKL0qsRaC0HcSX
	 2q01o6ICuQUA6idNTD/BjKe1sVThsXWJXJdf+n8x8O+BmoiDSAcBe8fUY0UPRLU1D3VdX
	 7crW3jRWiCMeYXAXHG07uFav7vKfJEa5tOxd+LOnEeKnPNDpL2NOi0wu4+KCtiWFv09Gk
	 b1gG6mIkwNbJK8/EPKtft/xjSXV8cMflb4NdRBotfVOQ5sSEvdhGJXgHb3SKA+ZU9KQ9j
	 7IywLYVmAmxL84kyJK2drVyYLg8+Y2g5XGq55xHh1so7U0/H+9isdQDaBfyZ8CTOWcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966561;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RqMQk7gruMTbjX1xtTIWvbYk5EzarpeGB/KblO/YnQo=;
	b=O93YWJve+lei2vkBU/m8uW9U++TKIKYxDH7ZBpnfFtofpnsP9LxlV1oxzvy4hIxtqbag
	 lNDPU1ofksDcf0QqYjsogmjnhcCmYfFfal0dTbtRc4IIoN05YSvslkLDTEkhfOZotczVM
	 r2yVJNiX7auYG2uts3Hx8XRgOoWY5U3/mS/WZVH6t/w8uIU3XQv/HWhKkRP9G9D9IKU5S
	 9Xg6he7JuslZ9ck7fKPoBVAzpHcTcpNBrSVC9vZb06iGHrwkou5IdEaBgBTLvZzVWh1aC
	 +MD47eDaAeZbjWFKRa4mQKkDCzn7YsMpIEF0IlwSR3Rtbjyna1EaNAhYHNBBg15UI8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="A0M/H5OC";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aGrNfaK0;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F92A606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F92A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A0M/H5OC;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aGrNfaK0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796966560;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RqMQk7gruMTbjX1xtTIWvbYk5EzarpeGB/KblO/YnQo=;
	b=A0M/H5OCeVJy0l637gkC9r5EAJJGvda8TgP2itUPNrtIpZ6zZYFluHKUehgRYWH9/OTpSL
	z/AMChhJE/8OJDUcKio5pWklWENzwHna9A63Xn9i2IFgjtfl8ipJ1a0jkhMlOK6NT2EiHs
	p2g+fwuDeYGGnHTYKMSex+arBjFxTpg=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-308-bLsZAhEKOK2rN2FV2V1XHQ-1; Fri, 11 Dec 2026 05:22:38 +0000
X-MC-Unique: bLsZAhEKOK2rN2FV2V1XHQ-1
X-Mimecast-MFC-AGG-ID: bLsZAhEKOK2rN2FV2V1XHQ_1796966557
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5c39b828676so70926e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796966556; x=1797571356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RqMQk7gruMTbjX1xtTIWvbYk5EzarpeGB/KblO/YnQo=;
        b=aGrNfaK0a492UCqE1Pw1iv0E72c5or1QmLe1J2zHWj0uAGv/yyLBFpsOAu/HZDzUNS
         +MTriK5ebXA1ybmeywlSUDbfVJTw3B79n/n9SZlVqjWco1OLltGXHxI0eBFL2AE3VKyK
         5QGDU+2V2zjyyYI0LVFfIfiHSTEObQRcrq60PNj/luy7f/tV65Z94nQfqnJ5KN3yElL6
         wz+h9isKf/QbwAJJdsUnMPtp3nK5R9gV5lyh7fRmxoJZJ4r1Xh1r6QPHF+zVIPCEbchp
         wzs++u0JIMTBh3By2jDOoOtj0/djVdWpwcnAIWOk7gtHoX4gJ1VNKfKv0OtX2OtPptq6
         8OIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966556; x=1797571356;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RqMQk7gruMTbjX1xtTIWvbYk5EzarpeGB/KblO/YnQo=;
        b=y17EFfhcDVXqsIYJkjvRogUboSB/shPWsYca3JQ2KssCrOlPvFK4d2xErc7s2G0ho9
         nWZaSQyXWrSvfXh1N+FAywyaLZbunC7vOYO7DCqM8dvM5c7jKHD8MEZi8JswsvprV24X
         Eggcdy/IIL0WBt30gsQIQeJcd7Ch1HhJYTMP20srGu6/kVlPhHSaf6H0+5k2MkE04VFG
         +QJLsOXaPTHqV8IG/WiARZOdactPJ/7vlOwYuErn0es/8Arm3/iQbyWZm48SUrtucfwO
         KaYTNvkVFEQzGU8t41Fel6gIaU/1BaEPBhINJDk0DVy9JbVtxEGO0fWnpFvTIRp+XZj/
         D15Q==
X-Gm-Message-State: AB4q+uHGCRl4e3G869+Jhar9dukmfvvM4TtcIE+qU5InmuBDjAnmufqJ
	4ulUp54b3p9BV+0PiTDWioIHjUGuTbxrQdhaoO5/dqrE6sfNSltIYt43ULaIR1ETUEvt16WIiy8
	o+OLUS9bQijmpaXfxTO+F9JfYia1IewyVICDHKFqK8UNQ8ieEjXBtyP44iWjqvG2CGVRMVWuAiF
	mM2/aGReAFSfKKZxivWm+DJT1AFOTIDmYTze1mXVS5H/A7KdLJ
X-Gm-Gg: AZFdTZe10toa8MuOypLe0Zn3OGI/gUrYrdiYPsiAfuCOlEqtoun57zwAHTlQYdkqcVq
	gqUtGOUd4c08MXSgekNbFHUwqPxXv8YF2Cxy7KRuqaRjla3Us7b8dKGhhjK3bGfiT7HBu+eY7Co
	xius5IMeMS8VpOJCOzaZkGca3hOVFt+QUF2P2azNeH9gXciLPf+lKmOxtolbHrkdgmiysb2zyQk
	fFeH+xap5m0dSjIkUPAMY5NntYztA+lLR8Gqm63d5fl516B9AXLyDIj+BHG5hf6XkhrLW+5VYaG
	1tP0YRBGpuM5uo7y03z5jmlyOhysgmtYLRimGSYcnNPZsvUOLkNVwXcg3oFdhrfyVd/b7zOlrPQ
	C8U+cZbiud62ejvxaCCinLCgnWSMeJDFR8sBVQ5GDgQjL6h8yAhCTl+vnMwsSqexO7RERrnl+Pg
	yS+ING
X-Received: by 2002:a05:6512:2c8c:b0:5c3:a802:4064 with SMTP id 2adb3069b0e04-5c50a72481bmr58818e87.2.1796966556487;
        Thu, 10 Dec 2026 21:22:36 -0800 (PST)
X-Received: by 2002:a05:6512:2c8c:b0:5c3:a802:4064 with SMTP id 2adb3069b0e04-5c50a72481bmr58806e87.2.1796966555918;
        Thu, 10 Dec 2026 21:22:35 -0800 (PST)
Received: from [192.168.1.86] (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a452edsm306571e87.60.2026.12.10.21.22.35
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:22:35 -0800 (PST)
Message-ID: <9613123d-df4f-4b66-a9d4-942828840939@redhat.com>
Date: Fri, 11 Dec 2026 07:22:34 +0200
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
Subject: Re: [PATCH] lib/test_hmm: don't allocate device memory chunks under
 mmap_lock
To: linux-kernel@vger.kernel.org
References: <20261202061535.38176-1-a.mokrushin@ideco.ru>
 <axCkSIvcBFd9qMoy@nvdebian.thelocal>
Content-Language: en-US
From: =?UTF-8?Q?Mika_Penttil=C3=A4?= <mpenttil@redhat.com>
In-Reply-To: <axCkSIvcBFd9qMoy@nvdebian.thelocal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/3/26 01:07, Alistair Popple wrote:
> On 2026-12-02 at 17:15 +1100, Andrey Mokrushin <a.mokrushin@ideco.ru> wrote...
>> dmirror_migrate_to_device() holds mmap_read_lock() of the mirrored mm
>> and, when the device runs out of free pages, dmirror_devmem_alloc_page()
>> allocates a new chunk with memremap_pages(), which takes
>> cpu_hotplug_lock via mem_hotplug_begin(). This nests cpu_hotplug_lock
>> inside mmap_lock, while cpuset nests mmap_lock inside cpu_hotplug_lock
>> and cpuset_mutex (cgroup_attach_lock() -> cpuset_attach() ->
>> mpol_rebind_mm(), also cpuset_handle_hotplug() -> mpol_rebind_mm()).
>> Lockdep reports it while running hmm-tests after a task has been moved
>> into a cpuset with a different set of memory nodes:
>>
>>   WARNING: possible circular locking dependency detected
>>   hmm-tests is trying to acquire lock:
>>    (&mdevice->devmem_lock), at: dmirror_allocate_chunk+0xc7/0x520 [test_hmm]
>>   but task is already holding lock:
>>    (&mm->mmap_lock), at: mmap_read_lock+0x36/0xc0 [test_hmm]
>>
>>   Chain exists of:
>>     &mdevice->devmem_lock --> cpuset_mutex --> &mm->mmap_lock
>>
>> The deadlock is real if a CPU hotplug writer is waiting on
>> cpu_hotplug_lock at the same time.
>>
>> Don't allocate chunks from dmirror_devmem_alloc_page(). Report an empty
>> free list to dmirror_migrate_to_device() instead, which allocates the
>> missing chunk after dropping mmap_lock and retries the current range.
>> Pages that were already migrated are skipped on the retry, as they are
>> no longer system memory. When a huge page has to be split into base
>> pages, do it only if enough base pages are free, so the split is not
>> left half done.
>>
>> Found by Linux Verification Center (linuxtesting.org).
>>
>> Fixes: b2ef9f5a5cb3 ("mm/hmm/test: add selftest driver for HMM")
>> Signed-off-by: Andrey Mokrushin <a.mokrushin@ideco.ru>
>> ---
>> The analysis of the lockdep report, the fix and the changelog were drafted
>> with an AI coding assistant (Claude Code); it was also used to run the
>> tests below. I reviewed the change, checked the results and take
>> responsibility for the patch.
> 
> It will take me a while to review the fix but the deadlock sounds plausible.
> From memory Nouveau also copied a similar pattern from here, have you (or your
> agent) looked at that to see if it suffers the same issue?

I fixed this in v19 (not yet sent) for the migrate on fault path. Might send a follow-up
to fix it on the current path also.

> 
> Thanks.
> 
>  - Alistair
> 
--Mika

