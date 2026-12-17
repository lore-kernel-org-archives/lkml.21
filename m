Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516992;
	b=XdC8yo30Q2MOOy+Hq51Phk2QpaZWEJNA3VsILKu+/08xMNE51wp+1DzPFh+UCULSuhNv
	 NMjoEIzVCrD567/vfw7O+aZ73JPzVBjhtJFHlOv6xK+dASb2FPHZV/KRyV76DLs2ZhU0P
	 mx8M4SH2TG77Bsw5u3Vajv1rpC74gqWCsJY1gdvnjDiD/RVRvit4K6i9V4JCulMooyWjy
	 8Ko6m/ZZuKdeCeb2ZnCOWlj6aALe7yEdDaet8BgDdln9My2eWF00X4mRHf/MVpgPcjCTd
	 rpRnQt0VWxqoTshO5h9/M+E7gJtzvSnabdnJa9CZr3n04dx7KoBEQeGWpE52JA+ndAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516992;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
	b=WI4QVHHeXwSlrCZFGbohvBjhjsTnTVONgxXpYRVzbYXX4dZPzEqesvBIC5zZVzBTIMYc
	 EuI1mlXRqVxdeQcRa6za6z0vl9UOaB5klLIJqSUcwNsnRtMWygiT0ucXPfLWC3WVrV/33
	 I3fXpRQ9sg6ixqzFBbaULcW5cun/LEw1+RLfo7882zsPXcbyLGwN4aTX6pOjGo1yYDgXX
	 7ESq60Hla3+Vvf9Jr/g9CDYgyS1XLAgoiH3XxOG/XhkO1LbLEQhQxAZWr7/7Cblc5thuU
	 I0oKZjmih7xyE7xnAbmHImNRLS3LCiAjToUrabgMaFXx6zHJkapLov1Yzp9kdun78kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OFH3Kel6;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JvAJTY9A;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D151606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D151606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OFH3Kel6;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JvAJTY9A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797516991;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
	b=OFH3Kel6KcbwQuHfCWVVK3qeS68FK1RvAt/tbwdCInuP1E3a5fd08SYuUPhVleZa5VFmrJ
	SMTOr6fjPGPBV2DA9KUtOVc08oKKYHrd9ZecE+/+W4PfFCO7ajZgfCkQhEgBcaO34QAcnK
	RcyvwH9aNKrgMw0J2w5ZK/JripwtfNQ=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-247-QKqLaiUzOsGB08oVTy56gA-1; Thu, 17 Dec 2026 14:16:29 +0000
X-MC-Unique: QKqLaiUzOsGB08oVTy56gA-1
X-Mimecast-MFC-AGG-ID: QKqLaiUzOsGB08oVTy56gA_1797516988
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so740375f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797516988; x=1798121788; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
        b=JvAJTY9AnKRUkuXmLEDVryE1C31NogRIx3jNVq+PSwZrbLjqxpJylbBl98k/SXPjUb
         JnhFueyljxRHlzGdegudwG2rxSy5M4u5abqZN5m+RLQXoZHpvCUEAQJxogCIbPMRIAv5
         CH9bO6whs62TsBvLCBJTF9HfmzWES+FrGDMmSSw0IggBlFU784hc7IDVvnWdTLMz6iVr
         oVAZsx7mlkHjJBsyAPVSOAtvFZUI3xytMTjVmcqPTVJ8ci0K3E80Wr3znFlTgZxPkPAQ
         C89QTZreyeviKpfpsS+8+Cn+ZRnQx3YiQeM3PfxIjEFTxO9ewVAIRMPXFTTbaDd2GE2u
         HGOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516988; x=1798121788;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAeuv8FLQRQc9oOmcQmsO6nXTH7xPLVZGkBRoJDsyZ8=;
        b=UKOPZptZwcFvi/GoWwsA4jyEPZH2Cnm5V9uvGz0+Ua7EyErUBXu6SjvpFIWOxcZXxK
         MHIwdBVsv1R7hywdt9T29yUZmqRDFGUKfeh7De9u1ZZuAqZ/6lhbnc7JPHGrPRj66O3H
         vVIesSRaQ0+vinQOrNleAoIuLMEVF0h/TWfbUk2w5T3PqqWfO0k4rcY57QeJiKJHjz/l
         2vNDbg5YqslGEGJmQ5BnUgExL7It5LoS+SCnvuEDpTO8HuDARbN5WkdjjkMiIE1mjTlJ
         6Orn9fniaMsPC+IezRDXI/gIbdqVrJA20PdkfswVq3QQ58WwwGK14v1qUiRBecBTEF6M
         LWlQ==
