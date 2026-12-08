Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721503;
	b=Eoms/A528+g+x325vxVIxWErRvmBZwaTgxP/8zZCxk5ZbSQZYu8TDEbGBfof2AW60WQd
	 PqEpHVWlBlEhHxnKMaqQxjTmxa1d9b5aKETXFzHJ+NO3iDthFarkv3mfz8orSntrHXxsT
	 KUQISKBLbiSiMlumCNTrwFS67ICEESvol2APC+pHjcxHwJHUB6doEUIQs+h6huDqRm4OK
	 eaWo1789p4IELt3SU5JYx9zSfdhjaV60HTI3a7kCuDQoeOxoWDUiYft8anwqSsw88lY8c
	 QaLBSOAzWgSlNh2Z1DrPVrLTXgLvTYq1OZvpZAXpJIEtf0TghL+CdSiFPcgqfGAyIqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721503;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=R4BX1c0i7Zd8vEyVcrzaM28ytY3ca0IBrzKjfmiSHYI=;
	b=ULk6tDf0hzrVrYe6v0JCCQttxsHQsvzwaMPowccdvcMaz9CCV4DQnL/sIsUlKw85nanr
	 k58e6IBvvf5GJb1YZ98i7VBGpFAIwCq1bbSrSR9WlpW//qRZuhmVsj1NVrWh5FLggf/6q
	 4vUv97sba7Oy0Oq06ORbrOfVpTxdeGEGiTx9OQD5Z071nyY8Vchc7OuVm14dpTlmM4bRg
	 qGtoZ2e6/SHtlselWO4G4hiblCYTlytcFS9RXTbnBhms+HYK87pPhReyRtlr7YswjvlB3
	 QRTmnYpGWFBI1xn9JV/KAWEfcKePBwsuAcuXl8FnnDxBnJiAYfoGKqjP8Y807TDVl2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZpWsgKFQ;
	arc=none smtp.remote-ip=95.215.58.132
