Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415018;
	b=hqUF/65A6YV42oiTU+Ftl3Qs1/nQ9ToVv2G/g56tIjF8zV2hr8zHHKTvAiqp4qBuOZXF
	 K42fnyEIjB6Kwe1euxLJ2T8XWg3KPFkWCYMgcPsuOcNbB6e1L0YlrExbgn0xeRJVHcyib
	 vE5/Al7mYIxJPmAz0hgW/Yfdnk2AY8m9uZS12XrLbNCGXOOud5y4dL/D0jO25Cq5V8LlD
	 07n1CwTUzM6+lEWtcj4C4g3KCfQrBWW0bWJHg42hWwmlwCBRR312jis7/9rJw8PlIGrBO
	 AIdCl4Fe2O1EEF0WMOl7r7oNXikFhsWitZAsCLkj4bSjyDGk9GRNp8XFDnCnyufb2pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mOkZlFkYITd25p53Ehi9KDR7w0H5LCNS8TfzGV+/gxU=;
	b=xywSw3giEHTp+xl2BXV7ymvuMwdr5n/r6/2NO9kNbQSAQ4YpmLurVaqz1D4wV77/OZZA
	 mhP+GyA7wvU9Fz2dY4x+TfoBTLuQ+j3gXyTO+B+6/tPLYyTO8zPbM4V4OFl94ThNeVh2U
	 8l6VZ9QrVL/NqWWhA44ZpXL12xX/jEOI+CR7yt+1nlZ5MZVdD8PVQdpkYUcLkj1g3Sj7O
	 3rlLbe81xp/V2c47Ie5pPGpgVo95II4WKyAb4/sLxrf73NcrLl35UDYHmSVhRNbbaJVsR
	 CFqlV2OMsTMpbMVM4ykrq8CSw00ywkQshpvXYnJVXLRIqd1vpLdeNmkd8+U5Px93+mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rSQtlKIi;
	arc=none smtp.remote-ip=74.125.225.64
