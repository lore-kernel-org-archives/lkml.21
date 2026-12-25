Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798180892;
	b=1rRpnuTrspFOQ28xV7hx3mgClrXgGSBADM9ZTjCYwRtMq3kB5edHOfMU95UIc63+HJ+W
	 kauvSt7mrysk+5+L9aftR5gNB8bT2krKmlBwcv2Z1xQBZYpJGHXkhoPFScexVl0v49tXZ
	 7B4SXfoXk+SvIxRrmSTR07gg9rW8xSvnSZD5Wbwf/LSdx3s/wuXlTf0LJMbE5n5tHC1Cj
	 CXPhtM3smYQhkYH+v6cdxDchCbQosGECgjcDqUk+Wp4K7Tz8u+4b0ZOY2HUp7HeSJ7Gbh
	 UebzWSnHU56h3dopiPUQ8cs9uzEp0uJA0QLR+btf6PlkoymW92tbUJ7GdcvZgeOjg2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180892;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=bop/5qsH20M4fg3Dzo2+n5YnTFuKHzRG6Sag/1nzA4Y=;
	b=38RBLQrC3AviAl6KnESrJ2y+H7gGItZ7BUnCqnlmL2CWixgB1gS8SSV25mVsIMJup45o
	 Podp7pI0nNbM+66KKYLHkULoGbGx9liIFenu519rxcITvQRWljS1o6xLdfsBA+Q9T2eH5
	 7wD0URIgDDrlowP6+R4wdHo5inpohdprPFQ/SPXKhxdSA3/Y9rqXVVRdsaLmAoew+gW36
	 dmDPkmEFIEpohFPuDdQVIeHpdy2wklg2GH0tf428urF5eBSGVaJ4vSlRb4J3ONqB8XwWD
	 d/+x2/psi2Uneuda5BTIQhVYcJ1toJeGTSE+oU+3apIkvOGO/6uRxaKkdnnTRhWlOkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etSrpUnU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4C7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etSrpUnU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798180892;
	b=rh7UyJL47mmnGuRHr51//2AYd+sUJ9bSUDYua3IXh0LkxNQPIuQgN9xaOYULsGn4p1pv
	 nxEGl/s0CLtqYIOECQP4MzF9Uu7mrF26p7xthZ0xu7oVbO4QFOIRbi82AFOCscgOJdkCn
	 HwL9L7V29xlcrV/TSkrTl7a5Z0Y7h9mk3O8g7noQD2qgjlrjxwyxdY9Y2KhMqEWQfz3rS
	 cgNqsHPiQ1gQDpYtEnPEnvrE79zkC0iBa/Ouy5QE1ZxcEcBnL1OiVYhUI0C9nbFiVSoaF
	 035N+2UohzkxVeXjC7FRT1gV/GrQq1pcmfb7hUl+9KQxTd++ABoht8YpB76Y2AdyyZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798180892;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=bop/5qsH20M4fg3Dzo2+n5YnTFuKHzRG6Sag/1nzA4Y=;
	b=VDWJmEoUzQA1GC28GJUCtClRb/jGIfuTb8S3zWbrN3rDwYWDVXQHvYo5Te7Uwkc17YoW
	 edYUbtNN7W6+Q6SPH/PVG2XTuuaNLXXJSPl7XtG7hpYh4VOuxTLQtJgxXHzI7V+IHwBBv
	 GBQFNVppaJJZA0dZ8rXcB8UYeiCjOwSmcmrztL+h8kIfoWELThIdIIH1HhXDuegFQlVw4
	 sLtACDaFxTjhuu4Uodmg2GDNCagR/j4vCTW9M+J/j/g/whjbEYLpiJKExR4HO93T+cVH4
	 7rA+uHb1E3u557vsKdUWe6dPFPvpLbE8OlI2rTAC2jROGX2OSES2JhI6pRukftREvlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A9D6B1F000DA;
	Fri, 25 Dec 2026 06:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798180892;
	bh=bop/5qsH20M4fg3Dzo2+n5YnTFuKHzRG6Sag/1nzA4Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=etSrpUnURoM1+9tWCH1hB7kyeu9sH0xakHerzn30uke+ObOql8SbtUID0FgN2EdIK
	 wEDHwK/BO3ApRGMRdJN5Hkc+D80YPmGAzM3m0N98gYMWzOj4AVuHwJCvGMKXBt2rIE
	 Qt6U4yBFLpET6ERo3VFSh85xuUtO78F1fopLr/8Zbg+NzSLms/rLjUb93fBNs3d1oe
	 Nwrq490JKrspyN8fxEwoR2TFwmZyuJFlE9x/xoHYJjmhb+hynN1YMtyB/mv6ecFb4Z
	 JxzuFMo0n2sqW4tMOhjNqKjpGVpLIALoqV5e+3QH5d1CoVXXDHNv03VWaL9bxNBs4K
	 WUlNszcXArFww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 26ACB57871;
	Fri, 25 Dec 2026 06:41:31 +0000 (UTC)