Received: from mta1.migadu.com (out-132.mta1.migadu.com [95.215.58.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE50606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZpWsgKFQ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GaG6i7R0UIgsIRprl8vZ+jN2EoacPaCNhTlk8rDreFQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796721500; v=1; x=1797326300;
 b=ZpWsgKFQQi/qn2F3eg+qChqfoltzLAM9YZgTwdH8TJr/9Dwt3eg+PL3pYXYtJHvPNkXF+8CG
 QxfmGE0USHF/XCtkZ60IxUDOHpOB0Sf3n0d+FjgC1J3rdpJqQD3o7cLS3pls7vb2bxme+RKxz70
 9Ay3kERZAxMopSjtZq6XeWww=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6e1680693f2bfd5c;
	Tue, 08 Dec 2026 09:18:20 +0000
X-Mizu-Trace-ID: 6e1680693f2bfd5c
X-Migadu-Flow: FLOW_OUT
Message-ID: <02a688a0-e9f4-48b0-944f-74709c656caf@linux.dev>
Date: Tue, 8 Dec 2026 17:18:11 +0800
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
Cc: cui.tao@linux.dev, hch@lst.de,
 Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, cuitao@kylinos.cn,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: Re: [PATCH v11 1/2] loop: defer the queue limits clear to a workqueue
To: Bart Van Assche <bvanassche@acm.org>, axboe@kernel.dk
References: <20261126054223.176824-1-cui.tao@linux.dev>
 <20261207095341.479013-1-cui.tao@linux.dev>
 <20261207095341.479013-2-cui.tao@linux.dev>
 <01066314-66f7-4f78-a611-bea97eacde77@acm.org>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <01066314-66f7-4f78-a611-bea97eacde77@acm.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Bart,

Thanks for the review.  The rework is quite a bit simpler now.

在 2026/12/8 02:37, Bart Van Assche 写道:
> On 12/7/26 1:53 AM, Tao Cui wrote:
>> +struct loop_clear_limits_work {
>> +    struct work_struct    clear_limits_work;
>> +    struct loop_device    *lo;
>> +    struct request_queue    *q;
>> +    struct device        *disk_dev;
>> +    struct file        *lo_backing_file;
>> +    int            mode;
>> +};
> 
> disk_release() is what calls both blk_put_queue(disk->queue) and
> lo_free_disk(disk), and neither lo->lo_disk nor lo->lo_queue changes
> after loop_add(). Holding a reference on lo->lo_disk via
> get_device(disk_to_dev(lo->lo_disk)) and releasing it with
> put_disk(lo->lo_disk) already keeps lo, lo->lo_disk, and lo->lo_queue
> alive, so w->q (with blk_get_queue()/blk_put_queue()) and w->disk_dev
> are redundant.
Agreed.  The work item now holds a single disk reference, released
with put_disk(w->lo->lo_disk) after the update.  w->q and w->disk_dev
are gone.
> 
>> +    /* Fast skip without holding lo_mutex across the freeze below. */
>> +    if (data_race(READ_ONCE(lo->lo_state)) != Lo_bound ||    /* unlocked */
>> +        data_race(READ_ONCE(lo->lo_backing_file)) != w->lo_backing_file)
>> +        goto out;
> [...]
>> +    memflags = blk_mq_freeze_queue(w->q);
>> +
>> +    /*
>> +     * Re-validate after the freeze: the device may have been unbound
>> +     * or rebound while the drain was running.  The pinned reference
>> +     * keeps the comparison stable.
>> +     */
>> +    if (data_race(READ_ONCE(lo->lo_state)) != Lo_bound ||    /* unlocked */
>> +        data_race(READ_ONCE(lo->lo_backing_file)) != w->lo_backing_file) {
> 
> There are two issues with skipping lo->lo_mutex here:
> 
> - lo->lo_backing_file is read lockless with READ_ONCE(), while
>   loop_assign_backing_file() and __loop_clr_fd() write it without
>   WRITE_ONCE().
> - Because re-validation happens after blk_mq_freeze_queue(), an unbind
>   followed by a rebind or LOOP_CTL_REMOVE between the fast check and
>   queue_limits_start_update() causes this work item to freeze a newly
>   rebound queue or a dying/removed queue (__loop_clr_fd() leaves
>   max_write_zeroes_sectors and max_hw_discard_sectors non-zero), only to
>   cancel the update afterward.
> 
> Why not acquire lo->lo_mutex around the update and release it before
> put_disk() and fput()? loop_set_dio() and loop_set_block_size() already
> use the same lo_mutex -> limits_lock -> blk_mq_freeze_queue() lock
> order. Holding lo->lo_mutex prevents concurrent unbind, rebind, and
> removal, removes the data_race(READ_ONCE(...)) checks and double
> validation, and lets the freeze/commit/unfreeze sequence collapse to
> queue_limits_commit_update_frozen().
> 
Done.  lo->lo_mutex is held across the binding check and the update,
and released before put_disk() and fput().  The lockless reads and
second validation are gone, and the freeze/commit/unfreeze sequence is
replaced with a single queue_limits_commit_update_frozen() call.
>> + * Hence defer the queue limits update to a work item.  The work item pins
>> + * the backing file and the request queue so that both stay alive if the
>> + * device is unbound or removed while the work item is pending, and
>> + * lo_free_disk() drains the clear workqueue before freeing the
>> + * loop_device.
> 
> This comment is stale after switching to the shared loop_clear_wq:
> lo_free_disk() no longer drains a clear workqueue; the disk device
> reference is what keeps loop_device alive.
> 
>> +    /* Works on lo->workqueue can queue more clear work. */
>>      if (lo->workqueue)
>>          destroy_workqueue(lo->workqueue);
> 
> This comment is also a leftover from v10 when lo_free_disk() destroyed
> lo->clear_wq. Please drop this hunk.
> 
>> +    destroy_workqueue(loop_clear_wq);
>>      unregister_blkdev(LOOP_MAJOR, "loop");
>>      misc_deregister(&loop_misc);
> 
> Since loop_init() allocates loop_clear_wq first, please move
> destroy_workqueue(loop_clear_wq) to the end of loop_exit() (after
> idr_destroy()) to keep teardown in reverse order of initialization.
> 
All fixed.

Thanks，
Tao

> Thanks,
> 
> Bart.