Received: from mail-wr2-f0.google.com (mail-wr2-f0.google.com [74.125.225.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575AE606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 575AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rSQtlKIi
Received: by mail-wr2-f0.google.com with SMTP id ffacd0b85a97d-4eff7a00617so270529f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1798415017; x=1799019817; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mOkZlFkYITd25p53Ehi9KDR7w0H5LCNS8TfzGV+/gxU=;
        b=rSQtlKIiAZ2sF7PhKtM31/Py2ixTrJSSu/628mYlwjsSb8ESxmzdLSGVz6/gPf4xTA
         cegArqgUad8EbKqnBvdJhywIONzkdVRvT81iaX/+aewrdX7aVgWfC3LFEJTd6PuucjWK
         l3WEE03inLnp7ym8C9noz0VUlhafr/iDGIa+K0Sv0gdqsi9CLwiyDUQzF2zKrsUQYLUM
         PuCyh7veHT6LxQ39Kpy77A7IN0isSJ6u2IcoOfYb8QbSjGkYDmWuNIIAfl/TozOKPCl9
         jJC/ysgf9lbM57QbjjfUZHygsF97uNs3KOQcL4Pewu3LezqxpJGTz2G/9WZdFfZJZhqh
         ZgVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415017; x=1799019817;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mOkZlFkYITd25p53Ehi9KDR7w0H5LCNS8TfzGV+/gxU=;
        b=1kHBUBJXk15xKRltPqTv2966ZNCbp5C/IxBPHNV7eApXGhRGx347TV6eu/Z3M/61Xl
         f/Lu5fIU3QxqeGlFjyxBocGFSvOMbhVUbDfwyeHh7wgpspbhs2DkeSwAX+li+TkkRbDx
         RWgTBtCZjo4KvMs1Y4Zj8i+xA/pbu72L9JAwEHzt2iubpnWSHGdqmviosAMMyqP5Dlwd
         AEHa62yyWDRMj5qthjpXNZh/xFHw2BCXN1WiPeu4gNySJ4PHA6+gukE3OkDruK1iKMEN
         wWZVDu/9IrPkF+CSb08JX0+2NbVTaNOMRudNfXA5Lt8TWhyptfGYKtlvMd0pDhXnj2Eg
         59Ag==
X-Forwarded-Encrypted: i=1; AL+hErFx3LIPRFpjH9m861fHqODBWENyK4tYnBXX2HI5u9fE7YWO4U0EV52dHOVi8QfKs3m/+ap28f/E+EL4Wuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkegc6DTBXSDeKvE6UajMbWIHZEAnjpbLnCD4YkjoTWX0YkXwQ
	hY8CymMoBm8nydf0vLGeBV6y9T1X/IkYoUraZ3K5Ike157uYTQSPgz8QoSCFmgxED9E=
X-Gm-Gg: AZFdTZfqXwdsAbRirtAcI9b8LzpT0kNb/KaK4KCHSB7jDFVJvQeiIJ959wITGyIcgra
	lGy+cX8mYU1dTyIrDS6/2X6iyQElY5IB4Q9MmFpJlubvBE7UTZ/bWLKegppAHVEGoub9zdg5jNi
	s8qIztVcLvOWrZGhPKMqkS9YvU+kLJawvHNUVjnhCGb2IUbmCXvPrZEtEeOyhOA1pm4yO4/fng5
	JZO2YOKpxoOSIceZIFkkmWbMVvA38/O40qQSadbpfrtW8CkwJjtdr7FGXHd4ovMU0kCVXj5U0Qx
	e7EDmlsbv0GOQVoANvmNfYxSwrZ0N7lvqvDZN7B7+HGX3Oxe4ftGPygpD4GE5+/ZiPLGjk48PE1
	Zd4KfVk4pzWpdw8az7SZqoM+my2MSGbCy9tyWhW78wv8Ws2R4VETqyV9wBy5DIiUyWa9w8JAIlD
	gVjQ+ar0R3bWdhxFtnzVtNwwmQzZCHIup7Gui0iXCpX+5UnDCL9MFB66lwNjfl68U8w+S74HkVv
	+YpeW0cF0JYPEaQ8+0GY69xwmoWFV3dzTPj2RIIVPQ+LrZ57scH9Guw7D/32/MhJCPG2OO5+0Al
	mL+1ofCojfur4TmSPSpYjZOshzEg2ac2Vk2FrMBPxBFeAGTCtJWZ3toid2hFAw9U
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bdcf88fadamr296680225e9.4.1798415016704;
        Sun, 27 Dec 2026 15:43:36 -0800 (PST)
Received: from aerith ([37.38.24.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm475597465e9.10.2026.12.27.15.43.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:43:35 -0800 (PST)
Date: Mon, 28 Dec 2026 02:43:23 +0300
From: Qais Yousef <qyousef@layalina.io>
To: Jirka Hladky <jhladky@redhat.com>
Cc: Chen Yu <yu.c.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>, 
	Tim Chen <tim.c.chen@linux.intel.com>, Ingo Molnar <mingo@redhat.com>, 
	Steven Rostedt <rostedt@goodmis.org>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Madadi Vineeth Reddy <vineethr@linux.ibm.com>, Juri Lelli <juri.lelli@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Hillf Danton <hdanton@sina.com>, Joe Mario <jmario@redhat.com>, 
	Jianyong Wu <jianyong.wu@outlook.com>, Yangyu Chen <cyy@cyyself.name>, 
	Tingyin Duan <tingyin.duan@gmail.com>, Vern Hao <vernhao@tencent.com>, Vern Hao <haoxing990@gmail.com>, 
	Adam Li <adamli@os.amperecomputing.com>, Aaron Lu <ziqianlu@bytedance.com>, Josh Don <joshdon@google.com>, 
	Gavin Guo <gavinguo@igalia.com>, Libo Chen <libchen@purestorage.com>, 
	linux-kernel@vger.kernel.org, Philip Auld <pauld@redhat.com>
Subject: Re: [Patch v4 17/22] sched/cache: Avoid cache-aware scheduling for
 memory-heavy processes
Message-ID: <azGfYQl4DrPuxJFY@aerith>
References: <cover.1775065312.git.tim.c.chen@linux.intel.com>
 <339bb2636c7306e17540268a9295a8e673b92804.1775065312.git.tim.c.chen@linux.intel.com>
 <20260409124642.GC3126523@noisy.programming.kicks-ass.net>
 <a2d7e7b2-5a4c-48bc-b567-61e3cbd17786@intel.com>
 <20260410092057.GG3126523@noisy.programming.kicks-ass.net>
 <CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com>
 <ayHxcSaHvbidlrj8@aerith>
 <ayTg3TEJpdnHFrcg@chenyu-dev>
 <ayjIQHlB6HMrSlrT@aerith>
 <CAE4VaGDeLEDkU7Mvc=kTCi3PaJ1p2UnRa-BeXjGu2LN2OprOTw@mail.gmail.com>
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
In-Reply-To: <CAE4VaGDeLEDkU7Mvc=kTCi3PaJ1p2UnRa-BeXjGu2LN2OprOTw@mail.gmail.com>

On 12/21/26 16:42, Jirka Hladky wrote:
> Hi Qais, Chen Yu,
> 
> On Mon, Dec 21, 2026 at 8:17 AM Qais Yousef <qyousef@layalina.io> wrote:
> > My major concern is not specific to cache-aware. But what I'm seeing is that
> > scheduler have a lot of embedded policies that ping-pong and without pivoting
> > to creating mechanism for users to pick their trade-offs, we'll continue to
> > make our life difficult and encourage more to pivot to weird ways to get things
> > done.
> 
> From the testing side I see both halves of this. Good defaults are
> possible: with Chen Yu's recent fixes, the POWER9 stress-ng sem
> regression we reported is down to a few percent in most
> configurations [1]. The trade-off underneath stays workload specific,
> though: on that machine co-locating two threads gains about 5%, while
> two busy threads on one SMT4 core lose about 30%. The kernel can learn
> the topology, but not which tasks actually share data.

Maybe for NUMA this adds some sensible extra default for co-locating. But in
general, I think making any assumptions about co-locating is not a good idea.
But we shall see as this gets wider adoption.

> 
> > Note that I have seen issues where keeping tasks on the same CPU to share L1/L2
> > is beneficial - and I'd love to see cache aware work outside of NUMA systems.
> 
> We have such a case on Intel Sierra Forest (Xeon 6780E, 2 sockets).
> Each socket has 36 modules of 4 E-cores sharing a 4 MiB L2, and one
> 108 MiB L3 for the whole socket. For fork-heavy processes whose
> children fault in memory shared with the parent, the L2 module is the
> boundary that matters, but cache-aware scheduling works at the LLC,
> which spans all 36 modules, so it cannot express it. stress-ng
> --mmapfork reproduces this, and containerized network functions show
> the same pattern:
> 
>   children in one L2 module       561 ns per page fault
>   spread over the socket          757 ns (+35%), 6.12-based kernel
>                                  1310 ns (+134%), 5.14-based kernel
> 
> stress-ng --mmapfork goes from 151 to 206 ops/s when the children
> share a module. Orchestrators hit the same boundary: kubelet's CPU
> manager is being fixed to align CPUs to L2-level cache groups [2].
> 
> A mechanism where userspace tags the tasks that share data, together
> with the level at which they should stay together, covers both cases:
> the sem processes simply stay untagged, and the fork children are
> tagged at L2-module level. Chen Yu's point that many deployments need
> something that works without any configuration still stands, so I see
> the two as complementary: in-kernel heuristics as a conservative
> default, and tags for the workloads that know better. Happy to test
> such tagging on Sierra Forest and POWER9 once there is kernel plumbing
> for it.

The tagging is meant to be automatic via a workload transparent service too.
I have some proposals but need help to plumb the cache aware into the sched qos
interface I proposed. The goal for this service to allow changing the
configuration and restart so you get what you need (at any point of time); you
don't need new kernel/reboots or even restarting or modifying the workloads.
But you need to understand their bottlenecks to setup what they need.

> 
> [1] https://lore.kernel.org/all/CAE4VaGBb_T+cFEcbYWvsZhK1j8Y=P8X1R4r7i1ExYFh8tk19Tg@mail.gmail.com/
> [2] https://github.com/kubernetes/kubernetes/pull/144253
