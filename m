Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405324;
	b=rid5fhgXrG8HOrAPqbciKFucMyYm0XeIYWeIlAlrpQdhvmThD0xzzNC4taTNBELIJwe0
	 lOrEXKbfKUb0ZkQrlxGgickdMhHR20XIOxjaoI6wzd2f5IagGlALSdBCsGxwosENQNJDL
	 sn+2XrbdPKLF5JBESv8EAFt5LKtXMnGxojiq/bEf1h2g4YjEseMmw/1inluotWlWjmZkF
	 5RnQv5NICFPtTwHHEHpdoL1/klWu55Nj1Lu2BgqjO7tRG2kFlK5uM9Lnf22Np+2HWgERm
	 CNSyQdKGChRyP01gLCbQHyGcYSg48QWvjbkUI5+kPFnWoSdSmK31Dh+e1EvuXkWJHvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405324;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
	b=a8HushEX0rKSSYrt6ELLiuidwrnnOHMtnokbNFfYYhTPx5LQTVYgge+ZcZHvsz8AOFtN
	 2iEerwp7N2Lpe7gmP2J08StSKat1vwVfbxscy0cP3B4iYXM3iK8TpBqkZDie4AgVZ6jld
	 4oIQc7mGllJsxYmM3R9WA5Pf0N1n3BO4tl7S1RWQNGYznOOPU38r8oEY64jV3uYXDtQIk
	 UvRqPVWBSrT/83cwurMZZe5ZeW/yjpW9fiYr03JV7mDNnLSFzXkvOdR4t51wTb6O2UcWH
	 5h2YPUWOCrbcqf/XZ6y5GP3nrX7gFo9Y/7MQRto7zg6lrR36g79WND9Gky85xwTmh/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WyOEms8M;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=su0Ur9R2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7195B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7195B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WyOEms8M;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=su0Ur9R2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797405322;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
	b=WyOEms8MnTxwDJRwSGBoxIOdrYoKczKqZSSjfKxmSNgyEyNftJHQeztSErzESjpXg1N7QM
	IOX8AwK9kAtkLJczgmSZ/8p7SwngbQYUlS9eNL7v3RNE4hXdH4AnXRCRUuw3A+LOu1pXDH
	ZeRKUd2xPq3W3ScAcHodKiHslhglgoY=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-6-RDAGmN3aPNCblE47wGQf7Q-1; Wed, 16 Dec 2026 07:15:20 +0000
X-MC-Unique: RDAGmN3aPNCblE47wGQf7Q-1
X-Mimecast-MFC-AGG-ID: RDAGmN3aPNCblE47wGQf7Q_1797405319
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4e37b35f721so1195358f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797405319; x=1798010119; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
        b=su0Ur9R2s33kltIq6WUuSUwtn1ZlCSEBZQrddltHTNlQQyEfTr/vt/aSuZJ1gS2sJI
         dLz2Bep22O8kshAY1ZrDC/BR+yh87qOSbN07ZRP7xejHr6wrQWRojOlRl0N4Ku+qInyh
         oEF9tMLkoif1cQvzmqQe9T8Z6cwz5h4ZMybvedGBKisDB2QLyTq4G55rvnISA021AnS+
         39Ff6+HMwu6toUKyrFStE3F7HF41onPk4G2AHKo469D3hvXBVzgBZbr2DbgQJFsK6bFP
         QBiNvJZagUUZ3pSh22OMf4WvxsCgS55HA4ccdTHCXOddHlBH670Xc9qHbKqo7yMb5Q34
         9Tug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405319; x=1798010119;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
        b=tl/p67TFdNfhsnWA1nJIkNGy6aWhGUKcMpdp5AWPHHJsHAdXWZQayz17lOOv3cS30O
         WKOwVDKFjXfQtsRTePdc550iCAXnxpoj2THCnP5sklAuDo38k88HviPdnaQZDMA4LZAq
         1/cCrLAd/+u/PFpTFBUE6cdP7iWrd78NVVbr78dLS47CDX7RrXgz7ob4H3xbMv3TNVZ7
         mGxSlUDy+0vGt42FFK6FKM1984fo/JXoGdvVkqypyQH4Zk3QsWupYv01hEXFmbonoWd+
         o1TFruIVQaBLHRHjOEh9EWUVFJo/M1io1toRBkeoFooQOsLCBhOAP0MA/AdkGOlf3LqG
         lOhA==
