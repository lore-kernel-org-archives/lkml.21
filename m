Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798439988;
	b=tyJZHvWnKM9Iw1SIyRfyVWvkaUgeoDoTWWaVvF2/s8OxkIcEG5v1AW/AjlIOgsj1k8Lx
	 bEN1uhPiPHXXwSsiWE72jErWwHH3+BXe6g5VVF9KIL4QzJXrMK+BCZSxwKTtoXR88PJpF
	 3oSNMp2xIF46mSVk9efDcTIJuLZFP9bRJIYCHmOBVcKRKewX+A4wmKiqYg3OCBP3ApQtf
	 PQuAp8NS2Efyr/Y6cgyNEII5V77NgmEzFpdRkqONGE2FX6Sx0+79MC6xDp8LYkv8n3q//
	 fIC0fy0s5pkGnyQV9twjAopDQjxUIMKjpUxQB9rXVl2Rm19Cd3gVMvT9X7Yt71ya/5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=RXNcyAn84ZqupHTK5vEnqNEru2n1/FuYuu8p469nmyA=;
	b=GtEaQurM+0kzQ30I9XOy8QpyKVkuBJq9PxSDWXD5bX8sGjYVGB9trNtXz4x2CNtXulaA
	 zmhOLkaVuYm6G4sp1d1lU5sJWGv4/PRLS9t9DmvHtI0AFCze8+W18xxTOdTVipu1OL6mj
	 dwD8xYRlsHyIk9u7jglEDEPiZzWInkrnhzQ5ZzngnosefzvYeIvBBKe3V2hizhWrxji5X
	 x2JYN9TOcX7gk9Txy4nexzcPQwu2rGocKOxXh1glUm/8a64lyMaCxsr5sbc/Ajiw/JY2N
	 4FJmARrlPZ/tay48QVMeF3ELjXQq5B0SFVzfL5MxZHBrV+eSFrPx9iWAZRXg8s0Hbzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuaHnHM3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A67D606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A67D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuaHnHM3
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c5ae7750ecso3342416e87.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:39:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798439986; cv=none;
        d=google.com; s=arc-20260327;
        b=HUtE/SaCZz4dmjOVMKMu8lBZKUAfMsPOuA+J3NmtEGSXYEvIMBv+ST/8tvRNXzzXgg
         cUxj2GXMURBkQCHLnhZaW8QLxTZa5AklzAwlIxvHxDcAVpFTtR94x7Zv6m/f3+R6KpWD
         668c3CZImMWakekysft4l8WrHGv2b5dJej9a5jG0pHiNp05Nn0DxBVPmfFeo9DnFEeZF
         WW9oU59YTHuVzOBMdDCXQvqs+mYPcixSkiiQGdnke+E1KFWvwNbQRNzOpZ6lenYn7kKN
         G5yeEzjev/UZwx8eF4U7r6YyNZObqRuzlEiDqa7bPv4TU1SyCyWi3hx9FLpw9DDMNGPk
         Vk8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=RXNcyAn84ZqupHTK5vEnqNEru2n1/FuYuu8p469nmyA=;
        fh=E45JN0E+qUTvMxOS0wnROIILSSDU0RQU2EfVRXqNHiY=;
        b=LkckCvEMsAfXC/FjiTFwt487xsz+11uWbsw1j5sUwQJBXmV9YdFLxRr5ch2NZtgT2l
         /wO6hUTIBDE7iAHqINBEXjYmsuGmUmaBql09h1rF/jfqTTAyuzWGmgKDFbrUFUgJ463M
         s8D7FTJibHZJOLhlosrUAR4zB71PxQVgYemQ4COIYYAl79n5fyQl43CETny56iaQSWR5
         aL5K3yGmVPrk9hSzTrQvZkEoeVeO9CBNBAx4+NIWHzlduXD28zjxoqrQMb7HYPEylqEH
         Jk+a9zwm9tGx4+QXehYvSsSTS5dro5r9vM9gdpNFKZ3tw2pyAxWneTcpke9vmLNsKkoL
         lHpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798439986; x=1799044786; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RXNcyAn84ZqupHTK5vEnqNEru2n1/FuYuu8p469nmyA=;
        b=iuaHnHM3c5qTGrDPyIWXlA+N6dQ3+lIbfQAm1HHi+pIODl+kEQbXzOA/rrRZEv4w3M
         CcMJ1yUWncz9aWCmsCUQvaYL6Ukt7n9CyarhysmjJXh/G/FPyLUghvew4qYZpQA6eF2W
         b152aOYeC1f/mHbLMW29HxflbV/nm+4ktGfp32foMu5SGZ1VGSl9eM3FO1i/y3s4pMkI
         CrOVO/8afDv7dtpPv1e6Wc0/Fbbz35sh8IP79DpkVcusW2dqeRtRwO3/7mn7CYJnADEm
         FLeffNFpTofjnCVyEXkyGvPv7DPcLO1WqQZvwknJBnSyjzX4V5ByoWYMJprspiwBVDjd
         Tntg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439986; x=1799044786;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RXNcyAn84ZqupHTK5vEnqNEru2n1/FuYuu8p469nmyA=;
        b=NjCB5n4AbV6m8JS0IkqHfDUu24Ul4CCTPgjoAW2ijNurGqyE+siW41YPyYG59Fj2Z1
         FPv3GbHJ6pcCE7XNil/O1coMDzCyhKg4cypprjF43jxTdLImsnpyzFqJ9z4inxJTPZ/x
         l4QFnAph2V4tcSUBWmcxgC4E4PeKt/egNsu/ULFOO/Pa4MTpVyx09N4traeaNSKPXPvC
         ZPGiQ8sI0qEIWDIfe4W8ri5Xf98TjGh1gAKYzHwPMFqpO2bC2SwPyHfyeUsxRfuCSDlr
         kTlz2vXBW+03EUh095jsVC3LaRls3dH6rdB2zRcqjjNX31BpAkYjHzwR7yyLz6jlp3Iz
         359A==
