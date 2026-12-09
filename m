Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794824;
	b=jfrYASJ3E71GAwlmaNxJ6Z48aRF+GdjHrrfQ6OJ7BXv5C9mZSULLGpRxW79S2YVRkasL
	 OOX7BVSif4OxzaoN+dN7sLva594/pm/aBCbsmE974E9TRKKae1k4D513rezsOBkmdZGKF
	 S9bBRN1Ih6mE7Q0b1jbuGdJIWmvVmRG7O+5XiDUJBIkYOjjXDuTclb3K0NAV3c7waD9Fr
	 pV47hD9MZuo7lmXzyNBTXXxwE9Yc/oZY0NgcUeAtnWAOSOLPRrYLik1MgCM7sRPXdIy+l
	 z3d2OSTIX1+MGIyzbmIA9cLuHFaOdTrGx8tH33iB01SMTKEXd3A7dV+InvlGuzDAcEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=pYs7UZuUPHlr392GFkC7wsajtFABZpO6PYJDHPvIDA4=;
	b=zfNo++CRiBV6VKnw1FO/E9pOHcsd5CFWpt9pEqXI8xpMwym+dFz52vBGYpAZ1Mz0V93+
	 //MxyosEoT345rlFKJN5BZdImggIux3GpWN4xVwzy7hb3Iqyp+lFgKJNc34ksoePwvCIH
	 pSav8Z8D4GxUT0JbnIYVxKvpjws9lQX4i7RDxj5uHVfPNUPH85urDcwrnp4829WS0CMhE
	 pgjgYzbIX6EUT3ckEB8VwjjY519fY0EayjU+3hoHLp+Yl7UoRSeyfhEawBxic5UTLF1p8
	 FhJRQjP3s+DKn93gxHOzfHFKXTgei+xH3slL1JCYMZTMemzLcjCbM4Sc391Ajvri3hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ly47pGGO;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594A4606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 594A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ly47pGGO
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso108040a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 21:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794824; x=1797399624; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pYs7UZuUPHlr392GFkC7wsajtFABZpO6PYJDHPvIDA4=;
        b=Ly47pGGOJZ96gYYGt2DTk583CjlLIOl2aom8Q4pBJ4hagFfTqOxEQdq7wimlAwNXBa
         /AtJ1mCr/y232xLYFQfvw1IH4WVe7g5f99QG6VDXavc6KFchWCiC7tl4mOloSCqxTM7n
         L1ZO5WqZ880CFKmIpiQn7NUq4Zhmjj1fKuwYxh72fXwFJFnQmdxxe/p+OPLiQBOT2MeX
         s0RtaLzWjRaH1X8pic6Y1fqhP2v4extZ0qxVqbPoiE1jbZFM5gHWr2hrvAiYfVmNSXAo
         igSCfPoQUlwAJ1k6mfHtKp5lgvOURW/lEITOdXJl93J+1GchrW9mrMftAAZ7vZY9odo2
         pObQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794824; x=1797399624;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pYs7UZuUPHlr392GFkC7wsajtFABZpO6PYJDHPvIDA4=;
        b=21uEvDIt4mxgnFHFNwFoFtULz1olVWsMghzwzF3mlpKxGurgtX2vpX9e43gyZwvMVq
         53+lUxA73VvAX8Rn52x0+9ghJnEA+RKX9RH8rK7I67uJj7FZ4k/FqxSDaKyStmAkJkK0
         RvR5n/gwm7jipVkL20r6Zp285RFCsE7Nxp+90uFATxQ8Q9aK6xXtTd06/hEDXZnjy/K5
         TkUCL0DC/klWxtQs+hxH3peDLK4h9O/DWuoZlKKRXVtU4DAdn7QEaX9hQ23w8gxK68wq
         vOSD6RfDO8+I3b11FjXzSaNILhsNa8iiZ0y+1qe0f5gpRO/1GWU/3eHaeeKQi9Xgttkh
         GtbA==
X-Forwarded-Encrypted: i=1; AL+hErEfdIAbzctjBd3i9bKUFCD2PhMWFFw5jq4hKGpoVnB8uUADYNms+C/FPIx0F9DPf5ZqdQGimBXFTSFE3Lw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/j6arL7/uI+g10k5Whta5qQzwboc0kA/4etrMKXzfPGhiyQ5IC
	4c/ubZjuQqAub1Mq+zDsLeuQkYcyWzc/UNZoIkDmXFui2ve60HTi3EKOgcYJow==
X-Gm-Gg: AZFdTZej1a+5KkVH3+hs6MjJtkB4j8w54NlwoeDePGHFQWFgOBbUquNF86LC4l6NXeT
	4srBrn7y+ZMSBgxK6cnzCmdKFWmsGZOftcdeZn6x/Cjgukc0PlPHn62at/2HNT56VVAG5x9uNlM
	57KgQ9fnf3yTJK8AddcMwjbyLxw5qyy22SVE/isdTVnPqaNdna1iWoujOz+B6aspypgTjs9JNh9
	UVGKoOziaxn51BM6NS0qHHcl+rjOiKe6haLV1v5kG7uY7+z+p1cMXF8ZbrtiYKhrmsm7ecQjH89
	F1Pw/yQzZmSdna9ckeTh91Oc5iQWDE3+oOAklicfvzRYquitHPrSxjkBR0QbJciSnmSBGgNe8l4
	tY9F6hYg7ctniu+EpQVRILhwY3pnBHW4C0hU7JRPcXdLlBtxomrIZ8xYpOp79gNhl4D/6oN5tDY
	FrrIm9StnsSYt71FWu/kxK7HL/8R5miEgNs2mU3VUksnxqEIfgq2bHVx6c75a1hItlpwge7dffR
	822HAmSfc+ThD7W5btfaDIxleBQD3icXAKi1x88l26nNAdA6eDRn/grgddASdbEqgGloEtWKnor
	tiGSYOfifxav26MjVBPqVMCV8A==
