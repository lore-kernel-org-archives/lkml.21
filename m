Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265896;
	b=OqSuJjzJ8hCNYeKJiOgncmJLrDBp9jTf0kafY6rnw/yNWtZ6Qfjp9WV7v5fjkBgnHqD3
	 HkEsI0ZKh2+Fu5Jz8yFdaOFJ5jByzFu4AOfPpKmGI2xmAYm4rxFaBCfm/YkWjZBh5bFs6
	 sImVcZ/565PNqCD8oj0gXEFfZlMl3pNAdrD9XjAkP8YmH6yRb6FTn2R6Bd2CyffK4bqqj
	 8CZHwyf2hZhupNBVuN6KkVRV0T5RfO0BV000IMBsM6W1QyPJqoaL8gxc0RoTss9f103Eq
	 DbWoIDYw1XNr0nZ4njVmx7/9D68lZ+ZaUpeMzMdXBOkbJvJh6iHY3worvfbd035xWgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1oC8HbO3GCeSgX+LCkvqYTcD4or/WnuH4a9Rh+7GvyI=;
	b=L3QqUKYwEsF1cEaScv6LuPLcuBsd0cK1OS7PP35d5628O+vIEP9KkxyivB87L0Y1byHh
	 cajHK0f9CJXeTciCjfEmh5RBMyb3do60nSYidsPPsD9VxHsIBFCESZr43cAtd4beDTVF/
	 T7kCQcfRkBipAakMYKcPD9awTO3i1EPyjhtGjHOZ0QRJ9eSBMUwRUmuAQt2J4GxONDJw8
	 HK4Slpd5bTnABGs9kgApYqm82p/DL15u6Xf69W8s0UFnl/TFiiVr+1X41Wb4xujoaTHrH
	 RtlBPrVbptd95gXymBzk0Tk/X1t5OR2EQ8z+KuogRg/ZIkas1DjrudreQAodTQb4Ltg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=ujji+UWy;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7338606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7338606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=ujji+UWy
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4d543b6b6so22839007b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1797265895; x=1797870695; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1oC8HbO3GCeSgX+LCkvqYTcD4or/WnuH4a9Rh+7GvyI=;
        b=ujji+UWytOSxzomNJ3GG5yCnP5YXMl0vf8pyiWs/0gsefHlgF1uN26SAPOahO0uxI3
         Ir1yKTNFxdTcnBgtLaTRFzvp1q25I6c678ILouoKzisgEMHwDMUf/ILiX/yDKvnYHGTH
         ZUzCEd+/RyQWupZHKATJesKAnPK8OZ4L44kgiYnI0Dsa/brdkQ2syn+oiysmrKDnpneH
         EiTmiNFFtqoptWfmGIzkbzxXTTfMlz1ji0tlDNBPRlCgloish0sMN6BGE/Yp6g9qjvmp
         4b86Zu3a2c2DPujbURVvlsUJ9ZNpXhQ30VhiwMqiLhVC7K2V8mglMjLVk19zNVft1Rnm
         qhmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265895; x=1797870695;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1oC8HbO3GCeSgX+LCkvqYTcD4or/WnuH4a9Rh+7GvyI=;
        b=L1GhXWHQVX0d9o/lenSGlxQclBQcCEor30e19HjIoLHyRM2O63RjGTbBE2fAv468wX
         q0dsifSROcWRDZmVBci54uaUdEZ8gPMRRRWx+cav0G5a+F3A8qJELhdBvWC3Pw4kUEq5
         gZGu+AHIuAvIb+/MEwCH5sgb34EJoNzRm1tKMhx7stq5haU6/PnnnRoJIT+UOvtL0Zca
         kr4vUNgIj3Ham26JHNmHeIY87I7tv9h7QJZgvoC5iG9Z29OPJ7NtFIUwMt84Quv3pv4L
         Gu/gFjwTjMfP7OGR+8laa8oMofXHF3WTXmi6WZgsonOEfX2u8fvGb/PewNX1C8DJXkGw
         8nkQ==
X-Forwarded-Encrypted: i=1; AL+hErEQ3Maa8/KX64XBw9cw9bnKaTAOH1eZnAt9c7bswgHofKUpMDmpB8K+l/pOKHxY7BtxWN010lbQFVCCa7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGq88ZXl89Wh2J+ZSp77a/eNk4/zUZcod5nzPbTCsYa0FRC+RuN
	qpk7mEoUMNjQwhDkP2Y5a4L6m81FpN3M0uF/gsRjOebzkSmhhIpC4fVx1pZsbXOMg0M=
