Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966849;
	b=pZhLyIhovjCDU0+qAI0tibVmvH65Pvvdz/NH6rE1mWNIafxDp1fU5hGdnoKIR/zzW4Vz
	 Gh+hjB+7d5Wg0S3ZRh7HWTwGti1EzxsQfeAHbV2hoVvBfSnqPafWdqU/ChNrK8gidGh0b
	 l5OmsxVIKXs415n0TRluNMdNLJEgOto4IVXNhQFU3jabMnTPqJpKCz1xZmdORfbdcLmwt
	 SraLyunRska244cxy6gN26fax6qoXOcegleBtIdPGrRyoTaDZTcxJVM165k5d6oC1ij+i
	 JYPfz49qzxSn5UD2xld8PgAlof/W0BFhd3Msen1nNSQDB4MTp+d/coLZvJCV27aCPwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966849;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FoBoZjykoCBdrAC5AI0kAudx+H4B19cxzZP0f2uR0/I=;
	b=FYhjEAx3Pa7PoFxya1BStBTMRMEv/FJAoQCbXDtQe8iTTT1v5nG0yCmD/vx8s/+F4v0c
	 +xMAZ/DRZ3LwzoPLfmrthIKrHF11P3kX38yztc9x16ZIcJCUi801KsTKJc2PntlFmASDi
	 AK4BSV5828ogO9QEJ5+3k9aGd2iGd+3ACqh+9ZfoWQJyvD9cPbMsgP5huqS+5ZO+etHdJ
	 YBGlmCoBfTFbMC9nPIVTmqwM4MzZwBROhq2ZlfpC3kOzLZP6yOTxpKgG/KUCsXDHwDYns
	 RrtgpcfOzHFI4iwf1UV1gRxT+MQTKkJKVABylObA3THlh0CTta2+/+tEjP1GrlVdmyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LYOuLk++;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=C95ZzwPN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF789606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF789606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LYOuLk++;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=C95ZzwPN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796966848;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FoBoZjykoCBdrAC5AI0kAudx+H4B19cxzZP0f2uR0/I=;
	b=LYOuLk++OKCoGbLhBMPFPbzaJjofxns+jhdMytYBvgQw4FGPDjGRSw/sjhuVvalA6N+1sz
	4xNRUfSbiEdVF0ivYsrfCdAbL4Qim1sxA0xbY5/8jwNBUWndLw6rel9lKvJyfrIKwZA70r
	odHzH6BFIJArYiOT7hKMV27cyhpx8ro=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-297-6VVIP2eIPDSydrwGAh1Wfw-1; Fri, 11 Dec 2026 05:27:26 +0000
X-MC-Unique: 6VVIP2eIPDSydrwGAh1Wfw-1
X-Mimecast-MFC-AGG-ID: 6VVIP2eIPDSydrwGAh1Wfw_1796966845
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3ae837d6178so2578501fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796966844; x=1797571644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FoBoZjykoCBdrAC5AI0kAudx+H4B19cxzZP0f2uR0/I=;
        b=C95ZzwPNR8wcq05cZTJdodjkbSmIElKuXJUpWj2Q2WuS4cB1Ul2LLjUwqm+3KizZfj
         2Jd1EK5YkX/PNSC5SXZP/gWxMvFd5PKS+7RGXZelobqLaickRziuytSR9hJGMt2wQSSB
         BuKlJ7hAigQRu5xFi039NGirxXFQgYbk+w76f3UI834np8jf9ygyhrk4Bn9B4Pi0xJvh
         u1loNhZZNxDKhrqZr7aMnCbGI16JRbQKbIl+WZKspn8kh4LNOgHtmBQ12TdKY2Sx/i9O
         eykknyS+DtF7QOwjQuntY19BGhQaP6AdvxWOi1VViWF9nTsffbBt9S2w0/1GGW00P1vQ
         2PsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966844; x=1797571644;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FoBoZjykoCBdrAC5AI0kAudx+H4B19cxzZP0f2uR0/I=;
        b=o5+v6FMpSd/l/b4spSADBYHhjBAhkEyiaclk6DyuP0XyrMF0NuSVBrdRWqsT6fCH5e
         eDz4w/AVRjTbXvMTD8r2haDRZXnI2bi1qH/GsNbCUZnJ4Nh4v8gKCAUwFUwFRSq93asw
         ozjGCXTbmkIXdb1lW1zrcFpL6H/yke1QSpDPKQcobPvLTYUpmbgggrawE8gBFMZS+kkW
         PTpbfc1VpPyHTGU10VB2IjzsDKwtP8AoWsLoy//Zu2GRG/syAOl6PN+QFqqsyx/CNFCy
         cdsFq/UqB3D9dELbtqy9qYVLqRmSPy+Z9RFIRK93MdbgFGd3PJVBkYf8/5VlWLDlpx5e
         mhKg==
