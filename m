Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798013901;
	b=SrVt1KK5WOaPlx2Lle5+VGoGb2YmDIb7Ddm+W4i7YfO7QmntOhoN9Nk6/tW/Rzauk0He
	 xnShF+grf9t+PJE4GjYMFwwltdqUdMG3VhSIN2AKlYsOOQMEE2HHy7b3Xl9JaKOrgXMkZ
	 FdcsnwPC34Q3MMA/XdTTDUWcAfQfikdqq2qud5Pg1sRwwTmBlTC4PdXLklEh2ucCoWVyL
	 DQ6FrKsWhQTZxfcTkxYIguPaIHWXz5nLIYm1jaRJUU3L39GSMsyoSel58Iivgs1T+FR3v
	 eKlqd6Wyp5u72QLnrfwfgrFQbpv1jprxrWRRW/xKez4zbYkTUCztc4Ieba6OroCXHBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eIBydyE5PxNyVXCwr9NieBDOkK3Ys45OMyrci45iPiY=;
	b=tiOWkFhVqt1dbqf/pB7qZiiEmUHshlTy1vvXZCFoiCtmjeV3zjdO2egf120H+iVGBbp5
	 i9ExLn0IIEOOmYRO6NXPpzrlm30TuWjD2dG8XnAgKI/RooF2eHQhlK80CWegD4NHJE4ag
	 ZeLGwc70BKY5SNVoaaxMbvSQa7Hra8nHS2PLPlz18A42V5nFbLWuJO8GDVY7illULhsNt
	 FD0L/gJvnoeCU0LR0i/mamiTMIbUcINdfWF/8aqJ8plLst9IxALrJalrEgMyfJmj6XjAs
	 CrF5wcQPRVqfL0HTPRGzCuts96GOqFI7CZlYGdGsv1+BXU3dhjt1RZFJhwHYEYDTzIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0gPGaDm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DD1606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38DD1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0gPGaDm
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so13023265e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:18:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798013899; cv=none;
        d=google.com; s=arc-20260327;
        b=mL+QzeF/EQmvvM1LQwE2Hpmi4DWosCTfqqe+mvdXX8lTL6OVj4yLYufHo7n9Re15uj
         RYvAeKQhCxnYonDmv0E13sIaz+tzHCqtNtYDnwDtnEdQtZ3nPtQhB6A6j150H4C5FY2V
         zG8XFLZGXwE7Ur2kVqyieTFSPG060n1BDnxomTe76Nh4aq9cgaOcDTMqa52eoZ9da1zt
         bYahJH8/SA6svIzF5WwHqepFQwPxAmg2HlFh/hTTnTpI7gp73uMTPNsOV2ntJMpOBi32
         SsoNM6SZNX8RmYZLsNoWYMD0XlQduiqONci8+Xh1Jq0MLbL95b6WyQYyuVDtoYzBU+i1
         rs0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eIBydyE5PxNyVXCwr9NieBDOkK3Ys45OMyrci45iPiY=;
        fh=rWwgE1a7Sml7pK4P/fsWgPRQj21mHoz9flcykcppDbo=;
        b=UnTBIQ/hlXvBeSSi37WMm37GTTo6sMGmkPMpFoaUMF7uuw8IMjMS+CB9OfYgwQlMPM
         NoWtl9AJOY64M4yWNTl3KMUx4pRZHu0JwWx+ufS5qD3o2+z8S+kFp79bnlbVE/O+e0BM
         aJX08jZMbKsxcILe+Wmij+w8efEvKigIarccUvDX6z/lTrHBxmwPjcaaNQGtX3tdn0Tr
         n27vkOKzgej6Sz5DeXXGnC0h7LeERP/9ac/SrwZGnWrcJd5suYQnXOzMnJAMFLX4dDte
         cRT/OptKeEqqerIUMdHRDnz7GRnd6gmYvT8v3zUMfQOMv2FsqYvyuHtgidl4vVEi0e8Q
         LVag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013899; x=1798618699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eIBydyE5PxNyVXCwr9NieBDOkK3Ys45OMyrci45iPiY=;
        b=L0gPGaDmJ0wQwYutW8twAW4bMCUQ8tmQJh+55CVTWnGCA2caYjKZnpdH1mXP8SDM3q
         McRbJyGiE6sA1Zvkdszms8JGSekA45u+uJ47LkZ4IFV6dPCDFwWH2eNnOhW+X314aeq3
         oVuIFl79URwe5AknwrgNAqTx/8choUPzctjDQSCg/KOJNF2mvU7+fXIhPZQMjQ2pGBu9
         59n0I51uwJ2mT1I4dtkc2Y/7Qh81dxrLf2riwx7J7w9whj63GJO6HOFknuVK4QA3284F
         CNxqvJTmHb9oHlvfjYPWV0kiJJYo2xUR7HE1umGfkDOeH0MSC2u7pYlTDERdPUszTJK4
         y2mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013899; x=1798618699;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eIBydyE5PxNyVXCwr9NieBDOkK3Ys45OMyrci45iPiY=;
        b=vyuB4uYnuuRfaqKfbTCJVFiu66D5Jc473T3Zj3FMTw6o7nyhIImGbnAIbv5Jjw0Zks
         1Q/k8Xe9sZHwhYKzHeq2lwMNb28GpFUvd2umdlRTva6KodRbm8ONgDo/tfeH/nNnhpiq
         7QFqWJzG+/aK+7L5GSHh2EyNXaHfNyJZvx5AeRCcwEb+Ek19SslLt4pQmJ3zdz9GiwIt
         Ud6dd6kg4CVi9i+OUpeoCGS9s79SPJTwgbzUZLHC7fwtoVpWA4SJdrwI6c6doi2UaTQO
         alwiUcDq+DyxdE+6axxbCK6ZSDKvl2IZ9orb7OCJTM3kGGAZyHzGLe9OmZl+dVM1AmMC
         gnbg==
