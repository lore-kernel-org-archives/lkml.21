Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725384;
	b=WOn+nRQGhtts8uw/+ocMdiijM0M74mWl8PzhJJberSE/f3WPmz0p+C/yhv2o8UROWK3Y
	 klD1LOph2hciAU42gkiQgdqDU+cJzHRu/8sHfvQM44tYMF/qwqVeap3Hru0rfzEyVZpCa
	 SazpD6mxVtcSyi79h+lcyzeE0z/pAxNdB8LkKpXaCLAXIL6ql2RvCDTqR9dFBJ1wfd+jU
	 9lzIOQrWtCvxo1A6ryuBxXO04DNWV1L+Xls4u0ODFn7rRSPHm+fZDAEvRrNUqww7C2Zmj
	 CMNli0qa1c47VvmTZilIYB/kCmJWDU3JJVtU6NMrczBxVLmx2eN3mASgCe9/2rZcnNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uwMEjG/JMmZ92vkL1nmjHTI7yf9fK2mxuHQyDDEy5As=;
	b=C6PGMSH7iootFkTbO9acBEVc+ZSUsJysVJgnO1B5PyCcme6Xwj2Us59uhvLwSVGZZZ3f
	 331GRac3WbkZZu40DJz9OrMPZnfq8R1Q/5lGWhRuAXlXtgFgPxDzhEzEM5ywXQnyUur2u
	 UGvz9bGN7rydT6GJnTnJ/6a0kNWBrGYznwaRZc5nS9Q5GUuiNJ+MqIJo7+fkDLBvFuPwE
	 uFwvBM+nbgA5J/wIBa1byctcV9BqabWWiGy+GQ2DXk0IS/TtCTrkNjnAbn1fA6nfeAqFa
	 CMgVqhV1y+k78QHgQwRIw+qxLt8ZGHCVoB2+PLrcY1CZwu8ATxknkUR+erajwbvdfbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g9SZZi/r";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDADF606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDADF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9SZZi/r
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso2826009f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798725382; x=1799330182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwMEjG/JMmZ92vkL1nmjHTI7yf9fK2mxuHQyDDEy5As=;
        b=g9SZZi/rmNLyETxi8SewLiZmRuCHoInqdmupULDc4nycEtCHkAke9GnOxOx790lI6o
         o2MQ4L7Djj+B/aDwQwD/q9LeqTolmq5EbYLx/DUi3GILpJWcu7ziBViY/Xz7KLu8Yl4F
         1yl/KAu0KNUWmQMFtZ+w2FR2xCSrkMti9LNh86fSO6Vv6HATnbZBHM7faFZ4UGqdNMV0
         KxrV7WgOR8BHvDQTmPQh63B6iloB0Sxj3ozByHRl3Iesm2yHnMLTSx1ktEYget/y5xp5
         8ZR/UEjK1nrDRKtUzS4NrFPMWjUd9XpyCy842kBHpvYYl3XwIE4Ul5OheppDLlsfYM/P
         gsHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798725382; x=1799330182;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwMEjG/JMmZ92vkL1nmjHTI7yf9fK2mxuHQyDDEy5As=;
        b=qlVH+p5Pko2iojopYXcXDnauhjO2PlGmHzxXLubiuMJeAIBBHcTlpLOIE1+thetvBl
         n4D1X5usMu3jBVbHkQkWmGpZwHq8c3qRvxsE+UNbUQjNi7myDXhSZJMLhzKpPJ99ZPem
         uGmWCMyVdP5nNSnwD0btfOIHl09y4z2GyQHV8sgj3uuNFb743zMrlSKSCLpSCJ1mC+Eh
         c8ytIaYiS4qn8Ou4XwEznvNWevYsROXbczm4R3oRGGrVs+IhS2+3wEBQB5IHO/dy2o23
         V6DisUKY9zO/Ezx2+pPhtvUkGGPi0Ayo8kuPjthnVakCrEmXCoKa79MRIGyNkNBqjGEL
         iSpQ==
X-Forwarded-Encrypted: i=1; AL+hErFzvuOznU1JCKafmK1/ccGkvCdG84ENFqxvcDTLLfraTuBROnbFN8A+e4rG1OiWDRmNFXZIku0ormWr9jw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC786U64BbuQyJcTIwah5dflYoh93GILvjM9oG2Mxk4kjDRb6D
	nD5ADpyFDhJfN2NWjnF0wgbNf6ztdtStBiJ04qukDRDzZdAAIyPfDLGd
X-Gm-Gg: AZFdTZdTI3Vqp+ivpuk97RonBI9DmZZIsbypn3Q1Yb8CWKvApNyVBIgEGVSkbDD+jxW
	tVo+2DdUXD4lauuLTYuhkIpYKTEUJmXiHRhIYLhdIPPHQiSyHRemMabOJJqp4LN5yS45qnDLRM8
	d0+2fgBkuiiholvyHy7YPeetBnZE+28UD+6uwcmma9Vgcufy8URHBhF7wGB2MTUMJBWUOLTzdh0
	XZE5lQPN5in4VyQAcdNUFMAatir5DUXjnEadTsQnNwbbKCvbbqa3OELthDQEDTsIL8uvOTyy/kW
	egPE6/ht4aetTtY8p0wUIVS4vuiODz3ZhPgmWF281rUIlfSUC8py4NRclCq5sWveqaudJgqGvjX
	X+SzT6ZQF3/DJbcOC69nAcOJW5OAVmHD+ugEa6GbH2kSlJYzBsIe71so7gRa32U+g1P8Bu8yqhM
	+E5oprrgibVceHN/9l41sQ0CNaICT2qHgdV92kGIPuqJi7tS1GwWSCA34GTTHMcmamG3fvE7Kmt
	6h0LDo0NdjSEp3f5JBHTiWaH5iowDO27dmWHV0J7oYjRSW1Vo6FUhxCRNmfAEcjtgXaZvbohRLl
	NoqSG4HE1zltql3sDN7t2ZwYnZbCoSi33Jd8g18zuHpZt53vbZoADIKf1jy1HnDdlmYCLH25ELb
	uFfCoMXIGzgaLZArFpUO2gTCxeA==
