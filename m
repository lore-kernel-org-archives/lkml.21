Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796191605;
	b=n34RMRSyd++dyMMi+MW+iwj8NNQgNeCbdA2nINeW3Yj3AvEe+Yni09AayRErThIi8Rzr
	 +1VpNlKH7SBWHAI0c2AAZlrmQwZpJ0dGja0f7BJx2BtfF5P3qGqB82HgGLEV+DAb8glG0
	 nGFJm+QxOYDtkNtGqnv39OEgk8HDXwnSKjl6mvkOJp2fasi3qquqBbCl/uAE/38Se6LhJ
	 /93pKGIioCZFg6AHbgj1cZb+e7l1pt5oDN86LOSVWTNPKn2lfSf1RASm41jx7hCyBOwim
	 0dc1gjFc/YF1IoGiGIIVnYYTrZOJ8wvUB7HTGtY1X8JzwvCE+0FAEmLneIt58JLXuoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8S8Xb6KOneA6H8PLDkATgF0Ff3CPlEgInQ8dI+ZTCwA=;
	b=R1Ust91mA5KXCz0RJ8reqijBvVfTCIRCS64cYLK2eL2cp2vJ7gxy4Oi5efwmjSUfGS0B
	 DcwL/LDw6M5wudcNffZaJNwaiOSSZDKqWLZ5SFqSBtx6tbywL9ETNanDuPIxiO1ewZodh
	 nUZRIWIHLceWJ4oDlwWhmMgishEuk2122aYjWivLf3tVEqOhffpeZrowecoyKvWnqSCj5
	 iaW4yvKQpJBg9ADXheHl/CCa3mpGtkyKOplm5rtxCybXBYRF1gVZU3QLCtCbnCiC7fGgL
	 2YRzw0LREu+Jm3UP6H0BpnXvi8kBgQKjYtGZqnHDZNBuXvGg/AjNE8ui8ymTOiJgAtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Bbd44jPz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81356606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81356606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Bbd44jPz
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so76118845e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:06:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796191604; cv=none;
        d=google.com; s=arc-20260327;
        b=GDmbhKw8y7YDlL665v+DOOf0Crlgl7/6/9eduqoiwYTmK0egISaNzSsr5+28EHYnDO
         mwkWb0zHRM4cQSqAYDalxr7zsI0zg8cuwszFd2rrZxQ30Mr7fsVfxVM3141N2YITlicr
         fxKkdnoa5lSCZWVrsnGQ0fznBVzO76cd7NF7ICdOBQ06FvVuMm63r3iLDwBSY1yeH+50
         zyKzuOg08aCSyNFp4allsW3vtROAEn/+H8k29rQCt2i+VLXZfFQpUNalST2ehpEz0gSC
         uW7lixydEP4qhMnOK9KLht5TOMrmHhvtRN8ikBeKEXKLBPwwQTx3XGb1lYQ2lSP+/B/A
         L3/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8S8Xb6KOneA6H8PLDkATgF0Ff3CPlEgInQ8dI+ZTCwA=;
        fh=su9B5sgPyGWm2ZTH5zLYkpNhuVIIZJp+ZIYHQq7TqmQ=;
        b=lGULuXT1NqF3E1D9P4ffuxIUT57ZAg66b7L2jHRzMPiGHN9BFPJ9Zoy/oU8z5QbacP
         IchKcyzsGK+orsIOAeBT7AhDEa6lnjpV7d/3+4/34nDWnWZilmGWQbxIRo8+EbjZMC5k
         81KlNicaDP1b/yXLvpaOBW9lKS3j5zQKctCjaHFVfnlxpnqF2rRrVS4J+g79Ocrfkt8u
         FcJs+7B3Yp8YToLW4yxYR+wsUew+eCDV/BxclroitBeiCGzgG8G1YmIZ4SvcU3kXZy9m
         ezKjL7LwejJivynu01lHUNhH8aq3AhtELHKCAQTNPabOMJg5pzZkmrEMpITYJwReRt/E
         IvMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796191604; x=1796796404; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8S8Xb6KOneA6H8PLDkATgF0Ff3CPlEgInQ8dI+ZTCwA=;
        b=Bbd44jPzmQoNRXr3WF5gJdsCAvqSST1tiV0NgJmoIShfgtYN/tMfNb/OKY4Zy6rbeF
         Iws/25alrwkVVndNpsXP6OSRsb6bigeWzZSvn+D/0D7zjM2u47GCHT3DLqL43ZaBBYYw
         PrjLOl/vp+Ibcavat4GEN/PaPS7j16XfVmSDZfq24SDGoJfKe1bYAMtxOx8KmEYnuPnW
         s7J3xrMzuxQG45HOZraMEl8sqf6YSKtSylFJB5EA0uREGAsWUiN1RM2DqTLjNsNxVhW+
         n6r8X52pKkGha3TCQppkm9gasdAYKQkPVJr8FBH3SkkerRKa4pexVlYvrooGlOGJTEC3
         V/dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191604; x=1796796404;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8S8Xb6KOneA6H8PLDkATgF0Ff3CPlEgInQ8dI+ZTCwA=;
        b=zk8N1zQBrsrpVMrDOQf30bJkatO6KGXf3lUZwLhUZemI2iWXyZuby9HgbRWRyptEA/
         X8UYC+tyBWa6t41cpa+MVIqpWv/gTqso+B8hSA4cvroSl7hRtsriQWP/gyFOkda+HUof
         vmBuAyWuzIbaKVWX+QpZv30EIsZ3bD2SGoD0FfepqkZXl8/YrzIYdGhsBaIHO0d6qFHv
         EO9HuanVolCcS8/VCqFLZjKntMwhrz6tCppXK78Og8gTJudvBGHS22WlwR3mOpEOu01v
         XkeJNmU6IKp7J9e4DBsM/oc+ceDmAVEKToysMw9dldiwHwCaFZo98YideKrsjJz47fUE
         bTTw==