X-Forwarded-Encrypted: i=1; AL+hErFjNUn4o6Fq3uxwwKpwKGgq3azZDEvUF5YbNrwkBgmE+bnAeUfYuw5itfNOzb9o2CRZj+tk/u3dn41nuGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG49On4JXEmtkGRfH3oT7UKXv+fE1ryzBzQlswBfoLAVHuuyqAd
	Ko87g4cq7mQGuNDvY8jGKwmru6EPrf/119AM4P4qOA8fgKRUobdqmTVgGiQSs3zsmxeAJ5OeUm+
	5lpUP4ILi5viAJo68Lz1OhJO7xmOleLg=
X-Gm-Gg: AZFdTZdvj86EunJP036H+9tABHqRsIQFVSpaBETu6BozPrbFTAP2U/VT6+v6EBdyaOP
	i5cmkpDEalcSExPcPvP6RlRFWfg/LlTyGnq8ri+6ydqle0Xci4qZCoX6WZhYbrZjTBpw/iauDm6
	DJoAm2NqByaXz8Ytwt1bsSATFaWalgBMEYcXvrVjMHPIR+58O6ClbhTHXzXkuY78YavIiEIokin
	cKiEhYQO6yqLQBtyhSPVNFjFfJOS/yoXPCZ3g2PMtTUlRe4kfJj5LpWG4L6REmKW7gcUjiykymV
	ZUf87iNgUD2chSYUI7MGrue8UDF6F2esqFIpYgrJjiS8YvyhVjnpaFaLOqoNNVHqbVcdQ98h5jU
	fXt3FkI2KsEn5E6rstUNC1ZV/syVqrUBhd+hXJRZTnkHmOS92NNVxPouPHtetObkEkpd+ExqLmG
	d5fRuIft/qLT8a6hTVPHXa6FmyIUx7GSNlWMn0fT+4DTDYWHl1r8dWfjB+hzdJqKkBQzyF9z5jI
	85ObES9cbEMRyD6uD5hf5is
X-Received: by 2002:a05:600c:c494:b0:4bd:9136:4190 with SMTP id
 5b1f17b1804b1-4bdcf8ab589mr82912595e9.11.1798013899337; Wed, 23 Dec 2026
 00:18:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218021005.3859623-1-zhouzhouyi@gmail.com>
 <20261222133308.2162799-1-kunwu.chan@gmail.com> <CAABZP2xPLTRJHH+h+KRVMFxk1TuYQ0n1odb_ep6KqzVkSURjVg@mail.gmail.com>
In-Reply-To: <CAABZP2xPLTRJHH+h+KRVMFxk1TuYQ0n1odb_ep6KqzVkSURjVg@mail.gmail.com>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Wed, 23 Dec 2026 16:18:07 +0800
X-Gm-Features: Aa3M54rIqh_vX-YBjm_f1IxWob2XUt50BXjIHh-F3JeGMIwgEWWjGpjpwtS6IA4
Message-ID: <CAN_Opa8S_bF2MNZ4C82E2p7Mv42PbW0LHc=MRBKn2oJ1iffXFA@mail.gmail.com>
Subject: Re: [PATCH] tracing: Prevent Tasks RCU stalls during trace event updates
To: Zhouyi Zhou <zhouzhouyi@gmail.com>
Cc: rostedt@goodmis.org, Masami Hiramatsu <mhiramat@kernel.org>, lance@osuosl.org, 
	rcu@vger.kernel.org, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	"Paul E. McKenney" <paulmck@kernel.org>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 6:46=E2=80=AFAM Zhouyi Zhou <zhouzhouyi@gmail.com> =