X-Forwarded-Encrypted: i=1; AL+hErFmgD8dObTYBcwBRkPFUrFaVwGiNwrg7HPhSBTzzauxOKcLdsxfERNey2TifihHLsV03N+EV5BKzacL0K0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYeRXBE7gM0eJC+86O8cja0BYwuGBtUaicwXqpSaqjtsfO1Smj
	oXudlgAmfJk7IlB4c04uxNNC30fAtboJeXiZJ0Qrr8R/65GXDJ8uFYw1sFIwMlP8TARywf2sUzZ
	WgcB3dJ1cqmtCrkylegqei3ELw+ApkNN8kO+XejWO/4KvSbah+uG37aDyPSs5IqqB
X-Gm-Gg: AZFdTZfK4to7WNfxNWe/rjbgkYTYzn92QyGd0F0GH8MTchGXeyU04vkipdQkcAdDJtS
	gxYxlcsWBx54kKTlbkzsgmc+7Llh5e8F+GEwmh4KW194mo+jaUFbFHcdcI+x0ntY/LS37mSbgYD
	+w4E9jsB//9AkfiU+xgJLoHTsKtPzVpbGz14GPf9GoPhgEvCjb6DtwHNUs/nLbJa5B3fQ2sLFV0
	GTvbuMxqwp7t0RarLmQmMm9aLRzse9HTHi8NHc05LzYV4rtO0D1qp389Kj+Hz9XxpeKH45IKjg+
	4Z42WEt/tCZYcWNh2R4gz5if0cGb21NRcr8mIyDSgR/ZPy4JadqoWUIzAhd/uf4VT+/rPmY51Wo
	CYufnhmCOqBbgmHu4UeYh5Fi8veexM6U8ahIPxq5M5W6o8leJXQgqwAcX4YbKzxJzTV9lQHVadG
	1Uz0jA
X-Received: by 2002:a05:6512:33d4:b0:5bf:a34d:5961 with SMTP id 2adb3069b0e04-5c505461c2cmr321140e87.1.1796966844375;
        Thu, 10 Dec 2026 21:27:24 -0800 (PST)
X-Received: by 2002:a05:6512:33d4:b0:5bf:a34d:5961 with SMTP id 2adb3069b0e04-5c505461c2cmr321135e87.1.1796966843853;
        Thu, 10 Dec 2026 21:27:23 -0800 (PST)
