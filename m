Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119273;
	b=W0BPGtht6ql7Ifu8D+vKHAbWh5K37OVVW0mrA9pgDoDioLDti4rPyV1rY+qkcIU/UpfA
	 CnYuLLPaweD7RTZ4E1LDqaWVV9ea70RK679h7p1wKXxTtN/a4g4rsBrmQRun6kwF37AUg
	 A2LARuptwIKWqSrcHrQS+do2aJUySX0eI/y1aJrYdE+T8cb67KWmeZgAAEbbWC7IylAov
	 rXMb0Vua4UI933lOK/LT2bKqg7zFtD4Y3Euduw/Wl2B5HBw+GB7Q+RITaFVWCBK2UnJr1
	 K8Belyel7AG8AB/rbYBSrrWoTARQrBP9q3InnbXHlD4aEDbNl2bPhycaygHreD6NRtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119273;
	h=DMARC-Filter:DKIM-Signature:Cc:Date:X-Mailer:References:
	 Content-Transfer-Encoding:In-Reply-To:Subject:Mime-Version:
	 X-Lms-Return-Path:From:Content-Type:Received:To:Message-Id:
	 X-Original-From;
	bh=OGN49AimjI63mV5dJwFyD3HLpmXZIwD2hFy1x4DQwd0=;
	b=Q7S2o5ytEo8TCmmTpeg2BWTWDx80+t78aa2DhoUdP9Z65vxGKahCpEz954+PsPqN3OYk
	 xnxJ8QK1+btPj1ubgHRw0JG6B7S5SVF63HTU2FMns6Qox+EipEkJiQlWTtoM2ONiuLusv
	 5kOyp+m1nOe6MhfIc1UNWk7nRmdYfiPIApWyk+7haDI0H+dMS3jW3tGjzFSFFD/IzbRpN
	 J7UjWl8bSVbV6GHQt/5gZRQiAT/LyFAZwIiWRC1s3sZcprSAaW+LSLg2NRdrLgLcTRuTf
	 2hcqc2qj38BeJFOh8tkmTKlfYJrOneo8Mq88BD8C+Ty7IKX1bkiufGnvx+OlePDunAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=BfZMuhI7;
	arc=none smtp.remote-ip=209.127.231.44
