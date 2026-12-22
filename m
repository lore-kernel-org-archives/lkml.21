Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946404;
	b=YpGjZr/mrf//cVwpum4Hpr0pNaEF06eru07KfZ3hZCVcSWI5B/jLf+Hpu8WMevHYuYUY
	 82Ajl5U/gzmi/XvdOH3QWDMftToUUaUSAl1DTnebm35jPcn5T5rv8d+xOTBZvwQMGYx4u
	 GxfgbERDp2bwbeEIn3dXrR5wEZ6tCZXUK1Hmi/yhSqLmdgUwb2SK2bR/OtpxzEcpDHI4b
	 8s9APtxNVCThYr54sNBnxh9w6ph1S8raRYWgDjBGKMvUvou0MyFpnmXTCem2xGA860iTf
	 4vbvRuZ7yLsnRiM8/QHlbIr8wQAdjMuVPVPHO2pT2SrvOO5NxFuLUvgAOScsmgXurCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O/9hUUjHUCCzWnXwcE2qYlSUf2rpz4kESVuGDp4FP7Q=;
	b=UEhfivC+ODMIu38oLkskjfo/uopwyQ7I56rXE89IO0sz4Nj41DIwJtM+ck0l+VCio6kP
	 3uXxErRMdGgpLohEFkqa4aURnm1WQQh2GwF9tRaCyAeHUUvi0hYNSgCuNXHkKeNa1ycf4
	 S+zHEgmYaR5TaylFgKcpEH9ptHqLS4J+wouN4LteGsAUB68NnLL4F1GU3V1CtdxislKmf
	 yESyOwsDzSndnQdec9vAnrCM9wZUa3ZZIffqol1xnxNQ/9Nd1wlPOLIz4cAhobmk/Sw8f
	 4p8RM/BQoZKkk/ZTPSIpdoou8sa72C0N/aL0KOMY93SNY4LNlwPMBASvAlpY5zeR7FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiMHHIT8;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2167606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2167606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiMHHIT8
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso412269a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797946403; x=1798551203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/9hUUjHUCCzWnXwcE2qYlSUf2rpz4kESVuGDp4FP7Q=;
        b=BiMHHIT8+6FRKerpyg8ZlYywi5/B76Y5PPfVissX/umjgkFh2V1InNYsUNpSxYAHJ1
         r9BB1aR0G6GqzIf83H8X2zQ5sic/Ktg1QrQVieiAE8+mIhxGQu83+qRiK+hBNurYPyra
         aqjYdwuH4OA4pjoegRcxmoe+oXlupjrQ/MbS+tyYwjZxaAPb8q86oRH/I0B1gIVMFj8G
         /r9EL95BeLzvfASkSTKbueUxia0e9efqb0NLyrk6WnlmYfnTB63E6BlbZSdrnVfeSjHS
         UoQ0gwub5A6If6Gj3Y/C1a+BVV7n0i2RvdX+TdKaS4BZ9fwejG+RBAA3X5qeWdXcBAH7
         uwUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946403; x=1798551203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/9hUUjHUCCzWnXwcE2qYlSUf2rpz4kESVuGDp4FP7Q=;
        b=GX+LYrbWaUDaTiT7jqWna+J9bL6o7ERLDqAkB24gHlrGImF2QDQWGDIkjtQ/x9doX4
         IuJbNC0aCStLoJ7FyRSFNlBYoEFgWUmSkGKCfSMFB790NI2eUWEYs7A6fkuLwfMpNSpW
         dQVYjyCdGGOTDuEANnwmJtTPhnO3VZ/ponSFENlojwG52ZCNZFsovbHKB80EDFJ6iPon
         qh9LSEGHcuG+SOp69vpsZPVfqkCnXmqc22KykiRWmWWdLUNSR/O9IwSSq6cl0gi4MR4H
         gPEY9sAIcx5k1u3Vjf1IagX0WMzzIhKzpeBJigwn8iwCQRRUDKfli6oEYR/jHvCKXAJZ
         eBIg==
X-Forwarded-Encrypted: i=1; AL+hErEws4KAqpdmTqRb6t5GS2jYEzksIWqYythrvjhVtrYi0q/9uVEVmIhLA5v8k+JN8YeL+8D8AhQzw2U2Luo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjEQu+bTFcNJzToqoIifxEPxmrVvI9se73oIuDcTDbr3t+XUa0
	h77Ci2PuLK+3iVATkWFkESBzktSvNgzbNWB5qzZ5Iag3hT795U4/Dxbl
