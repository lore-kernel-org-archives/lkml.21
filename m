Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798495;
	b=I1w2B81ixnb+3J/28njjw6/ISVJgptHUqozgRp+VPNg5R8A6S+08jyPTEIzH29SY4qaa
	 /UIKylB1vKLfLcNjQ4KR86cEF1Aig86tbU3Uv/wj13Adv3Qfc2nshnD952Eun6TT1K9Jz
	 GfvofQbKbJ8fcXN5zs6SUKAk1Yfgss+TauU1mhO79+P+7ZnzlrZI8qWgsDY0Kr5BawUuK
	 pGVZjCMi2IHL3kagz80dWmdU147CHiNt9JP90YknRWvKe9hXEWf0kl3o9/DmEnmfRnOBa
	 H9sjslE8sugzeVvkyIArRrfUqWXUpirPFGPWzS3KIIR5LS07OVrwfAcBBOJfPB7dcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=buqZt/nodEHrgRPB14rr8ilquFbRgdtNjvrE6oYAM8g=;
	b=jheo29abKclpHNjS88mtbiPDS6ZOZEvpoe4k58Y7eSvBK5ppOtZGYkndC5GY09c+5aOP
	 BsVv+ktCwiYJKvsm5+35+jwjmYf9cX5Jgva+0eijGPqJlqPlf4yI5kUNNOy0NYd89ZZNL
	 P43Pb2PE8Rl6H52ogMtcxYQ8LVH3sBNUFp7DE47AM85avbKSdKiNBcPCggPYFG72jDZff
	 JtecarEVKecYkQB6q+5xG+RswjjgB3KxzWEYNUB6U4Ei/7V8RxKNesCHZTxTNh5gtBQiQ
	 s48p/mIMkrrYv1m2Qu0cKpoXXGnsfC9Fxrj6WJs7a4gCAY0I28VnNPZsbvCYW4Q0ZSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSxZVedn;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E35606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 10:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E35606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSxZVedn
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso5303704f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 02:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798798493; x=1799403293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=buqZt/nodEHrgRPB14rr8ilquFbRgdtNjvrE6oYAM8g=;
        b=GSxZVednWIDle5xuht+ACVUlFZlrFM/R0Lk17NOFAAxHT3MAhzmyLB1NtO2dauY2WR
         CZC/F8sBSJFUdUaNHNO+90CvIN9AFrY5Mdv00SsS5ZeVxJUrwVwhdqHF2P1scKSG3Zg/
         /9xQ0Yn/5o9q/R4Urg4sGhei9zduzxrkk3zEKw8y3tskMANTrUREWnbh3KZh6tUtbXYv
         DLxMbzbLCOjfW/PrxCiMvyMJJ8Li3cK8sWFl1nu7J1d1Y00UKGM0C5883qRQ+fadWPoI
         iKtuSAWAqXOdFagX6bbwEGqQiSI6k7PEuoriE09HJw6k6/iZbMscpyH2ebQjaMqB4N5p
         7gbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798493; x=1799403293;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=buqZt/nodEHrgRPB14rr8ilquFbRgdtNjvrE6oYAM8g=;
        b=w0Efa2ATKEOu00Rb3ZE+6lzrSlPz7G7VCN3SQiOO1Q8RjYG0hJIcKGdYLYqaQwaI1K
         yo0D38cOGjASd3iJmrE+tWc4AZRnw+IYRwBclJoDSKOfSLb3nUqplN0Irmf8hCgTMFiI
         N/145s5tH5Zf7mOfAWmZa6a3t6DyExbvkhKLbBMiCWzEYycrwaqQdc9jbD9Z7Q+U4HNS
         R9JYXgeURcFtHbBeiA/XWQYdquB4IL4tousbxQOvjI5TW6IVwt/84JqrmYGj6BFF0Qgi
         Jyd9c8t7rO+GWi+hSmBp7+O2VJ+95bWUIwLr5asSb68fBN+vsViDrrKX0YBmcgn4zVZr
         kUww==
X-Forwarded-Encrypted: i=1; AL+hErFHYfEuuPcizeqLlgJo8TXWaWD3lAPMnQ5sjZMphfyoG34u673UHuvECVNDnq3HrbcN4O8DIm6t/TMcwxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO06wXnL+og27rsxzVEr7PezhSgzfR40EQi2AMiFX53UOMVqPq
	7YToUbNqBY47F1p4vXFsItZ0D8pV+2YrYjl/P7n3KhTW8eEmXwDLV5x/
