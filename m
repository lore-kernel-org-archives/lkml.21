Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798510102;
	b=c3bcZi/+m3CrzjM6v4lS6t3bCwpHR0aTF7UZhSnl7LTyNNySvCB9xdoTVM//zW1vRFMq
	 XnH+id3ZVzmmspftONnnTuWrVLfKpVnlaFG9YfxAXx0VE/3iWN033pWYrmWHvwuPfC3LB
	 XU74OWqh4bTKAFTqyZORDz35ospiwbim3B+c6bOkM3dSaj70MwoFYXY6aV/uDgtTX45/O
	 frWPGSVkCk+Gomo9kR0aL8rlvtgqda6DCYz/ouTAN2lolc1o2u2Fs/DWmej8ZprVMGkPp
	 y2N/qWpNtAZ61ogtbytISceVMfa7SFVqJToAYcfK9ZEuSwTD8Tl45yCEE7e+NmXEl0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wn+umESwaK8cPSAeEMc3s+3fHr2Qdu0YJJUTNF72cg4=;
	b=Ng7JKmoAM0lvUqNneedUXr5dJhJ9E7bq4UrJzuxPJ1lx4lJ84lMc/FGYasBKy2/8wMRU
	 XOgccebT2qBQlr01tQMJGRuJVzaYtNeUPr5KeyoX840150tYfboVxBITFqBRW2BYEmWFv
	 VLEQvV4xf5y/hhdaIrRoUpY3ov11ckdU5Jv1sjXIoz4QJJ1g9NUnaQTSrdkSUYcklwFoq
	 ww5SdalGrItJOJ9/rfnaoaS9b0SAuy3u0HEcu/kBNW3Qpj+61S3KU1fi7Cdn6GE6RbnJ2
	 Kgo3cwxr439AZq3q88XSaIHjRFEep0uNuArElZeQfm338FpMrjk8DyMxtmQUThPUq2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MP6MyQno;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10151606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10151606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MP6MyQno
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5607159eb85so70764181cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:08:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798510101; cv=none;
        d=google.com; s=arc-20260327;
        b=F+1gFwLO5ckIzkZcx3/HQAyOW8O+XRqBOTVekoGjDGup5pkTCL5IkkD5Olz0yggRFC
         SzOHE5ttjq/elhedgSNYQ5+QR4Y//MZu/faeuRNZlc/NDEpOQzgCj+xCYUIZ4+MJ3dup
         wsQZcWDEzmGHDaODC3VKmQASHBd4m/vsv1DAVbl6NAL2ZjdwiZz1psXzNjP9U1ouqlpa
         jES647tjxXHgpczyqzSE8VtxYCTjunKjcSOPnaSs6Z6hEYVy+negF2ulwE8ONCmPQuNs
         s+qfRjLY7o1GoT7ip/TBS7TwEZvQGZ4fB0KRiJZHmF3Gn7ebICXDPoZ9jhf9uEzAgPoG
         flsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wn+umESwaK8cPSAeEMc3s+3fHr2Qdu0YJJUTNF72cg4=;
        fh=Qw7eeDfj0eN3u1cih2QuiqwqnExl1BYa0UdnrBdSg9w=;
        b=ASPeyw4CghCYgMhnQjnLn19Lx8huun3iHltTIY1NQjID7ueRz84ZtDrIiHc62j43p6
         1xFuKVT7cQUVvAmK2uQD2Z8412mcpf+ej5HPsBlGIHOZAOYxSMMrADoN9qyC6auvEzZx
         qoQTOIA8wx61ZnY+18pR+R+JOlhYi+oXxUxrelRf2Y6frZcIaQYkMvtSMq9xZvJmQoQW
         0zVkCYUVukUj52fWvYjA/Mk1d/fiiWHauDYX9P0cdmswWvHC7iqfA/kLqyMoE5F4ljCZ
         QJEBH0FnIxy6MOWMv7o70/eqJNjUaWyUuU25QSFCIqsVa6dzfKlAkquj/3cl7WmTP0oL
         Futw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510101; x=1799114901; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wn+umESwaK8cPSAeEMc3s+3fHr2Qdu0YJJUTNF72cg4=;
        b=MP6MyQnozNxkan9UqvBtuiZQ4wIW3bav5gnkOK2cd+Of3ZPvQVJZQ5sdxglkyxU9nA
         mC7pk6UhXeUP429Bxm2i+2PeEH29oaDxzChAfYOA7Nu1uXTJQtC9aS9v+EKCM3R3nU5K
         kSWac690ybMDlHLNvavXw9F/C3Wq43AcklA/oKUcQb9i/k1rnqYIV9K1TJKtWODhHj3v
         OCc9dv3diQaiIew6pySev7It2k9M5+ihBxauLb3KlaytjKLRuqSMx4ZAvwfYFPrcOmcs
         dmr7jQAN8TSAmT9WbWyTmIq5+pNaDOg5LVuRlB3kuvpTUiG1i5nCKK1KqLvsnYy63cSE
         nJWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510101; x=1799114901;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wn+umESwaK8cPSAeEMc3s+3fHr2Qdu0YJJUTNF72cg4=;
        b=es9ajFiIp/LrT4kA3yByb8TM80QCwcrP9WqhQm9hjqcopKJ7CkbZ+q33qUBGFViCuh
         CqtqZI/BibdXM9d9sJ9m1uRPJSN2lhXcGXUIJWqDNUU8Wu9Cg6jL4Dr8Evf3O0pZG+H5
         kOe/nR4IiBY7StM5VMOJQngvKOR5ZrtbhcX+ypcKqPhtGrBbGbZKfOB/qwdMHyc/6hrw
         rnO94WLr6mtR2s1uUj/DFcFQgcmrKDovy0E0ElYOntFW6ku3RFK9AaViqHhOg2uYZKRv
         2lRDEbvBpygJl9PoOcl9DPafxzWSMEjsiTqFYKOoobG1mrPH6PYcum+rIMCmBn4fHENs
         CXrg==
