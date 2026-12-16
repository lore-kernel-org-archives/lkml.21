Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432529;
	b=YQ5wuxS12nJ1GhRHwmP9bmD5OJW8Wf+IVQ5iyyjn/7HJfoDvYf9nGm2FBXpJspWwvShy
	 siNtG3O9mUTaua3rkMpu7kU4BiKgirpylA1UnD5kAicy1A3OpRp97DZeFYjTl3ihly1+K
	 iNWWgZU9/mN6GMiLPTYRzNGdR5lN5/08H5SQnQg+4HXG+m2pjikYTOd/TjPGDNeL0AFwe
	 WEV/Vlnl+S7GjkP+U2X/AnyzAqXocJ3yhl3cMJDWunasXMGJefg0subhNKnqmrDYmpKmo
	 sLD0t7duQnrZ3ektaq1yuDB2gp1EdHqBAHOLB1v3ex0vaYEy903JjJvJVQjpKGWBvMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=K3MlaaOg5/pGZb3MtTyt/5vwpuOGXeQ0fggxBHH8QeM=;
	b=WqJhd1pee03S3Hxo1PoikxF0LhZqjSHFtorUrAPQmmmoKfPQBpdN+xyqCCZUa9CgZmGJ
	 6Wk5tTwc8bg69iRQOuOXz//kgRhyzb7QHtuh55OXR7g6H2cNIP1HxJSo6fDB2Jm/0Mhgj
	 KSmMtyh7AVL5xcZ+AhHOEMDsWgJeo03tpB8BOMVn4g4cVB9sRUfes5Q9UScrnUi8IyS+c
	 bNH83wbwwNGuR679l57tUz+I930ENt2y0SRwIWV6FeLwu6USOz7pteXw1YCMNbwC0ebQi
	 lDJ/e4dXg5vvaOVwosvMvXnqhpKGVkqoEym8v0lg0wJ6yUwD0lF3a30JtEEd5Nu/nDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSsUUDqF;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45BB606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45BB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSsUUDqF
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1630659f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432527; x=1798037327; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K3MlaaOg5/pGZb3MtTyt/5vwpuOGXeQ0fggxBHH8QeM=;
        b=qSsUUDqFlKUeO3QnuxaMTp5MY2YfCDTzgK4Xq9aUlrdlRoGb6ACHoP3J5mBJPAG6XB
         VGVJICHil06uXgP1f9S0IuVif5ztLtrvWsizJhISCSozc/ky3ha3ptOe11jU/wcX3nAN
         TL74ihXaO/rzm2eLX5xnnpIQqBVXJcCNsh/wYzpAjs19pHREwlVQPA6pjz2HflArIDqF
         56Y1LECkjn2NTuO7tx4SY/mZPeL8omIbSjKEv3iMlDFU/LjFvolTj+u7Cldig7a68kpi
         mvmW3AsYMR04q/Q7g5jYp0ZMNeeE2hWcZhgY2xNzRtxOjwwgJQODJDHzbIk1eGALfntg
         YWeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432527; x=1798037327;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K3MlaaOg5/pGZb3MtTyt/5vwpuOGXeQ0fggxBHH8QeM=;
        b=GI7aPuQNK/P5Nuy3yexaddHU9gcxXEiMmldxpgP7qS9qVeq+4Zs6Cl/xTiT4zK/899
         Nna/ypY42L4pKLNsHRBGaAkW7cuzR+GjBwLdmKp2G80gntzjhnZQdcuxXqeztMcBLdG2
         SjZ9Lq85OMDWCUxAmDl98jiqAVomaXD1dlkT6cl+tvT8QCqax1REkJ8m0FTOnsC/GGJl
         +2be+S/9IxejQy2+fCxpbDrW5hYmsU0X9b6ikvPyRkC9nh5rPvjUfUO3dwcMO0R6BMyZ
         8n1QTAUNiEf44YrMoXgjPT4AURaqgH00RZlfKrdtIwb6zhpVmLch69ALrgSid4cAXLst
         km0A==
X-Forwarded-Encrypted: i=1; AL+hErH3Yj23A2WRzsAeD/jsAjAOPyhMMUgUUFZxej27QxF4AAFd4wXy1WOsqZPLKugKpJG1IiZD33ccJkjceII=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG7MbCAgNAq1HV9/NBJUS5eVhNuK23xdsC+wnjn3xoiRoT9UQA
	yaGkiIYY9z15z6EG09MkcsKxYGLj7uGsPspd3HOHENyOzj+1XEAGc9Jd
