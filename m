Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344580;
	b=hA2ZQDC6qG8qDEnBq9HHV3fTitZxXnIUElBptWX2vhKtLABQPdrhvjA7fh1Wf+Hi7VSN
	 Z3O+t5afHRs5v0hI4HsO5udYFEfyIZzO8uYkkhsKIlTG37PUuXxb1TAkYCNZxWK4GCunD
	 v6nOwPnsFWo9YQYCVr0+BfPF5AQAcyKID99rlU+P9uMCjDfJzLKzIlM/dNLCHpstNMKxF
	 sMswbOcdFJi98gZLFznP5gfdetx5qFjBgj3IcBLwlIC00AoZhz+d3CZTRkiHaDC/xRFbl
	 pGlFohtvQr8Abtr2L5TtI3rqm1lS6zQWyjUONxp2MqySOKXvX7Uvz6K4F3N1WFP01dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344580;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=TpYKclUkeUPV8AGqIjY6bgsacVbfJtpmWg88ior7IX4=;
	b=PD/XomDHz2JqbgabMwEKuezFDrtzZIRdbu7TO6wXf98ro9cmcQ4erXASAEsNCsEzwwYR
	 5PMRun6yzuUMiQQPmsVyhTG2S4nPA3RNE9+vAbhLlput+GfB/x8S8+4TXapxxAv6gATHd
	 v/sabQ47tr3zHrHw9bEhVoa7zXyMS8oZVMTK8ztcmWlxlzO4PpW7qCzlP8zjxUK5faZB1
	 4tgCaINxmRbp0X5/vchv8IslRGxFMuYR0YKNbDPA4rD30YfFoKoi5bg2eLrQw3cDwELp2
	 UZdf/E9DehtkpNKEN1usYdvlgWczYgR5pmF7LMEHHf/z8UN6gEuiIYGGaSsjl55fkwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=peUfmF2E;
	arc=none smtp.remote-ip=95.215.58.226
Received: from mta1.migadu.com (out-226.mta1.migadu.com [95.215.58.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4819606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4819606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=peUfmF2E
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JtsDETcC580Ydw9xs2JlFzjk/DN5LvGqKX5dCSZ67ig=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344577; v=1; x=1797949377;
 b=peUfmF2EgpyQy6c2aTQUs9e4AjDI96farOJw1p/NxGwuJLpyR1KeeJO7p00nlqiUW1uFRD2l
 Dq0nUR6vSfa0mpsUUhcyL5IYLFKPQr05aRm6HGh83eKyKobi0NDuaoex0vc1ZIwqrUcJdb3+me1
 c+/HwAOYexRD/obJbnUdYDIk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dca5a2ff85360666;
	Tue, 15 Dec 2026 14:22:57 +0000
X-Mizu-Trace-ID: dca5a2ff85360666
X-Migadu-Flow: FLOW_OUT
Message-ID: <4cb3e413-b8d2-4769-aa5b-5d5195046e0e@linux.dev>
Date: Tue, 15 Dec 2026 14:22:53 +0000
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
Subject: Re: [PATCH] posix-clock, ptp: Split posix_clock_init() to set vclock
 subclass early
To: Prabhakar Reddy K <k.prabhakarr84@gmail.com>, tglx@kernel.org,
 anna-maria@linutronix.de, frederic@kernel.org, richardcochran@gmail.com,
 yangbo.lu@nxp.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261213163226.460433-1-K.Prabhakarr84@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261213163226.460433-1-K.Prabhakarr84@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 16:32, Prabhakar Reddy K wrote:
> Commit 8db547d3ecd3 ("posix-clock: Initialize cdev state before
> publishing") added a down_write(&clk->rwsem) error path to
> posix_clock_register() when cdev_device_add() fails.
> 
> For PTP virtual clocks, n_vclocks_store() holds &ptp->n_vclocks_mux while
> calling ptp_vclock_register() -> ptp_clock_register() ->
> posix_clock_register().
> Because ptp_vclock_register() only calls lockdep_set_subclass() to assign
> PTP_LOCK_VIRTUAL after ptp_clock_register() returns, the virtual clock's
> &clk->rwsem still has the default (physical) lockdep class during
> cdev_device_add() and its failure path. This triggers a lockdep circular
> locking dependency splat against clock_settime()/clock_adjtime() on the
> physical clock, which takes &clk->rwsem before &ptp->n_vclocks_mux.
> 
> Split initialization into posix_clock_init() so ptp_clock_register() can
> assign PTP_LOCK_VIRTUAL to &ptp->clock.rwsem before posix_clock_register()
> publishes the character device via cdev_device_add(). This fixes both the
> cdev_device_add() error path and the window where userspace could open the
> virtual clock before its subclass was set.
> 
> Fixes: 8db547d3ecd3 ("posix-clock: Initialize cdev state before publishing")
> Reported-by: syzbot+8814eb62f4237492f201@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=8814eb62f4237492f201
There is another patch [1] on the mailing list, fixing the same issue,
and it was posted slightly earlier. Let's wait for its review first.

[1] 
https://lore.kernel.org/netdev/20261213145847.1992-1-kerem300yt@gmail.com/