X-Forwarded-Encrypted: i=1; AL+hErFXTAw+S93Cr4cCk9dtuIzCp/znCbDpumIrtj6GVyOoGyuqX8mNF3HfSlQBB4TsF+fyvQQTRrqu6CUnY84=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcTu5fgfmXpOhoy2cStRGAW2LmWJMz/kbL5Vr2Y23nYngCg4jw
	nZJsNeUHtsARhfUaVkDRG7mRcfU5/7wfTT9DxvZXxDmLOmHGJiX3/RNFcF94ownCLjD9zCHE15h
	YlGIV1X8hLr0boTf2X/jJEVVaYIxzxY8=
X-Gm-Gg: AZFdTZdvvvvyaIP+CcxwXTsHdpbgx8R0PwWctc9MzbuAAd2uFsczyq2lM2nuj3dfptD
	Zk71kGXpZXNEr3EMEuKrnJnVns6UC9JV9Q+IXDU8cblqvWu64qMWimv1d/+v5f7IzO2YdzZ3mjQ
	aW0cxCuOX/y1eOaEdcfEkcIf2A5VTe22KFATrrB6pUyiRC66izrL6sTY/Pp5SzN/cy8aGiOQMim
	RzdcY9XRDqKWR3zM61kM3I/hddjQokU0ufuWlwzglBF0Ja8KzLxPUmjkj0H1N5a2kCBpmi/wZE8
	MWRHff2hOQXF4X6LEYJaAmarrHppuAwU5aUH63owF1Fp9d3D/3/6XAfnGk+8pN4MadRgc48EfmJ
	OWcgKKO5Q6kqGnvK+q5hYjlVDoDZy+xWYZ6r0eRYYDolFC+DYSdapLCPmJSFD
X-Received: by 2002:a05:6512:3c95:b0:5c5:cf10:6d25 with SMTP id
 2adb3069b0e04-5c5cf107879mr2585853e87.44.1798439986319; Sun, 27 Dec 2026
 22:39:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?6KKB5bSH5p2w?= <ychongjie@gmail.com>
Date: Mon, 28 Dec 2026 01:39:33 -0500
X-Gm-Features: Aa3M54r8Y2iH2canUdgYcN1jdo_5sncelyXJKvHV6eKBbFN8PrVq-v7HQHgfTFA
Message-ID: <CAN9h2y54SuvCw03U_TNb7CQOu2ThQ9hFGmOXnCGKhBX2Gj-8SA@mail.gmail.com>
Subject: [REGRESSION] epoll: WF_SYNC cuts AF_UNIX proxy throughput by 36% on v7.4
To: xuewen.yan@unisoc.com, brauner@kernel.org
Cc: vinicius.gomes@intel.com, krisman@kernel.org, peterz@infradead.org, 
	vincent.guittot@linaro.org, regressions@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="00000000000088f0c50663abf05f"

--00000000000088f0c50663abf05f
Content-Type: text/plain; charset="UTF-8"

Hi,

Resending as plain text because the lists reject HTML mail. Sorry for the
duplicate.

