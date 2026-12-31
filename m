Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798692140;
	b=bMUblqgbQBtEsEwNg3cXbSJ7TlDdChNc2Lh/GgFHLlm+C7+g+vZ36arKMTO/zfQ/0yci
	 fERvA2UemtmrKrhZsYaDqaV3Yc9hFQJHUG/bjzFKAzDFaCoQeHJJn7TJumFJS3HkJOOxA
	 ROeOp2UaMeMxPCiTHfrJcS3qWXIeNUF/v1v28usjE646ZgnX6JESxUF5ijmjKrc7awOMx
	 nkyy+WTJ1ucTNQN1IVdjg5vouqs28QWQO2FF3lsX1vlrAhUG6SGM+9NrYyMwUG/0PdpId
	 XzCgiqMerOf0CBeeURdDOdKxMU4XEvRaLxmun02aC6E3tNfWFHVr3b1TL5dJvgMrYsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=M3f2fRgg5FPsRcTdMY1Kohq/m+g6FWyMzVMnmjg07BA=;
	b=PMoXDCk8LzjpgaXZlbhRalRhJFck8OyGqGXDfy/DCahALXyll3sWVh/PtgRKmUEhJ2EJ
	 GimmXGjCEMmO/ue2QyWav+9T/jr/7Rm8Jt3pB2kq0mYzr0ILMSdBkwSEMbZVZpaBQnJZh
	 mcqXPaHxJI0hXhIUVsuMWlZQRxuVSl5AANyquhYi3OUakRkvi4Als7rQcxeFikHmsxX/O
	 KVYTgV02mdNtgPxJULMpMpoCFmwd1wdp19/4gARi8IWZ6CTI6OAk6MTccMJrsVs4OHTH4
	 GCwff32cSDv5i05qlH+rgD7uM6DdTDA+yPxuKXUgNq8y4fTQeDG7j8yxVyZGNAX8DCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEdaq2QO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE09606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE09606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEdaq2QO
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680956596cbso5150800d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:42:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798692138; cv=none;
        d=google.com; s=arc-20260327;
        b=VAdINnN9ozY9vrMdh+HDUhZZoNI2VP6LXtcXe8zlWAwSi4wbq8ZDqTZELLNVASe/7U
         cFRDRYhNQJIlvdOlFXoWUKEePYw7d/JHSPnDQkOQp2/LW1z+phPN7Sz2Mj89rx+6I6rz
         GKVB92UJx5kzklGWfUB5Sylc/rnYTWRgrmHN5gsPwQ6iJIPNqQ+0FdGunu30wPr+K4PZ
         g/MDOeTCBL1L3/xTjalYU3CJBf4KbgcAxujmJ4wwu2TuATPAQMCqDtJdcJ613rjyzOLT
         FwkiTDTIBSj5zYoZEc5bboWZvcxbxV7HLuJPW1LBMgkMfDtLBYtRCkjDEvQMKiTjR6p6
         oJnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=M3f2fRgg5FPsRcTdMY1Kohq/m+g6FWyMzVMnmjg07BA=;
        fh=IV0wjQ+cMuWHNFOvtJ5VUL8fK5zHOcPcltluXGQovUk=;
        b=TCml75dCSDH68MAn2x4fdFbsN0MHjNuKbAbm6rb4eV8uQ/FR0485M47zleVweGyfQz
         zZ2C+e4iBRggAR+GQpx5iQcS/DT2oMribUlGEjws0RmJpzqmfOrp+WbdTg4DwTsmFluT
         mc4w3UWDUKKMeEXDE6WkvimQvoB7dqkomkRL2P2c3rRhqBIr8Ee0BabPvZUgRfdhlNMG
         NJSNzRhLGvkU7o9yJzaEJ3CMvquvgvsISN1cFDa+bBZVzvu4759G33wI4e9rrVB6WFgr
         kpvUv/2VqBqf9kghJc3VoY1gaRFeTfPMf3YqpDNSfYOK5GGO9M7s7UAO+FFK93lloCjE
         q9MQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798692138; x=1799296938; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3f2fRgg5FPsRcTdMY1Kohq/m+g6FWyMzVMnmjg07BA=;
        b=GEdaq2QO5boQo6EBwxP4dnjqDsbT1RQa75rDP8Qo7WIC+EuNJVUe+6Hggf4VDhGue3
         vJzug0Nhkv1dUmdiayDJrXGJAKN3/CX2px6VetUlU8o6xeSQ8UUK3HIyYZFhOU4bmamc
         KBiBA/EZwafR9YnX34/dGiv0J5rwb+3Etne2g8vN/b4f6T7tVmL/S2W0ov9K4tBCjU1p
         4ZZuSyNN3iwOWg3c1FC4bXw9474+Tj6kuk/kU5+qcL2/TlXnWfgQCJlAodWjOsVHk0uT
         bYbjxdFZxNLWXKTSG3KrsY2fUlzXh5tKOCmV74l10Em7FzZMkBUZVQxxRb8r50FprtnZ
         T2ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798692138; x=1799296938;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M3f2fRgg5FPsRcTdMY1Kohq/m+g6FWyMzVMnmjg07BA=;
        b=XKLzZrQclndyEi3PIDh5RaiczlQ42cSw31/h2BHzoyclX4yzz4/r7UuHvdSd7/C5UX
         0j5DhLCJC0oVmSjEontBZdMeZve0Cu/zj1ng8f1z6GxfclEuANJfgnjy22kRKUVL0Viz
         G0z1DEaFrufZmDFch20NalhWclA7j1yUMTMViYSRty+0plEzlzuFXtEEIb8Lo0cDKYF2
         LkoQ9plMqJi+b3d5PfyR0ZSVjewAAhBvKoAvCHy3imDuvy+tf7zWxNPfyZgwarmoIEat
         KqCN4KY6wTChDjgglCxr/oaKxw1Ms2cvthmxt/wH9r2rMCEBMuPTs0PIx2g8Ln/7x768
         xYBQ==
