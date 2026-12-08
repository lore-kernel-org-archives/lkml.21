Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742273;
	b=5gh0FkmbvRuYZ/BACxun2O0+J2IExNq3jl/PIyfuAOBffJk96jcBMCBlCj+A9b/ROmqV
	 SHpz83P0ZtZ90TtiGCJj0NY3wJl3aSnb0Ba+KOFDnpxGKHlyoEi9gb9yY8hbEzAk7rcrO
	 /Kugl6N/+TmY9VYBjGBxLn0z1bKvjC1EzYpi6MENgx0g89W1UyyPX5fSomZ3Y1Z+B6Nr2
	 LXxFR8ZD58pun7/G/pta7Z/RsU0cGUdEsvMpR+CGXumIKByA+pQCKAJnxU3juL+Bi6zvY
	 02uxUrEH50xHzCGq/hYHOxmc2UO0QAyeJBOo8FCFyDs+kYnIo0cLj3njnLCJRRCvHzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ytj8d7jDF6N94mVvBQBdZjiyXjqKK8eONHGMMa3HzLY=;
	b=bGfbBqkjIAFTMB2zYZv+SNDX8Nx34pzvk3VUyo2ce07vZxza7cm3Uavx1bUqbP6rJ+E8
	 ftyBESrSH6/kUe4AEg6Vl/qkDrQKITy0SaEWHCHuPo8zzWy1z66/lgGrw5gGPvptf/JOA
	 URG8Yr+CVbuivmh5A1PSYnBksnxwMPlxSj7Oq3dsq4BVzxvSmFU7z6kUptnNJ51QScOMZ
	 ub4k2+YmD1kLVdafa7diUCbfZLPuQlgj7gQxlTjudrB1HGOGqI8RBkqLFzY14HWDZUDtB
	 IBiWxOpzSb5fwuhQLttfN2oXFPF1s10clOhkQWLAAFyuaxLYttIbITYJiNkdXuFAIvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eYsMoby2;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569DD606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 569DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eYsMoby2
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so1104699b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796742273; x=1797347073; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ytj8d7jDF6N94mVvBQBdZjiyXjqKK8eONHGMMa3HzLY=;
        b=eYsMoby24GRwijnIwEVNQRM5Kl7CcsGgCzjj0jvbuOLzBFYKihWXodILCR7wE11oVr
         ctzRBTjJrhLbCpeGaauDHL6+HKF2mIjNkYmG7/9Qd85mYowYLiQYiXP1lFl9AckPX8eQ
         ESZzFqjlN6p6DebqZCzTP36X4q3UAOLeE7mJV3BleReHl+aURGj6irfo6ceH3+t4bvZs
         OaC3HsWQIB7OKITsbWbZHljrLANpsVoxkFI7c4xSKgzsp/n49TEaLnc2+89/MxZGo00i
         eXwq4mYiKS2g52RXiw4bEpGUUtNkAVLmssJnfjUdg9vlqK62G/JQ39dt5LlbQIQzOGMQ
         aX4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742273; x=1797347073;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ytj8d7jDF6N94mVvBQBdZjiyXjqKK8eONHGMMa3HzLY=;
        b=ZgFCurQqa2hHPN7F0TKSxroLX8mDkfRfD6zmmi+mAc/IRjPtRja3bQS/orMg1asZ6y
         E6a+qNMgANW40tV31Z3ayGJ4C62Pf3r54UYaGt88KS/gSNwN3JaUN+yj9Aj6xwCVuJiG
         kJ001ZcgbmLL4pysH4aPUr0yTdeS1nNPFrcE5Bc6Z79tL4mlf5SWcetTOfovsAmNxgyS
         VZ/Tuc8Hg63Xc39G6GL1h7p/pCbaEG54RrO+CKnml4gGNsIFrmKF94yumbtBT/rbz+n/
         uKJ0a0N4ZdH653zCjC1uZuDIOupndHAPEd4AP21WZ1Aj2/R8TgISZj/Ymza28G/wcU/Z
         W2kQ==
X-Forwarded-Encrypted: i=1; AL+hErHwL1fJl3mBHHm3B5VmJ5Lh8GlvyiY838sYy4TrKYmsgAc9N1bc54Ob9dxIqyvv533gZWhkeNZuStUUYgE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gOxjIIUw/GLl1f6WHYGgEMBYoYSw5T6iX5C1JyicaeKoarSFG
	LA8GmAjKKS9alQ3mwPcNQAQ0rCcrk7MynpKN4ZbJW9uGZ1a6tLObRAViaJlAaRsFiQ8=
X-Gm-Gg: AZFdTZdFp4z40qZ6loTJLWWvtDREFsdJFCydZKcb+YE6KvpZWDkQBtkgevfdBN6fi9S
	zuI80OzAX5tv0EBhQ4QoSEgRyLHcLk3DTZeXrZreQMYeUBWuieZg4tCzO6VW1gHyrgC8ZDltjxj
	0JAfSewZLK7h7hMcNJIlwevt0htq9rtjRpnJfDWOjN7fYbXVhUL/ZxBhyvopC+L/lh3aRjNWOcK
	u8IaNAgHOA3fVtNB0gIb9xqhul8aWlAG4W/0RoMmhedH1i7syGdp3LEftLqpz3ftlAZsvSNDTqr
	3h55PlGFWuwae1Codr5zzQeccjAcOcNKhj1Fj9wHagcSQHWI6KcBARwTKddV7j6/BIIOPMIzjAW
	dN3fO7VmdCz+QXOtHz+q+ZmEgpMQfWEcFX4tz4ippU/gz8tf6bdJFesdKIRUdEO48bV6WlKry5t
	sJhxxnxUzJtd6r6K0FBbO5DB5I5Qkv8JoZmsm5p1ZsRFo2CBR7R/ZZ85Sq4gTb6PiMUUAqrnaBp
	gStlYHnAWt9Vz8dOqfjCZQKVPhfMfv4wVliyVEmpHWiC6pQi08bt3r0hdqA2B2k9stWzOjGU7Pc
	nrtJuVLSGAIbs9kNsExWwadUZi+zahA1BM9HhiB+NB80kmB4VVA=
X-Received: by 2002:a05:6a00:230a:b0:8e1:533a:7864 with SMTP id d2e1a72fcca58-8e1533a79acmr7281436b3a.40.1796742272615;
        Tue, 08 Dec 2026 07:04:32 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:3cc0:305:3786:f7bb])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1341ef1d2sm4479727b3a.8.2026.12.08.07.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:04:32 -0800 (PST)
Date: Tue, 8 Dec 2026 09:04:29 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Chrispine Tinega <dev@chrispinetinega.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Francesco Valla <francesco@valla.it>
Subject: Re: [PATCH v3 0/2] remoteproc: k3: Recover a crashed remote core
Message-ID: <axgcffsnh5lsySLk@p14s>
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

Applied.

Thanks,
Mathieu
 
> 
> base-commit: f39ba58941efa63e6c7d10d53d183d6077524bdb
> -- 
> 2.53.0
> 
