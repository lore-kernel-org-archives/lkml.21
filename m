Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299392;
	b=Oaq7MhzOJwyxTCsW/+BzXpEJDLxOcAUXQGCldc+nbm5RKc5bVUCeIWL0ewz2ArbK4UOv
	 E+WUrh1tQuxomgkKc0BDNG91DWalN5zMJPhME0792/wATwzN8kRWrGNrN0ParNDkeaLFi
	 ygwP+L5HDTzopHF4JxNmnx6XVBfILtAXl1JdhX3RPrObjlXduZ/zuNnypIJlTIq019hHs
	 hpuZ4sDHMPDdyzN8YBVufHpgbcYtRFUczm6lWTA6cf9qh+UTSld+a9HmDDc81MEiJs8yS
	 KnsZz6SLLcyGxkZbGxB2dqzkq8znZUoTOx/N1VT+MQ2Elr8kupqWFEdzpnKbzBHgJlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=emqAATzIjXzxYPEvX9X2eTVYbwWbXViDiJLIURy1eI0=;
	b=tGXavbAgXgqEN5K5tbRsxp3p32X54OHFFEI/5t/mx4vc9y1LCMYo9pjHnm4X6+6hSzt9
	 c1sgyrk/hJsA+GnA2QFM3HGwP9cEjiGqHBdoTVa3rOXQlj4428xcri3U+Q43/2kZoSAn4
	 mKKLJ7tVXoOqh5VeMc5MYbL7wjx0765U2/I6Kec/c0nHTIZ6AIEiJxmWD51ARrMaqpTTn
	 FMvjY8o0+qBvLKZsvXH+xZqzMs02YCDmVe1PasBooEyU488+Y6n46jhkWyohFs4pn84LH
	 RlLkdKbktNNhpKScAbATTax6Mzz4QKyFvm5LWolaT+uk/SNh7KozuGzcRF3QvMTOqYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="I9RljJY/";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2161B606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2161B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=I9RljJY/
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a43c0b706so71884eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797299390; x=1797904190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=emqAATzIjXzxYPEvX9X2eTVYbwWbXViDiJLIURy1eI0=;
        b=I9RljJY/KIACCl2No29pYdBKDaoMMbgfpybK4BjztcAGypfQo6r60tjK3n/8hNGttF
         EZE0Tzwv5KQ2RI+XiBA8ZYKBJjXUT4Ml4htvxSKoXwIimC6vx2/jVGi99hCdCPfChIU9
         R7Z3w2uIoVPXl3s8NcveM9+MXQp+3GNQ9YMTe1IBWyhxWTfUPEXMERQqwCcW7xDHfbqn
         RTpuMjRLKlnSTk6KZJK+3LTBz0zuVcB2e2ak0e3QckyhkgI63dWkDl6xOXx58YGePUdb
         NIAhSrKmlCorL/XhV2XZXLXuj3UZb+4PwBCeVmKibF5GbJWtFV5B4+0giEEBCEC/VqdM
         3eMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797299390; x=1797904190;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=emqAATzIjXzxYPEvX9X2eTVYbwWbXViDiJLIURy1eI0=;
        b=jh1i5BxGOKIAewWyJ5W34BjTdpfBsrJIuzY1VBgfl1U31zxnNHxK9jgT14Yb2mdyed
         C+IzmcL9h25zNpXcfXxYk3T2ZrHqV44YAIOeR3elH0Ma9XCAW1jsj3tJGDcH2gRt6vXF
         FkbQQ6IVr5vON+jsQTA46HwpRfXcfA+nfNTmpfjV/EzgdGf5DwQBInGrcMnp1ISi52Da
         RbAxSwfvamExVjX/fXkdFGDztRz3LaDUEZie+CF6eJ45Qas9UVrvLsLGnP6wNKuBUccT
         auWa2h8W820/u/YpoAzxsfmOYcaHSiwpm3egKxTSy6ZRnLKAUvRn+lQDWxWitX0OtfbW
         E1oA==
X-Forwarded-Encrypted: i=1; AL+hErHOQohSdesmU5scdacJjaUlCjl5h18p6oUaeVAD861S5kFHOqHLgNwan333B9ZrwnBttLsS+TSd/pT9siY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFE3vDBFR50DEY7VcUg2CGCeHgQqZ06J3G8yBSH1UltjZXjTtrS
	rNwnWUxLnGjewi9qz0YlCHfNpErJaaPcwwmfNGqHkQNX3i0hjUh23mQzxjdlnQcLBCQ=
