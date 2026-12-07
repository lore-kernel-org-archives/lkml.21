Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655532;
	b=lBQ8wKKR2WitRbCjdrgjYjNuAVw9eZG20hpxzSxfe8zPN652JWtloFguQ6remwXoLuru
	 wEUPygj8aScuFviUe1xQhYbgkUxJ7MQa+2iGBfzoOUVvuAbCcRlAUdgLZKPsXPoAY+55q
	 2KplxOsYpwEP5XWbPqMEZCK5WODHPqx8RWq5UMqKH++R8BlNqc1beGyS+N42u/vZjVbRF
	 sTLD2Q5hVlIe0KF8xl/FUSJo0Qhe3py7EyakQKQBShqULOg2TqOKxuXhKyKSS7NENkeQ/
	 0d38iiORQ7GuOLhkFBCFUUhVgLqchGXoCb5p1NoyynVAV4Xez5P8X+OGhNPY507rqXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RtLoNHgVpvX57J92bMOyhXvf/Spr0dzmiYI4ShWM+fA=;
	b=c7d4r2vJ4tOKYBRVUJGgGJznrlQo8gUP3MefQ1EECuo5dQTs7PJJ1eJIbjBGTCGnKE6Q
	 MFJTQaNlBCLORpYFlfzcFCmpkNEku8SyZNnhl3H2mtbvSNRqi3RtMABtbdn5UWzRoEazy
	 q6xHDbqc0gK2jKuXsP/jKN3xXKMriH8mq/Wu9xIP5Zj3LgDY7ugFPlA+gYCmUx3Jitrhc
	 dSs/14qo33Y2NQKW/fei7SYdmx4W/JH0brwt5+W1I65DPK6KOiuERPWWAh2Dbj6d+oBB0
	 FJIi/VqQvNQYQ4Or9aIEKPfG+atpeC7OWs3JYFGWNbiqmRU6+o7fwAs3RKlGQf7HgYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=er+pQrkk;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C692606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C692606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=er+pQrkk
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f041f88577so19955555ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796655528; x=1797260328; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RtLoNHgVpvX57J92bMOyhXvf/Spr0dzmiYI4ShWM+fA=;
        b=er+pQrkkmnEAyqWGsjw+fpw0bM+VW0UY8oySw0wOqQVHbECNQDeNMgZZAm8hNe1V/Z
         HmwyotH6UzDHFjvxXDd5oLpXPR/+S+WYG74eoxb+uDQf0kL6EypTvv+OKAza1+vDo7Kg
         jZikT5jzIcQsxvTsJFo1LWtqBiHdmDmgXuQzU1eZRfRUttdGZSs5me0Af6H4WYssms9x
         RVyWAC+LT1zULAFpAN+WADayTNrNg4PaaClyM1ehhZHO9QOH775258Lr3LFE/ZsEVSI6
         fLLH8LPZblxC6IDzX2RQQHIAA9SgGFHoFLL4KqFt8WCtcV4Kfn3uOPP9/3zCgwN97pUD
         /QEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655528; x=1797260328;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RtLoNHgVpvX57J92bMOyhXvf/Spr0dzmiYI4ShWM+fA=;
        b=A0WHmL+Zix2UUabnVmMNTQAjtIn5jdkorgsoZW2BPg7WXSMe56cSJbtTucd8HurydE
         yDIGRpP47+VRypjYpaxgDwx72LRf+Cqn35oUx72mwO+8wiL+lj7I30oAdbPvMRS5Z2MM
         QTuITdCXSTuC52JQxasBHBYEZRFJb2etXdMe+4IuJkBXrb88RsYTCrruSqCW3Z61+LAc
         6Ph8eiZ2WQYjBKN1/WoHTgA2Mvil/Dtj5Wwa+kDf0TJuLnRYVK1RZ2FiCws9b4Yu6Ppn
         XloHx52bFndtcbKHe8R/1ejpY7fzjE8qzTmYAOeT6NU/+wMYKguZuvBacPP1ohpOE71U
         f3Lg==
X-Forwarded-Encrypted: i=1; AL+hErF26lEtBI09ghI1C+OxVT7ii1oyVPsDQlH2L/d5kMu6Xw9KWOwA61AKAeJBcj7HbsLllsjpr3T8n2xM0eI=@vger.kernel.org
X-Gm-Message-State: AB4q+uES7sBgJtu5hHm1aeevVvTOTZA6hzKuvJpYH5TwXJEqLq959Z0B
	kUqHC16UMjgbjRVF0wig0cjRon9otGwITpjl4lO/NFJSohy6ZUnXLyrUugWdPcGmr6/Ddd2Hj2k
	Zmfp5