X-Received: by 2002:a05:600d:82e4:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdcf8de21cmr473081655e9.29.1798725382009;
        Thu, 31 Dec 2026 05:56:22 -0800 (PST)
Received: from ?IPV6:2a02:810d:7e08:8800:e7d2:7dee:80d0:68c6? ([2a02:810d:7e08:8800:e7d2:7dee:80d0:68c6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm119345295e9.13.2026.12.31.05.56.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 05:56:21 -0800 (PST)
Message-ID: <0961a74a-2011-4c10-810a-050ef7037c00@gmail.com>
Date: Thu, 31 Dec 2026 14:56:20 +0100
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
Subject: Re: [PATCH v2] scsi: target: tcmu: defer ring free on configure
 failure
To: bin luo <luob87709@gmail.com>, "Martin K. Petersen" <mkp@kernel.org>,
 linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224040801.486-1-luob87709@gmail.com>
 <440ea5b1-c68f-4361-9ea9-90623da8f703@gmail.com>
 <CALa7h7HNj2skz745wWnxTZanDhPpQr3Nf1u2kkTQ6jcaZLyYGA@mail.gmail.com>
Content-Language: en-US, de-DE
From: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>
In-Reply-To: <CALa7h7HNj2skz745wWnxTZanDhPpQr3Nf1u2kkTQ6jcaZLyYGA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Bin,

please find my inline comments below.

Best regards,
Bodo

On 31/12/2026 05:42, bin luo wrote:
> Hi Bodo,
>
> Thank you for the careful review and the suggestion.
>
> I checked tcmu-runner's device-add path in libtcmu.c to see whether
> holding udev->cmdr_lock across uio_register_device() and
> tcmu_send_dev_add_event() (while acquiring udev->cmdr_lock in
> tcmu_open()) would be safe, and it turns out that it would deadlock
> normal tcmu-runner device addition:
True, I missed that. Sorry.
>
> - In kernel, tcmu_configure_device() -> tcmu_send_dev_add_event() ->
>    tcmu_netlink_event_send() waits synchronously in
>    tcmu_wait_genl_cmd_reply() for TCMU_CMD_ADDED_DEVICE_DONE.
> - In tcmu-runner (libtcmu.c: handle_netlink()), TCMU_CMD_ADDED_DEVICE
>    calls device_add() synchronously before calling
>    send_netlink_reply(..., TCMU_CMD_ADDED_DEVICE_DONE, ...).
> - Inside device_add(), device_open_shm() opens the UIO device
>    (triggering tcmu_open()), mmaps the ring, and reads dev->map->version
>    and dev->map->cmd_tail (faulting the ring pages) before returning to
>    send the netlink reply.
>
> So if tcmu_configure_device() holds udev->cmdr_lock while waiting for
> TCMU_CMD_ADDED_DEVICE_DONE, tcmu_open() from tcmu-runner will block on
> udev->cmdr_lock until tcmu_nl_cmd_timeout expires.
I don't see any tcmu_nl_cmd_timeout. What am I missing?
AFAIK, the only way to solve this hang is via reset_netlink module 
parameter.
>
> Regarding the reconfigure case after a configure failure: for normal
> tcmu-runner handler failures (dev->handler->added() != 0),
> device_add() jumps to err_closeshm and calls device_close_shm()
> (munmap + close) before sending TCMU_CMD_ADDED_DEVICE_DONE, so no
> stale VMA remains and a subsequent configure succeeds immediately.
>
> Only an uncooperative userspace process that intentionally keeps the
> VMA mapped after UIO unregister can keep udev->kref > 1 and cause a
> subsequent configure to return -EBUSY until that mapping is closed.
> If you would prefer reconfigure to succeed even while a stale VMA is
> still held open by such a process, we could decouple the ring memory
> into a small refcounted object attached to vma->vm_private_data in v3
> so each configure allocates a fresh ring independently of any old VMA.
>
> Would you prefer keeping the minimal v2 approach for -stable, or would
> you like me to prepare a v3 with a separate refcounted ring object?

Maybe I have yet another idea how to fix.
Unfortunately my HW for testing isn't available at the moment. I hope to
make it run again soon. So I'm sorry, but the following idea again is just
theoretical:

Assuming nicely behaving user space does not access the mapped cmd_ring
after having rejected ADDED_DEVICE, on configure failure we could use
unmap_mapping_range before we free mb memory.
Then, we have to make sure, that further accesses from a bad behaving
"old" userspace do not fault in the pages again. To do so, we need a way to
distinguish page faults coming from a "new" userspace (during or after a
further configure) from attempts coming from an "old", still running
userspace.

During tcmu_open current code saves the struct inode pointer in
udev->inode. After unmap_mapping_range() on configure failure, we should
set udev->inode to NULL.
So udev->inode is either the latest pointer from a further open after new
configure. or NULL.
In tcmu_vma_fault I think we can retrieve the inode related to the faulting
processes open via vmf->vma->f_file->f_inode.
After uio_unregister_device and new uio_register_device I hope we'll have
different inode pointers for the "old" and the "new" userspace, making 
it easy
in tcmu_vma_fault to reject accesses from "old" user space.

Does that make sense?

> Best regards,
> Bin Luo