X-Gm-Gg: AZFdTZdFzoN0tsIAfkYm6cRhaIpm1SII0Gc39+hP5ZTiR5SRGhA+MOVQqQEupMx0B+9
	pXTNW1GaHND7N+MJ4G3e5Zc5e0mQrHEZOBHUg8htR8hv0WzCSw2dt8sCbyzd/iOcFniQBi2V5pX
	hod+1LF+dCQDS7LmPcYSL1GXMko6m6qhT8DCTaQJAaFFsirfKC3rNYq0sgRcPPC8iWILV1ps1UD
	M0Jg1QDjz7xfzPiPUFUDTvtV710a8zE+BS+Lbn+htZ89zn4k6rK+0xBwACk3JRXNiafq3+99++Q
	5WXheXwI/3ehJfebGZiADzGEzb9elSjb3wDHS6Jxd0Fnrv0JJxHsmiLaQOYgqRrOOhvhRyewIvV
	0hN7Hmepv7aHkAZIKIa34Tun/ptIiDbaBdhQYVNOhDSYgefz8OQtKIZFr3w9eaQJQ0qzjS9XUCt
	B2VpKN3axLM293sd44BNh6YzXP855x04cea2mg1gB/WolnJmpYBqO3Uvsh9nEi2O9DfPiw4EHId
	RUuOohPALNCV1JYmCaLHfyrZgS4ijfAyBAoi4LvZu/4Kb7/s6KoEDUzQV9faAX07KVnoBkXb++G
	kCW8obeo9eE3kiUlCMyG6QW80hsxE6fjBt3BBft6s/zP0uWz
X-Received: by 2002:a05:690c:d8a:b0:8b4:d1d3:36b1 with SMTP id 00721157ae682-8b77732eea0mr29006947b3.3.1797265894352;
        Mon, 14 Dec 2026 08:31:34 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b82c5b1sm27050797b3.24.2026.12.14.08.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:31:33 -0800 (PST)
Date: Mon, 14 Dec 2026 11:31:30 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: Chris Down <chris@chrisdown.name>
Cc: Suren Baghdasaryan <surenb@google.com>, Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org, Usama Arif <usama.arif@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH 3/3] sched/psi: Inline psi_group_change()
Message-ID: <ayAZ4uNpKZVXLpJE@cmpxchg.org>
References: <cover.1797236338.git.chris@chrisdown.name>
 <f5ba3a23fceb81df08a3fad2db5ab987cfd96e48.1797236338.git.chris@chrisdown.name>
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
In-Reply-To: <f5ba3a23fceb81df08a3fad2db5ab987cfd96e48.1797236338.git.chris@chrisdown.name>

On Mon, Dec 14, 2026 at 08:20:47AM +0000, Chris Down wrote:
> psi_task_change() and psi_task_switch() call psi_group_change() for each
> level of the hierarchy affected by a task state change.
> 
> Force psi_group_change() inline so GCC can specialise it for each
> caller. For example, when psi_task_switch() sets TSK_ONCPU for the
> incoming task, the clear and set masks are known at compile time and GCC
> can eliminate both loops over their bits.
> 
> GCC keeps the helper out of line with a plain inline because it is
> relatively large and has five call sites. This is called pretty
> frequently, so small savings here add up a lot.
> 
> This costs about 1.3k of text. From bloat-o-meter on
> kernel/sched/build_utility.o on x86_64 with GCC 16.2.1, without the
> string constants which only moved:
> 
>     Function                                     old     new   delta
>     psi_task_switch                              730    1707    +977
>     psi_task_change                              256     760    +504
>     psi_cgroup_restart                           283     567    +284
>     test_states                                    -     201    +201
>     psi_task_switch.cold                           -     171    +171
>     psi_task_change.cold                           -      82     +82
>     psi_trigger_destroy                          585     601     +16
>     prepare_to_wait_event                        355     339     -16
>     collect_percpu_times                         980     948     -32
>     psi_group_change.cold                         88       -     -88
>     psi_group_change                             727       -    -727
>     Total: Before=164409, After=165766, chg +0.83%
> 
> With clang 23.1.5 the same three functions grow by about 2.0k.
> 
> On my i9-14900HX with both tasks pinned to one CPU, each in a cgroup
> five levels deep, the median went from 1864 ns to 1815 ns for "perf
> bench sched pipe -l 500000 -G <cgroup>,<cgroup>".
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Hrmm. I'd be worried about i$ pressure on workloads with a more
realistic text segment.

Would you be able to test this on, say, a web service?