X-Gm-Gg: AZFdTZd4WPqEusdGW1z9THTgZY9CyGU37m0ee2zQ/Qit0zB2Mzbu+2kDkuoKCOrXXpm
	SKDzWyD+YP/4Im8+Nf097CJPbalhgyDnKJGRjONLYi6DkhLLiI3N6TBNjuIV7jxmhmIUOFPcN32
	FybANAI6sB2YTWIYk8O24Pl/+Yl15KY3lrzwMeVUehCqsS00vip0cnUcVVa9gWUf5rRRyA+3DOh
	tD690hT2PPIRXmxBgjk8GQhiD+zdK+7DuDcFq8eaVAueddfTB1WJIfiZriC3cdhaSzEo+M4BNEj
	8BCMpdNgvJIXU4sySRpl1sEJiXnr7EXtd/TAJyEaORU6t2rAIBmxr49loCNvmiFxu/7ILSKsiyy
	zCZB5JJRenZ4WQ0jFQie8sCeJ1MdfIlsFfGxpVU56e7SWRu+nwxAfhsfp0BjH39JLjQgb1n0zYx
	XCjKiztY8F1K5KtCWhZceURd3D6pqjJUu6JQuYdVTKgKkboX1wU3X6ayJKY3TO72OdFdacaOILE
	Myumpn+sQVFwOvx+Bb34hhRQrfkVy6TAaJSzkzm8d1ce1lFJsXmp2FBmu7kihzJ1a3w2laiAxBW
	VSKfUkin2zrDe9f+vY3pMvasYc0kV1w=
X-Received: by 2002:a17:902:e5c2:b0:2ed:790:b8f8 with SMTP id d9443c01a7336-2f1b9ec75afmr110885085ad.2.1796655528305;
        Mon, 07 Dec 2026 06:58:48 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:b830:fd4c:1e50:d4f7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941c5dsm51717895ad.54.2026.12.07.06.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:58:47 -0800 (PST)
Date: Mon, 7 Dec 2026 08:58:45 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Chrispine Tinega <dev@chrispinetinega.com>, b-padhi@ti.com, afd@ti.com
Cc: Bjorn Andersson <andersson@kernel.org>,
	linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Francesco Valla <francesco@valla.it>
Subject: Re: [PATCH v3 0/2] remoteproc: k3: Recover a crashed remote core
Message-ID: <axbJpfTXcNcAUSIE@p14s>
References: <20261122221755.88160-1-dev@chrispinetinega.com>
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
In-Reply-To: <20261122221755.88160-1-dev@chrispinetinega.com>

Heads-up to the TI brigade, I will merge this set later this week.

On Mon, Nov 23, 2026 at 01:17:52AM +0300, Chrispine Tinega wrote:
> A K3 remote core can tell Linux it has crashed by sending RP_MBOX_CRASH,
> but the K3 drivers only log it. Nothing reaches the remoteproc core, so
> the crash is not counted and recovery never runs. The core stays halted
> until the next boot, with its rpmsg channels dead.
> 
> Patch 1 reports the crash with rproc_report_crash() when the core is
> RPROC_RUNNING, and keeps logging it otherwise. This applies to every K3
> remote that uses the common mailbox callback, while leaving IPC-only
> cores and the probe window untouched.
> 
> Patch 2 enables recovery on the M4F when Linux booted it. Its stop is a
> plain reset, so recovery does not need the crashed core to answer. In
> IPC-only mode recovery stays disabled, because it would boot the
> firmware Linux has, which need not be the one started before Linux.
> The R5F and DSP drivers keep recovery disabled. A crashed core there
> moves to RPROC_CRASHED, and can be stopped and started again through
> sysfs. On the R5F, recovery itself would not restart the core yet: the
> reset it needs is applied in unprepare(), which recovery does not call.
> 
> Tested on an AM625 board (BLIIoT BL350) running TI's 6.12 kernel with
> the equivalent change. The M4F runs Zephyr, whose fatal-error handler
> sends RP_MBOX_CRASH. After a forced fault, recovery reset and rebooted
> the M4F in 71 ms, and Linux kept running. Mainline's M4F stop is the
> same plain reset that this test used for a crashed core. The Zephyr
> side is https://github.com/zephyrproject-rtos/zephyr/pull/125770.
> 
> Changes in v3:
> - Patch 1: report the crash only when rproc->state == RPROC_RUNNING, and
>   keep logging it otherwise, so IPC-only cores can still detach cleanly
>   and a crash queued during probe cannot outlive a failed probe.
>   (Sashiko review, pointed out by Francesco)
> - Patch 2: unchanged.
> - Rebased onto rproc-next.
> 
> Changes in v2:
> - Patch 1: drop the duplicate crash print, and note the R5F limit in
>   the commit message. (Francesco)
> - Patch 2: keep recovery disabled in IPC-only mode. (Francesco)
> - Rebased onto rproc-next.
> 
> v2: https://lore.kernel.org/all/20261116184146.1897281-1-dev@chrispinetinega.com/
> v1: https://lore.kernel.org/all/20261109054830.42715-1-dev@chrispinetinega.com/
> 
> Chrispine Tinega (2):
>   remoteproc: k3: Report a remote crash to the remoteproc core
>   remoteproc: k3-m4: Enable crash recovery for a core Linux booted
> 
>  drivers/remoteproc/ti_k3_common.c        | 12 +++++++++---
>  drivers/remoteproc/ti_k3_m4_remoteproc.c |  6 +++++-
>  2 files changed, 14 insertions(+), 4 deletions(-)
> 
> 
> base-commit: f39ba58941efa63e6c7d10d53d183d6077524bdb
> -- 
> 2.53.0
> 
