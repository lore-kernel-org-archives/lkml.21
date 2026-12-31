Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798752796;
	b=jF0CkzHmCJZ8ogtbm40VBe/DFumiaOyUCf6HeGnzDhJA099ij0PMa8jdO/195jO1GwOL
	 YSSMlPsAAWXw4emHhONpdkAZyIz8GIANEXh59CrhkbPRLgC9eg69uKA/wq5pkQbSdvvzz
	 +dId5A1/LMOCQJ0uo/XLAEkdymJ/9ss1mREWQAQW4qfCtq7H2NTIwcqOYarcYniG8QsJ3
	 4Fu98/feVQIZ95qwIeRaoE03IFA1A0HRMnU1rA00s+JyE2atGqH+qDweiqfarR11l/sVX
	 VYTiQRgvKDetnYvHvqrIeBZtzmfvq9AcxvqjRPz8hkF+TejB3z8E3fMoJ+tA8KagyWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=t6SSpUjhg9YnZtf1+w46blRW/0VC0HRfBMW6/3hlxgw=;
	b=mry7ztuoOqYO4nXqo9z/1i+iqmvrcoutch/KZwJNp5cwplzVoRMKDV6LUIgkkuo23JKW
	 6vP9LcZmYsfxZER8ZzaGJtAnLsrKvo5foEP4joOnGnGN68RyiRVddwnH+qWITyHZD35hT
	 yYf82+MIdzCz/pu7L8NLD1uKAsAG8DPEHD8ALeW0sxTIw8+n3GZRy4j4cV3mwxRLRjzZ+
	 EyeH5zpfUMggF3SIMwg5++KcXOSw8DBHQE0wyRqgKkdUkjazf88JZcN14SzdoCc8rd8aN
	 5VIu1CWB7GiJp2uiXdl+gl6/7lz8Y4ECe524v8iQx9UzwhsKwlX8PN3Pf/6NwQte3cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TF55w0pP;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC78606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BC78606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TF55w0pP
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd0335d30so8335915e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798752795; x=1799357595; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t6SSpUjhg9YnZtf1+w46blRW/0VC0HRfBMW6/3hlxgw=;
        b=TF55w0pPS5/vUafTbzSwlQNcjojUvvjhXUWsvCSmf38deHRjl2hZ0WZSdEMaWLjnXd
         rH47e9AlPqvEIA+DqP+WAOofHnxgdwOKXxiUjE3XMz4Vw4xnl8ewZMk6oEIH+fCNw+Lg
         BcNEBh1dxQH1IQpFE0xk8DgAEdnhS1mcfQ9/zA5/hjgATBYfbF3+r8ci+EKoq63aPJ0f
         8uCLOQSmDh58hqIKbDH9wVnDWUKTDY4QGQOw13PryXBPkqIpqPXX1l4+KIO5RhbaE2Ct
         eSWexRehqqha9r4jvX2AgEmK4kSi2wGIcJJI25SYF+abS5JfBYGRS+VfOQZszIEnOJbY
         katg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798752795; x=1799357595;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t6SSpUjhg9YnZtf1+w46blRW/0VC0HRfBMW6/3hlxgw=;
        b=zw7urpQgKbUUZSNJNrY0ZalBLQ6K9Xv20BEMFU4sGNDRXL9JVfPHLC2Cv6yCU7Up6W
         Hwe3IiDNYEWHwhhGb6jNKz0bRUCNsqWgOh6L4QIaze8JuKUKjUSvOFDckwz7RAIDZn3U
         6y8r2OnoFdwX3gFpEqK6MuauFVtpH+jAL/EnWqACFctQ4wL1iVjKiYKkdYrGNAb7AvvH
         IWAHK83Rhi0oL5j8lLNA5PLkKPbJtfPtjkum0Gb1492lY+Lw3ru0qiLD9eyMCJ7R0G8t
         cjZ75MtOFkmRQQ+h5wYvr8ebp70FtntrvTG5F7gQMLzLA6ae/rzGBsj64MQDTMLxdgZB
         WJzQ==
X-Forwarded-Encrypted: i=1; AL+hErH3O08rdRytjklGe+giuBO7jajyl/m2EXHNn3Dp/DzdSg33SnGqAi08mxrhnHjLUvuDpQ5WfqqLIAwGZQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNz5j30sXOXy+o/dmNFH0fYroeuw87Do2PTXRdf+edUlaOLc/s
	DcfRp7lpjTsv+kKbc8quagelI6E54z6UiNgTypLbSABViI2Cmf3OCNsc