X-Forwarded-Encrypted: i=1; AL+hErGsB0I2BPXdc5jLXEGCs2+qrH6XTkUtxeZveRwxu37QmcJwyJX/1buhdpR3k0kp/0w1QWTD8P127Tur/So=@vger.kernel.org
X-Gm-Message-State: AB4q+uEljUnjt9n/AP6Oiadx0gCBlacRn33ncd6aXkhlBwJWgwkh2Wd/
	PuPhjBcmlv7zFu5Eg4enbTOnekRcFgPxt4JYBdJLq12A/yC+4T7bz1qEkdkeSPCrtfi7kfft9Ku
	I3SDqOBpqKFX6eSdUDBR58WyZ6OBCSeo=
X-Gm-Gg: AZFdTZd2BOCDSQ/NZN9bylAxqDvWaBMPBHa7+DkMcri0t+9StX3uyi7DrL3How0ShiA
	Me99g2xnu3pAJiCgnMaYMTl22ksKRUH9Q5/lqdKgaBaLl8Fm4xYYCaozPBNdHY2E01hhz2/MENC
	HcS/CUjWOgm7lttyPTCsQHNf+XTkYpIekYp/QMFrQk1Eug2tzA05xDPtQSOC0rDS6fQKVqtwd69
	H9W1ATGaZdyOxQ+/IWlCiFPmys/cnPLUXd733DAM+E/Oy+6kLa+JGnIeElIOqhfuLxEqlNSNzFC
	b165zTuEDXtMa55jx+FcnXKeo1KiCZwPTgYdgfE6HjsXQuQY9hZSWUrcKLGFFlILaNLNRuX2APH
	q6Z7cfHeAqkg0fU/fvfo/ofTxW1+NFpJkDIdyWDSVprxJWu61a2BKZcE4+QnF48AB/isAIXvqhi
	tdFzOhmOF9oGgSWz4mPX27O3ziKcMmflY8iborKsNC5tJKBeTCttybL9uWtqsO8Xru3mLaxkG2E
	WnTCpsVFLHBU3KgMKxZSDnpNI8gQYx4gGxfEYfRNHuv1A==
X-Received: by 2002:a05:690e:1349:b0:680:b7b0:1ae9 with SMTP id
 956f58d0204a3-6820ebb9c38mr10495121d50.101.1798692138536; Wed, 30 Dec 2026
 20:42:18 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 22:42:18 -0600
In-Reply-To: <440ea5b1-c68f-4361-9ea9-90623da8f703@gmail.com>
References: <20261224040801.486-1-luob87709@gmail.com> <440ea5b1-c68f-4361-9ea9-90623da8f703@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 30 Dec 2026 22:42:18 -0600
X-Gm-Features: Aa3M54omYJURNqKAGmjyzoPSivTlhElpGtVvvaNs7WBcsVSxy9rfCdGJX1po6W0
Message-ID: <CALa7h7HNj2skz745wWnxTZanDhPpQr3Nf1u2kkTQ6jcaZLyYGA@mail.gmail.com>
Subject: Re: [PATCH v2] scsi: target: tcmu: defer ring free on configure failure
To: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>, 
	luob87709@gmail.com, "Martin K. Petersen" <mkp@kernel.org>, linux-scsi@vger.kernel.org, 
	target-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bodo,

Thank you for the careful review and the suggestion.

I checked tcmu-runner's device-add path in libtcmu.c to see whether
holding udev->cmdr_lock across uio_register_device() and
tcmu_send_dev_add_event() (while acquiring udev->cmdr_lock in
tcmu_open()) would be safe, and it turns out that it would deadlock
normal tcmu-runner device addition:

- In kernel, tcmu_configure_device() -> tcmu_send_dev_add_event() ->
  tcmu_netlink_event_send() waits synchronously in
  tcmu_wait_genl_cmd_reply() for TCMU_CMD_ADDED_DEVICE_DONE.
- In tcmu-runner (libtcmu.c: handle_netlink()), TCMU_CMD_ADDED_DEVICE
  calls device_add() synchronously before calling
  send_netlink_reply(..., TCMU_CMD_ADDED_DEVICE_DONE, ...).
- Inside device_add(), device_open_shm() opens the UIO device
  (triggering tcmu_open()), mmaps the ring, and reads dev->map->version
  and dev->map->cmd_tail (faulting the ring pages) before returning to
  send the netlink reply.

So if tcmu_configure_device() holds udev->cmdr_lock while waiting for
TCMU_CMD_ADDED_DEVICE_DONE, tcmu_open() from tcmu-runner will block on
udev->cmdr_lock until tcmu_nl_cmd_timeout expires.

Regarding the reconfigure case after a configure failure: for normal
tcmu-runner handler failures (dev->handler->added() != 0),
device_add() jumps to err_closeshm and calls device_close_shm()
(munmap + close) before sending TCMU_CMD_ADDED_DEVICE_DONE, so no
stale VMA remains and a subsequent configure succeeds immediately.

Only an uncooperative userspace process that intentionally keeps the
VMA mapped after UIO unregister can keep udev->kref > 1 and cause a
subsequent configure to return -EBUSY until that mapping is closed.
If you would prefer reconfigure to succeed even while a stale VMA is
still held open by such a process, we could decouple the ring memory
into a small refcounted object attached to vma->vm_private_data in v3
so each configure allocates a fresh ring independently of any old VMA.

Would you prefer keeping the minimal v2 approach for -stable, or would
you like me to prepare a v3 with a separate refcounted ring object?

Best regards,
Bin Luo