X-Gm-Gg: AZFdTZf/0JSKeXS+O7R7ZbSv8+EiFiJgpLPLmL1qS6FPHqozRdHSRpd9upBoJiGppzC
	f/plo32wqqI5xvKqqRDX4ahdtAfbj5K7QUsNP6QzwUuQa6dWSTA2omO9rjaarOw8jV7kTBZUjLp
	xmZ3w00j1PMnm4UX0VwXFu0jOMoNNPsn+Tx7al1HRJSQFtuCc1jFDuR7rfwi9PHDkbA1wX73j3m
	Iuvsb9oXF6YKJWhL3kxq3d1eych+0SX1QgEbqMBkG8S78Ew3GFfpVG1U6HTV+OKcn4S8e9If+ww
	JbLdDs/UnsXiVjAF5q9S2MYiScVwlE7bjdNW5VqRHt7o1g6LAmwkOGraAthkpb6m1OpAcmOvKZP
	spy1mkn6Nx+dteun4qs7bA7tWggSq/Dhfmo003S3IcHjfWVJ7pW5unxpkrfoRO0l0JGSKemom5d
	tYSkdxJNV9WDHT1R5pwNqbFJAkqtpFdWpBHoKu0HreqDNNNNtQMnmsg/gOpAFlg6CpaGqmmlUh5
	DYPV7BkRA6wZQvg03IQebE2bIEN0jyAKkKNzbfp2f8LpPrmsnhSyqbfuegMInEn65YD+BFOxNY3
	f8J1T5w24V2ihXasV7ZirhnTIWtr6ildfq2M4VON9FGLLREx/oxDfUO3dLrSwc5Jpsqwtj4jKYT
	lzmX/mdJVha5gF043qkmSAkjHF5/cQQd+SBQQeKQOYHsfai3e
X-Received: by 2002:a05:7300:df08:b0:386:964d:45d2 with SMTP id 5a478bee46e88-389fc90bfffmr8996460eec.11.1797299389757;
        Mon, 14 Dec 2026 17:49:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a30a7csm886449eec.17.2026.12.14.17.49.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 17:49:49 -0800 (PST)
Message-ID: <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
Date: Mon, 14 Dec 2026 18:49:47 -0700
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
To: bradley.morgan@linux.dev
Cc: brauner@kernel.org, linux-api@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261211192621.1056520-1-bradley.morgan@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

Took a quick look at this, because my initial gut reaction was "this
should be done via io_uring". So... hacked something up, as multi-shot
with io_uring is the obvious candidate for this. There's a branch here:

https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git/log/?h=io_uring-waitid-ms

which has 2 basic steps:

- 3 patches on top of my current devel branch, adding multishot support
  for waitid.

- Then on top of that, your 4 refactoring patches, and then a few
  io_uring patches again on top for taking advantage of that.

That leaves us with 3 different things to test:

stock   master
1-3     + per-pid hash fix, multishot, rusage
all     + exit.c claim/finish refactor (Bradley Morgan), batched reaping

and then I tossed in your waitid_batch() as well, so we can compare.
Those come further down after the initial test.

All was run on my test box, which is a 2x AMD EPYC 9754, 512 CPUs. And
the tests were run in a VM: 256 vCPUs, 251G, each vCPU

Test case
---------

A fake job server. Each server is one thread that first starts N long
running children that never exit, then keeps W short jobs running for
20 seconds: when a job is reaped, a new one is started. Jobs exit as
soon as they start, so jobs/sec is how fast a server can start and
reap. Jobs are started posix_spawn style (shared address space), not
with fork().

The long running children are what makes reaping expensive: they are
ahead of the jobs on the children list, and they are what a waiter by
pid has pending requests for.

Scenarios
  A  1 server,   16,000 long running, 256 jobs at a time
  B  1 server,   16,000 long running, 4,096 jobs at a time (bursts)
  C  32 servers in one process, each 4,000 long running, 256 jobs

Modes
  sync          blocking waitid(P_ALL), one child per call
  batch         blocking waitid_batch(P_ALL), up to 128 children per call
  iou-pall      io_uring, one waitid(P_ALL) request, re-armed each time
  iou-pid       io_uring, one waitid(P_PID) request per child
  iou-ms-buf    io_uring, multishot waitid(P_ALL), provided buffers
  iou-ms-cqe32  io_uring, multishot waitid(P_ALL), state in 32b CQE

With more than one server, each waits for its own children only
(__WNOTHREAD). iou-ms-* need patches 1-3, batch needs the nana kernel.

One run per cell. Six to seven users were logged in on the host during
the runs. A second run of all of them were within a few percent. It's a
stable test.

Throughput, jobs/sec
--------------------
A: 1 server, 256 jobs
                    stock       1-3       all
  sync              1,940     1,984     2,040
  iou-pall          1,877         -         -
  iou-pid           2,003    27,110    26,715
  iou-ms-buf            -    27,209    27,122
  iou-ms-cqe32          -    27,426    27,172

