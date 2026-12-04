Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407343;
	b=JJP5VnTLckxd21u5lP95FI7NAAHrKvnnvzHtC5rOf50LYvByfCbtDREhciZ2v8q2uuHC
	 qZw3I3tTQiSBvfmqRbsSsPAwYEqpTKdmgpaSbwPKxC0s7NpN3QF8xJue7lNwaottmQ/oL
	 iEHRayIJsVzLgHHl2QEEa3Gmp6H5lzIm1tTHZfjzFH/Zu6tW+vwbfxSzwuLunkcawjmw7
	 uaMYs4tMB7KNCR/Py4zMMOI8/tm7LF+Bti2kV8RAMz2+quo069QWBkYl3tYzoBcyh1JC3
	 T2GOwLHRbCFaXUNKmrx99F4OJJkljA2zPBOJXPPM2wCZdw308YDEMXTeNUX0Oub5Gcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=K23tZ1bGCWWpYzKpcX9NEOB5gdNp3GGVrDUROI1zWaU=;
	b=SjpodEZWUAMnBokt7yNXLK/5YJZlTGg102nvTXrkA/9BNLxwlU4xRVBxBIJq1Ed9j78Q
	 upSuiGOMvpakAhfFLgdTDPrgjOLrPZYOh8EzQ7qQ3JECgCRBtdXdrzxQo7X8y4SXwQdwm
	 AqYQFUkJekzRvMDdMIl5HYbWhNoPZpghHX633mRtqH3WloV664TqvEp3E2FvuF5tnr40P
	 ax2isuJYkwyKzrelzw5P2emc4YMOReOgRRTxCTe7mwgGZNpmzEayKqaFCXAcHa+453XWl
	 JJuvFOEMJlm/b0bQ/cV/yT0OP/+fcdM+1vSUj/AGb8KBZJAzV3CjlKfoS7FyuCNTfrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQf6LLZB;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70D4606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D70D4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQf6LLZB
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48ff6bd58b8so81408f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407341; x=1797012141; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K23tZ1bGCWWpYzKpcX9NEOB5gdNp3GGVrDUROI1zWaU=;
        b=jQf6LLZBCDas5LsbSNVC1VAKC7CQ2mnOLUTojq/NIpuTmpubwBtoOx94iznwokEolL
         F7QJEV3poLmVJlIoJHhjnVNyHv4cuSNyNvy8KTDLJYKa/1rgRFS6vE0YF/zIhzUuUw7g
         atShE8ZjLSJ6GbHDm1qvLuIly8FeB7LxRhFfeZjGKFmPfe+s2W1UNi5m2uVLei9QfVX9
         Cj86MRx4lj9U+GKELtrvkh8dSx2l2fURYG1uf9qNbAjMhcAHO9lw4LhH2I5uhVO3LJhL
         /vCBpf8+GZnt3sXPboyIDFe2CGIhdUjAGwwrriOl0OCX/Q747VFTGNFpOmfn26bT/lVP
         tKxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407341; x=1797012141;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K23tZ1bGCWWpYzKpcX9NEOB5gdNp3GGVrDUROI1zWaU=;
        b=UzVm/aB2nvJEbVafjl+sZzhtSSrXy+5GGgtxldtYklWBPS1FzXiHkVjuXmx7BwMJQS
         PvUGYd48vyW6/E2Y72YD6sUq+JOKlnh5gXqZqd3+6yJaou/rpvTjL1t4MEQAxrV5ZL2X
         APUSrxzNi3vwZYwhtYOrx1TRwa9UEuXvwVmbtZGWip/wTYq8LzOGJlJjMB3eoziDBX6w
         rc3/+mOKwkDz9M+cd0B+Rej+ixsOfSBSS8eP/yX0PAxVwJ5TNBe/A1MCA0dJN+SiajPi
         pJRrwFaw4HLv/GBXFHXYgws5I4KlGs1Hjb+FeVBykEiV4qzcIibA/Wr5oU0Z6KWrmpXE
         Xxuw==
