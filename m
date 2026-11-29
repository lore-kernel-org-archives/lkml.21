Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910576;
	b=LS8hCkpI11temM3xpSPCLJkPVLJC34pPWi+xgrmnlDNi/tV5ZOG17ePwNdlMAK3ZaaDH
	 25HB/EafzP2ZaEqVwbHo05W/pUhi0eCZ5Vjh3LprWNNDiqHmhcztzJoMSTEX6Jz9P6vhi
	 JQpzlMls5roHedr7KikkZUt8BXidc4uqtwV49uduAaxpawWXy9Pkfq+1VEWSAv0XPBRTo
	 fXEG4rllywhEqUbxsaPnIN2OIh7bcTl+G81HOJztD3StsN8T57ZMmeHvEBd/caJEBfN5c
	 Y56jxyBc8YYqAyYxjY4KOytul38vtabxemnuDVEtGpBMUwQs3jWubrPpO71OD0GwdpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gIMe1h6Z9tnHyxNkfEC+tBPtxL1X7fkziztA6poTPjM=;
	b=Ohb17ueyXtCcdiMzj2me7NaZxLT3fob+J+cIfBJy9aC0o7tLTbO846yF352ZO+2afOyV
	 1HjkbsIBBLyCWogEKTKLOEXM3Ur9lxXhNEnOU/HyvzY0ip/XxfdqP1qgRjRh6ExhQI+gn
	 BTHtzi06jBSsSSWv7kCMruOX7X9oMf6+yAqGFfe5SW3CKONL46dZupCllrET3cEIypsK1
	 BkUWtRJV8OS8e3AaI6Vn59VxfOa3aAm0Uf4qQFNPDhI062ufXnrntVC9cJE+svO7JMj5e
	 VM2bxTy3KvVBwJUTqC5hymo9kJPTkaMm2FeoYe4mVmB+N8cWgaR+0qzfck5qC3Sx3Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c6pXFqvj;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AAF606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1AAF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c6pXFqvj
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c51bf011392so452520866b.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1795910574; x=1796515374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gIMe1h6Z9tnHyxNkfEC+tBPtxL1X7fkziztA6poTPjM=;
        b=c6pXFqvjofW7jl9/b3J/32CRk5YqK3F7sv1Wu8wMGMGiMUwHj0l0hYyft+ssTfSqYc
         QpzhIPGpJSYYiLC9bw9tb1y87e65neiX0IXCdU5wTkIb6T1HmHwGxseNP3bm2keIW3g3
         XSB6Epj25hSvezWyGD+l9o1wOzL4xlHEnPEUTNKazLlbBJBlAlnT1HPLVR+oMtmVjwHI
         40p99SHRR7QtMRRfSukqYUo00ZIMVpbUgOmUGl8IepdWDhPvoLrQpzSRUa2PfJJjbHmk
         agrjojhQ4S5h95/Kisc5R4apJUNooybCSEm451jQ1NLY4x8a7jy+c/7XlLaqKuafMwRj
         gH8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795910574; x=1796515374;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gIMe1h6Z9tnHyxNkfEC+tBPtxL1X7fkziztA6poTPjM=;
        b=Z68DXCx0WdZu8LdfRESunV4StvA565rxtbeaynzjkpAvMWqCyYKzMKnFHxPbiWHlDl
         vzBC3s6OM5+/EjVQgyaK9rQuChKkb5sJ+s0XW6Z4pjLYZ9O/lqOxZCuXbb5rfSYP1SBG
         H1PxfQkms8MMcNyYH3kDJcRQiwaUAyl9XRSNHPemxFuETXGc3rxwKK7NpQS0goQXWfe2
         SkaEAUr9wBDdOupuZhNUfw8jiA9f8sXyWI12K7SHKJt23QukzgDAKaOVOGiJmJk0+H7e
         OS3v8W756bORYDrsVQAsrSRd97lp2/Tduwu6Bu7zQOvUsf+zBMVExsyNPEzxUuoEalCb
         kwhg==