X-Gm-Message-State: APuU4Z8VYQnw5xfUTFRK+roWfb/vLYQ1qmnMdceM2JdPcEBuyRwMFCNh
	6weuOYbj1nCMdrujkP6oQs/YW6EToDIh+EYgdq+NaimSkpRO0BT4LNr3q534T9/0FPYIUY96mty
	QBfoMzJ9RGDSSJaCoMoydb/lVzfb8uP7rj4lNDxA=
X-Gm-Gg: AZFdTZfm8xUvQygs2ePSSMtnUy0iVbB3UwN2NRSaRXTijf2By+hkoKHsGMaLN+YKvQV
	Uup6Qiczd5Hm+/AAWCsvoppbkdIueC8WF/0A/UwVJm5kju6APwDZDxCNAHLHGFSX/FN5dS0biRN
	0gGEbQVTh61J5zk0R/EshyLyRTJ5wGYSmcaKu86l2jJdRBSB/i6A9m6Zfxa7DpGCv7EjXsAoYaj
	l2n64JqMFgwaW3Ysjd0+hraqtKOU0ELdKllD0ISRWi8OUDGbjn2Oodj3Za6y8GxcSwA/4u7ZYtq
	xMKQNPiBfTUZJ0iOFIU4mE03oYZNgDt6rN4AzQ4rx6npLq3u6oSbQC+j99a4VLi/RWOCdvkML8b
	vIenddMtFMkudnBu01+rFwo397YgpLt2rlpwjAHk7rNAVE6nE31IiEMeZn5gzTMr/WwV4NGMJJO
	BwIRRbfbJg4MRO/ib9G+NcYtcwFovUUid1LxvOXhsnzfHbKk0okn7/h2CpnNmWO0I3566xB0TUd
	cZT80CkkQJ6G6UHm3kIWrl7t7CSwR14Kysh4d4qVOtXxffGe8KfiQ==
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id
 5b1f17b1804b1-4bb8880fe46mr770320175e9.11.1796191603227; Tue, 01 Dec 2026
 22:06:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202035248.1210026-1-jstultz@google.com> <20261202035248.1210026-4-jstultz@google.com>
 <03af50f0-fa65-4abb-8053-79b65318ebd8@amd.com> <a97433d3-3c8f-467b-b5c4-c67580f8e005@amd.com>
In-Reply-To: <a97433d3-3c8f-467b-b5c4-c67580f8e005@amd.com>
From: John Stultz <jstultz@google.com>
Date: Tue, 1 Dec 2026 22:06:31 -0800
X-Gm-Features: Aa3M54r1V5qky0AS_KTcIcuIjTE7f9ymmglThnQj0VyvxjQsxG5M_1oLJm55FH0
Message-ID: <CANDhNCoo4KK54GP1xLtEZ38P0c7t0W1V6UUJepaJ59xtPNhSxQ@mail.gmail.com>
Subject: Re: [PATCH v34 03/14] sched/proxy: Reschedule when a blocked task is
 woken under a proxy
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: LKML <linux-kernel@vger.kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Thomas Gleixner <tglx@linutronix.de>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Valentin Schneider <vschneid@redhat.com>, Suleiman Souhlal <suleiman@google.com>, 
	Andrea Righi <arighi@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Zimuzo Ezeozue <zezeozue@google.com>, Waiman Long <longman@redhat.com>, 
	Boqun Feng <boqun.feng@gmail.com>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef <qyousef@layalina.io>, 
	Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang <kuyo.chang@mediatek.com>, 
	hupu <hupu.gm@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>, Hui Su <sh_def@163.com>, 
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>, kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:06=E2=80=AFPM K Prateek Nayak <kprateek.nayak@amd.=
com> wrote:
> On 12/2/2026 10:30 AM, K Prateek Nayak wrote:
> > We can perhaps re-arrange the checks in proxy_needs_return() as:
> >
> >   if (task_current(rq, p)) /* implies p->on_cpu && task_cpu(p) =3D=3D p=
->wake_cpu */
> >       return false;
> >
> >   if (task_current_donor(rq, p)
> >       proxy_reset_donor(rq)
>>
> >   if (task_cpu(p) =3D=3D p->wake_cpu && !rt_dl_task(p))
> >       return false;
> >
> >   /* Do the dequeue; Don't touch p->blocked_on. */
>
> So the enqueue_task_rt() and enqueue_task_dl() do actually look
> at p->blocked_on to queue that balance callback so I guess that
> clearing is needed after all.
>
> But the re-ordering should be still fine - if task_current() is
> true we still haven't lost to schedule and the task is still
> queued on the original rq.

So just that I'm understanding you properly, the idea is just to
rework the logic currently done under the blocked_lock, so after the
patches in this series, proxy_needs_return() would look like:

{
    proxy_clear_curr_donor(rq, p);
    if (rq->donor !=3D rq->curr)
        resched_curr(rq);

    if (task_current(rq, p))
        return false;

    if (task_cpu(p) =3D=3D p->wake_cpu && !rt_or_dl_task(p))
        return false;

    if (task_current_donor(rq, p))
        proxy_reset_donor(rq);

    clear_task_blocked_on(p, NULL);
    block_task(rq, p, TASK_WAKING, 0);
}

?
I'll give that a shot here.

I'm wondering if a if (!sched_proxy_exec()) return; shortcut at the
top might be nice too since we may not want to trip up the rt/dl task
case and do all the work, but I know Peter wasn't happy with that
being sprinkled around.

Thanks again for all your thoughts and suggestions!
-john
