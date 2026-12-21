Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872189;
	b=eLM1RfEAJkKGwEX5FM6scUs4ThXKFOiG4afTUkjLFKWxb6Pi09slxv2PgVx4NAjqdKta
	 aLa9VejV12kBEDr4NeFmpQcnOklRBQxn3Px4FCTo/ahACrU1rqGwR/2Ux92iAlVJ8jEIT
	 lOcKeEsh7MBkLZN2/wUqfFvkPZt1d3q8+j2AZtkD5PMZBrdPH9ODzrkLbbizzSWuL1Vda
	 7q45cCamON3bDghwVRJJXQeXdWhFNHnzeR2Yz4Ps+0mfAW0tN2MPTnmRyBBG59fjCnn0S
	 8DHOmAcNGB/jReWr7glrW7toAqft9h7cBi6ig4qWiPmGw5cYtqiwhzhkMkM8mbgA2FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872189;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IdvUrqAQC6Okqnf8v/Xlh3bxT+RfkNfAuzE/0t2pnK0=;
	b=ACxmTNsXKzNh3cLSxeXoVcRrykdyZ6eswXsU0cjOUNL2qAPfPdEoejGz7WKoK8fEFJcn
	 ZOJEhcyFLpxtBWPL5KZF0JfRFMPkLLH4xQwNNjRSZG/EYbRt+BsSjt4k+BfDpjMlq0Zm6
	 FMFV6J5Ti1ZYqQF+myI6KbvwBEyhFyVRTsEiu1A/2It7jbfmLm0cnkZdEGE6Q0Tc2iHpm
	 PUKF49uSL6FVLaeqfgVfpNW7FvXvqlWkq/IXtgNUMGZbpPNAKBXvuEQ4fnd93Imyo/Gok
	 b+h0b91+o8uXDmltuI/G5jPelVqwwWFmbzutm3qG3FeQAPMskIvZ/CBbtoTxSfAKXEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XbzNw8ED;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31573606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31573606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XbzNw8ED
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C0CD41576;
	Mon, 21 Dec 2026 08:56:25 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C59883F86F;
	Mon, 21 Dec 2026 08:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797872188; bh=ffSLZSw+uUb6vbpayGu0o707SEAuT7YgE9tt8tB4870=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=XbzNw8EDe/KjAv+LnKQd3H+gTiUBWSyUrOHRv0LYHoNbCalcAxD324cRTQyRb2ZYH
	 7dX7MRg/54oDgMjCxaZPjj9f701ihGUYzoaqNInzKHHW4KTAT1URHwrvs035kOvIxN
	 ejywJLj0nrH2eEOlFh58xcbLmfhHnBCYYztnz3kY=
Date: Mon, 21 Dec 2026 16:56:25 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/kmemleak: serialize scan_thread lifetime without
 holding scan_mutex
Message-ID: <aylaOYJgQz74oFxq@arm.com>
References: <179782980660.186134.4965535990944003511@whu.edu.cn>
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
In-Reply-To: <179782980660.186134.4965535990944003511@whu.edu.cn>

Hi Keqin,

On Mon, Dec 21, 2026 at 01:10:06PM +0800, Keqin Zhang wrote:
> Writing "scan=off" or "scan=<secs>" to /sys/kernel/debug/kmemleak
> acquires scan_mutex in kmemleak_write() and then calls
> stop_scan_thread() -> kthread_stop(scan_thread).  Meanwhile,
> kmemleak_scan_thread() acquires scan_mutex inside its loop before
> re-checking kthread_should_stop().  If kmemleak_scan_thread() enters
> mutex_lock(&scan_mutex) while kmemleak_write() holds scan_mutex and
> waits in kthread_stop(), both tasks deadlock permanently (reproduced in
> QEMU with CONFIG_DETECT_HUNG_TASK).
> 
> Introduce a dedicated scan_thread_mutex to serialize start_scan_thread()
> and stop_scan_thread() across kmemleak_write(), kmemleak_do_cleanup(),
> and kmemleak_late_init() without holding scan_mutex during
> kthread_stop().  Check READ_ONCE(kmemleak_enabled) under
> scan_thread_mutex in start_scan_thread() so a concurrent
> kmemleak_disable() cannot race to leave an orphaned scan thread running.

Thanks for this. It's on my radar already as it has been reported by
Sashiko:

https://sashiko.dev/#/bug/linux-ebeb15e5-7e6f-4398-8d28-5a750a157d70.

On current mainline (and a few stable kernels), kthread_stop() sets
TIF_NOTIFY_SIGNAL (since a7c01fa93aeb), which interrupts
mutex_lock_interruptible(). The small fix I have is to use
mutex_lock_interruptible() in the scan thread and recheck
kthread_should_stop(). No need for an additional mutex.

I have two more fixes in this area, one of them relying on the cleanup
worker holding the scan_mutex during reclamation and the interruptible
lock above comes in handy.

I was planning to wait until -rc1 but I can post the patches earlier
(they are all fixes, though not recent regressions).

-- 
Catalin