Received: from va-2-44.ptr.blmpb.com (va-2-44.ptr.blmpb.com [209.127.231.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B146E606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B146E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=BfZMuhI7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796119264;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=OGN49AimjI63mV5dJwFyD3HLpmXZIwD2hFy1x4DQwd0=;
 b=BfZMuhI7lABVnECMApnA70DOquAyGIdH78eqxURS8LKmj0x7t1G5ULb4746BQh6LlXh19Q
 B+UbgzMMRKOidGDl8JMVuWinih6byowwiDBFelee4HBhGseY1UzqGKHedFOcas/UypuWuK
 1fY3OrSQovS2jOIQQeDAnO2/eheMQDLCeIlmSEvZ2+QBZC9ZRAV6xwzn9vQeMYHLH8YSe8
 +vQ11KopfXqjtkn9fqvcsYmA8Ha4L8W1CnmJStPDvVUNlI9tCWNbF31kwSBJ5a8se9uaiY
 pyeq7tuhomL1QFmBinjyYAHBsX6yelrHBVthbTQb3ke0cU1zrwZOx6ZXaJaLZQ==
Cc: <kent.overstreet@linux.dev>, <linux-bcache@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Date: Tue, 1 Dec 2026 18:00:28 +0800
X-Mailer: Apple Mail (2.3901.200.71.1.16)
References: <20261105131954.1195428-1-fan.chen@easystack.cn> <A7BF631D-A5E8-47D0-B265-73C220200424@fygo.io> <3126316d-0f5b-406f-acc1-3f28f2fbf49d@easystack.cn>
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <3126316d-0f5b-406f-acc1-3f28f2fbf49d@easystack.cn>
Subject: Re: [PATCH 1/1] bcache: fix use-after-free when waiting for dirty-init threads
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b0e9aca+1640ef+vger.kernel.org+colyli@fygo.io>
From: "Coly Li" <colyli@fygo.io>
Content-Type: text/plain; charset=UTF-8
Received: from smtpclient.apple ([120.245.64.92]) by smtp.larksuite.com with ESMTPS; Tue, 01 Dec 2026 10:00:41 +0000
To: "chenfan" <fan.chen@easystack.cn>
Message-Id: <A8A08E76-D26C-4916-8BF4-373F07F3754F@fygo.io>
X-Original-From: Coly Li <colyli@fygo.io>

> 2026=E5=B9=B412=E6=9C=881=E6=97=A5 17:22=EF=BC=8Cchenfan <fan.chen@easyst=
ack.cn> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> Hi Coly,
>=20
> please see inline.
>=20
> =E5=9C=A8 2026/11/26 19:35, Coly Li =E5=86=99=E9=81=93:
>> Hi Chen Fan,
>>=20
>> Nice catch!
>>=20
>>> 2026=E5=B9=B411=E6=9C=885=E6=97=A5 21:19=EF=BC=8CChen Fan <fan.chen@eas=
ystack.cn> =E5=86=99=E9=81=93=EF=BC=9A
>>>=20
>>> We use multiple threads to count dirty sectors in parallel (read-only).
>>> bch_sectors_dirty_init() waits for the last dirty-init thread to set
>>> state.started to 0.
>>>=20
>>> However, after the last thread sets state.started to 0 but before it ca=
lls
>>> wake_up(&state->wait), bch_sectors_dirty_init() may observe started =3D=
=3D 0,
>>> return from wait_event() directly, and free local variable state.
>>> The subsequent wake_up(&state->wait) then accesses freed memory, becaus=
e
>>> bch_sectors_dirty_init() has already exited.
>>>=20
>>> Fix this by using a completion to wait for all dirty-init threads, so t=
hat
>>> no dirty-init thread can still access state after the wait completes.
>>>=20
>>> This issue was triggered in our environment with the following stack:
>>> ------------[ cut here ]------------
>>> [30433.391386] Internal error: Oops: 0000000096000047 [#1] SMP
>>> [30433.585804] CPU: 54 PID: 48242 Comm: bch_dirtcnt[1] Kdump: loaded Ta=
inted: G  6.6.0-98.0.0.90.aarch64 #1
>>> [30433.718972] Call trace:
>>> [30433.722722]  native_queued_spin_lock_slowpath+0x33c/0x420
>>> [30433.729401]  __wake_up_common_lock+0xbc/0x118
>>> [30433.735050]  __wake_up+0x20/0x38
>>> [30433.739575]  bch_dirty_init_thread+0x1c0/0x1f8 [bcache]
>>> [30433.746169]  kthread+0xf0/0x108
>>> [30433.750583]  ret_from_fork+0x10/0x20
>>> [30433.755425] Code: 91002020 8b040284 f862d8a5 aa0403e2 (f8256841)
>>>      ---[ end trace ]---
>>>=20
>>> Signed-off-by: Chen Fan <fan.chen@easystack.cn>
>>> ---
>>> drivers/md/bcache/writeback.c | 31 ++++++++++++-------------------
>>> drivers/md/bcache/writeback.h |  4 +---
>>> 2 files changed, 13 insertions(+), 22 deletions(-)
>>>=20
>>> diff --git a/drivers/md/bcache/writeback.c b/drivers/md/bcache/writebac=
k.c
>>> index 4b237074f453..e74457a8c952 100644
>>> --- a/drivers/md/bcache/writeback.c
>>> +++ b/drivers/md/bcache/writeback.c
>> [snipped]
>>=20
>>> diff --git a/drivers/md/bcache/writeback.h b/drivers/md/bcache/writebac=
k.h
>>> index 31df716951f6..e6c74be20fc6 100644
>>> --- a/drivers/md/bcache/writeback.h
>>> +++ b/drivers/md/bcache/writeback.h
>>> @@ -31,7 +31,6 @@
>>> struct bch_dirty_init_state;
>>> struct dirty_init_thrd_info {
>>> struct bch_dirty_init_state *state;
>>> - struct task_struct *thread;
>>> };
>>>=20
>> After this change, struct dirty_init_thrd_info has only one member state=
,
>> I feel you can totally remove struct dirty_init_thrd_info, and move stat=
e
>> directly into struct bch_dirty_init_stat.
>>=20
>>=20
>>> struct bch_dirty_init_state {
>>> @@ -40,9 +39,8 @@ struct bch_dirty_init_state {
>>> int total_threads;
>>> int key_idx;
>>> spinlock_t idx_lock;
>>> - atomic_t started;
>>> atomic_t enough;
>>> - wait_queue_head_t wait;
>>> + struct completion done;
>>> struct dirty_init_thrd_info infos[BCH_DIRTY_INIT_THRD_MAX];
>> You may think of changing the above line into
>> struct bch_dirty_init_state state[BCH_DIRTY_INIT_THRD_MAX];
>=20
> I notice that in bch_dirty_init_thread, where the wrapper only care `stat=
e`, so I think we can remove it too.

Can you describe the idea with more explicit details?

Thanks.

Coly Li