X-Gm-Gg: AZFdTZfbkYqFSo+ybS+AVhHoCThZrw4Y+86jRJ77APcuCQX7bNo1Ge+E9K5nkiqut4G
	vz04luhgsbO/O4FarjL3iG18muObNsa+PtbUTWUKZoeM/0UaOyzXadPi19NTUZF7pTf37FePaz7
	9Y5BSPC1bjVJYC+t0KpnOPcG+zqoACEJs+PAe47TCBYFp9ef/mBXW93zramlKesr0OrlkzU9P72
	SE7O9a6px1FQdFiPQJj8IjTdNnKZWbMQmxKdF8hfMHvZt0bJVp8pUrqHro3xxAHnDwdQAs85Wlo
	3mjuKJQhb6BRJtzajjutve++0xNvzM/7OFueliHPn+w3JxbGHDA/i7FyzOVyw7qx7IDNF8Ocwpc
	nPMyS5pogHc8CIzJTw5C61cJA4/DLPFUN9J/q4NsJpLTzPIDcuWBii0vq7CoIL3VvBpMZOpWY0O
	EJh7gCYHT/OphkivvKXs9CEJcQbzkswtX1A4I2RysriQSGWmxNB9rKOPPEphOxZZoIchJUrNTTH
	WPRESnx1MzCST7y5sFQxeh0xFlj6R4iWgjxRH8CptURUi8llC5dyMPyTAAP+MG5oCiVJkwcT+Zy
	raKXmtCmi1QZWfCKPzcwGpSwOnVw0mYH3YCYDtFWmXeojTUb2OHLQqNIlTIa2HqYtiO61C1hCuk
	=
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bdcf88f4ccmr476441855e9.1.1798752794483;
        Thu, 31 Dec 2026 13:33:14 -0800 (PST)
Received: from scheduler.schedules ([85.100.64.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1187939585e9.2.2026.12.31.13.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:33:14 -0800 (PST)
Date: Fri, 1 Jan 2027 00:33:09 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, 
	peterz@infradead.org, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Message-ID: <azayLaKWcRtLXs_N@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-12-vincent.guittot@linaro.org>
 <20261228110012.7959bf81@pumpkin>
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
In-Reply-To: <20261228110012.7959bf81@pumpkin>


Hello David,

On Mon, Dec 28, 2026 at 11:00:12AM +0000, David Laight wrote:
> On Fri, 11 Dec 2026 15:11:09 +0100
> Vincent Guittot <vincent.guittot@linaro.org> wrote:
> 
> > Add a push task mechanism that enables fair scheduler to push runnable
> > tasks on a better CPU instead of waiting for a CPU to periodically check
> > the system load balance and pull some tasks. Because the Push mechanism
> > applies to the task instead of the CPU, it allows us to account for task
> > specificities.
> > 
> > Also EAS relies on wakeup events to efficiently place tasks on the system,
> > but there are cases where a task no longer has wakeup events or at too
> > low a pace. In such situations, we can take advantage of the task being
> > put back in the enqueued list to check if it should be pushed to another
> > CPU.
> > 
> > EAS will be one user but other features like short slice task migration or
> > filling idle CPUs can also take advantage of it.
> ...
> > +#define SCHED_NR_PUSH_BREAK 8
> > +
> > +static void fair_push_tasks(struct rq *rq)
> > +{
> > +	struct list_head *tasks = &rq->cfs_tasks;
> > +	struct sched_entity *se;
> > +	struct task_struct *p;
> 
> I'm sure you can think of a better variable name than 'p'.

Nah, I'd say 'p' is alright :-).

> 
> > +	int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);
> 
> Why min_t()? a plain min() should be fine.
> But I'm not even sure h_nr_queued is even a relevant bound.
> It seems to be related to the number of items in the rb tree from code like:
> 		cfs_rq->h_nr_queued--;
> 		if (!curr)
> 			__dequeue_entity(cfs_rq, se);
> which seems unrelated to the cfs_tasks list the code is processing.

Right, cfs_tasks is the list of the tasks in the cfs_rq and
h_nr_queued is the number of tasks in the cfs_rq. So they *are*
related. This is all correct if my brain didn't melt while not reading
code for 1.5 weeks tho...

> 
> I guess the intent is to avoid processing a task twice.
> 
> 
> > +
> > +	while (!list_empty(tasks)) {
> 
> This entire function seems to rely on the list being locked.
> Since no one else can change the list isn't it enough to only do
> this check once outside the loop?

Hmm. Well look here, fair_push_task():

	deactivate_task(rq, next_task, 0);
	set_task_cpu(next_task, new_cpu);
	raw_spin_rq_unlock(rq);


We unlock the lock first before taking the other rq's lock below.
So in that period another CPU could get the rq's lock that we just
unlocked and could remove another task from the list. It can't remove
the task we are looking at tho.

So AFAICT someone else could change the list, no?

[snip..]

Happy new year everyone. I entered the new year while reviewing
so it's an honour.


Cheers,

Kayra