From: moongomon via B4 Relay <devnull+moongomon.proton.me@kernel.org>
Subject: [PATCH RFC 0/5] delaytop: rank tasks across the full /proc scan
Date: Thu, 24 Dec 2026 22:41:28 -0800
Message-Id: <20261224-delaytop-full-scan-v1-0-382b64f85d05@proton.me>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABgQLmsC/yWMQQrCMBBFr1Jm7YAdJKBbwQO4lS4mydRGYloyq
 Sild7fR5Xv8/xZQyUEUTs0CWV5Bw5g2aHcNuIHTXTD4jYH2ZFqiA3qJ/CnjhP0cI6rjhIYMH70
 nMtbAdpyy9OH9i97gejlD95c624e4UnN1ZlkFbebkhqqerEUyrOsXKCasVJQAAAA=
X-Change-ID: 20261224-delaytop-full-scan-626a9dd226b6
To: Andrew Morton <akpm@linux-foundation.org>, 
 Wang Yaxin <wang.yaxin@zte.com.cn>, Fan Yu <fan.yu9@zte.com.cn>
Cc: linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798180889; l=3086;
 i=moongomon@proton.me; s=moongomon; h=from:subject:message-id;
 bh=uQJx/Vf4QBkaDOXnDRHqdDbBrHYv4bfFAtETbZ2FB8Q=;
 b=/S9At72PplyjJ/ngPR2q4XogYzl0my1Hzn88NuF4BUnX/A0/vc+cxDE7GhufWJQL2Y+tvGY9A
 o6YWZ3aHtMeC/P+u+H+V5ncPWK6i4XY4pIuo1UqfCwTg8TZ8+MasGW+
X-Developer-Key: i=moongomon@proton.me; a=ed25519;
 pk=i7+pRzIcoe7nyAa7gS+ISDSXTIMydkvbEziZ7A9ZhlY=
X-Endpoint-Received: by B4 Relay for moongomon@proton.me/moongomon with
 auth_id=1976
X-Original-From: moongomon <moongomon@proton.me>
Reply-To: moongomon@proton.me

delaytop stops at the first 1000 successful samples even though -P
limits the displayed rows. This can hide the busiest task for the
chosen delay metric.

Patch 1 scans all visible PIDs in bounded space. Patch 2 checks
for quit during a terminal scan. These can be reviewed separately
from the optimizations in patches 3-5. I would welcome feedback
on the cost of the full scan, and in particular on the lookup
order in patch 3.

For -P 20 with 5000 sleepers in a single-vCPU Linux 7.0.13 QEMU
TCG guest, the median times in milliseconds were:

                    PID queries   comm opens    Scan    Quit
  Before                   1000         1000     273     232
  Patches 1-2              5052         5052    1120      29
  Patches 1-5              5052          162     408      18

The builds ran in rotating order for six two-scan trials. Scan
time is measured from opendir() to closedir(), excluding final
sorting and output. Quit time covers six separate trials from
queuing q or Q on a pseudo-terminal just before the first PID
query to process exit. Output went to a file. With 500 sleepers,
the corresponding scan times were 143, 135 and 60 ms.

A separate end-to-end test used -P 1000 -o with 5000 sleepers.
Median elapsed times over six runs after warm-up were 344 ms
before the series, 1495 ms with patches 1-2 and 1349 ms with
patches 1-5. These timings include startup, sorting, output to
/dev/null and exit. The original stops at 1000 successful samples.

The complete ranking still takes more time on large systems than
stopping early. Skipping comm reads saves nothing if every score
improves on the cutoff. Opening comm after the taskstats request
can also affect sampling and diagnostics as processes exit. A PID
whose name is inaccessible may still cost a request even if its
score is too low to try reading the name.

Guest tests recovered late tasks sorted by average CPU delay on
Linux 6.12 and by peak CPU delay on Linux 6.17 and 7.0. Tests also
included full-sort comparisons, simulated failures, short reads,
and interactive input. The figures above are emulated timings.
Bare-metal full scans were not tested.

OpenAI Codex was asked to investigate missing results, compare
ranking methods, reduce scan and quit latency, and review the
changes. It wrote the code, tests and messages, ran the experiments
and reviewed the results.

---
moongomon (5):
      tools/accounting/delaytop: rank tasks beyond the first 1000
      tools/accounting/delaytop: check for quit while scanning /proc
      tools/accounting/delaytop: skip comm lookups below the top N
      tools/accounting/delaytop: read comm without a stdio stream
      tools/accounting/delaytop: reuse the sender PID for netlink requests

 tools/accounting/delaytop.c | 218 +++++++++++++++++++++++++++++---------------
 1 file changed, 144 insertions(+), 74 deletions(-)
---
base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
change-id: 20261224-delaytop-full-scan-626a9dd226b6

Best regards,
--  
moongomon <moongomon@proton.me>