X-Forwarded-Encrypted: i=1; AL+hErFXc1bb/oUeyIh7cU1hL15OUEaFhXtlDx6dODTtmDwL8QqanGO/BAq78ooFulmSB7c/1OJq1a3wg6RWpfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0FLfFntyXxxxnf4ZZpQgrYW6z+SulvqX1E+aLNY7dHS9GVVPc
	alq3rysKswafupyOhjExxgYjtWgjyoC9f39oi5QRgtMaw93+pco6FUJ5wnxQx1pWruWJjzJGxXM
	xdVrQ1PmNCDCR+jGpJiK67sltrtJ23U3ETDI9C/gxW5f8eZ9egyca7krED/74PYug4w==
X-Gm-Gg: AZFdTZdub0Ibd7neL/sS47PbWo7MtJ6rE+GXhXHASLyGbprzmKw+gF/N8F0/YQwuGB6
	e5g/mEmQvGzFaHC3bBP85VPFxx/OR3gS8wfBKrgwx2XIt8NbXKjvZ3L4r7c8N/jyuXnw/v1+Dus
	+0ZlgmM07d74ckoJAiUnEjtCbKP1DiM7EJybaoj/2WFOlKK5tRMXrg+aCbj5lbSCMNDEQieKeCq
	dTe0mBhwf8zHZIzJpcCHGSF0zro6j7GwlI5qSEKwydzYFrAECk4znGiE26/XlMRSsBdPGVUJ2xS
	lL3ZvSBBZpUD8gUSDF7byOhCYpeJJtu71jk0FTGg9adNgQIX2+pnvd5r5+v2rYliKWHveHRZxsV
	wTPcv8pdJy1e2+vf1SjbCNaqr3Xr3y2j2UN31hBCy5s2yOHa6vHy3Mj3I1JxPURn2l+LB5S4yeP
	d9yjAjEr/gr4/MVg==
X-Received: by 2002:a05:600c:468d:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bd936afb35mr24918445e9.10.1797405318470;
        Tue, 15 Dec 2026 23:15:18 -0800 (PST)
X-Received: by 2002:a05:600c:468d:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bd936afb35mr24916835e9.10.1797405316769;
        Tue, 15 Dec 2026 23:15:16 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm37489105e9.2.2026.12.15.23.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:15:15 -0800 (PST)
Date: Wed, 16 Dec 2026 08:15:13 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 06/58] sched/deadline: Clear dl_overrun under the rq
 lock
Message-ID: <ayI6gVnrEgIsrdxP@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <5524d68937b5f9c27e71d1e7b3079e1c2d43d178.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5524d68937b5f9c27e71d1e7b3079e1c2d43d178.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:
> check_dl_overrun() clears dl_overrun without the rq lock. dl_overrun is
> a bit field. It shares a word with other flags of the deadline entity,
> such as dl_throttled, dl_non_contending and dl_bw_oncpu. These change
> under the rq lock. The clear loads the whole word and stores it back.
> If another CPU changes one of these flags in between, the store undoes
> that change, and leaves the state of the task wrong.
> 
> check_dl_overrun() runs under the siglock. Without PREEMPT_RT, the
> siglock disables interrupts, so the window is a few instructions. With
> PREEMPT_RT, the siglock is a sleeping lock and interrupts stay on. The
> task can be preempted between the load and the store, so the window
> can be long. This was found by reading.
> 
> Fix this by clearing dl_overrun under task_rq_lock(), in a new helper,
> dl_task_clear_overrun(). The caller holds the siglock.
> signal_wake_up_state() takes the same lock order: the siglock, then
> pi_lock and the rq lock.
> 
> Fixes: 34be39305a77 ("sched/deadline: Implement "runtime overrun signal" support")
> Reported-by: Juri Lelli <juri.lelli@redhat.com>
> Closes: https://lore.kernel.org/all/axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb/
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org
> ---

Looks good to me.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