X-Forwarded-Encrypted: i=1; AL+hErF6ATvrCHbxbQqL62r/OkJMs0G3LSHkNT2SPalaD5wT6fBNp4GsNYeLqFB6+zft1gB4rD0h7iSMkwuFtnw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nnF8+FKAOS1mhZV4f6easVI7cw9RMC+tHm7GIN75RIsHitedh
	jsfiCJkf73seG/TZmXT0+9gaHXXVdGyzitFy6E1BcGr/GYy9ciYVSUQ+M+i/L26gY1k=
X-Gm-Gg: AZFdTZc3Us1A+aH3WlVwL2oyjqUJcfB+LPXNkc/fhY+E812P+b2a5QJxi+uAsD9qw7u
	edQqrcvOeeQ9ooBN2uet4nQYCRbHOFtjDA1QaS51IN/YaQABl6Duxc7hUZ0suXkesLFlXj7wkWm
	RZnjXG68fky/wYHixeOlo/8l6S4toZpYWvtq52A/T/Hf0Pv3XB7xqmarFHDL1bIYorCDSSXU/T2
	ZBIGnQlNXUotxr8BVdayNG0LAhg/EBlWUbFy5jBBtFP2vz2yJmy4vx9ejA24DunVhxa2OksZ8Db
	g4ADKfetsg2Z6uPZ2zVQkJOe6R+O+rX/8TS1s6SdOFvPZVPfZUZj9jFsSNCUbYwBc0kcg4Q2x3i
	oQz23X89xd/rOg2UC6qrfkG8I+GDWyjHw8uma0luuKRDvYKe3pW0MvDbYVKaszgXv28zg2F+FN6
	0/A+pQ8Hk4oXrJZJTm26S7qbjNa4mCu1ccD95VS+Mrepz6UGkENjMNT06Pz4ek1+03Er2DNOloq
	1LwnG0bej/AQ4dkrsscYIKFUjh/h//RH3dtiFUKfOgvFp860PkxQ7aJhZHV8Vlmz6smriaUunNU
	uOr4mKOn+FMtjheatGndDHSh8ejFA1nd1NNX35s=
X-Received: by 2002:a17:907:3f05:b0:c41:e0c0:e6b7 with SMTP id a640c23a62f3a-c513a99a69cmr2065311766b.12.1795910573572;
        Sat, 28 Nov 2026 16:02:53 -0800 (PST)
Received: from ehlo.thunderbird.net ([2001:ac8:31:365::11])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aec3c60sm984372066b.50.2026.11.28.16.02.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 16:02:52 -0800 (PST)
Date: Sun, 29 Nov 2026 00:02:51 +0000
From: Qais Yousef <qyousef@layalina.io>
To: Peter Zijlstra <peterz@infradead.org>,
 Christian Loehle <christian.loehle@arm.com>
CC: mingo@kernel.org, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, jstultz@google.com, kayracizmeci@gmail.com,
 wvw@google.com, linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BRESEND=5D=5BPATCH_0/2=5D_sched/uclamp=3A_Fix_d?=
 =?US-ASCII?Q?equeue_accounting_across_static-key_updates?=
In-Reply-To: <20261127094057.GP49833@noisy.programming.kicks-ass.net>
References: <20261127083542.3172843-1-christian.loehle@arm.com> <20261127094057.GP49833@noisy.programming.kicks-ass.net>
Message-ID: <44C2CD05-F61F-4529-9705-5EAC382F2A58@layalina.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On November 27, 2026 9:40:57 AM UTC, Peter Zijlstra <peterz@infradead=2Eorg=
> wrote:
>On Fri, Nov 27, 2026 at 08:35:40AM +0000, Christian Loehle wrote:
>> Static-key updates can let enqueue account a task before dequeue observ=
es
>> uclamp as enabled=2E Patch 1 checks the task's effective UCLAMP_MIN act=
ive
>> flag on dequeue, so accounted clamps are released regardless of static-=
key
>> update progress=2E The early check keeps the unused dequeue path short,=
 and