X-Gm-Gg: AZFdTZcKCghmYVwS/SRbEdu6ZcwJCxsrY8/5k0zz+kAIuIaP2kRrPFeSc58N42Ysowi
	wUejFduJo+KhQpzYtVTAqpwpKzRKtsnYOfEF38laSx4NKBTGeCImGjhy9DKx16OUtTwClmxaO4i
	XephiJA9xTV9XUwg2g0wHtZNOre2lI0nzeRL8g5QfmkTNZOFD8ejY8WdKULzhXas51eSWYlPp/Z
	kGRUzAwddRbDsiH603h5J5KTjizkkhoigAEXysqK1wtz9T2msrK47T53M9ersb5F+FrJiKKnwIE
	efSqg+mmn0YH1j9EgcaHOS5QZaikQYmmJsNRgmpcc7NtAZHJJYZicCyJjT7Cm+l39k0Sfec0Tib
	d2HBBi7cxZBv2MsWq7kqCxOR7aFuWK/YGWW6NO/PY1A0rwUwA0s2DqYDeRdK2kZzuInQKIXrrkp
	o6+qagffIoZv3ENcDXrPFaP2zZj33BH7t6lHOGgPz32XBuWvjAHjS5X+6JovuH7zyJYDEVlZu5g
	U3NKKdpMHBtH6Uj8FBtICC1JMya5C3soAyd8egt0QtngKRTPS7qDZifgixgUfV9luUD2oSy1iHX
	nCbbBVPpFMRfSKufkq9wNfDFRarJFqwVYvnaQfc7GeJFGYs0AENBE+8qDtkI3Cor1aEJDejbogQ
	p+DbI79IVqrk4rjWgOQsKBDYFrNzUeEg=
X-Received: by 2002:a05:6000:2dc6:b0:4f1:6f75:1490 with SMTP id ffacd0b85a97d-4f16f75269cmr20459968f8f.28.1798798493116;
        Fri, 01 Jan 2027 02:14:53 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm60917276f8f.51.2027.01.01.02.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:14:52 -0800 (PST)
Date: Fri, 1 Jan 2027 10:14:51 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com,
 peterz@infradead.org, juri.lelli@redhat.com, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org,
 lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org,
 tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com,
 sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com,
 pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com,
 elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Message-ID: <20270101101451.7674fc35@pumpkin>
In-Reply-To: <azayLaKWcRtLXs_N@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
	<20261211141119.1442608-12-vincent.guittot@linaro.org>
	<20261228110012.7959bf81@pumpkin>
	<azayLaKWcRtLXs_N@scheduler.schedules>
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

On Fri, 1 Jan 2027 00:33:09 +0300
Kayra Cizmeci <kayracizmeci@gmail.com> wrote:

> Hello David,
> 
> On Mon, Dec 28, 2026 at 11:00:12AM +0000, David Laight wrote:
> > On Fri, 11 Dec 2026 15:11:09 +0100
> > Vincent Guittot <vincent.guittot@linaro.org> wrote:
> >   
> > > Add a push task mechanism that enables fair scheduler to push runnable
> > > tasks on a better CPU instead of waiting for a CPU to periodically check
> > > the system load balance and pull some tasks. Because the Push mechanism
> > > applies to the task instead of the CPU, it allows us to account for task
> > > specificities.
> > > 
> > > Also EAS relies on wakeup events to efficiently place tasks on the system,
> > > but there are cases where a task no longer has wakeup events or at too
> > > low a pace. In such situations, we can take advantage of the task being
> > > put back in the enqueued list to check if it should be pushed to another
> > > CPU.
> > > 
> > > EAS will be one user but other features like short slice task migration or
> > > filling idle CPUs can also take advantage of it.  
> > ...  
> > > +#define SCHED_NR_PUSH_BREAK 8
> > > +
> > > +static void fair_push_tasks(struct rq *rq)
> > > +{
> > > +	struct list_head *tasks = &rq->cfs_tasks;
> > > +	struct sched_entity *se;
> > > +	struct task_struct *p;  
> > 
> > I'm sure you can think of a better variable name than 'p'.  
> 
> Nah, I'd say 'p' is alright :-).

Hmm p for process?

> >   
> > > +	int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);  
> > 
> > Why min_t()? a plain min() should be fine.
> > But I'm not even sure h_nr_queued is even a relevant bound.
> > It seems to be related to the number of items in the rb tree from code like:
> > 		cfs_rq->h_nr_queued--;
> > 		if (!curr)
> > 			__dequeue_entity(cfs_rq, se);
> > which seems unrelated to the cfs_tasks list the code is processing.  
> 
> Right, cfs_tasks is the list of the tasks in the cfs_rq and
> h_nr_queued is the number of tasks in the cfs_rq. So they *are*
> related. This is all correct if my brain didn't melt while not reading
> code for 1.5 weeks tho...

My brain is hurting from reading this code again.

cfs_rq->nr_queued counts items linked on cfs_tasks through group_node
by account_entity_{en|de}dueue()
But includes non-tasks so can be high.

cfs_rq->h_nr_queued counts items added to a rb list by
__{en|de}dequeue_entity()
Again the counting doesn't exactly match the number of
items in the rb tree. 

> > I guess the intent is to avoid processing a task twice.
> > 
> >   
> > > +
> > > +	while (!list_empty(tasks)) {  
> > 
> > This entire function seems to rely on the list being locked.
> > Since no one else can change the list isn't it enough to only do
> > this check once outside the loop?  
> 
> Hmm. Well look here, fair_push_task():
> 
> 	deactivate_task(rq, next_task, 0);
> 	set_task_cpu(next_task, new_cpu);
> 	raw_spin_rq_unlock(rq);
> 
> 
> We unlock the lock first before taking the other rq's lock below.
> So in that period another CPU could get the rq's lock that we just
> unlocked and could remove another task from the list. It can't remove
> the task we are looking at tho.
> 
> So AFAICT someone else could change the list, no?

Unlocking way down the call stack is a recipe for disaster :-)

David

> 
> [snip..]
> 
> Happy new year everyone. I entered the new year while reviewing
> so it's an honour.
> 
> 
> Cheers,
> 
> Kayra