X-Forwarded-Encrypted: i=1; AL+hErEbPOLCC6WNUhuLh/NKIWlzb4/34aLg2iNhrLvoGGsF9iRyjhTzWk0WgtV3nomOahjRc5y0ZZ2Ob/cMUtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpvjgyxUTTurj3UijZ3spsJoDbUVmw7WEQADdYSuAfyGzDVLnP
	wL3NR5Gf+7pr7rx+s+A4lVV1a53K8gWwiU6VU3ibBAvp8iKxzdSksFsKx5S75ZES7OP5mNKhpH0
	pdTtWfccL1BNPOB4ebFfPtgz3E1mM1rY=
X-Gm-Gg: AZFdTZcPibJ5GrBg5IlRVjHdB+BBmJcAa2OyMeNMiz5kALY/8pCnMeG1U1SLHlAI3Hy
	lCR+iSYqa+ThxfcwiMLvTZyeRp0nE71OhkDxMV0Bwy0tBM+P4j6SHslaFjg7HdLZb1LbTgnQ29f
	NIDzK5VN/ucOQ/+S0xaT5FrTkW+RFumVHsvqwmNSWan3pW2V/4CEaNo4wb/jgahzWjzw+hj2s2J
	dPxzFzwGPHaOTFpeqVeiPANyK2nJjcFB+uFZAZhN59APpqe2S2B6Uo2ydrPXpQw2Ar5sptW2Lsq
	jKp75kAB9WHayp7R2303PdchSOPUJ4ovfrR8BBOtPljjBcy90jlBhyqZ49Jal7pHJjJs/jHBMIx
	cAj76JpqUUtcYlN++KB/fa5fDN5lYdZR23vzidwHM0229gCXHfDs//tNWQXnvwo8Z8XXllfatxG
	QbvBsp1A==
X-Received: by 2002:a05:622a:50f:b0:55f:e4d8:5b32 with SMTP id
 d75a77b69052e-5608f50e5b3mr344420201cf.48.1798510100987; Mon, 28 Dec 2026
 18:08:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAN9h2y54SuvCw03U_TNb7CQOu2ThQ9hFGmOXnCGKhBX2Gj-8SA@mail.gmail.com>
In-Reply-To: <CAN9h2y54SuvCw03U_TNb7CQOu2ThQ9hFGmOXnCGKhBX2Gj-8SA@mail.gmail.com>
From: Xuewen Yan <xuewen.yan94@gmail.com>
Date: Tue, 29 Dec 2026 10:08:09 +0800
X-Gm-Features: Aa3M54rjU7-ixAbs2PeERtSptzg7VAL1XAq_dBzM93UEoiOodAJxFtTz6kH-OXc
Message-ID: <CAB8ipk-VYx8QmiQiqn276TCrBz+9ywfdn11ek5_8E-ymGJ4SyA@mail.gmail.com>
Subject: Re: [REGRESSION] epoll: WF_SYNC cuts AF_UNIX proxy throughput by 36%
 on v7.4
To: =?UTF-8?B?6KKB5bSH5p2w?= <ychongjie@gmail.com>
Cc: xuewen.yan@unisoc.com, brauner@kernel.org, vinicius.gomes@intel.com, 
	krisman@kernel.org, peterz@infradead.org, vincent.guittot@linaro.org, 
	regressions@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi chongjie,

Have you tried reverting preempt_sync to test it out? I suspect this
feature might be causing issues. Currently, it doesn't check whether
the WF_SYNC task actually gets scheduled on the current CPU. If a
wake-up has the sync flag but the task isn't placed on the current
CPU, it could trigger unnecessary preemptions.

Thanks!

