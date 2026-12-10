Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896544;
	b=E2MtLjM++A37OrCxU+S3+jQHNC6ZF6O4e4ErwjtPO43LAQGqq4Xc/uuzNuaXAVB+H9N/
	 bKmTG4dCiu9OC+yo3etTR46LK6F/YCNS5MEuUvyBtpZQRqIh7RjRbUmZincfCLorhTxuI
	 jgq97SAS+q8GJqNvrVIwfeLiLTU97ta9laxWsTiMkuChLczTUV4X2wNEfuNydHnawaN/4
	 D/H8ih34W/PIEqczCwk1DSZodD5sZT0uJhOe7mzlNSKNo7YPkAlRV7ky7mNKFThWSJVvc
	 EL7WNnT0WPSI2tER1IilH0uHk9a6sp6HjANbepscU/dplw+z/0MCcYdFQrYuJuGfhww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896544;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bt8bxz8O2Zkoi6G5HKHz8wNGG8RJIfvQYCqlrChm+zA=;
	b=MvTg4b+iFq+UY5XFfpUeJbuzdyuKJRLlAdhzxyXwmyfJagqjvwQZzRsPKt9VGYPwLl2k
	 hzln7TZ5QvlCJ7fSyk+vCShav1TQzCvZ4CLJQaafJlppjgll69EkNx6Mtd6zUIQGer5MR
	 7rGOeAVICbK+Y8HwnA5slE/KW2u/w5CGVbqlWSthvKm/VGWILDQuWfDoC+0ouPJNk1EX3
	 QJRhf5CYfu/Yulgsg9pRGZi/+H1zKxvzlCq7GdKLaR0Dzfjo5SHBiHOfJX822KWQKUflo
	 9LWCCxkIHT7aWRcLBMWUPUvwIPwoKoBg8uEq3EjnIfe/daczTHMcxa9H9zgUt1DYHuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iyTCzunb;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD826606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD826606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iyTCzunb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=bt8bxz8O2Zkoi6G5HKHz8wNGG8RJIfvQYCqlrChm+zA=; b=iyTCzunbH6uXlsiaFO2/Q4M60J
	Seegw5j3LFaN66ZESIsjRLNSeitXumpEKq0UOZNnIF9AQGrhb6jQLRJH95S3YhLk13kcqc2Wg8vjI
	wk53ZrKmWxlfPWXOr8NBt0D6xzc5K13pc8S+tP9MczTMYhtMb7rFtt2DA/JaIi/VCpgkr6ph+lxbz
	eND6aip1vcWEtOG6pe1wKijhua5qpHMu0DvTPL1/7fMtycMmxSWaVYtvbNfmr3pnvczVAyOUqc1Em
	03gNLxSxCzcELCKqeHUmLCo0dvpqn9xoWQoLSwBDs0IeEj6M6J96NgFEUBq0QRu3/BGR74MaaVKZ7
	4pvzbD9Q==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbas5-00000001VC3-2ZsD;
	Thu, 10 Dec 2026 09:55:29 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 26A23300385; Thu, 10 Dec 2026 10:55:28 +0100 (CET)
Date: Thu, 10 Dec 2026 10:55:28 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: John Stultz <jstultz@google.com>
Cc: LKML <linux-kernel@vger.kernel.org>,
	Yu-Ting Tseng <yutingtseng@google.com>,
	Ingo Molnar <mingo@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Suleiman Souhlal <suleiman@google.com>,
	Andrea Righi <arighi@nvidia.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Metin Kaya <Metin.Kaya@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Zimuzo Ezeozue <zezeozue@google.com>,
	Waiman Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Qais Yousef <qyousef@layalina.io>,
	Xuewen Yan <xuewen.yan94@gmail.com>,
	kuyo chang <kuyo.chang@mediatek.com>, hupu <hupu.gm@gmail.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>,
	Hui Su <sh_def@163.com>,
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>,
	kernel-team@android.com
Subject: Re: [PATCH v34 08/14] sched/proxy: Invoke migrate_task_rq() on
 proxy-migration
Message-ID: <20261210095528.GD2668804@noisy.programming.kicks-ass.net>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-9-jstultz@google.com>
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
In-Reply-To: <20261202035248.1210026-9-jstultz@google.com>

On Wed, Dec 02, 2026 at 03:52:36AM +0000, John Stultz wrote:
> From: Yu-Ting Tseng <yutingtseng@google.com>
> 
> Currently, proxy_set_task_cpu() calls __set_task_cpu(p, cpu)
> directly without calling p->sched_class->migrate_task_rq(p, cpu).
> 
> But when proxy_migrate_task() or do_activate_blocked_waiter()
> moves a blocked fair donor from src_rq to target_rq,
> p->se.avg.last_update_time remains non-zero, so
> activate_task(target_rq, p) skips attach_entity_load_avg().
> 
> When p subsequently wakes and return-migrates via
> set_task_cpu(), remove_entity_load_avg() subtracts p's
> never-attached load_avg/util_avg from target_rq, driving
> target_rq's root cfs_rq util toward zero and distorting
> cpufreq/EAS CPU selection.
> 
> So split out a __do_migrate_task_rq() helper from
> set_task_cpu(), and then re-use it in proxy_set_task_cpu().

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 6a9fec7a26f67..863f4e3a2051f 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -3444,6 +3444,16 @@ void relax_compatible_cpus_allowed_ptr(struct task_struct *p)
>  
>  #ifdef CONFIG_SMP
>  
> +static void __do_migrate_task_rq(struct task_struct *p, unsigned int new_cpu)
> +{
> +	if (task_cpu(p) != new_cpu) {
> +		if (p->sched_class->migrate_task_rq)
> +			p->sched_class->migrate_task_rq(p, new_cpu);
> +		p->se.nr_migrations++;
> +		perf_event_task_migrate(p);
> +	}
> +}

Yeah, I'm not sure we want to record these proxy moves as migrations.
They really are not; the task isn't actually running there, just
donating some of its time.

Lets simply do it like so:

--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6938,6 +6938,8 @@ static inline void proxy_set_task_cpu(st
 	 * was previously runnable.
 	 */
 	wake_cpu = p->wake_cpu;
+	if (p->sched_class->migrate_task_rq)
+		p->sched_class->migrate_task_rq(p, new_cpu);
 	__set_task_cpu(p, cpu);
 	p->wake_cpu = wake_cpu;
 }
