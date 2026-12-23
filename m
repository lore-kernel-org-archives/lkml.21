Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.108.3.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018601;
	b=MB2zyiZj1h0HMOtNTnecvqlVPMiPnv6XXDosgoXg4CuDY85zkq0JHPcjwxhCgyE27TRD
	 e2u8BUf/XcnGUI8bcllGG7l/iG6oPIyZQJFtxeT9D2nmpWjCepY2cGAan3unKoXcfzKOx
	 XsNBQ6Ntndixnlrb+8RtV7fCh94VkpHC+B5banfydPpwe+Cts1NpcJZJP+he9OocrjzLW
	 SuG7qRvZGS9SYO++YcaVz1QZllu5uZZ1vbDpZNTq4vT6eSyTH17CwxgxA4zUMcwVihbEn
	 3+smY3VTVOdr4cBX2PRtcRh+/eeaYSSINRyxjQ4Cw6MBPbH5jEHa4VbO1/uY0kT4Vjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018601;
	h=DMARC-Filter:DKIM-Signature:X-SMAIL-HELO:Received:X-Sender:X-Auth-ID:
	 X-SMAIL-MID:X-SMAIL-UIID:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D7yB4uK+pFpdYpEP7dnIogYRiumvdsPBxdPyh48MtkQ=;
	b=Pt8rDsfnBY/S4XCTR/gyx8Ix8vrx/lE+Q7DFYlwoTmleVt5nrx5UI3e7ZJCtgm0AW6kJ
	 mkxjSKuqBdpK+xiX9irj+8yvx8V7if1Xeq+oC+e1HIKXF3+OAFXNd+IcFuuJ8c6cj3FiV
	 i+qbkSRLM0HJ9Phys/InaT6rXTAABSP7cG5KG7sStFv+nOYZRJSQS5Nb9lU7suX5Jcaf2
	 EId9eK7zv2B3WpMeJM3unmMWrW4n6l2rIAZ+eHUpRhH8LQsQD6uhsJgN4jM2c0Frq8qrZ
	 tA9TuwP4tVYcGz/a/EBpMeWK+CwZQ7sGzA1CZmGa1kbf1e7jIb8E7wp9aLIse2s3kyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sina.com;
	spf=pass smtp.mailfrom=sina.com;
	dkim=pass header.d=sina.com header.i=@sina.com header.a=rsa-sha256 header.s=201208 header.b=SJoYXbOL;
	arc=none smtp.remote-ip=202.108.3.23
Received: from r3-23.sinamail.sina.com.cn (r3-23.sinamail.sina.com.cn [202.108.3.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3F2606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3F2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sina.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sina.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=sina.com header.i=@sina.com header.a=rsa-sha256 header.s=201208 header.b=SJoYXbOL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sina.com; s=201208; t=1798018599;
	bh=D7yB4uK+pFpdYpEP7dnIogYRiumvdsPBxdPyh48MtkQ=;
	h=From:Subject:Date:Message-ID;
	b=SJoYXbOLbywPoa1l0d1mUuI3AqKAJdnOgsPx+qnHNNyg2U0U/CLv4GL39SumqLUzG
	 vF/RRXhFMn2o3zCaMYEfddBYv2B7TQM2B8tcXkTeIFY+l+IapKh8jLjKIToT5t25km
	 OX6VKFnsHOyc45qL+JN5PnT/TQ2GhqDkmYm3Xhp4=
X-SMAIL-HELO: localhost.localdomain
Received: from unknown (HELO localhost.localdomain)([124.64.22.164])
	by sina.com (10.54.253.31) with ESMTP
	id 6B2B961B0000330A; Wed, 23 Dec 2026 17:36:30 +0800 (CST)
X-Sender: hdanton@sina.com
X-Auth-ID: hdanton@sina.com
Authentication-Results: sina.com;
	 spf=none smtp.mailfrom=hdanton@sina.com;
	 dkim=none header.i=none;
	 dmarc=none action=none header.from=hdanton@sina.com
X-SMAIL-MID: 5135066816127
X-SMAIL-UIID: 3320B24B7BCE4A74910CD62CF2E57B3A-20261223-173630-1
From: Hillf Danton <hdanton@sina.com>
To: Francois Romieu <romieu@fr.zoreil.com>
Cc: Yang Wang <wangyang25@otcaix.iscas.ac.cn>,
	Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: sis190: replace smp_rmb() with smp_mb__after_atomic()
Date: Wed, 23 Dec 2026 17:36:17 +0800
Message-ID: <20261223093617.666-1-hdanton@sina.com>
In-Reply-To: <20261222220132.GA762178@electric-eye.fr.zoreil.com>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 22 Dec 2026 23:01:32 +0100 Francois Romieu wrote:
> Yang Wang <wangyang25@otcaix.iscas.ac.cn> :
> > In sis190_start_xmit(), the queue-stop check executes netif_stop_queue()
> > followed by smp_rmb() and a re-read of tp->dirty_tx. Because
> > netif_stop_queue() sets the stop bit via an atomic RMW while the
> > following read is ordinary memory, a store-load ordering barrier is
> > needed rather than smp_rmb().
> > 
> > Replace smp_rmb() with smp_mb__after_atomic() to match the standard
> > Dekker queue-stop protocol.
> > 
> > Found by static analysis and manual code review. Not triggered at
> > runtime and not tested on sis190 hardware.
> 
> I am not completely convinced.
> 
> Can one of your analysis tools send a sample of real world generated
> machine code exhibiting a plausible inversion of netif_stop_queue and
> netif_wake_queue ?
> 
> The barriers are here to sync the indexes read/write between different
> contexts.
> 
> smp_mb_after_atomic may be needed if some queue operation could be
> missed between different cpus but it would be a different problem.
> 
See NeilBrown's comment [11].

[11] Subject: Re: [PATCH] sunrpc: fix lost wakeups when stopping service threads
https://lore.kernel.org/lkml/179348338213.447095.12525891242476966502@noble.neil.brown.name/