On Mon, Dec 28, 2026 at 2:40=E2=80=AFPM =E8=A2=81=E5=B4=87=E6=9D=B0 <ychong=
jie@gmail.com> wrote:
>
> Hi,
>
> Resending as plain text because the lists reject HTML mail. Sorry for the
> duplicate.
>
> Peak HTTP throughput on an nginx-based proxy is about 13% lower on a
> distro 6.8 kernel carrying a backport of 900bbaae67e9 ("epoll: Add
> synchronous wakeup support for ep_poll_callback") than on the same
> kernel with only that backport reverted.
>
> The attached AF_UNIX reproducer shows a 36% throughput loss on vanilla
> v7.4 (68.4k vs 106.4k req/s). For comparison, I built a second v7.4
> kernel with just one change in ep_poll_callback(). I replaced
> wake_up_sync(&ep->wq) with wake_up(&ep->wq). The commit first appeared
> in v6.13 and the code is unchanged in current mainline.
>
> This may be related to the OpenResty regression described in Vinicius
> Costa Gomes' RFC [1] and the localhost TCP database regression
> described by Gabriel Krisman Bertazi [2]. I also tested the scheduler
> change from [1] on v7.4. It recovers about half of the loss (87.6k
> req/s).
>
> The reproducer needs no NIC or external traffic.
>
>   gcc -O2 -pthread -o epoll-sync-repro epoll-sync-repro.c
>   ./epoll-sync-repro
>
> By default, 24 proxy threads use epoll_pwait2() and 24 backend threads
> use epoll_wait(). Each of 200 AF_UNIX stream connections carries one
> request at a time. A request takes three round trips. The next request
> on that connection is due 1.2 ms after the previous one completes.
>
> I alternated boots A-B-C-A-B-C on one dual-socket Xeon Silver 4214
> system (24 cores, 48 logical CPUs, 2 NUMA nodes). All builds used the
> same config and default boot options. Each layout ran three times per
> boot (six runs per kernel), with 1 s of warm-up and 5 s of measurement.
> Throughput is the mean. The other rows are ranges over all layouts.
>
>                               A: v7.4       B: wake_up()  C: v7.4 + [1]
>   req/s, one process (-p 0)   68.1k         106.5k        86.8k
>   req/s, two processes (-p 1) 68.5k         106.3k        88.4k
>   req/s, process/proxy (-p 2) 68.5k         106.5k        87.6k
>   p50 request latency (us)    1545-1695     660-670       865-960
>   p99 request latency (us)    3685-3780     1020-1250     2645-3150
>   Proxy runqueue delay
>     per switch-in (us)        129-148       0.6-2.0       41-59
>   Overall CPU utilization     49-51%        78-79%        61-65%
>
> Latency includes any delay between the scheduled start and the proxy
> actually starting the request. Runqueue delay is the sum of the proxy
> threads' run_delay deltas divided by the sum of their pcount deltas
> from /proc/<tid>/schedstat.
>
> With 150 connections (-c 150, one run per layout per boot), throughput
> was 61.9k, 85.0k and 73.4k req/s respectively.
>
> About half of the CPU time is idle on A, yet proxy threads wait more
> than 100 us per switch-in. The load was also uneven across the two
> nodes on A. One 2 s sample per boot showed 27%/71% and 40%/58% busy,
> compared with 78%/79% and 81%/76% on B.
>
> In separate -p 0 runs, I traced select_task_rq_fair() with kprobes for
> 0.4 s per boot. These figures are system-wide and include unrelated
> tasks.
>
>                               A: v7.4       B: wake_up()  C: v7.4 + [1]
>   Wakeups with WF_SYNC        85-89%        0%            87-88%
>   Waker's CPU selected        39%           11%           14-16%
>
> On C, sched_llc_over_commited() returned true in about 3% of its calls.
>
> On this path, sock_def_readable() uses a synchronous wakeup and
> ep_poll_callback() propagates the hint. A proxy can still have several
> other connections to service before it blocks. I suspect that placing
> the wakee on the waker's CPU contributes to the longer runqueue delays.
> I haven't isolated the effects of CPU selection and wakeup preemption.
>
> An earlier build of the reproducer lost only about 9% on Ubuntu
> 6.8.0-151, where I cleared the hint at runtime with a kprobe. I haven't
> looked into why v7.4 is affected more.
>
> I understand that the commit helps other workloads, so a plain revert
> may not be the right answer. Is [1] the preferred direction, or should
> the hint be dropped earlier for this kind of wakeup? I can test patches
> on this machine.
>
> I ran olddefconfig and localmodconfig starting from Ubuntu's 6.8
> config. All builds had CONFIG_HZ=3D1000, CONFIG_PREEMPT_LAZY=3Dy and
> CONFIG_SCHED_CACHE=3Dy. I can share the full config.
>
> [1] https://lore.kernel.org/all/20260804-epoll-wasync-fix-v1-v1-1-a83b4c8=
e08ba@intel.com/
> [2] https://ratatoskr.run/linux-doc/2026/04/347598
>     ("[PATCH] eventpoll: Add sysctl quirk to avoid synchronous wakeup")
>
> #regzbot introduced: 900bbaae67e9
>
> Thanks,
> Chongjie Yuan
