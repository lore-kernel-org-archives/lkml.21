Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455622;
	b=hfWnar9dIoM7jw6O5kucGIwImsTIMphmSnYqnKuyWbiDnGQZgKSFuC85lGsyIwHZx2pA
	 jJ+dsOHxQsIsSf0vBeldFwMqciUF0UZ7krv+r+noFJL2DLT/MOpOrHgxf8dlZX2r/XCMV
	 BVk65aWjP99XFvkWZUcW+R7LxmE56j06wwiztADWL99DUJfQIu5nBIzRZinN2Fkj2gp3K
	 hFo5s3h396iJuDhbnN05JUY83zDIaq304pWtKfmkZJ1FIpNSLK1CtqMI1YObEpzL8FkS9
	 pEkr3+vY1wC+x4h1+1zQnIa/02B838u+VYSlI3X2UhA2yjTwIVHk8B91SN4lLLHujEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=B3RAMJZoV5gUnvGDAd5Xg4REmDE+75AEcLHEowqCdbc=;
	b=xQI7CRdvXKQEHvEHX8na3AU3jT0ZrPrgh0j2NZtqKbujmC+iKvJh+ctkkd2L8H7liOFx
	 OeAFfNlIiYk+Cz+0yAxXijB5dyBK1+uPDYOzVfsxebyNqDgPx6WfYUdYsGXhyJBEqfVgj
	 qwoPaIzLfmAgtQRJoTMCdTPk7FIEMn04VrkITPrn1Kf1W3vbB5E181L7che5ZG9tbHLIK
	 limdXBwg7hCyI9y86ZAx1yv7L7FOPz7p9mBHN9Q8oZJu+1o+MvYNXIOOYRulos6+pjiiL
	 vLcoUST9GmDjhgHBPauYSW2VA0h8rgWTqUpVUxjs0NveETcnhcvCWT/+8R7gWvR0Q2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s6e+/A/W";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAFF606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAAFF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6e+/A/W
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so4806345e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455620; x=1799060420; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B3RAMJZoV5gUnvGDAd5Xg4REmDE+75AEcLHEowqCdbc=;
        b=s6e+/A/We4hWr24ZqQve/BOLTJYx5ySgaxrxS7lAUCaLz4IyTz+IhZWIfyepYv3Mlf
         dDxoZplLYzRwIstugM8Ki/QB2RWd1YbIi4VF5rDCKkGH00XvIUofYFbYsxNdPzCch6vX
         jLQrdxroziaHxf0jtx5DTR3YuqI/RBVKYBw1kuhQx5MLOXxZ/eVkYZkmOVp9SnOQNvQn
         //w0++OomFploRhlKieOyZucC2N5JzG3Dk9shABioGWUa5eAmSDfwcAADHrP9azAamo2
         QJi34tdxVBgXGBAgmQ6apwS3/HuyAB5CaJ7NTSjrovu2Dq0IdxpgfFZ+nB0vaj+wVvKc
         cCHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455620; x=1799060420;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B3RAMJZoV5gUnvGDAd5Xg4REmDE+75AEcLHEowqCdbc=;
        b=v/T+hpYgilGRelrlQ1gjwLadcsHSbpmuTS6RZU5N2Q9vXmSX5AZrAbQ6Ro9ToxvPOY
         3BrOVY5zNIcSiXpAQKXF2JaFz2chIlyB5obgCG7hs3n+3vJFhEmSBXYZg9q8Ez09Kpwk
         bLI6gqZiG5XMMeafQllBedfGdJ5J03Q/N5zD/F1Q6ic8f7ZgQUDjMi6qWuiZMS6IOyoA
         YhIEPrG2wiQhQ6PRN5Dy9ueL8GwQt1D6EIDOrgoq1xvT6NU3rlEsGjLb3epWsQVSnFnC
         9n7gFXQoSK9Ug993mSek67d1DJCBShBc9b94eKa6jzOvkrtSmuKdPuPv/2HXXpFg6eX9
         pZJA==
X-Forwarded-Encrypted: i=1; AL+hErGynseNckerW7Tkn0wOu4OpP9lnAbW8VvcYioGqNzCvt+Th/Tf3fSAuK/NDCz0IT00VISHYd+trPuhxfkU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4sgdVDkiei7rSzkk0W5Jenekb8c1QD6kwS7tDpUiUBRxW1M0y
	+Eu3w/2fQV6rBbzPCIHA8CBrseMOEwXETFznLzq8ECTx8D7mAzWt3rGa