X-Gm-Gg: AZFdTZeDINyFbp5LinoLuZo2qpJUcGxyCao3SBrHxso2TSVb2CxxD8J5e9PuPXEwOJR
	LvD/TfwvupbPNGlEasygMWbQf+HhI66DUzxgpgVUgp1PQgMvOt6IsJkb6CvSpK4iJ8IbVMhqbcq
	NmoaDLCuBcaGlfxud43FeETTj98EbNbzLw1dWY+l4OS5Q7MSiRJ6fBPm7jfSpqoA7ZvqZ1dNvg8
	nCXISxstCH37JmIR0OGbXuV38lVRitueS9h+Hmqv0b3EDhjKqnYg0smOttetd+9YX/fjEl6yq0a
	WFJJ9tZoW7MAiXXDPDXW+SHHqIEi7QG8bRSBAHq1K0F8T5yN+TqKGKK36fXUxfG+fEvDS9Wp3ZP
	7KiSVULpBXd765fwgCuLM4vaZ2dBMwFTmJd6ZNJSTToZQODms8bsrWl7L38f0ceMQ4bvupzra8k
	sMdlUneS2spN5RO1alak4w3gwtT+V2Jgmb9sUk6O9XR7GHabQoc8nJV0C26IdJXuq4ulKds8nT7
	yeYKKCEGZF5TcpqAXzURgk6JRs+uF6QuKT3P9Z1InTnkThKiS8cr1qJdv0SqK6z1O1C1UF94DPT
	I1Brcw1ayXZC3mbO35pGqSV7Pa2Sp8NcSTAnDOiWZyC56FPj7Eho7fFQUdUYkeRcslw1B0dWxBm
	KUSJinnkuZwq62DnUBTYJ5uPgZwY9emqGo8MFOTR0Nn5qMIX1ev0dKvIpNgMuPCIZkzObkXP6IO
	jj
X-Received: by 2002:a05:6000:4b15:b0:48c:4a62:9af7 with SMTP id ffacd0b85a97d-4ea7f94d1e6mr5083205f8f.28.1797432527069;
        Wed, 16 Dec 2026 06:48:47 -0800 (PST)
Received: from f (cst-prg-84-54.cust.vodafone.cz. [46.135.84.54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm6159793f8f.30.2026.12.16.06.48.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:48:45 -0800 (PST)
Date: Wed, 16 Dec 2026 15:48:41 +0100
From: Mateusz Guzik <mjguzik@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Bradley Morgan <bradley.morgan@linux.dev>, 
	Jens Axboe <axboe@kernel.dk>, linux-api@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, oleg@redhat.com
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
Message-ID: <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <20261215-eiern-banken-stark-433308821f35@brauner>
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
In-Reply-To: <20261215-eiern-banken-stark-433308821f35@brauner>

On Tue, Dec 15, 2026 at 08:18:34PM +0100, Christian Brauner wrote:
> On Tue, Dec 15, 2026 at 10:19:52AM +0000, Bradley Morgan wrote:
> > On 15 December 2026 01:49:47 GMT, Jens Axboe <axboe@kernel.dk> wrote:
> > >So yes, I do think io_uring is the right interface for this, and your
> > >refactoring is certainly useful for the last few io_uring optimizations.
> > >Not strictly needed, but they do get us further.
> 
> I don't think it has to be one or the other. Multishot waitid makes a
> lot of sense for anything that already runs a ring.
> 
> So I'm fine with having both. Both can easily sit on top of the same
> code and report the same thing. IOW, the claim/finish split goes in once
> and the system call and multishot waitid are just two ways to get at it.
> That's how sys_waitid() and IORING_OP_WAITID work today.
> 
> > Thank you, so so so sooo much for trying my series and deciding io_uring
> > should be the home, I have one short question tho, what about rusage? Have
> > you tested/accounted for that? Since it seems you've got a better rig(s)
> > then me :)
> 
> waitid_batch() always collects rusage for every child and there's no way
> to turn it off. Rusage needs to be opt-in in both.
> 
> For the system call it can just follow the model where the array size is
> determined by userspace and we have a reasonable cap in the kernel.

I don't know if there are real programs where this helps and I'm not
going to argue otherwise.

I'm going to argue that the first order of business is removal of read
locking in the waitpid path and whatever further work should build on
top of it. Note this would also help the new machinery. Worst case,
whatever new code must make sure to not get in the way of removing said
lock acquire.

Everyone's favourite workload of building stuff does have the following
characteristic: first call to waitid & co after fork finds there is
nothing to reap. If the call is blocking, the wakeup finds someone to
reap. This can happen on all CPUs in parallel leading to quite a bit of
contention on tasklist_lock when paired with fork and exit paths.

The first iteration which typically does not find eligible processes
justifies taking tasklist_lock for reading. Even then, actual reaping
requires a write lock.

While the fact that the lock is global puts a ceiling in scalability,
the read -> write usage pattern exacerbates the problem.

I have not seriously looked into this in the Linux kernel and it may be
there is nasty stuff making it complicated.

However, chances are decent this is solvable with a per-process (not
task!) sequence counter updated on every reaping, reparenting and
whatnot in lists the caller would look at. The fast path should be able
to reliably walk the list and "consider" all threads without resorting
to taking the tasklist_lock at all as long as the counter did not
change.

This is my $0,03. I am not signing up to doing any work here.