wrote:
>
> Hi Kunwu,
>
> Thanks for the review!
>
> On Tue, Dec 22, 2026 at 9:33=E2=80=AFPM Kunwu Chan <kunwu.chan@gmail.com>=
 wrote:
>>
>> On Fri, 18 Dec 2026 02:10:05 +0000 Zhouyi Zhou <zhouzhouyi@gmail.com> wr=
ote:
>>
>> > While running RCU torture.sh (QEMU without -enable-kvm) on PowerPC VM
>> > at Oregon State University's Open Source Lab, I observed a Tasks RCU
>> > stall. The kernel under test had KASAN and full preemption enabled.
>> >
>> >   tools/testing/selftests/rcutorture/res/2026.11.25-01.47.53-torture/r=
esults-rcutorture-kasan/TREE01/console.log:
>> >   [   33.880621][   T85] INFO: rcu_tasks detected stalls on tasks:
>> >   [   33.884442][   T85] 000000000305f20d: .. nvcsw: 2/2 holdout: 1 id=
le_cpu: -1/0
>> >   [   33.888292][   T85] task:kworker/u34:1   state:R  running task   =
  stack:26784 pid:91    tgid:91    ppid:2      task_flags:0x4208060 flags:0=
x00000000
>> >   [   33.898029][   T85] Workqueue: trace_init_wq eval_map_work_func
>> >   [   33.903505][   T85] Call Trace:
>> >   [   33.905300][   T85] [c000000007ca75c0] [c00000000031c7ac] nohz_ba=
lance_exit_idle+0x58/0x1e0 (unreliable)
>> >   [   33.908446][   T85] [c000000007ca7610] [c0000000002aea3c] wq_work=
er_tick+0xac/0x418
>> >   [   33.913225][   T85] [c000000007ca7690] [0000000000000000] 0x0
>> >
>> > The eval map worker can spend several minutes walking the event list
>> > in trace_event_update_all(). With CONFIG_PREEMPTION=3Dy, cond_resched(=
)
>> > does not schedule. Preempting the worker does not count as a Tasks
>> > RCU quiescent state, so a grace period can wait for the worker to
>> > finish the entire list.
>> >
>>
>> Thanks Zhouyi.
>>
>> > Use cond_resched_tasks_rcu_qs() after processing each event to report
>> > a Tasks RCU quiescent state even when the worker does not voluntarily
>> > switch out.
>> >
>>
>> This looks familiar! ;-)
>>
>> I just ran into a similar Tasks RCU stall while testing long bursts
>> of expedited waits in rcutorture on x86 KVM. The writer was getting
>> preempted in do_rtws_sync(), but Tasks RCU still listed it as a
>> holdout.
>>
>> I ended up making the same change in the writer loop, and the Tasks
>> RCU stall went away in my tests.
>
> Your finding in the rcutorture writer loop is interesting and valuable. I=
 think it deserves a patch of its own as well. :-)

Thanks. It's a part of my new series.

>
> Thanks, Zhouyi
>>
>>
>> > Tested on PPC VM of the Open Source Lab
>> > of Oregon State University.
>> >
>> > Signed-off-by: Zhouyi Zhou <zhouzhouyi@gmail.com>
>> > ---
>> >  kernel/trace/trace_events.c | 2 +-
>> >  1 file changed, 1 insertion(+), 1 deletion(-)
>> >
>> > diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
>> > index 49d135bc2fbf..876d40f86064 100644
>> > --- a/kernel/trace/trace_events.c
>> > +++ b/kernel/trace/trace_events.c
>> > @@ -3770,7 +3770,7 @@ void trace_event_update_all(struct trace_eval_ma=
p **map, int len, struct module
>> >               /* If not updated yet, update field for sanitizing. */
>> >               if (!updated)
>> >                       update_event_fields(call, NULL);
>> > -             cond_resched();
>> > +             cond_resched_tasks_rcu_qs();
>>
>> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
>>
>> Thanks,
>> Kunwu
>>
>> >       }
>> >       up_write(&trace_event_sem);
>> >       mutex_unlock(&event_mutex);
>> >
>> > base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
>> >
>>