X-Gm-Gg: AZFdTZc5hSXWeJ0PCoqJQJxlpEbzATjUAMLWFaHpZC3zME+El3d5u0Byd2tIRnB3K4Q
	x6dd5HKsh8RIxmeb2F6hFDKyZDFbG3SZpZv/I5FLlvRHcN+S//r69j2HBSnIbyTRo1oi0Q1tgLZ
	Ugh9obKmOcYhf46qqQHxkmg1ER25I3v5WLuzuR1XNYaMD8dM5YptgUE4sr5QnBCOzdfm05bQyRp
	pyf4oPodhBe4Wd5meq+JaXuo0ER70a4g5+xHVkRqFiRYuWdohYrhbcVRzMTKKBflVIAAlDLKwoy
	CrEXH5iOWLQ8U/v/vk0Wr/IsHqFP9M5CrWMkZS8IMz3Bwi4JXPo86BsNtRVQoAmTiexWE+D+3oT
	O+2+yF3HVxMqAMpVxCzpH50B40B8dUxQUBdNFUfHYwnHxq0Ay0qbhaRVi4io5Ec6pe4plEwyJT0
	KVRqvNEVZnYtFjrxN9fhrpKJIJZhq2z0CTe2d6erVIHzC/m7WZNDZwJ5COfRG44+KyJJonKff+t
	O2o8MNMnLzVTLcYs7M0ZiLKpHn7lztakXXud1mlXeuu0OEWAVPZaGVKh3bLgGRdkVvrva4kwJT9
	j28KYmNlNZBTO3WIbkxNaAm7ElRwZcNKY3S4DElFUidyNnlK4wRvGZV/xZ9x8IS+EF6tDjs+ovH
	/n0aISHiVt3Zaw6ojCHXodpo2nVuoGOBGQS7aszJamd10U/9xWOexkts3L3iDFd3tYvHyHlfGm3
	0htRiPWXmj6Ub0czEnJRsoGX2CfzYvfAK1wPHt3QA=
X-Received: by 2002:a17:90b:3b8f:b0:3b5:dd3e:92a3 with SMTP id 98e67ed59e1d1-3bbbbbd1f99mr1900233a91.67.1797946402698;
        Tue, 22 Dec 2026 05:33:22 -0800 (PST)
Received: from gmail.com (61-228-86-194.dynamic-ip.hinet.net. [61.228.86.194])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm18453235a91.2.2026.12.22.05.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:33:22 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Zhouyi Zhou <zhouzhouyi@gmail.com>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	Masami Hiramatsu <mhiramat@kernel.org>,
	lance@osuosl.org,
	rcu@vger.kernel.org,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Prevent Tasks RCU stalls during trace event updates
Date: Tue, 22 Dec 2026 21:33:07 +0800
Message-ID: <20261222133308.2162799-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218021005.3859623-1-zhouzhouyi@gmail.com>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 18 Dec 2026 02:10:05 +0000 Zhouyi Zhou <zhouzhouyi@gmail.com> wrote:

> While running RCU torture.sh (QEMU without -enable-kvm) on PowerPC VM
> at Oregon State University's Open Source Lab, I observed a Tasks RCU
> stall. The kernel under test had KASAN and full preemption enabled.
> 
>   tools/testing/selftests/rcutorture/res/2026.11.25-01.47.53-torture/results-rcutorture-kasan/TREE01/console.log:
>   [   33.880621][   T85] INFO: rcu_tasks detected stalls on tasks:
>   [   33.884442][   T85] 000000000305f20d: .. nvcsw: 2/2 holdout: 1 idle_cpu: -1/0
>   [   33.888292][   T85] task:kworker/u34:1   state:R  running task     stack:26784 pid:91    tgid:91    ppid:2      task_flags:0x4208060 flags:0x00000000
>   [   33.898029][   T85] Workqueue: trace_init_wq eval_map_work_func
>   [   33.903505][   T85] Call Trace:
>   [   33.905300][   T85] [c000000007ca75c0] [c00000000031c7ac] nohz_balance_exit_idle+0x58/0x1e0 (unreliable)
>   [   33.908446][   T85] [c000000007ca7610] [c0000000002aea3c] wq_worker_tick+0xac/0x418
>   [   33.913225][   T85] [c000000007ca7690] [0000000000000000] 0x0
> 
> The eval map worker can spend several minutes walking the event list
> in trace_event_update_all(). With CONFIG_PREEMPTION=y, cond_resched()
> does not schedule. Preempting the worker does not count as a Tasks
> RCU quiescent state, so a grace period can wait for the worker to
> finish the entire list.
> 

Thanks Zhouyi.

> Use cond_resched_tasks_rcu_qs() after processing each event to report
> a Tasks RCU quiescent state even when the worker does not voluntarily
> switch out. 
> 

This looks familiar! ;-)

I just ran into a similar Tasks RCU stall while testing long bursts
of expedited waits in rcutorture on x86 KVM. The writer was getting
preempted in do_rtws_sync(), but Tasks RCU still listed it as a
holdout.

I ended up making the same change in the writer loop, and the Tasks
RCU stall went away in my tests.

> Tested on PPC VM of the Open Source Lab
> of Oregon State University.
> 
> Signed-off-by: Zhouyi Zhou <zhouzhouyi@gmail.com>
> ---
>  kernel/trace/trace_events.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 49d135bc2fbf..876d40f86064 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -3770,7 +3770,7 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
>  		/* If not updated yet, update field for sanitizing. */
>  		if (!updated)
>  			update_event_fields(call, NULL);
> -		cond_resched();
> +		cond_resched_tasks_rcu_qs();

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>

Thanks,
Kunwu

>  	}
>  	up_write(&trace_event_sem);
>  	mutex_unlock(&event_mutex);
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> 