X-Gm-Gg: AZFdTZeJSoFDWyKtH3d++1Fi99o1wl4Qyagu72hqlA/+qTJwQiPPhQengexziV15IwJ
	1adcJ/6GG0uSlSSbFXa+paKclwfpXlmQfkQik/xJJmK2rYuoytlLCQeb06uiOS4KWWQlfOjZmz8
	siolYawRC131+2p47gFHiISHN0QJUweCGm2+jU/XXWaA/pdIGJYfx1VKFNcSV42uUTxBfd9c5aC
	i1Ybut3ZGydhaf5RwDpijr2/NmoA/MduMr7VJvB16LPjEs2tazm8+J8kYVg7ERzlyoOb0LYn0xx
	NYSsJ308AmuHvXRYf0lHkSH1XKRvO/QmgPLHfJtsSlDGyS2X51Yzs40l7N3mpzOyHJbWlblQtZ1
	xfctoozkJeyiMSWyV1m7KYcX/JvO7gBjVW2/XBx1ePb+mC9UxKwMYGcc6XTbKw0jl2kbAE//ayn
	HDedj0lKGPVVc+A5nix379jPrLgFy89H582xYdg0lXxEb2cCbgKro4F3Jl+8odJmq2pHeYGiOS6
	WHP9hkZM9JuzhvqiRiNmdXh3sPdc6LjGRAHj9vEI2wX0Tf30i9q8qskLlaftIESsu93yRiYvT3W
	Oda5Rxq4O7+sXkbM1W5Ga4MsDZ82GcyAwVaykZT3SyXS/M2FVEFpkJP8lyCTCCCCaGTcN/zkBqA
	AUDqDHUtrTuwenxvukn6AVfmFsFTuqSHx
X-Received: by 2002:a05:600c:37c3:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bdcf8e856emr343137675e9.29.1798455618527;
        Mon, 28 Dec 2026 03:00:18 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm590609115e9.6.2026.12.28.03.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:00:18 -0800 (PST)
Date: Mon, 28 Dec 2026 11:00:12 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org,
 linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com,
 arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev,
 qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com,
 sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com,
 elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Message-ID: <20261228110012.7959bf81@pumpkin>
In-Reply-To: <20261211141119.1442608-12-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
	<20261211141119.1442608-12-vincent.guittot@linaro.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 15:11:09 +0100
Vincent Guittot <vincent.guittot@linaro.org> wrote:

> Add a push task mechanism that enables fair scheduler to push runnable
> tasks on a better CPU instead of waiting for a CPU to periodically check
> the system load balance and pull some tasks. Because the Push mechanism
> applies to the task instead of the CPU, it allows us to account for task
> specificities.
> 
> Also EAS relies on wakeup events to efficiently place tasks on the system,
> but there are cases where a task no longer has wakeup events or at too
> low a pace. In such situations, we can take advantage of the task being
> put back in the enqueued list to check if it should be pushed to another
> CPU.
> 
> EAS will be one user but other features like short slice task migration or
> filling idle CPUs can also take advantage of it.
...
> +#define SCHED_NR_PUSH_BREAK 8
> +
> +static void fair_push_tasks(struct rq *rq)
> +{
> +	struct list_head *tasks = &rq->cfs_tasks;
> +	struct sched_entity *se;
> +	struct task_struct *p;

I'm sure you can think of a better variable name than 'p'.

> +	int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);

Why min_t()? a plain min() should be fine.
But I'm not even sure h_nr_queued is even a relevant bound.
It seems to be related to the number of items in the rb tree from code like:
		cfs_rq->h_nr_queued--;
		if (!curr)
			__dequeue_entity(cfs_rq, se);
which seems unrelated to the cfs_tasks list the code is processing.

I guess the intent is to avoid processing a task twice.


> +
> +	while (!list_empty(tasks)) {

This entire function seems to rely on the list being locked.
Since no one else can change the list isn't it enough to only do
this check once outside the loop?

David

> +		if (--max_loop <= 0)
> +			return;
> +
> +		p = list_first_entry(tasks, struct task_struct, se.group_node);
> +
> +		se = &p->se;
> +		list_move_tail(&se->group_node, tasks);
> +
> +		if (!__check_pushable_fair_task(rq, p))
> +			continue;
> +
> +		if (!fair_check_pushable_task(rq, p))
> +			continue;
> +
> +		fair_push_task(rq, p);
> +	}
> +}