>> enqueue retains its static key=2E
>>=20
>> Patch 2 picks up Qais's idle-flag wrapper cleanup from v7 [1]=2E
>>=20
>> The measurements below are for patch 1 on v7=2E4-rc4, before adding pat=
ch 2
>> and rebasing=2E Each cell gives fix / always-on percentage changes vers=
us
>> unfixed, with CONFIG_UCLAMP_TASK=3Dy throughout=2E The unfixed and fixe=
d
>> kernels keep the uclamp key disabled while always-on performs accountin=
g=2E
>>=20
>> Nine fresh boots per variant, 20 measured repetitions per boot=2E Chang=
es
>> are geometric means of paired boot-median ratios=2E
>> Positive time/latency is slower, positive throughput is faster=2E
>>=20
>>  Workload / metric              =E2=94=82 i7-13700K: fix / always-on =
=E2=94=82 Xeon: fix / always-on =E2=94=82 Orion: fix / always-on
>> =E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=BC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=BC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=BC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80
>>  messaging-processes / seconds  =E2=94=82        (-0=2E06%) / (+0=2E09%=
) =E2=94=82   (-0=2E40%) / (-0=2E21%) =E2=94=82      -0=2E38% / (-0=2E31%)
>>  messaging-threads / seconds    =E2=94=82        (-0=2E19%) / (+0=2E05%=
) =E2=94=82       -0=2E86% / -1=2E77% =E2=94=82    (+0=2E10%) / (+0=2E11%)
>>  pipe-processes / usec_per_op   =E2=94=82          (+0=2E18%) / +1=2E56=
% =E2=94=82    (-0=2E002%) / +2=2E41% =E2=94=82        -1=2E17% / +1=2E19%
>>  pipe-threads / usec_per_op     =E2=94=82            -0=2E78% / +0=2E88=
% =E2=94=82     (+0=2E01%) / +2=2E91% =E2=94=82    (-1=2E61%) / (+0=2E53%)
>>  schbench-256k / rps            =E2=94=82       (+0=2E002%) / (-0=2E04%=
) =E2=94=82    (+0=2E004%) / -0=2E05% =E2=94=82    (-0=2E20%) / (+0=2E03%)
>>  schbench-256k / wakeup_p99_us  =E2=94=82        (+0=2E42%) / (+0=2E51%=
) =E2=94=82    (+2=2E33%) / +10=2E62% =E2=94=82    (-1=2E44%) / (-0=2E37%)
>>  schbench-4096k / rps           =E2=94=82        (+0=2E00%) / (+0=2E00%=
) =E2=94=82   (+0=2E00%) / (+0=2E00%) =E2=94=82    (+0=2E00%) / (+0=2E00%)
>>  schbench-4096k / wakeup_p99_us =E2=94=82        +32=2E68% / (+12=2E93%=
) =E2=94=82  (-10=2E66%) / (+2=2E71%) =E2=94=82      (+3=2E03%) / -6=2E99%
>>  tcp-stream-1024 / Mbps         =E2=94=82          (-0=2E24%) / -0=2E69=
% =E2=94=82       -0=2E61% / +1=2E07% =E2=94=82      +0=2E36% / (-0=2E52%)
>>  tcp-stream-16384 / Mbps        =E2=94=82          (-0=2E03%) / -0=2E29=
% =E2=94=82       -0=2E57% / +0=2E23% =E2=94=82    (+1=2E04%) / (-0=2E82%)
>>  tcp-stream-64 / Mbps           =E2=94=82         (+3=2E05%) / +18=2E60=
% =E2=94=82    (+0=2E12%) / +23=2E54% =E2=94=82        +2=2E50% / +2=2E09%
>>  tcp_rr / transactions_per_sec  =E2=94=82          (-0=2E57%) / -1=2E68=
% =E2=94=82       -0=2E66% / -1=2E33% =E2=94=82      (+0=2E10%) / -1=2E58%
>>  udp-stream-1024 / rx_Mbps      =E2=94=82        (+0=2E19%) / (+0=2E17%=
) =E2=94=82   (-0=2E41%) / (+0=2E32%) =E2=94=82      -1=2E58% / (-0=2E63%)
>>  udp-stream-128 / rx_Mbps       =E2=94=82        (-0=2E82%) / (-0=2E15%=
) =E2=94=82     (-0=2E38%) / +1=2E54% =E2=94=82        -1=2E31% / -0=2E69%
>>  udp-stream-16384 / rx_Mbps     =E2=94=82        (-0=2E31%) / (-0=2E49%=
) =E2=94=82       -0=2E35% / +0=2E30% =E2=94=82        -1=2E52% / +0=2E61%
>>  udp-stream-2048 / rx_Mbps      =E2=94=82        (+0=2E02%) / (+0=2E06%=
) =E2=94=82   (-0=2E24%) / (-0=2E09%) =E2=94=82      -1=2E18% / (-0=2E74%)
>>  udp-stream-256 / rx_Mbps       =E2=94=82        (+0=2E33%) / (+0=2E29%=
) =E2=94=82       -0=2E72% / +1=2E56% =E2=94=82        -1=2E76% / -0=2E86%
>>  udp-stream-3312 / rx_Mbps      =E2=94=82        (+0=2E38%) / (-0=2E07%=
) =E2=94=82   (-0=2E04%) / (+0=2E14%) =E2=94=82      -1=2E18% / (-0=2E54%)
>>  udp-stream-4096 / rx_Mbps      =E2=94=82        (-0=2E06%) / (+0=2E22%=
) =E2=94=82   (-0=2E24%) / (+0=2E08%) =E2=94=82      -1=2E31% / (-0=2E66%)
>>  udp-stream-64 / rx_Mbps        =E2=94=82        (-0=2E18%) / (-0=2E17%=
) =E2=94=82       -0=2E57% / +1=2E20% =E2=94=82        -1=2E51% / -1=2E45%
>>  udp-stream-64-pinned / rx_Mbps =E2=94=82        (-0=2E94%) / (+0=2E90%=
) =E2=94=82     (-0=2E28%) / +1=2E63% =E2=94=82      -1=2E21% / (-0=2E30%)
>>  udp-stream-8192 / rx_Mbps      =E2=94=82          (-0=2E25%) / -0=2E39=
% =E2=94=82       -1=2E54% / -1=2E01% =E2=94=82      -0=2E96% / (+0=2E15%)
>>  udp_rr / transactions_per_sec  =E2=94=82          (-0=2E72%) / -1=2E69=
% =E2=94=82       -0=2E94% / -1=2E55% =E2=94=82        +0=2E44% / -1=2E84%
>>=20
>> Separately, paired log-ratio t-tests with Holm correction across the 69
>> fix-versus-unfixed comparisons retained only significant regression:
>> Xeon UDP_STREAM 8 KiB throughput =E2=88=921=2E54%=2E
>>=20
>> [1] https://lore=2Ekernel=2Eorg/r/20261126012836=2E15205-3-qyousef@laya=
lina=2Eio
>>=20
>> Christian Loehle (1):
>>   sched/uclamp: Always account active clamps on dequeue
>>=20
>> Qais Yousef (1):
>>   sched/uclamp: Use wrappers instead of open coding UCLAMP_FLAG_IDLE
>>=20
>>  kernel/sched/core=2Ec  | 27 +++++++++++++--------------
>>  kernel/sched/sched=2Eh | 10 ++++++++++
>>  2 files changed, 23 insertions(+), 14 deletions(-)
>>=20
>
>So we're going to do this first and then Qais can work on issues still
>plaguing his approach? Is that the thinking?

It does seem every side we turn into has a thorn, but IMO they are all rub=
bery and don't sting=2E If you pick patch 1 from my series RT group throttl=
ing and fair bandwidth control are up to surprises=2E The former is being m=
arked broken, and bandwidth control is broken on HMP systems IIRC and used =
mainly by big servers, so the chance of hitting uclamp+bw ctl is pretty sli=
m=2E So it could be enough on its own=2E=2E

This patch can make someone unhappy that their microbenchmark is hitting a=
n extra cache miss=2E=2E

It's subjective which is potentially worse=2E All are small problems IMO=
=2E

Okay to pick this up for me and I will address the plagues in my patch so =
that we have the option in case we need it=2E

