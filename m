Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046631;
	b=5Od9gzSPfOEXGtHnhKWeNDMa/zpQIVw8qV7zbbWwp6m4Lvd8gfQvHx3V+ROq6TcX7ImT
	 xWNyeO4gC+dqC4PrQqFeuF23BY5IQ3/BifcLuS1y2VoyGkP1CoiV3Fs4vijvf8JExMQbN
	 mfAQzm1qkwCLXTF5qaQYSinb/OXvJx3fiGaqAxP9ro8e9rnQ7xItAL15g/09x2R9S8X9f
	 WIJYueCGOLfsR5pAmMG5fNiun7GJ8QFTqnnufAwKXnmA7nRh+ElP0qs4q7UaSAE41e9U8
	 G/bA5S1BBxwp0rt+BIZHmhN9Vpr9mc3JY3XQoGZLUo7m67bxJBaoiko1YUb7pnAbG5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FFGMKt5K8qD+YFxUW7t2xaLbfaQBJb/xUbifotMXYG4=;
	b=KtYErb6Glc+azNVYGJU6t10ViNTe16h7oCkVCzV4cZX+NbsmWP1cMUV0WtUe6laRDkCB
	 WAF0uqyc6Mf3gNSYVIOawE/EdDdCnKdQi7QtQkGSmHRAZ0+dSIqNUvjGdRxvd9uVzwXJT
	 Eh3biR1x6gHzu7t1vF2xEU6QVn6UlEO+pL5hmtLidqphQQ0tICE9xHmSrWiFP5iqLxSwn
	 FRFpWxUtWD2uOEM8eR4MV9pvd/Hv33YrkbrATRSBEefhfBCSLheEgfLyXBEoBpDdr47vI
	 2cZfA3ncNbc8NliEH30jvUQ6ANP+bg/egVmTgnKfyrS6XvIcjnHYi1jWCDrEEk5AXfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="Oe6B/rYP";
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D23606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=Oe6B/rYP
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71c3e90bf4cso1020611eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797046629; x=1797651429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFGMKt5K8qD+YFxUW7t2xaLbfaQBJb/xUbifotMXYG4=;
        b=Oe6B/rYPkJEA4WKnV8Uhyovi2p/axGO3VxmfMONrnV0e57YesQXMCD2eOgp87JSpzQ
         CqgAzm1USKgAFIAUDIxqRMYy5jisrRcVs5PiMHXhNAkEH6+/oOVBlzTjZ3JM0cAA69bN
         hB0HamubbnwaUhv+8FZI/SfxeeqZYsRR6NAu/2xsK4nrYV26fMxXQlxOk0qTzSQpqQCY
         gHZtI+vv5gYqzRQgiHLovL0np26uwPhVVMMehpN+pS/4putRxfSZWykXyDzK9cqfsVrE
         9nkHTQ4ddsa04ZKEVeZSguvV4k4tkveG/YDoKdhd0+pwN/NrqE0FBvwzDWIu77qvmWx8
         o7eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046629; x=1797651429;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFGMKt5K8qD+YFxUW7t2xaLbfaQBJb/xUbifotMXYG4=;
        b=xiYfmzf3EjIS70zeJksYmOKzhkuZBM3otd8ziCND5ZlLeQF3AGw/7TLrXUSCZ9WtRd
         hhyOymq30PFKWA4iEkRPpTpwGNTFQ7UlRxCE/v0Vh1Cb5Acg3yjRLeSOB2VAcDvdLHaO
         xNhQlXK8IC/grdZpFW/mT2wvSAXwYDtwP3t37LhBPo6aZRsTSn43l+DE407DUCew4WCL
         ajz1YilKl80OZwfAFFXa9eS65lWm/EZaSxoaGINeHnKYvMtAFWkfMy82PzXYLabWZP+Y
         G83SODPwQ7CNRF9ilIpWRFZx7uTTr0nIYDCb3Dh5OM0TU5euA1sVmoBCDI7qyYgeEXHr
         rukw==
X-Forwarded-Encrypted: i=1; AL+hErGcZXnkXF39uLdgjzld2QXZpcLVd03xogYlFihA7DTf2207gba7KeI8C4hLhSFWaOs3YBy37vkW3OK5VkQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DOecCoGX2WPqpgJmbG4M8hCHW/0JM3dag89HRTHhnsfz0UKO0
	CoFCQ+qjd392238d3IFSKmmUu77sFYorOz1qeHw+HoYTH16ovlxINHOpzQwx8hHNNMoaASeub17
	3SDyKDKw=