X-Received: by 2002:a05:6a21:4910:b0:3ed:bfd2:7e36 with SMTP id adf61e73a8af0-41c5c8ab207mr1943548637.29.1796794823495;
        Tue, 08 Dec 2026 21:40:23 -0800 (PST)
Received: from srsys-zirajs ([147.46.174.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17479b464sm733478a12.8.2026.12.08.21.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:40:22 -0800 (PST)
Date: Wed, 9 Dec 2026 14:40:18 +0900
From: Junseo Lim <zirajs7@gmail.com>
To: Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/slub: cap the number of sheaves in each barn
Message-ID: <axjpX7iENU4Dx_6K@srsys-zirajs>
References: <20261208140254.6380-1-zirajs7@gmail.com>
 <axggXZKGbHx-nUXi@thinkstation>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <axggXZKGbHx-nUXi@thinkstation>

On Tue, Dec 08, 2026 at 04:00:16PM +0000, Harry Yoo wrote:
> Hi Junseo,
> 
> On Tue, Dec 08, 2026 at 11:02:54PM +0900, Junseo Lim wrote:
> > During __pcs_replace_empty_main(), the per-CPU sheaf lock is released
> > while an empty sheaf is refilled. Other tasks can enter the same path
> > and obtain or allocate more sheaves before the first task returns. The
> > recovery paths then put those sheaves into the barn without enforcing an
> > overall limit. Although this recovery path is uncommon, a userspace
> > workload can trigger it repeatedly, causing the barn to grow well beyond
> > its intended limits.
> 
> Can this grow without bound?
> 

It depends on the hardward. From what I've tested, the number of sheaves
kept growing for the server environment, and varied about 70-250 of
sheaves for laptop or desktop.

> > Limit each barn to 20 sheaves, counting its full, empty, and partial
> > sheaves.
> 
> I don't understand why we need this new rule (total # of sheaves <= 20).
> Why enforcing MAX_FULL/EMPTY_SHEAVES isn't enough?
> 

I chose a total limit of MAX_FULL_SHEAVES + MAX_EMPTY_SHEAVES (20) to
preserve the barn’s intended combined capacity. Checking the limits
separately only in the put helpers would miss transfers between lists;
for example, barn_replace_empty_sheaf() can change (nr_empty, nr_full)
from (10, 1) to (11, 0) without changing the total.

But if you mean checking the limits for empty and full sheaves
separately, I can test changing the put-side checks to, for example:

    if (barn->nr_empty < MAX_EMPTY_SHEAVES) {

I would need to rebuild and test this, but I am concerned it could cause
allocation/free churn in the RCU free path.

> > I chose a total limit of 20 rather than 10. With a limit of 10, full
> > sheaves can occupy every slot, leaving no room to retain empty sheaves.
> > In the 10-sheaf experiment, this coincided with substantial allocation
> > and free churn. For example, the counter deltas for the merged 704-byte
> > cache (:0000704) over the measured runs were:
> > 
> >                          sheaf_alloc   sheaf_free
> >   unpatched                         0            0
> >   cap=10                    1,431,768    1,431,768
> >   cap=20 (this patch)               2            0

This is what happened with a total cap of 10. I suspect separate limits
could cause similar churn, although your proposed check would consider
only nr_empty or nr_full, rather than the total barn count.

> > When the barn is full, a newly returned full sheaf replaces an
> > empty one if available; otherwise it is flushed and freed.
> 
> Same here. Why do we need this 'eviction' mechanism to solve the problem?
> 

I should have explained this better in the patch description. And yes,
the eviction is not required to fix the bug but is rather an
optimization to keep the incoming full sheaf instead of an empty sheaf.
If the patch should only focus on discarding excess sheaves, I can
remove that part and discard the incoming full sheaf as well.

> IMHO it's enough for barn_put_full/empty_sheaf() to handle this by
> racily reading nr_empty/nr_full to solve the problem (just like what
> rcu_free_sheaf() does now) or am I missing something?
> 

The problem is that the task can be preempted/migrated after the check,
and other CPUs can pass the same check concurrently. rcu_free_sheaf()
already has the same problem. Allocating user_key_payloads and
RCU-freeing them in bulk causes the barn to overshoot its limits as
well. Checking the limit while explicitly holding barn->lock prevents
overshoot in these paths.

Note that the RCU path was less controllable in my tests than the
__pcs_replace_empty_main() refill path and overshot by about 4-5
sheaves. I haven't investigated the race in the RCU path in depth
yet, though.

Thanks,
Junseo Lim

