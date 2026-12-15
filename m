Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323235;
	b=fBCreJtRK5KQK3I55dAzavq41B54df/cAvxwaXSRs1/RSbeeT6Dl5b/A/6BoqUWKcPbR
	 EAhGwqBK/Sc7umJqUvzuT/aB/fMjJgbG1tarPUhhZtQ6YQAZOKGLErkXEUHYpfptR8pL/
	 wN3u+8BXmDNWQHaY01S5U3YqWywHl9dTFlgEbBkp886PthP/S8vJfbjESrJoH+ACAS49x
	 +mLw7DjrU4xxYwGSpDhZnX9ybGXxknH9BHHAJc/5VzC7utfYxJOLYtla2ymh0igW+ctHc
	 I7cs91LN5LumHkaQTR5V/koms3WzKQ+dhuMlChr8WHpq6bnl2TPN4rTUnKphmDfORdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4NdOd+j0bhRcoTrVWVsQ5x4ygzs4zufjkthzyXe9owE=;
	b=leaxLd42rVTpt+AfSp2TvZ/HjuW4JOavSkIqsfuCi3TXMhei5zyU5nhjpLW6UJwaNHgD
	 VLFfTHLVPCyJfIT7PnsvVcODT8I62oyxgkCRNwa8y0mK2xmWCnL8qqHqxgo96V0iA679C
	 bWvV/pqoYfXqvPWo0SbQGr7AlgkHHSZF20DSDwmma6O1kNfxhald0UcP5+96NXRr+vRvu
	 0E6ycwJzLsl4L0XVHYnkbKpylcyAfkqeBAZ8U0U9fVsqz1hcOQH4rNNevXTV0macRh1O5
	 zdzOeLDtdD4mKD1rxfyN7JcsXhXtvasoEol0FTPUazNN3VVI1wuEAea76TcyY3rEj1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BueVo/gY";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BFE606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BueVo/gY
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-49355a50d11so12460f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:27:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797323233; x=1797928033; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4NdOd+j0bhRcoTrVWVsQ5x4ygzs4zufjkthzyXe9owE=;
        b=BueVo/gYNQVy0A4fAKaqaP+m2Jk5g1W0mY0j56YAusZhQvg56KLV6BUKFiCNtNeC10
         iU/iV20r6xTh3654RWNsQqby2XWyc2VHXVD3+i6qBj1qxzF17z34Mqb6VPbh9xXxRfTR
         nJAEnBoHaoeHRMaxLEQ8SsiD30HveHSOYxJtwtM4ycVcxbpbtKNuldnOcT19RWUfanum
         ltgOvGKj6zyvuBmODbGBsPha2hwCm21B2ejM3AghgGKKKUXv/U1ICQZkIacTU7IVNXY+
         kiydNTewlA+Ql4GEu6wYzGTAiJNDfEp1NWYV1DDapN3DI1SrhNUAdTVM/MgQ3r7+jbNw
         Qv0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323233; x=1797928033;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NdOd+j0bhRcoTrVWVsQ5x4ygzs4zufjkthzyXe9owE=;
        b=jFn4yRFmkURMH/WlKuFEfYRC2nyKcxgKnzfNuGgl/uSwtFR7oY7DYbkYG/284ZCvV3
         yiXCRRtwZgajxsWvC4i/aXenZKE3KYXDo4nmugtHfFb0TnDEHoi4wLj6Fwl+IvF8V5RM
         DT4ieqtOU3NYhUNRYTR2z0z6KUVHB5LKQqU0ryRgizLr7I1xLdWKuP1+RChpMgK46hR/
         qKOti+Hxk1yro4vFWscEGozFi9mMls15NB5nH/4xmktq5SbhDcyA8bInj2BKY47e+3Eu
         BoTfF8Z0Q01dUDpd6agoI5kjkwuf+sJHYZt1VPIAeLocKgu3SIivAqAZmsPOBgUV3S3I
         C9pQ==
X-Forwarded-Encrypted: i=1; AL+hErF1zFGZUy5bkBkwsYSsWNRBV4qssKXSpCzugJyCA6SFnkDmptUI6FaRLXRjI1fNcIpTFcpeNK2sUdMR5ZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUptpByl2UWepWPxjKdWIXNJwyiRUeIrjfs/qbpjtjzA4i8FkU
	tykofhaUIAsmPNA0BnSZN+U6Ku08cV5g0MJmDIxepw3E8BqqtvOLXyFC