X-Gm-Gg: AZFdTZd+J4l8U8QOFsxQIPuWDS30CIh24D/CFBK/bt308gzQto0cFNcBt+/cTNqBoa0
	3xxWzePaB8ZWzzOTNxbkxVw+UYL0ZZvLfaBHHmJSRBwcfd1puXFyEcS/2c7WNSlpJceU++00IMS
	t4LBAT5Wwatg9oLNKPSx4a4mFgHcTa7djFBicH0pDgqXfzhKjJNzju/ZkY1LS+Kspk6DkQZJ6N7
	YuT49P84L6IOcdr5K9NRcRlqQ4YPZXYyMqsa2mvnbF8kl0VuA+nDgaEIJacMIA+hPYKVgSAZc0D
	1lNqntLl3IojHYl2BrAZNctDhJa9xdMfIES5TlSg/FwBCQZX/n0xp55ZUl16vri135bzyO2vSlX
	lVWMGAG4lO77Ll/wABRmc5cQDNbq8MLalfd8iMvK14Umwm8YXHlyiYTDEPZjcBbUnSI+xdNnlF9
	UqL90u1yJBxfukgou1qLbbTRKf13r2aaKkqhVa6XxK1IDFh6dkV0OQ4s7e4uj048YlNUhD/aGpS
	4QR0RF5WbWQg+dgbMlbKj3DG5pqLK3R7WaKkrFvpfKIygfuoeNPM+SAc8qmGNzG61bksMGn75c8
	Ibh80LRR8143i5clz/aepMN/qI9gMXdX0A==
X-Received: by 2002:a05:6820:2219:b0:71b:911c:9d67 with SMTP id 006d021491bc7-71c4cf2b315mr3983444eaf.42.1797046628688;
        Fri, 11 Dec 2026 19:37:08 -0800 (PST)
Received: from [172.22.22.234] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm686506eaf.6.2026.12.11.19.37.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 19:37:08 -0800 (PST)
Message-ID: <f218fe1e-8b76-466a-ae46-41b70b08eb9a@riscstar.com>
Date: Fri, 11 Dec 2026 21:37:07 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [tip:irq/drivers 64/66] include/linux/irqdesc.h:82:25: error:
 field 'irq_common_data' has incomplete type
To: kernel test robot <lkp@intel.com>, Daniel Thompson <daniel@riscstar.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 x86@kernel.org, Thomas Gleixner <tglx@kernel.org>
References: <20261212004313.QTsPUaG4-lkp@intel.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261212004313.QTsPUaG4-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 5:50 PM, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq/drivers
> head:   2204e3b351575f9afd192735f7fa7defbe48bf7b
> commit: fb28e33fb45cc12c33753b022f929f2c02eb2d8c [64/66] irqchip: Introduce TC9564 SoC MSIGEN support
> config: s390-randconfig-2200-20261211 (https://download.01.org/0day-ci/archive/20261212/20261212004313.QTsPUaG4-lkp@intel.com/config)
> compiler: s390-linux-gcc (GCC) 8.5.0
> smatch: v0.5.0-9187-g5189e3fb
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212004313.QTsPUaG4-lkp@intel.com/reproduce)

I need to do a COMPILE_TEST build on this.  I'll do that
tomorrow and fix up anything like this that I see.

Sorry about that.
					-Alex

> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261212004313.QTsPUaG4-lkp@intel.com/
> 
> All errors (new ones prefixed by >>):
> 
>     In file included from drivers/irqchip/irq-tc9564-msigen.c:5:
>>> include/linux/irqdesc.h:82:25: error: field 'irq_common_data' has incomplete type
>       struct irq_common_data irq_common_data;
>                              ^~~~~~~~~~~~~~~
>>> include/linux/irqdesc.h:83:19: error: field 'irq_data' has incomplete type
>       struct irq_data  irq_data;
>                        ^~~~~~~~
>     include/linux/irqdesc.h:85:2: error: unknown type name 'irq_flow_handler_t'
>       irq_flow_handler_t handle_irq;
>       ^~~~~~~~~~~~~~~~~~
>     In file included from include/linux/container_of.h:5,
>                      from include/linux/kernel.h:22,
>                      from include/linux/clk.h:13,
>                      from drivers/irqchip/irq-tc9564-msigen.c:3:
>     include/linux/irqdesc.h: In function 'irq_data_to_desc':
>>> include/linux/irqdesc.h:154:26: error: dereferencing pointer to incomplete type 'struct irq_data'
>       return container_of(data->common, struct irq_desc, irq_common_data);
>                               ^~
>     include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
>      #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
>                                                             ^~~~
>     include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
>       static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
>       ^~~~~~~~~~~~~
>     include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
>       static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
>                     ^~~~~~~~~~~
>     include/linux/irqdesc.h:154:9: note: in expansion of macro 'container_of'
>       return container_of(data->common, struct irq_desc, irq_common_data);
>              ^~~~~~~~~~~~
>     include/linux/compiler_types.h:610:27: error: expression in static assertion is not an integer
>      #define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
>                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     include/linux/build_bug.h:80:56: note: in definition of macro '__static_assert'
>      #define __static_assert(expr, msg, ...) _Static_assert(expr, msg)
>                                                             ^~~~
>     include/linux/container_of.h:20:2: note: in expansion of macro 'static_assert'
>       static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
>       ^~~~~~~~~~~~~
>     include/linux/container_of.h:20:16: note: in expansion of macro '__same_type'
>       static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
>                     ^~~~~~~~~~~
>     include/linux/irqdesc.h:154:9: note: in expansion of macro 'container_of'
>       return container_of(data->common, struct irq_desc, irq_common_data);
>              ^~~~~~~~~~~~
>     In file included from drivers/irqchip/irq-tc9564-msigen.c:5:
>     include/linux/irqdesc.h: In function 'generic_handle_irq_desc':
>>> include/linux/irqdesc.h:188:2: error: called object is not a function or function pointer
>       desc->handle_irq(desc);
>       ^~~~
>     include/linux/irqdesc.h: At top level:
>     include/linux/irqdesc.h:224:8: error: unknown type name 'irq_flow_handler_t'; did you mean 'irq_handler_t'?
>             irq_flow_handler_t handler)
>             ^~~~~~~~~~~~~~~~~~
>             irq_handler_t
>     include/linux/irqdesc.h:246:6: error: unknown type name 'irq_flow_handler_t'; did you mean 'irq_handler_t'?
>           irq_flow_handler_t handler, const char *name)
>           ^~~~~~~~~~~~~~~~~~
>           irq_handler_t
>     include/linux/irqdesc.h: In function 'irq_balancing_disabled':
>>> include/linux/irqdesc.h:259:35: error: 'IRQ_NO_BALANCING_MASK' undeclared (first use in this function); did you mean 'IRQF_NOBALANCING'?
>       return irq_check_status_bit(irq, IRQ_NO_BALANCING_MASK);
>                                        ^~~~~~~~~~~~~~~~~~~~~
>                                        IRQF_NOBALANCING
>     include/linux/irqdesc.h:259:35: note: each undeclared identifier is reported only once for each function it appears in
>     include/linux/irqdesc.h: In function 'irq_is_percpu':
>>> include/linux/irqdesc.h:264:35: error: 'IRQ_PER_CPU' undeclared (first use in this function); did you mean 'IRQF_PERCPU'?
>       return irq_check_status_bit(irq, IRQ_PER_CPU);
>                                        ^~~~~~~~~~~
>                                        IRQF_PERCPU
>     include/linux/irqdesc.h: In function 'irq_is_percpu_devid':
>>> include/linux/irqdesc.h:269:35: error: 'IRQ_PER_CPU_DEVID' undeclared (first use in this function); did you mean 'PIDS_PER_CPU_MIN'?
>       return irq_check_status_bit(irq, IRQ_PER_CPU_DEVID);
>                                        ^~~~~~~~~~~~~~~~~
>                                        PIDS_PER_CPU_MIN
> 
> 
> vim +/irq_common_data +82 include/linux/irqdesc.h
> 
> fcc1d0dabdb65c Radu Rendec               2025-11-28   43
> e144710b302525 Thomas Gleixner           2010-10-01   44  /**
> e144710b302525 Thomas Gleixner           2010-10-01   45   * struct irq_desc - interrupt descriptor
> 0d0b4c866bcce6 Jiang Liu                 2015-06-01   46   * @irq_common_data:	per irq and chip data passed down to chip functions
> e144710b302525 Thomas Gleixner           2010-10-01   47   * @kstat_irqs:		irq stats per cpu
> 770767787c2304 Geert Uytterhoeven        2011-04-10   48   * @handle_irq:		highlevel irq-events handler
> e144710b302525 Thomas Gleixner           2010-10-01   49   * @action:		the irq action chain
> 80ebc420ec59a7 Yunfeng Ye                2019-09-18   50   * @status_use_accessors: status information
> dbec07bac614a6 Thomas Gleixner           2011-02-07   51   * @core_internal_state__do_not_mess_with_it: core internal status information
> e144710b302525 Thomas Gleixner           2010-10-01   52   * @depth:		disable-depth, for nested irq_disable() calls
> 0911f124bf5535 Geert Uytterhoeven        2011-04-10   53   * @wake_depth:		enable depth, for multiple irq_set_irq_wake() callers
> 030fc443aef663 Waiman Long               2019-02-12   54   * @tot_count:		stats field for non-percpu irqs
> e144710b302525 Thomas Gleixner           2010-10-01   55   * @last_unhandled:	aging timer for unhandled count
> 0179464391af9a Thomas Gleixner           2026-05-17   56   * @irq_count:		stats field to detect stalled irqs
> e144710b302525 Thomas Gleixner           2010-10-01   57   * @irqs_unhandled:	stats field for spurious unhandled interrupts
> 1e77d0a1ed7417 Thomas Gleixner           2013-03-07   58   * @threads_handled:	stats field for deferred spurious detection of threaded handlers
> a359f757965aaf Ingo Molnar               2021-03-22   59   * @threads_handled_last: comparator field for deferred spurious detection of threaded handlers
> e144710b302525 Thomas Gleixner           2010-10-01   60   * @lock:		locking for SMP
> fcc1d0dabdb65c Radu Rendec               2025-11-28   61   * @redirect:		Facility for redirecting interrupts via irq_work
> 770767787c2304 Geert Uytterhoeven        2011-04-10   62   * @affinity_hint:	hint to user space for preferred irq affinity
> cd7eab44e9946c Ben Hutchings             2011-01-19   63   * @affinity_notify:	context for notification of affinity changes
> e144710b302525 Thomas Gleixner           2010-10-01   64   * @pending_mask:	pending rebalanced interrupts
> b5faba21a6805c Thomas Gleixner           2011-02-23   65   * @threads_oneshot:	bitfield to handle shared oneshot threads
> e144710b302525 Thomas Gleixner           2010-10-01   66   * @threads_active:	number of irqaction threads currently running
> e144710b302525 Thomas Gleixner           2010-10-01   67   * @wait_for_threads:	wait queue for sync_irq to wait for threaded handlers
> cab303be91dc47 Thomas Gleixner           2014-08-28   68   * @nr_actions:		number of installed actions on this descriptor
> cab303be91dc47 Thomas Gleixner           2014-08-28   69   * @no_suspend_depth:	number of irqactions on a irq descriptor with
> cab303be91dc47 Thomas Gleixner           2014-08-28   70   *			IRQF_NO_SUSPEND set
> cab303be91dc47 Thomas Gleixner           2014-08-28   71   * @force_resume_depth:	number of irqactions on a irq descriptor with
> cab303be91dc47 Thomas Gleixner           2014-08-28   72   *			IRQF_FORCE_RESUME set
> 1d9c4745bfb677 Thomas Gleixner           2026-05-17   73   * @refcnt:		Reference count mainly for /proc/interrupts
> 425a5072dcd1bd Thomas Gleixner           2015-12-13   74   * @rcu:		rcu head for delayed free
> ecb3f394c5dba8 Craig Gallek              2016-09-13   75   * @kobj:		kobject used to represent this struct in sysfs
> 9114014cf4e6df Thomas Gleixner           2017-06-29   76   * @request_mutex:	mutex to protect request/free before locking desc->lock
> e144710b302525 Thomas Gleixner           2010-10-01   77   * @dir:		/proc/irq/ procfs entry
> 087cdfb662ae50 Thomas Gleixner           2017-06-20   78   * @debugfs_file:	dentry for the debugfs file
> e144710b302525 Thomas Gleixner           2010-10-01   79   * @name:		flow handler name for /proc/interrupts output
> e144710b302525 Thomas Gleixner           2010-10-01   80   */
> e144710b302525 Thomas Gleixner           2010-10-01   81  struct irq_desc {
> 0d0b4c866bcce6 Jiang Liu                 2015-06-01  @82  	struct irq_common_data	irq_common_data;
> e144710b302525 Thomas Gleixner           2010-10-01  @83  	struct irq_data		irq_data;
> 86d2a2f51fbada Bitao Hu                  2024-04-11   84  	struct irqstat __percpu	*kstat_irqs;
> e144710b302525 Thomas Gleixner           2010-10-01   85  	irq_flow_handler_t	handle_irq;
> e144710b302525 Thomas Gleixner           2010-10-01   86  	struct irqaction	*action;	/* IRQ action list */
> a6967caf00ebbb Thomas Gleixner           2011-02-10   87  	unsigned int		status_use_accessors;
> dbec07bac614a6 Thomas Gleixner           2011-02-07   88  	unsigned int		core_internal_state__do_not_mess_with_it;
> e144710b302525 Thomas Gleixner           2010-10-01   89  	unsigned int		depth;		/* nested irq disables */
> e144710b302525 Thomas Gleixner           2010-10-01   90  	unsigned int		wake_depth;	/* nested wake enables */
> 0179464391af9a Thomas Gleixner           2026-05-17   91  	unsigned long		tot_count;
> e144710b302525 Thomas Gleixner           2010-10-01   92  	unsigned long		last_unhandled;	/* Aging timer for unhandled count */
> 0179464391af9a Thomas Gleixner           2026-05-17   93  	unsigned int		irq_count;	/* For detecting broken IRQs */
> e144710b302525 Thomas Gleixner           2010-10-01   94  	unsigned int		irqs_unhandled;
> 1e77d0a1ed7417 Thomas Gleixner           2013-03-07   95  	atomic_t		threads_handled;
> 1e77d0a1ed7417 Thomas Gleixner           2013-03-07   96  	int			threads_handled_last;
> e144710b302525 Thomas Gleixner           2010-10-01   97  	raw_spinlock_t		lock;
> 31d9d9b6d83030 Marc Zyngier              2011-09-23   98  	struct cpumask		*percpu_enabled;
> e144710b302525 Thomas Gleixner           2010-10-01   99  #ifdef CONFIG_SMP
> fcc1d0dabdb65c Radu Rendec               2025-11-28  100  	struct irq_redirect	redirect;
> e144710b302525 Thomas Gleixner           2010-10-01  101  	const struct cpumask	*affinity_hint;
> cd7eab44e9946c Ben Hutchings             2011-01-19  102  	struct irq_affinity_notify *affinity_notify;
> e144710b302525 Thomas Gleixner           2010-10-01  103  #ifdef CONFIG_GENERIC_PENDING_IRQ
> e144710b302525 Thomas Gleixner           2010-10-01  104  	cpumask_var_t		pending_mask;
> e144710b302525 Thomas Gleixner           2010-10-01  105  #endif
> e144710b302525 Thomas Gleixner           2010-10-01  106  #endif
> b5faba21a6805c Thomas Gleixner           2011-02-23  107  	unsigned long		threads_oneshot;
> e144710b302525 Thomas Gleixner           2010-10-01  108  	atomic_t		threads_active;
> e144710b302525 Thomas Gleixner           2010-10-01  109  	wait_queue_head_t       wait_for_threads;
> cab303be91dc47 Thomas Gleixner           2014-08-28  110  #ifdef CONFIG_PM_SLEEP
> cab303be91dc47 Thomas Gleixner           2014-08-28  111  	unsigned int		nr_actions;
> cab303be91dc47 Thomas Gleixner           2014-08-28  112  	unsigned int		no_suspend_depth;
> 17f480342026e5 Rafael J. Wysocki         2015-02-27  113  	unsigned int		cond_suspend_depth;
> cab303be91dc47 Thomas Gleixner           2014-08-28  114  	unsigned int		force_resume_depth;
> cab303be91dc47 Thomas Gleixner           2014-08-28  115  #endif
> e144710b302525 Thomas Gleixner           2010-10-01  116  #ifdef CONFIG_PROC_FS
> e144710b302525 Thomas Gleixner           2010-10-01  117  	struct proc_dir_entry	*dir;
> 425a5072dcd1bd Thomas Gleixner           2015-12-13  118  #endif
> 087cdfb662ae50 Thomas Gleixner           2017-06-20  119  #ifdef CONFIG_GENERIC_IRQ_DEBUGFS
> 087cdfb662ae50 Thomas Gleixner           2017-06-20  120  	struct dentry		*debugfs_file;
> 07557ccb8c83f3 Thomas Gleixner           2017-09-13  121  	const char		*dev_name;
> 087cdfb662ae50 Thomas Gleixner           2017-06-20  122  #endif
> 1d9c4745bfb677 Thomas Gleixner           2026-05-17  123  	rcuref_t		refcnt;
> 425a5072dcd1bd Thomas Gleixner           2015-12-13  124  #ifdef CONFIG_SPARSE_IRQ
> 425a5072dcd1bd Thomas Gleixner           2015-12-13  125  	struct rcu_head		rcu;
> ecb3f394c5dba8 Craig Gallek              2016-09-13  126  	struct kobject		kobj;
> e144710b302525 Thomas Gleixner           2010-10-01  127  #endif
> 9114014cf4e6df Thomas Gleixner           2017-06-29  128  	struct mutex		request_mutex;
> 293a7a0a165c4f Thomas Gleixner           2012-10-16  129  	int			parent_irq;
> b6873807a7143b Sebastian Andrzej Siewior 2011-07-11  130  	struct module		*owner;
> e144710b302525 Thomas Gleixner           2010-10-01  131  	const char		*name;
> bc06a9e0874239 Shanker Donthineni        2023-05-19  132  #ifdef CONFIG_HARDIRQS_SW_RESEND
> bc06a9e0874239 Shanker Donthineni        2023-05-19  133  	struct hlist_node	resend_node;
> bc06a9e0874239 Shanker Donthineni        2023-05-19  134  #endif
> e144710b302525 Thomas Gleixner           2010-10-01  135  } ____cacheline_internodealigned_in_smp;
> e144710b302525 Thomas Gleixner           2010-10-01  136
> a899418167264c Thomas Gleixner           2015-07-05  137  #ifdef CONFIG_SPARSE_IRQ
> a899418167264c Thomas Gleixner           2015-07-05  138  extern void irq_lock_sparse(void);
> a899418167264c Thomas Gleixner           2015-07-05  139  extern void irq_unlock_sparse(void);
> a899418167264c Thomas Gleixner           2015-07-05  140  #else
> a899418167264c Thomas Gleixner           2015-07-05  141  static inline void irq_lock_sparse(void) { }
> a899418167264c Thomas Gleixner           2015-07-05  142  static inline void irq_unlock_sparse(void) { }
> e144710b302525 Thomas Gleixner           2010-10-01  143  extern struct irq_desc irq_desc[NR_IRQS];
> e144710b302525 Thomas Gleixner           2010-10-01  144  #endif
> e144710b302525 Thomas Gleixner           2010-10-01  145
> 501e2db67fa426 Thomas Gleixner           2020-12-10  146  static inline unsigned int irq_desc_kstat_cpu(struct irq_desc *desc,
> 501e2db67fa426 Thomas Gleixner           2020-12-10  147  					      unsigned int cpu)
> 501e2db67fa426 Thomas Gleixner           2020-12-10  148  {
> 57d12209790d3f Radu Rendec               2026-07-05  149  	return per_cpu(desc->kstat_irqs->cnt, cpu);
> 501e2db67fa426 Thomas Gleixner           2020-12-10  150  }
> 501e2db67fa426 Thomas Gleixner           2020-12-10  151
> 7bbf1dd24b17b9 Jiang Liu                 2015-06-01  152  static inline struct irq_desc *irq_data_to_desc(struct irq_data *data)
> 7bbf1dd24b17b9 Jiang Liu                 2015-06-01  153  {
> 755d119a620497 Thomas Gleixner           2015-09-16 @154  	return container_of(data->common, struct irq_desc, irq_common_data);
> 7bbf1dd24b17b9 Jiang Liu                 2015-06-01  155  }
> 7bbf1dd24b17b9 Jiang Liu                 2015-06-01  156
> 304adf8a8fff97 Jiang Liu                 2015-06-04  157  static inline unsigned int irq_desc_get_irq(struct irq_desc *desc)
> 304adf8a8fff97 Jiang Liu                 2015-06-04  158  {
> 304adf8a8fff97 Jiang Liu                 2015-06-04  159  	return desc->irq_data.irq;
> 304adf8a8fff97 Jiang Liu                 2015-06-04  160  }
> 304adf8a8fff97 Jiang Liu                 2015-06-04  161
> d9936bb3952a08 Thomas Gleixner           2011-03-11  162  static inline struct irq_data *irq_desc_get_irq_data(struct irq_desc *desc)
> d9936bb3952a08 Thomas Gleixner           2011-03-11  163  {
> d9936bb3952a08 Thomas Gleixner           2011-03-11  164  	return &desc->irq_data;
> d9936bb3952a08 Thomas Gleixner           2011-03-11  165  }
> d9936bb3952a08 Thomas Gleixner           2011-03-11  166
> a0cd9ca2b907d7 Thomas Gleixner           2011-02-10  167  static inline struct irq_chip *irq_desc_get_chip(struct irq_desc *desc)
> a0cd9ca2b907d7 Thomas Gleixner           2011-02-10  168  {
> a0cd9ca2b907d7 Thomas Gleixner           2011-02-10  169  	return desc->irq_data.chip;
> a0cd9ca2b907d7 Thomas Gleixner           2011-02-10  170  }
> a0cd9ca2b907d7 Thomas Gleixner           2011-02-10  171
> a0cd9ca2b907d7 Thomas Gleixner           2011-02-10  172  static inline void *irq_desc_get_chip_data(struct irq_desc *desc)
> a0cd9ca2b907d7 Thomas Gleixner           2011-02-10  173  {
> a0cd9ca2b907d7 Thomas Gleixner           2011-02-10  174  	return desc->irq_data.chip_data;
> a0cd9ca2b907d7 Thomas Gleixner           2011-02-10  175  }
> a0cd9ca2b907d7 Thomas Gleixner           2011-02-10  176
> a0cd9ca2b907d7 Thomas Gleixner           2011-02-10  177  static inline void *irq_desc_get_handler_data(struct irq_desc *desc)
> a0cd9ca2b907d7 Thomas Gleixner           2011-02-10  178  {
> af7080e040d223 Jiang Liu                 2015-06-01  179  	return desc->irq_common_data.handler_data;
> a0cd9ca2b907d7 Thomas Gleixner           2011-02-10  180  }
> a0cd9ca2b907d7 Thomas Gleixner           2011-02-10  181
> e144710b302525 Thomas Gleixner           2010-10-01  182  /*
> e144710b302525 Thomas Gleixner           2010-10-01  183   * Architectures call this to let the generic IRQ layer
> 6584d84c3e504c Huang Shijie              2015-09-01  184   * handle an interrupt.
> e144710b302525 Thomas Gleixner           2010-10-01  185   */
> bd0b9ac405e179 Thomas Gleixner           2015-09-14  186  static inline void generic_handle_irq_desc(struct irq_desc *desc)
> e144710b302525 Thomas Gleixner           2010-10-01  187  {
> bd0b9ac405e179 Thomas Gleixner           2015-09-14 @188  	desc->handle_irq(desc);
> e144710b302525 Thomas Gleixner           2010-10-01  189  }
> e144710b302525 Thomas Gleixner           2010-10-01  190
> a3016b26ee6ee1 Marc Zyngier              2021-05-04  191  int handle_irq_desc(struct irq_desc *desc);
> fe12bc2c996d3e Thomas Gleixner           2011-05-18  192  int generic_handle_irq(unsigned int irq);
> 509853f9e1e7b1 Sebastian Andrzej Siewior 2022-02-11  193  int generic_handle_irq_safe(unsigned int irq);
> e144710b302525 Thomas Gleixner           2010-10-01  194
> e1c054918c6c7a Marc Zyngier              2021-05-12  195  #ifdef CONFIG_IRQ_DOMAIN
> 76ba59f8366f2d Marc Zyngier              2014-08-26  196  /*
> 76ba59f8366f2d Marc Zyngier              2014-08-26  197   * Convert a HW interrupt number to a logical one using a IRQ domain,
> 76ba59f8366f2d Marc Zyngier              2014-08-26  198   * and handle the result interrupt number. Return -EINVAL if
> 9626d18a20e166 Marc Zyngier              2021-05-04  199   * conversion failed.
> 76ba59f8366f2d Marc Zyngier              2014-08-26  200   */
> 455a65260f526c Tobias Schumacher         2025-12-04  201  int generic_handle_domain_irq(struct irq_domain *domain, irq_hw_number_t hwirq);
> 455a65260f526c Tobias Schumacher         2025-12-04  202  int generic_handle_domain_irq_safe(struct irq_domain *domain, irq_hw_number_t hwirq);
> 455a65260f526c Tobias Schumacher         2025-12-04  203  int generic_handle_domain_nmi(struct irq_domain *domain, irq_hw_number_t hwirq);
> fcc1d0dabdb65c Radu Rendec               2025-11-28  204  bool generic_handle_demux_domain_irq(struct irq_domain *domain, irq_hw_number_t hwirq);
> 76ba59f8366f2d Marc Zyngier              2014-08-26  205  #endif
> 76ba59f8366f2d Marc Zyngier              2014-08-26  206
> e144710b302525 Thomas Gleixner           2010-10-01  207  /* Test to see if a driver has successfully requested an irq */
> f61ae4fb66a4f7 Thomas Gleixner           2015-08-02  208  static inline int irq_desc_has_action(struct irq_desc *desc)
> e144710b302525 Thomas Gleixner           2010-10-01  209  {
> a313357e704f26 Thomas Gleixner           2020-12-10  210  	return desc && desc->action != NULL;
> f61ae4fb66a4f7 Thomas Gleixner           2015-08-02  211  }
> f61ae4fb66a4f7 Thomas Gleixner           2015-08-02  212
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  213  /**
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  214   * irq_set_handler_locked - Set irq handler from a locked region
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  215   * @data:	Pointer to the irq_data structure which identifies the irq
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  216   * @handler:	Flow control handler function for this interrupt
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  217   *
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  218   * Sets the handler in the irq descriptor associated to @data.
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  219   *
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  220   * Must be called with irq_desc locked and valid parameters. Typical
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  221   * call site is the irq_set_type() callback.
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  222   */
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  223  static inline void irq_set_handler_locked(struct irq_data *data,
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  224  					  irq_flow_handler_t handler)
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  225  {
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  226  	struct irq_desc *desc = irq_data_to_desc(data);
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  227
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  228  	desc->handle_irq = handler;
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  229  }
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  230
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  231  /**
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  232   * irq_set_chip_handler_name_locked - Set chip, handler and name from a locked region
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  233   * @data:	Pointer to the irq_data structure for which the chip is set
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  234   * @chip:	Pointer to the new irq chip
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  235   * @handler:	Flow control handler function for this interrupt
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  236   * @name:	Name of the interrupt
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  237   *
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  238   * Replace the irq chip at the proper hierarchy level in @data and
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  239   * sets the handler and name in the associated irq descriptor.
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  240   *
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  241   * Must be called with irq_desc locked and valid parameters.
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  242   */
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  243  static inline void
> ef6e5d61eb7a0a Michael Walle             2022-07-06  244  irq_set_chip_handler_name_locked(struct irq_data *data,
> ef6e5d61eb7a0a Michael Walle             2022-07-06  245  				 const struct irq_chip *chip,
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  246  				 irq_flow_handler_t handler, const char *name)
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  247  {
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  248  	struct irq_desc *desc = irq_data_to_desc(data);
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  249
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  250  	desc->handle_irq = handler;
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  251  	desc->name = name;
> ef6e5d61eb7a0a Michael Walle             2022-07-06  252  	data->chip = (struct irq_chip *)chip;
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  253  }
> bbc9d21fc0071c Thomas Gleixner           2015-06-23  254
> fdd029630434b4 Thomas Gleixner           2020-12-10  255  bool irq_check_status_bit(unsigned int irq, unsigned int bitmask);
> fdd029630434b4 Thomas Gleixner           2020-12-10  256
> 4ce413d1840b25 Will Deacon               2017-12-01  257  static inline bool irq_balancing_disabled(unsigned int irq)
> e144710b302525 Thomas Gleixner           2010-10-01  258  {
> fdd029630434b4 Thomas Gleixner           2020-12-10 @259  	return irq_check_status_bit(irq, IRQ_NO_BALANCING_MASK);
> e144710b302525 Thomas Gleixner           2010-10-01  260  }
> 781295762defc7 Thomas Gleixner           2011-02-10  261
> 4ce413d1840b25 Will Deacon               2017-12-01  262  static inline bool irq_is_percpu(unsigned int irq)
> 7f4a8e7b1943c1 Vinayak Kale              2013-12-04  263  {
> fdd029630434b4 Thomas Gleixner           2020-12-10 @264  	return irq_check_status_bit(irq, IRQ_PER_CPU);
> 7f4a8e7b1943c1 Vinayak Kale              2013-12-04  265  }
> 7f4a8e7b1943c1 Vinayak Kale              2013-12-04  266
> 4ce413d1840b25 Will Deacon               2017-12-01  267  static inline bool irq_is_percpu_devid(unsigned int irq)
> 08395c7f4d9f58 Julien Thierry            2017-10-13  268  {
> fdd029630434b4 Thomas Gleixner           2020-12-10 @269  	return irq_check_status_bit(irq, IRQ_PER_CPU_DEVID);
> 08395c7f4d9f58 Julien Thierry            2017-10-13  270  }
> 08395c7f4d9f58 Julien Thierry            2017-10-13  271
> 
> :::::: The code at line 82 was first introduced by commit
> :::::: 0d0b4c866bcce647f40d73efe5e90aeeb079050a genirq: Introduce struct irq_common_data to host shared irq data
> 
> :::::: TO: Jiang Liu <jiang.liu@linux.intel.com>
> :::::: CC: Thomas Gleixner <tglx@linutronix.de>
> 