B: 1 server, 4,096 jobs
                    stock       1-3       all
  sync              1,886     1,795     1,833
  iou-pall          1,864         -         -
  iou-pid             N/A    27,625    28,086
  iou-ms-buf            -    22,457    27,853
  iou-ms-cqe32          -    22,558    27,805

C: 32 servers
                    stock       1-3       all
  sync              6,680     5,965     7,162
  iou-pall          7,478         -         -
  iou-pid             N/A    61,609    60,879
  iou-ms-buf            -   118,784   158,538
  iou-ms-cqe32          -   124,542   160,597

Stock iou-pid is listed as N/A for B and C. Every child that exits
walks a waitqueue with a request for each child on it.

The fast modes in A and B are limited by the cost of starting a job
(~34 usec), not by reaping.

Server CPU time spent reaping, usec/job
---------------------------------------
                         stock       1-3       all
  A  sync                  473       463       448
  A  iou-pid               5.0       2.2       2.3
  A  iou-ms-buf              -       2.2       2.1
  A  iou-ms-cqe32            -       2.0       2.0
  B  sync                  488       516       504
  B  iou-pid               N/A       1.9       2.1
  B  iou-ms-buf              -      10.5       1.7
  B  iou-ms-cqe32            -      10.3       1.6
  C  sync                2,398     2,676     2,411
  C  iou-pid               N/A       233       236
  C  iou-ms-buf              -       117       6.6
  C  iou-ms-cqe32            -       112       6.4

Stock iou-pid looks cheap for the server because the cost is paid by
the exiting children instead: each walks the full waitqueue.

Time from child exit to reaped, p99
-----------------------------------
                         stock       1-3       all
  A  sync               131 ms    129 ms    127 ms
  A  iou-pid            119 ms    9.5 ms    9.5 ms
  A  iou-ms-buf              -    9.2 ms    9.5 ms
  A  iou-ms-cqe32            -    9.2 ms    9.5 ms
  B  sync                2.2 s     2.3 s     2.3 s
  B  iou-pid               N/A    143 ms    143 ms
  B  iou-ms-buf              -     2.0 s    143 ms
  B  iou-ms-cqe32            -     2.0 s    143 ms
  C  sync               20.4 s    20.4 s    19.9 s
  C  iou-pid               N/A    885 ms    287 ms
  C  iou-ms-buf              -    209 ms    119 ms
  C  iou-ms-cqe32            -    147 ms     96 ms

waitid_batch()
--------------
batch is the median of three runs on the nana kernel. The others are
repeated from the tables above: sync from stock, iou-* from all.

Throughput, jobs/sec
                         A         B         C
  sync               1,940     1,886     6,680
  batch             23,088    23,809   107,817
  iou-pid           26,715    28,086    60,879
  iou-ms-buf        27,122    27,853   158,538
  iou-ms-cqe32      27,172    27,805   160,597

Server CPU time spent reaping, usec/job
                         A         B         C
  sync                 473       488     2,398
  batch                8.7       7.7      10.8
  iou-pid              2.3       2.1       236
  iou-ms-buf           2.1       1.7       6.6
  iou-ms-cqe32         2.0       1.6       6.4

Time from child exit to reaped, p99
                         A         B         C
  sync              131 ms     2.2 s    20.4 s
  batch              11 ms    172 ms    385 ms
  iou-pid           9.5 ms    143 ms    287 ms
  iou-ms-buf        9.5 ms    143 ms    119 ms
  iou-ms-cqe32      9.5 ms    143 ms     96 ms

batch runs: A 23,593 23,088 23,015, B 24,174 23,765 23,809,
C 112,768 104,924 107,817.

batch returns the rusage of every child, the iou-* modes here don't
ask for it.

What each step get us
---------------------

1-3 vs stock
  iou-pid goes from no better than sync to 14x in A, and does 27,625
  jobs/sec in B and 61,609 in C.
  Multishot matches iou-pid for one server, and is 2x iou-pid in C.

all vs 1-3
  A: nothing.
  B: multishot from 18% behind iou-pid to level, p99 from 2.0 s to
     143 ms.
  C: multishot about +30%, reaping CPU from 112 to 6.4 usec/job.
  Too few buffers: iou-ms-buf from slower than sync to 66-87% of
  full speed.

batch vs iou-ms-cqe32 (all)
  15% behind in A and B, 33% behind in C.

So yes, I do think io_uring is the right interface for this, and your
refactoring is certainly useful for the last few io_uring optimizations.
Not strictly needed, but they do get us further.

-- 
Jens Axboe