X-Gm-Gg: AZFdTZemp0r2Z+XYRnMyJIeah3dS0TXFHNPmC+BweWiyAORF91i4hzbeaCostux3hz7
	xWSMAoWjM+zBhmqs07lY77YrOtOMH2UVARXq+1hN39a4UWHb9GtATSifPkR/o+L4Feexh4F3LF1
	lG9H1/CiPOEYuw9WCdhsQN7FMxKJ49zBFcEOTW3VrmmLLI0E+aQYvLmjRqXjhNSjsm+1yGVxx+y
	cI5lYfs2wSMQf3hS3DFFMg7zVh9T5YKimnqThijxb8ZlUx7S0XPm24lbY9u0IMq9anFEfM+ndpE
	+vLVS7hpJTkegxNbl5YNHXaPtihz8PiGRq1oOWj/YtL/DKhzeRx0Q/4944G07SYVx3woWH6HCxt
	EvcC7O7gOHk7JfCMbwRvUYQ3mxR2Na1+17c6UQv1d3FKfL8IT14/rnaHwDBoa2Upy43pJKZdJ1j
	/rY0/cHAW2HKmGdJH+4oGM2i86nW80rBwpwjTGZVYHe1uEEwYynzlCH/5Q6enHx88QzkYXtTvhH
	ewl1BtbnVU54wjW+QeblOL7xE68cXLbeIEykwlslV2W13ZNHhDahQ377bHt9I/1+sLdhX5Ra9jA
	RBEYCbCbc2YCJOs3Vsq74lzLyFSgSwq6bxAVqp7R52RcNlWmYA/TfRvJHcPEujFmhv65XQRq+Z2
	RVgE=
X-Received: by 2002:a05:6000:2489:b0:4cd:6af4:aff9 with SMTP id ffacd0b85a97d-4e92530ccefmr2279667f8f.6.1797323233000;
        Tue, 15 Dec 2026 00:27:13 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fbb6sm2673337f8f.5.2026.12.15.00.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:27:12 -0800 (PST)
Date: Tue, 15 Dec 2026 11:27:08 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: zhidao su <soolaugust@gmail.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, Peter Zijlstra <peterz@infradead.org>, mingo@redhat.com, 
	juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayD4zAnI3elnFe_z@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
 <ayAUZrRcVaOU1I3L@scheduler.schedules>
 <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
 <CAKfTPtA_uxpTfm_F8rrhBL-yypKOukyyCU_OMWm0U60MtkvRNw@mail.gmail.com>
 <179732266065.1841082.8404506970906315811@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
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
In-Reply-To: <179732266065.1841082.8404506970906315811@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>

On Tue, Dec 15, 2026 at 04:17:40PM +0800, zhidao su wrote:
> > It was the easiest and also fix the case when there are scx tasks
> > waiting to run. In this case, it's "idle" from a CFS PoV even though
> > we don't run idle task. But that's might be acceptable to inc the
> > idle_seq when setting idle task as the runnign one
> 
> Makes sense that moving the bump to idle entry would miss the scx case.
> 
> But with the vlag_seq assignment in tg_unthrottle_up() in place, the
> rq->curr == rq->idle path in patch 5 still runs before the vlag_seq
> check and clears se->vlag on unthrottle when the throttled cfs_rq was
> the only fair workload on the CPU. I reproduced this under QEMU with
> cpu.max=10ms/100ms: the task unthrottles with rq->curr == rq->idle and
> ends up with vlag=0 even though vlag_seq == idle_seq.
> 
> Should that idle shortcut exempt the unthrottle enqueue (or only apply
> to new wakeups)? I'm not sure whether dropping the lag at unthrottle is
> intended here.

It is not what I intended with the fix. Since we don't wanna
drop it. And in that case Prateek's issue comes back. So
my fix only fixes my issue. My tests didn't catch that
because of the RT tasks. I think a new flag is
needed tho if we wanna fix that while keeping this in
enqueue_task_fair() atleast. Vincent?


Thanks,

Kayra