X-Forwarded-Encrypted: i=1; AL+hErFYSH4Br5q1e53R3uF6LOoo4uVdO1T31QMvvMr5ONmev6wGrNgkutMfsiPfZuZQGiMpuR9z20+kWZoP6JM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEiNZpmmjoPjosJl3PtDby77NsEOLU328FkigzwmGKb8Cgk/4g
	87z0mPPQybmzqYBHZzGqDmRwaetKkApi7AUb+VBmx5qj0CqKPC9xYFzhZa5NBphlxNLVabmbrpW
	EgGRnVOxLqZmWjUzjJqcRYNF/PkPmsOAhVz431oqfy3U0f4KXUWUQILETbJy4MYpFLA==
X-Gm-Gg: AZFdTZe28YMRioHn91Y8DcMRqMg9akpqgLYP+ezAzuT5PbMATfy3Lvr/9x86tP0nkLs
	3VfnXahbzpGutm9VWKTCm/+Bal5plqkHgRGox4ZJ5/txAGhH3ng7nV7pGLX+Yx7+Y/YtJt/Z5Fz
	/7AzErHRzq3XW5Yp9p9z90CDlZxfr6dwmLe42/lBKMjOTpr1Ls0c4d8APCBuSvKs1ZHmvEGSQot
	5VbgjjRZBYwgjd616Gkwd+FWkynCl2KAsjJleyw0KTLo8F1dUgXNa47H2VHqYeSiD8jy9IKpEiw
	i61+fGgEALcAvejM2mlrx7sHgIpnOpyYDAUAZL40tLNrMW2ojt74sEAzCgZaMPtX0h002BG3JR3
	HtxkZBFv7gbLObOsOonepCGhItt1JED+tgrPx++J8QBeQhf/J6SLna6fvBytGrLUcHUt0oIXpFZ
	B5uIBL8HgrA99y3A==
X-Received: by 2002:a5d:5f49:0:b0:4eb:3754:5c74 with SMTP id ffacd0b85a97d-4ec1b30f146mr4289729f8f.5.1797516988166;
        Thu, 17 Dec 2026 06:16:28 -0800 (PST)
X-Received: by 2002:a5d:5f49:0:b0:4eb:3754:5c74 with SMTP id ffacd0b85a97d-4ec1b30f146mr4289666f8f.5.1797516987749;
        Thu, 17 Dec 2026 06:16:27 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm12383529f8f.13.2026.12.17.06.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:16:27 -0800 (PST)
Date: Thu, 17 Dec 2026 15:16:24 +0100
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
Subject: Re: [PATCH v16 01/58] rtmutex: Pass a deadline donor change down the
 chain
Message-ID: <ayPuuC0FPD3LVMMV@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <fa8684fcfdd77cf35bdf3feb86ac5687a76535e3.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayFAVM6krV5w6oDw@jlelli-thinkpadt14gen4.remote.csb>
 <fd14cc3f-67ec-4714-a9b1-034b28a6daf9@efficios.com>
 <ayO-mwcdEeex7ks0@jlelli-thinkpadt14gen4.remote.csb>
 <3017d71d-c317-45e7-b9d0-839a7f56aeb4@efficios.com>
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
In-Reply-To: <3017d71d-c317-45e7-b9d0-839a7f56aeb4@efficios.com>

On 17/12/26 08:44, Mathieu Desnoyers wrote:

...

> Can I add your Signed-off-by to it? Here is the changelog I wrote for
> it:

Sure, thanks for testing it.

> sched/deadline: Do not refill a boosted owner whose donor did not change
> 
> One priority value covers all deadline tasks. So rt_mutex_setprio()
> never returns early for a deadline task.

Maybe "All deadline tasks share one priority value." reads a bit
easier.

...

> Fix this by returning early when the priority and the donor are both
> unchanged. dl_donor_unchanged() makes the same choice of donor as the

I don't think it returns early? It takes the rq lock first and only
skips the re-enqueue. So maybe "Fix this by skipping the re-enqueue when
the priority and the donor are both unchanged."

The rest looks good to me.

...

> One more thing: after 01, the kerneldoc of rt_mutex_setprio() is no
> longer true. It says "Call site only calls if the priority of the task
> changed.", but the chain walk now calls it at every owner of a
> deadline-boosted chain. The comment added by the patch above says so
> too. Do you want to update the kerneldoc, in 01 or in this patch?

Good catch. I'd say in this patch. The sentence wasn't quite true for
deadline tasks even before 01: they all share one priority, so a walk
already calls rt_mutex_setprio() when only the deadline of the top
waiter changes. With this patch, rt_mutex_setprio() handles a call
where nothing changed by itself, so something like:

 * Used by the rt_mutex code to implement priority inheritance
 * logic. When the priority of the task, and for a deadline task its
 * donor, stay the same, it only records @pi_task as the top waiter.

Thanks,
Juri