X-Forwarded-Encrypted: i=1; AL+hErGPSvB4RKsez208mFpw+kQfgE3J4l80+FRDIz/gNm9BiV1kFIwjjIwurvOyubVtH3mMmEHMTX54wof9/Y8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+lY/Zw0vvE2evfY3GmspGh66C2RxOjUFHSQRqs/mnVv1kGRMk
	UdG/cGUgcP0DLh4KsngYuX+c3vvVZPUFb7fB4orqh8prIGomsR8Yl587
X-Gm-Gg: AZFdTZeI/grgjHl7etg2ynwZHXxk3TkIAtMSbYMZcQF2VmT0T8UnDQ2ihSH5sYLy65T
	ZbfQkVXdW2hsWeIUlXx/+1mLnNqNgrjOWW9YJibqGll9eRZnopWSBsUzACn+wvhnbHXu7DakvWl
	PFqnWIQwCVV7oO6IO3/JV1r94wMfTcmmbS3HIairp9x0wmfcYF2oxIASG7KHYwKHtSJB91dULfA
	D78C/pdhsBLCsWtVRraHd3bKHqHX0oxqDaUCWHBxA/oWcbVC+ZRYvZayM4nT7/6+OB0V5bTZ76Q
	AcwQRRjL/A1sLva+WNTiTDbiOSsHKvVSe3RCu5JwXV4GDzVVC3xb3o/YpBi+HlbU971nQbiTlIC
	6gjAjGNSBJDpOomdoJhgMm3L0RmC6AsCimQHrdnH4YQG4BKt1LXZF1i14jFZ6X3rcQeeLdeYrgF
	nnEnuPpGgioLYVPKkEB2lpAXge2nKV3wlV28mPZbzP1yLRFiOo56vLSPRU+c6akOGWchQauLzAH
	pj9rrsk5Hbv72cgnOR753tEY7H3tgEF0ZRT3QxieVJ/45uvwnNZlC/TY0MjbfJ7aTbnPdSWWNuA
	iR3SxqZoynWaxbL1h3ZeOhG8iyRHQ71krcGcD9OZUYVdDIlTnrxYEZ+LHhHDFuLyJqFSqHIs
X-Received: by 2002:adf:e189:0:b0:490:6e0f:a01d with SMTP id ffacd0b85a97d-4d4286102d0mr425401f8f.1.1796407341047;
        Fri, 04 Dec 2026 10:02:21 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0d4sm7031616f8f.29.2026.12.04.10.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:02:20 -0800 (PST)
Date: Fri, 4 Dec 2026 21:02:17 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Chuyi Zhou <zhouchuyi@bytedance.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/fair: Use the task's cfs_rq for PELT on delayed
 wakeup
Message-ID: <axK7kZVYLh2o7mrL@scheduler.schedules>
References: <20261204122046.2745532-1-zhouchuyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204122046.2745532-1-zhouchuyi@bytedance.com>

Hi Chuyi,

On Fri, Dec 04, 2026 at 08:20:46PM +0800, Chuyi Zhou wrote:
> A task's PELT averages are tracked on its group's cfs_rq. With CFS
> bandwidth control, that runqueue's PELT clock excludes time spent
> throttled.
> 
> When a task marked for delayed dequeue wakes up, requeue_delayed_entity()
> uses the root cfs_rq for EEVDF placement and also passes it to
> update_load_avg(). If the group was previously throttled, the root clock
> can advance the task's last_update_time past the group clock. The next
> update on the group clock can then see a negative delta and reset the
> timestamp without accumulating load.
> 
> Pass the task's cfs_rq to update_load_avg() on delayed wakeup.
> 
> Fixes: 85570f10a4c6 ("sched/eevdf: Move to a single runqueue")
> Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
> ---
>  kernel/sched/fair.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 2d9d3d686261..40b8f96b6b4a 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -8142,7 +8142,7 @@ requeue_delayed_entity(struct cfs_rq *cfs_rq, struct sched_entity *se)
>  		cfs_rq->h_nr_queued++;
>  	}
>  
> -	update_load_avg(cfs_rq, se, 0);
> +	update_load_avg(cfs_rq_of(se), se, 0);
>  	clear_delayed(se);
>  }
>  
> -- 
> 2.20.1

:-)

Makes sense.

Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>


Thanks!

Kayra