Received: from [192.168.1.86] (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504754ad2sm324159e87.3.2026.12.10.21.27.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:27:23 -0800 (PST)
Message-ID: <228b49cf-e1c5-450d-ae9d-a31ab1eff72c@redhat.com>
Date: Fri, 11 Dec 2026 07:27:22 +0200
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
To: =?UTF-8?B?0JzQvtC60YDRg9GI0LjQvSDQkNC90LTRgNC10Lk=?=
 <a.mokrushin@ideco.ru>, Alistair Popple <apopple@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe
 <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, lvc-project@linuxtesting.org
References: <20261202061535.38176-1-a.mokrushin@ideco.ru>
 <axCkSIvcBFd9qMoy@nvdebian.thelocal>
 <00e4b209-9039-4a59-b8bd-f762f1c40d0c@ideco.ru>
Content-Language: en-US
From: =?UTF-8?Q?Mika_Penttil=C3=A4?= <mpenttil@redhat.com>
In-Reply-To: <00e4b209-9039-4a59-b8bd-f762f1c40d0c@ideco.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/8/26 12:37, Мокрушин Андрей wrote:
>  Hi Alistair,
> Thanks for looking. Yes, as far as I can tell from the code in mm-unstable, nouveau has the same pattern: nouveau_svmm_bind() (NOUVEAU_SVM_BIND) takes mmap_read_lock() and calls nouveau_dmem_migrate_vma() -> nouveau_dmem_migrate_chunk() -> nouveau_dmem_migrate_copy_one() -> nouveau_dmem_page_alloc_locked() -> nouveau_dmem_chunk_alloc() -> memremap_pages(), which ends up in mem_hotplug_begin() -> cpus_read_lock(). So cpu_hotplug_lock and mem_hotplug_lock are taken under mmap_lock whenever a new chunk has to be allocated. I don't have the hardware to confirm it with lockdep, so I'd rather keep it out of this patch and send a separate one if you think it's worth it.
> Also, sashiko's report points at real problems in this version: endless chunk allocation when HPAGE_PMD_SIZE > DEVMEM_CHUNK_SIZE, the broken THP fallback for DEVICE_COHERENT, and a race that can leave a huge page split half done. I'll  send a v2 that fixes them shortly, with you on Cc.
> 
> Thanks, Andrey
> Resending as plain text, the previous copy was rejected by vger. Sorry for the duplicate.
> 
> 03.12.2026 04:07, Alistair Popple пишет:
>> On 2026-12-02 at 17:15 +1100, Andrey Mokrushin <a.mokrushin@ideco.ru> wrote...
>>> dmirror_migrate_to_device() holds mmap_read_lock() of the mirrored mm
>>> and, when the device runs out of free pages, dmirror_devmem_alloc_page()
>>> allocates a new chunk with memremap_pages(), which takes
>>> cpu_hotplug_lock via mem_hotplug_begin(). This nests cpu_hotplug_lock
>>> inside mmap_lock, while cpuset nests mmap_lock inside cpu_hotplug_lock
>>> and cpuset_mutex (cgroup_attach_lock() -> cpuset_attach() ->
>>> mpol_rebind_mm(), also cpuset_handle_hotplug() -> mpol_rebind_mm()).
>>> Lockdep reports it while running hmm-tests after a task has been moved
>>> into a cpuset with a different set of memory nodes:
>>>
>>>    WARNING: possible circular locking dependency detected
>>>    hmm-tests is trying to acquire lock:
>>>     (&mdevice->devmem_lock), at: dmirror_allocate_chunk+0xc7/0x520 [test_hmm]
>>>    but task is already holding lock:
>>>     (&mm->mmap_lock), at: mmap_read_lock+0x36/0xc0 [test_hmm]
>>>
>>>    Chain exists of:
>>>      &mdevice->devmem_lock --> cpuset_mutex --> &mm->mmap_lock
>>>
>>> The deadlock is real if a CPU hotplug writer is waiting on
>>> cpu_hotplug_lock at the same time.
>>>
>>> Don't allocate chunks from dmirror_devmem_alloc_page(). Report an empty
>>> free list to dmirror_migrate_to_device() instead, which allocates the
>>> missing chunk after dropping mmap_lock and retries the current range.
>>> Pages that were already migrated are skipped on the retry, as they are
>>> no longer system memory. When a huge page has to be split into base
>>> pages, do it only if enough base pages are free, so the split is not
>>> left half done.
>>>
>>> Found by Linux Verification Center (linuxtesting.org).
>>>
>>> Fixes: b2ef9f5a5cb3 ("mm/hmm/test: add selftest driver for HMM")
>>> Signed-off-by: Andrey Mokrushin <a.mokrushin@ideco.ru>
>>> ---
>>> The analysis of the lockdep report, the fix and the changelog were drafted
>>> with an AI coding assistant (Claude Code); it was also used to run the
>>> tests below. I reviewed the change, checked the results and take
>>> responsibility for the patch.
>>
>> It will take me a while to review the fix but the deadlock sounds plausible.
>>  From memory Nouveau also copied a similar pattern from here, have you (or your
>> agent) looked at that to see if it suffers the same issue?
>>
>> Thanks.
>>
>>   - Alistair



I fixed this in v19 for nouveau (not yet sent) for the migrate on fault path. Might send a follow-up
to fix it on the current path also.

--Mika