Peak HTTP throughput on an nginx-based proxy is about 13% lower on a
distro 6.8 kernel carrying a backport of 900bbaae67e9 ("epoll: Add
synchronous wakeup support for ep_poll_callback") than on the same
kernel with only that backport reverted.

The attached AF_UNIX reproducer shows a 36% throughput loss on vanilla
v7.4 (68.4k vs 106.4k req/s). For comparison, I built a second v7.4
kernel with just one change in ep_poll_callback(). I replaced
wake_up_sync(&ep->wq) with wake_up(&ep->wq). The commit first appeared
in v6.13 and the code is unchanged in current mainline.

This may be related to the OpenResty regression described in Vinicius
Costa Gomes' RFC [1] and the localhost TCP database regression
described by Gabriel Krisman Bertazi [2]. I also tested the scheduler
change from [1] on v7.4. It recovers about half of the loss (87.6k
req/s).

The reproducer needs no NIC or external traffic.

  gcc -O2 -pthread -o epoll-sync-repro epoll-sync-repro.c
  ./epoll-sync-repro

By default, 24 proxy threads use epoll_pwait2() and 24 backend threads
use epoll_wait(). Each of 200 AF_UNIX stream connections carries one
request at a time. A request takes three round trips. The next request
on that connection is due 1.2 ms after the previous one completes.

I alternated boots A-B-C-A-B-C on one dual-socket Xeon Silver 4214
system (24 cores, 48 logical CPUs, 2 NUMA nodes). All builds used the
same config and default boot options. Each layout ran three times per
boot (six runs per kernel), with 1 s of warm-up and 5 s of measurement.
Throughput is the mean. The other rows are ranges over all layouts.

                              A: v7.4       B: wake_up()  C: v7.4 + [1]
  req/s, one process (-p 0)   68.1k         106.5k        86.8k
  req/s, two processes (-p 1) 68.5k         106.3k        88.4k
  req/s, process/proxy (-p 2) 68.5k         106.5k        87.6k
  p50 request latency (us)    1545-1695     660-670       865-960
  p99 request latency (us)    3685-3780     1020-1250     2645-3150
  Proxy runqueue delay
    per switch-in (us)        129-148       0.6-2.0       41-59
  Overall CPU utilization     49-51%        78-79%        61-65%

Latency includes any delay between the scheduled start and the proxy
actually starting the request. Runqueue delay is the sum of the proxy
threads' run_delay deltas divided by the sum of their pcount deltas
from /proc/<tid>/schedstat.

With 150 connections (-c 150, one run per layout per boot), throughput
was 61.9k, 85.0k and 73.4k req/s respectively.

About half of the CPU time is idle on A, yet proxy threads wait more
than 100 us per switch-in. The load was also uneven across the two
nodes on A. One 2 s sample per boot showed 27%/71% and 40%/58% busy,
compared with 78%/79% and 81%/76% on B.

In separate -p 0 runs, I traced select_task_rq_fair() with kprobes for
0.4 s per boot. These figures are system-wide and include unrelated
tasks.

                              A: v7.4       B: wake_up()  C: v7.4 + [1]
  Wakeups with WF_SYNC        85-89%        0%            87-88%
  Waker's CPU selected        39%           11%           14-16%

On C, sched_llc_over_commited() returned true in about 3% of its calls.

On this path, sock_def_readable() uses a synchronous wakeup and
ep_poll_callback() propagates the hint. A proxy can still have several
other connections to service before it blocks. I suspect that placing
the wakee on the waker's CPU contributes to the longer runqueue delays.
I haven't isolated the effects of CPU selection and wakeup preemption.

An earlier build of the reproducer lost only about 9% on Ubuntu
6.8.0-151, where I cleared the hint at runtime with a kprobe. I haven't
looked into why v7.4 is affected more.

I understand that the commit helps other workloads, so a plain revert
may not be the right answer. Is [1] the preferred direction, or should
the hint be dropped earlier for this kind of wakeup? I can test patches
on this machine.

I ran olddefconfig and localmodconfig starting from Ubuntu's 6.8
config. All builds had CONFIG_HZ=1000, CONFIG_PREEMPT_LAZY=y and
CONFIG_SCHED_CACHE=y. I can share the full config.

[1] https://lore.kernel.org/all/20260804-epoll-wasync-fix-v1-v1-1-a83b4c8e08ba@intel.com/
[2] https://ratatoskr.run/linux-doc/2026/04/347598
    ("[PATCH] eventpoll: Add sysctl quirk to avoid synchronous wakeup")

#regzbot introduced: 900bbaae67e9

Thanks,
Chongjie Yuan

--00000000000088f0c50663abf05f
Content-Type: text/plain; charset="US-ASCII"; name="epoll-sync-repro.c.txt"
Content-Disposition: attachment; filename="epoll-sync-repro.c.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_my6wq1px0>
X-Attachment-Id: f_my6wq1px0

Ly8gU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAKLyoKICogZXBvbGwtc3luYy1yZXBy
bzogZXZlbnQtbG9vcCBwcm94eSB0aHJlYWRzIHRhbGtpbmcgdG8gYSBwb29sIG9mIGJhY2tlbmQK
ICogdGhyZWFkcyBvdmVyIEFGX1VOSVggc3RyZWFtIHNvY2tldHMuIFByb3hpZXMgdXNlIGVwb2xs
X3B3YWl0MigpIGZvcgogKiByZXF1ZXN0IGRlYWRsaW5lcyBhbmQgcmVwbGllcy4gQmFja2VuZHMg
dXNlIGVwb2xsX3dhaXQoKS4KICoKICogU2luY2UgOTAwYmJhYWU2N2U5IGVwb2xsIGZvcndhcmRz
IFdGX1NZTkMgb24gdGhpcyBwYXRoLiBBIHByb3h5IG1heQogKiBzdGlsbCBoYXZlIG90aGVyIHJl
cXVlc3RzIHRvIHNlcnZpY2UgYmVmb3JlIGl0IGJsb2NrcyBhZ2Fpbi4KICoKICogTG9hZCBpcyBh
IGNsb3NlZCBsb29wOiBlYWNoIGNvbm5lY3Rpb24gd2FpdHMgInRoaW5rIiB1cyAoY2xpZW50ICsg
bmV0d29yayksCiAqIHRoZW4gbmVlZHMgInJvdW5kcyIgcmVxdWVzdC9yZXBseSBleGNoYW5nZXMg
d2l0aCBhIGJhY2tlbmQuIE5vIG5ldHdvcmsgSS9PLgogKgogKiAtcCAwIHJ1bnMgZXZlcnl0aGlu
ZyBhcyB0aHJlYWRzIG9mIG9uZSBwcm9jZXNzLCAtcCAxIHB1dHMgcHJveGllcyBhbmQKICogYmFj
a2VuZHMgaW4gdHdvIHByb2Nlc3NlcywgLXAgMiBnaXZlcyBlYWNoIHByb3h5IGl0cyBvd24gcHJv
Y2Vzcy4KICoKICogQnVpbGQ6IGdjYyAtTzIgLXB0aHJlYWQgLW8gZXBvbGwtc3luYy1yZXBybyBl
cG9sbC1zeW5jLXJlcHJvLmMKICovCiNkZWZpbmUgX0dOVV9TT1VSQ0UKI2luY2x1ZGUgPGVycm5v
Lmg+CiNpbmNsdWRlIDxnZXRvcHQuaD4KI2luY2x1ZGUgPGxpbWl0cy5oPgojaW5jbHVkZSA8cHRo
cmVhZC5oPgojaW5jbHVkZSA8c3RkYXRvbWljLmg+CiNpbmNsdWRlIDxzdGRpbnQuaD4KI2luY2x1
ZGUgPHN0ZGlvLmg+CiNpbmNsdWRlIDxzdGRsaWIuaD4KI2luY2x1ZGUgPHN5cy9lcG9sbC5oPgoj
aW5jbHVkZSA8c3lzL21tYW4uaD4KI2luY2x1ZGUgPHN5cy9zb2NrZXQuaD4KI2luY2x1ZGUgPHN5
cy9zeXNjYWxsLmg+CiNpbmNsdWRlIDxzeXMvd2FpdC5oPgojaW5jbHVkZSA8dGltZS5oPgojaW5j
bHVkZSA8dW5pc3RkLmg+CgojZGVmaW5lIE1TRyA1MTIKI2RlZmluZSBIQiAyMDAwMAkJLyogbGF0
ZW5jeSBoaXN0b2dyYW06IDV1cyBidWNrZXRzIHVwIHRvIDEwMG1zICovCgpzdHJ1Y3QgY29ubiB7
CglpbnQgZmQsIHJvdW5kOwoJdWludDY0X3QgZHVlOwoJc3RydWN0IGNvbm4gKm5leHQ7Cn07Cgpz
dHJ1Y3QgdGhyIHsKCXB0aHJlYWRfdCB0OwoJaW50IGVwOwoJYXRvbWljX2ludCB0aWQ7CglzdHJ1
Y3QgY29ubiAqaGVhZCwgKnRhaWw7CS8qIEZJRk86IHRoaW5rIHRpbWUgaXMgY29uc3RhbnQgKi8K
CXVpbnQ2NF90IGRvbmU7Cgl1aW50MzJfdCAqaGlzdDsKfTsKCnN0YXRpYyBpbnQgbmZyb250ID0g
MjQsIG5iYWNrID0gMjQsIG5jb25uID0gMjAwLCByb3VuZHMgPSAzLCBzZWNzID0gNTsKc3RhdGlj
IGludCBwcm9jczsKc3RhdGljIGludCB0aGlua191cyA9IDEyMDAsIGZyb250X3VzID0gMzAsIGJh
Y2tfdXMgPSA2MDsKc3RhdGljIGRvdWJsZSBsb29wc19wZXJfdXM7CnN0YXRpYyBhdG9taWNfaW50
ICpwaGFzZTsJLyogMCB3YXJtIHVwLCAxIG1lYXN1cmUsIDIgc3RvcCwgMyBkcmFpbiAqLwoKc3Rh
dGljIHVpbnQ2NF90IG5vdyh2b2lkKQp7CglzdHJ1Y3QgdGltZXNwZWMgdHM7CgoJY2xvY2tfZ2V0
dGltZShDTE9DS19NT05PVE9OSUMsICZ0cyk7CglyZXR1cm4gdHMudHZfc2VjICogMTAwMDAwMDAw
MHVsbCArIHRzLnR2X25zZWM7Cn0KCi8qCiAqIEtlZXAgb25lIGFsaWduZWQgY29weTogaW5saW5l
ZCBjb3BpZXMgY2FuIHJ1biBhdCBhIGRpZmZlcmVudCBzcGVlZCB0aGFuIHRoZQogKiBjYWxpYnJh
dGVkIG9uZSwgd2hpY2ggY2hhbmdlcyB0aGUgc2ltdWxhdGVkIHdvcmsgYmV0d2VlbiBidWlsZHMu
CiAqLwpzdGF0aWMgX19hdHRyaWJ1dGVfXygobm9pbmxpbmUsIGFsaWduZWQoNjQpKSkgdWludDY0
X3Qgc3Bpbih1aW50NjRfdCBuKQp7Cgl1aW50NjRfdCB4ID0gbiB8IDE7CgoJd2hpbGUgKG4tLSkg
ewoJCXggXj0geCA8PCAxMzsKCQl4IF49IHggPj4gNzsKCQl4IF49IHggPDwgMTc7CgkJYXNtIHZv
bGF0aWxlKCIiIDogIityIih4KSk7Cgl9CglyZXR1cm4geDsKfQoKc3RhdGljIHZvaWQgd29yayhp
bnQgdXMpCnsKCXNwaW4odXMgKiBsb29wc19wZXJfdXMpOwp9CgpzdGF0aWMgdm9pZCBkaWUoY29u
c3QgY2hhciAqcykKewoJcGVycm9yKHMpOwoJZXhpdCgxKTsKfQoKc3RhdGljIHZvaWQgKnNoYXJl
ZChzaXplX3QgbikKewoJdm9pZCAqcCA9IG1tYXAoTlVMTCwgbiwgUFJPVF9SRUFEIHwgUFJPVF9X
UklURSwgTUFQX1NIQVJFRCB8IE1BUF9BTk9OWU1PVVMsIC0xLCAwKTsKCglpZiAocCA9PSBNQVBf
RkFJTEVEKQoJCWRpZSgibW1hcCIpOwoJcmV0dXJuIHA7Cn0KCnN0YXRpYyB2b2lkIHhyZWFkKGlu
dCBmZCwgY2hhciAqYikKewoJaW50IG4gPSAwLCByOwoKCXdoaWxlIChuIDwgTVNHKSB7CgkJciA9
IHJlYWQoZmQsIGIgKyBuLCBNU0cgLSBuKTsKCQlpZiAociA8PSAwKSB7CgkJCWlmIChyIDwgMCAm
JiBlcnJubyA9PSBFQUdBSU4pCgkJCQljb250aW51ZTsKCQkJZGllKCJyZWFkIik7CgkJfQoJCW4g
Kz0gcjsKCX0KfQoKc3RhdGljIHZvaWQgKmJhY2tlbmQodm9pZCAqYXJnKQp7CglzdHJ1Y3QgdGhy
ICp0ID0gYXJnOwoJc3RydWN0IGVwb2xsX2V2ZW50IGV2WzY0XTsKCWNoYXIgYltNU0ddOwoJaW50
IGksIG47CgoJYXRvbWljX3N0b3JlKCZ0LT50aWQsIHN5c2NhbGwoU1lTX2dldHRpZCkpOwoJd2hp
bGUgKGF0b21pY19sb2FkKHBoYXNlKSAhPSAyKSB7CgkJbiA9IGVwb2xsX3dhaXQodC0+ZXAsIGV2
LCA2NCwgMTAwKTsKCQlpZiAobiA8IDAgJiYgZXJybm8gIT0gRUlOVFIpCgkJCWRpZSgiZXBvbGxf
d2FpdCIpOwoJCWZvciAoaSA9IDA7IGkgPCBuOyBpKyspIHsKCQkJeHJlYWQoZXZbaV0uZGF0YS5m
ZCwgYik7CgkJCXdvcmsoYmFja191cyk7CgkJCWlmICh3cml0ZShldltpXS5kYXRhLmZkLCBiLCBN
U0cpICE9IE1TRykKCQkJCWRpZSgid3JpdGUiKTsKCQl9Cgl9CglyZXR1cm4gTlVMTDsKfQoKc3Rh
dGljIHZvaWQgcGFyayhzdHJ1Y3QgdGhyICp0LCBzdHJ1Y3QgY29ubiAqYywgdWludDY0X3QgZHVl
KQp7CgljLT5kdWUgPSBkdWU7CgljLT5uZXh0ID0gTlVMTDsKCWlmICh0LT5oZWFkKQoJCXQtPnRh
aWwtPm5leHQgPSBjOwoJZWxzZQoJCXQtPmhlYWQgPSBjOwoJdC0+dGFpbCA9IGM7Cn0KCnN0YXRp
YyB2b2lkICpmcm9udCh2b2lkICphcmcpCnsKCXN0cnVjdCB0aHIgKnQgPSBhcmc7CglzdHJ1Y3Qg
ZXBvbGxfZXZlbnQgZXZbNjRdOwoJY2hhciBiW01TR10gPSB7IDAgfTsKCWludCBpLCBuOwoKCWF0
b21pY19zdG9yZSgmdC0+dGlkLCBzeXNjYWxsKFNZU19nZXR0aWQpKTsKCXdoaWxlIChhdG9taWNf
bG9hZChwaGFzZSkgIT0gMikgewoJCXN0cnVjdCB0aW1lc3BlYyB0byA9IHsgMCwgMTAwMDAwMDAw
IH07CgkJdWludDY0X3QgdHMgPSBub3coKTsKCgkJaWYgKHQtPmhlYWQpIHsKCQkJaW50NjRfdCBk
ID0gdC0+aGVhZC0+ZHVlIC0gdHM7CgoJCQl0by50dl9uc2VjID0gZCA8PSAwID8gMCA6IGQgPCB0
by50dl9uc2VjID8gZCA6IHRvLnR2X25zZWM7CgkJfQoJCW4gPSBzeXNjYWxsKFNZU19lcG9sbF9w
d2FpdDIsIHQtPmVwLCBldiwgNjQsICZ0bywgTlVMTCwgMCk7CgkJaWYgKG4gPCAwICYmIGVycm5v
ICE9IEVJTlRSKQoJCQlkaWUoImVwb2xsX3B3YWl0MiAobmVlZHMgTGludXggNS4xMSspIik7CgkJ
Zm9yIChpID0gMDsgaSA8IG47IGkrKykgewoJCQlzdHJ1Y3QgY29ubiAqYyA9IGV2W2ldLmRhdGEu
cHRyOwoKCQkJeHJlYWQoYy0+ZmQsIGIpOwoJCQl3b3JrKGZyb250X3VzKTsKCQkJaWYgKCsrYy0+
cm91bmQgPCByb3VuZHMpIHsKCQkJCWlmICh3cml0ZShjLT5mZCwgYiwgTVNHKSAhPSBNU0cpCgkJ
CQkJZGllKCJ3cml0ZSIpOwoJCQkJY29udGludWU7CgkJCX0KCQkJdHMgPSBub3coKTsKCQkJaWYg
KGF0b21pY19sb2FkKHBoYXNlKSA9PSAxKSB7CgkJCQl1aW50NjRfdCBrID0gKHRzIC0gYy0+ZHVl
KSAvIDUwMDA7CgoJCQkJdC0+ZG9uZSsrOwoJCQkJdC0+aGlzdFtrIDwgSEIgPyBrIDogSEIgLSAx
XSsrOwoJCQl9CgkJCXBhcmsodCwgYywgdHMgKyB0aGlua191cyAqIDEwMDB1bGwpOwoJCX0KCQl0
cyA9IG5vdygpOwoJCXdoaWxlICh0LT5oZWFkICYmIHQtPmhlYWQtPmR1ZSA8PSB0cykgewoJCQlz
dHJ1Y3QgY29ubiAqYyA9IHQtPmhlYWQ7CgoJCQl0LT5oZWFkID0gYy0+bmV4dDsKCQkJYy0+cm91
bmQgPSAwOwoJCQl3b3JrKGZyb250X3VzKTsKCQkJaWYgKHdyaXRlKGMtPmZkLCBiLCBNU0cpICE9
IE1TRykKCQkJCWRpZSgid3JpdGUiKTsKCQl9Cgl9CglyZXR1cm4gTlVMTDsKfQoKc3RhdGljIHZv
aWQgc3Bhd24oc3RydWN0IHRociAqdCwgaW50IG4sIHZvaWQgKigqZm4pKHZvaWQgKiksIGludCBv
d24pCnsKCWludCBpOwoKCWlmIChvd24pIHsKCQlwaWRfdCBwaWQgPSBmb3JrKCk7CgoJCWlmIChw
aWQgPCAwKSB7CgkJCWF0b21pY19zdG9yZShwaGFzZSwgMik7CgkJCWRpZSgiZm9yayIpOwoJCX0K
CQlpZiAocGlkKQoJCQlyZXR1cm47Cgl9Cglmb3IgKGkgPSAwOyBpIDwgbjsgaSsrKQoJCWlmICgo
ZXJybm8gPSBwdGhyZWFkX2NyZWF0ZSgmdFtpXS50LCBOVUxMLCBmbiwgJnRbaV0pKSkKCQkJZGll
KCJwdGhyZWFkX2NyZWF0ZSIpOwoJaWYgKCFvd24pCgkJcmV0dXJuOwoJZm9yIChpID0gMDsgaSA8
IG47IGkrKykKCQlwdGhyZWFkX2pvaW4odFtpXS50LCBOVUxMKTsKCV9leGl0KDApOwp9CgpzdHJ1
Y3Qgc3MgeyB1aW50NjRfdCBydW4sIHdhaXQsIG47IH07CgpzdGF0aWMgc3RydWN0IHNzIHNjaGVk
KHN0cnVjdCB0aHIgKnQsIGludCBuKQp7CglzdHJ1Y3Qgc3MgcyA9IHsgMCB9OwoJaW50IGk7CgoJ
Zm9yIChpID0gMDsgaSA8IG47IGkrKykgewoJCWNoYXIgcFs2NF07CgkJdW5zaWduZWQgbG9uZyBs
b25nIGEsIGIsIGM7CgkJRklMRSAqZjsKCgkJc25wcmludGYocCwgc2l6ZW9mKHApLCAiL3Byb2Mv
JWQvc2NoZWRzdGF0IiwgYXRvbWljX2xvYWQoJnRbaV0udGlkKSk7CgkJZiA9IGZvcGVuKHAsICJy
Iik7CgkJaWYgKCFmKQoJCQlyZXR1cm4gKHN0cnVjdCBzcyl7IDAgfTsKCQlpZiAoZnNjYW5mKGYs
ICIlbGx1ICVsbHUgJWxsdSIsICZhLCAmYiwgJmMpICE9IDMgfHwgIWMpIHsKCQkJZmNsb3NlKGYp
OwoJCQlyZXR1cm4gKHN0cnVjdCBzcyl7IDAgfTsKCQl9CgkJZmNsb3NlKGYpOwoJCXMucnVuICs9
IGE7CgkJcy53YWl0ICs9IGI7CgkJcy5uICs9IGM7Cgl9CglyZXR1cm4gczsKfQoKc3RhdGljIHZv
aWQgY3B1KGRvdWJsZSAqYnVzeSwgZG91YmxlICp0b3QpCnsKCXVuc2lnbmVkIGxvbmcgbG9uZyB2
WzhdID0geyAwIH07CglGSUxFICpmID0gZm9wZW4oIi9wcm9jL3N0YXQiLCAiciIpOwoJaW50IGk7
CgoJaWYgKCFmIHx8IGZzY2FuZihmLCAiY3B1ICVsbHUgJWxsdSAlbGx1ICVsbHUgJWxsdSAlbGx1
ICVsbHUgJWxsdSIsIHYsIHYgKyAxLAoJCQkgdiArIDIsIHYgKyAzLCB2ICsgNCwgdiArIDUsIHYg
KyA2LCB2ICsgNykgIT0gOCkKCQlkaWUoIi9wcm9jL3N0YXQiKTsKCWZjbG9zZShmKTsKCWZvciAo
KnRvdCA9IGkgPSAwOyBpIDwgODsgaSsrKQoJCSp0b3QgKz0gdltpXTsKCSpidXN5ID0gKnRvdCAt
IHZbM10gLSB2WzRdOwp9CgpzdGF0aWMgdm9pZCBzaG93KGNvbnN0IGNoYXIgKm4sIHN0cnVjdCBz
cyBhLCBzdHJ1Y3Qgc3MgYiwgZG91YmxlIHMpCnsKCWlmICghYS5uIHx8IGIubiA8PSBhLm4gfHwg
Yi53YWl0IDwgYS53YWl0IHx8IGIucnVuIDwgYS5ydW4pIHsKCQlwcmludGYoIiAgJS04cyBzY2hl
ZHN0YXQgdW5hdmFpbGFibGVcbiIsIG4pOwoJCXJldHVybjsKCX0KCXByaW50ZigiICAlLThzIHJ1
biAlNS4xZiBjcHVzICBydW5xdWV1ZSB3YWl0ICU1LjJmIGNwdXMgICU2LjFmIHVzL3N3aXRjaC1p
blxuIiwgbiwKCSAgICAgICAoYi5ydW4gLSBhLnJ1bikgLyBzIC8gMWU5LCAoYi53YWl0IC0gYS53
YWl0KSAvIHMgLyAxZTksCgkgICAgICAgKGIud2FpdCAtIGEud2FpdCkgLyAxZTMgLyAoYi5uIC0g
YS5uKSk7Cn0KCmludCBtYWluKGludCBhcmdjLCBjaGFyICoqYXJndikKewoJc3RydWN0IHRociAq
ZiwgKmI7CglzdHJ1Y3Qgc3MgZjAsIGYxLCBiMCwgYjE7Cglkb3VibGUgdTAsIHUxLCB0MCwgdDEs
IHM7Cgl1aW50NjRfdCBzdCwgdG90ID0gMCwgYWNjID0gMDsKCWludCBpLCBrLCBvLCBwNTAgPSAt
MSwgcDk5ID0gLTE7CgoJd2hpbGUgKChvID0gZ2V0b3B0KGFyZ2MsIGFyZ3YsICJmOmI6YzpyOnQ6
RjpCOmQ6cDoiKSkgIT0gLTEpIHsKCQljaGFyICplbmQ7CgkJbG9uZyB2OwoKCQlpZiAoIW9wdGFy
ZykKCQkJZ290byB1c2FnZTsKCQllcnJubyA9IDA7CgkJdiA9IHN0cnRvbChvcHRhcmcsICZlbmQs
IDEwKTsKCQlpZiAoZXJybm8gfHwgZW5kID09IG9wdGFyZyB8fCAqZW5kIHx8IHYgPCAwIHx8IHYg
PiBJTlRfTUFYKQoJCQlnb3RvIHVzYWdlOwoKCQlzd2l0Y2ggKG8pIHsKCQljYXNlICdmJzogbmZy
b250ID0gdjsgYnJlYWs7CgkJY2FzZSAnYic6IG5iYWNrID0gdjsgYnJlYWs7CgkJY2FzZSAnYyc6
IG5jb25uID0gdjsgYnJlYWs7CgkJY2FzZSAncic6IHJvdW5kcyA9IHY7IGJyZWFrOwoJCWNhc2Ug
J3QnOiB0aGlua191cyA9IHY7IGJyZWFrOwoJCWNhc2UgJ0YnOiBmcm9udF91cyA9IHY7IGJyZWFr
OwoJCWNhc2UgJ0InOiBiYWNrX3VzID0gdjsgYnJlYWs7CgkJY2FzZSAnZCc6IHNlY3MgPSB2OyBi
cmVhazsKCQljYXNlICdwJzogcHJvY3MgPSB2OyBicmVhazsKCQlkZWZhdWx0OiBnb3RvIHVzYWdl
OwoJCX0KCX0KCWlmIChvcHRpbmQgIT0gYXJnYyB8fCAhbmZyb250IHx8ICFuYmFjayB8fCAhbmNv
bm4gfHwgIXJvdW5kcyB8fCAhc2VjcyB8fCBwcm9jcyA+IDIpCgkJZ290byB1c2FnZTsKCXNwaW4o
MjAwMDAwMDApOwoJc3QgPSBub3coKTsKCXNwaW4oNTAwMDAwMDApOwoJbG9vcHNfcGVyX3VzID0g
NTAwMDAwMDAuMCAvICgobm93KCkgLSBzdCkgLyAxZTMpOwoKCXBoYXNlID0gc2hhcmVkKHNpemVv
ZigqcGhhc2UpKTsKCWYgPSBzaGFyZWQobmZyb250ICogc2l6ZW9mKCpmKSk7CgliID0gc2hhcmVk
KG5iYWNrICogc2l6ZW9mKCpiKSk7Cglmb3IgKGkgPSAwOyBpIDwgbmJhY2s7IGkrKykKCQlpZiAo
KGJbaV0uZXAgPSBlcG9sbF9jcmVhdGUxKDApKSA8IDApCgkJCWRpZSgiZXBvbGxfY3JlYXRlMSIp
OwoJZm9yIChpID0gMDsgaSA8IG5mcm9udDsgaSsrKSB7CgkJZltpXS5lcCA9IGVwb2xsX2NyZWF0
ZTEoMCk7CgkJaWYgKGZbaV0uZXAgPCAwKQoJCQlkaWUoImVwb2xsX2NyZWF0ZTEiKTsKCQlmW2ld
Lmhpc3QgPSBzaGFyZWQoSEIgKiBzaXplb2YodWludDMyX3QpKTsKCX0KCXN0ID0gbm93KCk7Cglm
b3IgKGkgPSAwOyBpIDwgbmNvbm47IGkrKykgewoJCXN0cnVjdCBlcG9sbF9ldmVudCBlID0geyAu
ZXZlbnRzID0gRVBPTExJTiB9OwoJCXN0cnVjdCBjb25uICpjID0gY2FsbG9jKDEsIHNpemVvZigq
YykpOwoJCWludCBzdlsyXTsKCgkJaWYgKCFjKQoJCQlkaWUoImNhbGxvYyIpOwoJCWlmIChzb2Nr
ZXRwYWlyKEFGX1VOSVgsIFNPQ0tfU1RSRUFNIHwgU09DS19OT05CTE9DSywgMCwgc3YpKQoJCQlk
aWUoInNvY2tldHBhaXIiKTsKCQljLT5mZCA9IHN2WzBdOwoJCWUuZGF0YS5wdHIgPSBjOwoJCWlm
IChlcG9sbF9jdGwoZltpICUgbmZyb250XS5lcCwgRVBPTExfQ1RMX0FERCwgc3ZbMF0sICZlKSkK
CQkJZGllKCJlcG9sbF9jdGwiKTsKCQllLmRhdGEuZmQgPSBzdlsxXTsKCQlpZiAoZXBvbGxfY3Rs
KGJbKGkgLyBuZnJvbnQgKyBpKSAlIG5iYWNrXS5lcCwgRVBPTExfQ1RMX0FERCwgc3ZbMV0sICZl
KSkKCQkJZGllKCJlcG9sbF9jdGwiKTsKCQlwYXJrKCZmW2kgJSBuZnJvbnRdLCBjLCBzdCArICh1
aW50NjRfdCl0aGlua191cyAqIDEwMDAgKiBpIC8gbmNvbm4pOwoJfQoJc3Bhd24oYiwgbmJhY2ss
IGJhY2tlbmQsIHByb2NzID4gMCk7CglpZiAocHJvY3MgPT0gMikKCQlmb3IgKGkgPSAwOyBpIDwg
bmZyb250OyBpKyspCgkJCXNwYXduKCZmW2ldLCAxLCBmcm9udCwgMSk7CgllbHNlCgkJc3Bhd24o
ZiwgbmZyb250LCBmcm9udCwgcHJvY3MgPiAwKTsKCXNsZWVwKDEpOwoJZjAgPSBzY2hlZChmLCBu
ZnJvbnQpLCBiMCA9IHNjaGVkKGIsIG5iYWNrKSwgY3B1KCZ1MCwgJnQwKTsKCXN0ID0gbm93KCk7
CglhdG9taWNfc3RvcmUocGhhc2UsIDEpOwoJc2xlZXAoc2Vjcyk7CglhdG9taWNfc3RvcmUocGhh
c2UsIDMpOwoJcyA9IChub3coKSAtIHN0KSAvIDFlOTsKCWYxID0gc2NoZWQoZiwgbmZyb250KSwg
YjEgPSBzY2hlZChiLCBuYmFjayksIGNwdSgmdTEsICZ0MSk7CglhdG9taWNfc3RvcmUocGhhc2Us
IDIpOwoJZm9yIChpID0gMDsgIXByb2NzICYmIGkgPCBuZnJvbnQ7IGkrKykKCQlwdGhyZWFkX2pv
aW4oZltpXS50LCBOVUxMKTsKCWZvciAoaSA9IDA7ICFwcm9jcyAmJiBpIDwgbmJhY2s7IGkrKykK
CQlwdGhyZWFkX2pvaW4oYltpXS50LCBOVUxMKTsKCXdoaWxlIChwcm9jcykgewoJCWludCBzdGF0
dXM7CgoJCWlmICh3YWl0KCZzdGF0dXMpIDwgMCkgewoJCQlpZiAoZXJybm8gPT0gRUlOVFIpCgkJ
CQljb250aW51ZTsKCQkJaWYgKGVycm5vID09IEVDSElMRCkKCQkJCWJyZWFrOwoJCQlkaWUoIndh
aXQiKTsKCQl9CgkJaWYgKCFXSUZFWElURUQoc3RhdHVzKSB8fCBXRVhJVFNUQVRVUyhzdGF0dXMp
KSB7CgkJCWZwcmludGYoc3RkZXJyLCAiV29ya2VyIHByb2Nlc3MgZmFpbGVkLCBkaXNjYXJkaW5n
IHJlc3VsdHNcbiIpOwoJCQlyZXR1cm4gMTsKCQl9Cgl9Cglmb3IgKGkgPSAwOyBpIDwgbmZyb250
OyBpKyspCgkJdG90ICs9IGZbaV0uZG9uZTsKCWlmICghdG90KSB7CgkJZnByaW50ZihzdGRlcnIs
ICJObyByZXF1ZXN0cyBjb21wbGV0ZWQgZHVyaW5nIG1lYXN1cmVtZW50XG4iKTsKCQlyZXR1cm4g
MTsKCX0KCWZvciAoayA9IDA7IGsgPCBIQjsgaysrKSB7CgkJZm9yIChpID0gMDsgaSA8IG5mcm9u
dDsgaSsrKQoJCQlhY2MgKz0gZltpXS5oaXN0W2tdOwoJCWlmIChwNTAgPCAwICYmIGFjYyAqIDIg
Pj0gdG90KQoJCQlwNTAgPSBrICogNTsKCQlpZiAocDk5IDwgMCAmJiBhY2MgKiAxMDAgPj0gdG90
ICogOTkpCgkJCXA5OSA9IGsgKiA1OwoJfQoJcHJpbnRmKCIlLjBmIHJlcS9zICBwNTAgJWQgdXMg
IHA5OSAlZCB1cyAgb3ZlcmFsbCBDUFUgJS4wZiUlICAoJS4wZiBsb29wcy91cylcbiIsCgkgICAg
ICAgdG90IC8gcywgcDUwLCBwOTksICh1MSAtIHUwKSAqIDEwMCAvICh0MSAtIHQwKSwgbG9vcHNf
cGVyX3VzKTsKCXNob3coInByb3h5IiwgZjAsIGYxLCBzKTsKCXNob3coImJhY2tlbmQiLCBiMCwg
YjEsIHMpOwoJcmV0dXJuIDA7Cgp1c2FnZToKCWZwcmludGYoc3RkZXJyLCAidXNhZ2U6ICVzIFst
ZiBwcm94aWVzXSBbLWIgYmFja2VuZHNdIFstYyBjb25uc10gWy1yIHJvdW5kc11cbiIKCQkiICBb
LXQgdGhpbmtfdXNdIFstRiBwcm94eV91c10gWy1CIGJhY2tlbmRfdXNdIFstZCBzZWNzXSBbLXAg
MHwxfDJdXG4iLCBhcmd2WzBdKTsKCXJldHVybiAxOwp9Cg==
--00000000000088f0c50663abf05f--
