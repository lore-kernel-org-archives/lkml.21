Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171565;
	b=QMzD6YtpmOKgrrPBGlwzGqTmAaMMIOFexReF2WIb5wGXgTfMSyfv4WDNUe9sEnQu3O6u
	 TSGm9Qpl7Iq2JkroCPrVEc07RUzTGf4uXPCWSu3AFOXmOhzgSv+s3bNXeuRiORzlRTeHU
	 soa0JKlBXwTSS0Z2Y3DPAftOpADfT7TGkT25MXOU/lq3GY3h+2uvOgeS3R3ow7HV0cdXV
	 K+sX16QTgpoq86Nw6FgN2FFrJs++xyKBPiGP/UqHUtIq8DX0R0zgXiu2qIw2GmYl519kO
	 ymwcWCVAYzbHoxiY8mGDfI3Ap38PPNT+L7RM1Yd1tUxfQy/BZQb1MKAUBv8fyiIlrng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171565;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=QLixDN2gQTZIz6fGo2rsQWOFoMRkkiG7TfmXxOJjehM=;
	b=rfKykEAOlydiN25mMsoLkuygBucvW3cVAUlABeEWZIAAV8iIU7XM/ULdzalHaCCRE1FQ
	 nAA6O7vwpgHzUsgyfQsedS3EKWZYkBSBwr37TbCeN4fFBkfpGQ9tFYDCGj49tvh21iV2h
	 XzE2zSJIUA0bAMXrukuZ1ByjNBtoZDwnks5cRIp6mKilyZmLfOo1+ORek4M8BFzeq8s3n
	 MaYOohFBdXsuGT3+/xL4aAiHnpUPrsYoXqHbmiW+D1vxNmnTp7HlRMboOKBakW0w6julI
	 8WpyGVxEmZ+nXmLY58nZLaTpq3/XR+hyiDqMPMekyUoyPtJhnTKBoK3fXU7LICVkgqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TNHIG7vd;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B03A606A31D;
	Sun, 13 Dec 2026 14:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B03A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TNHIG7vd
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70bb1e452;
	Sun, 13 Dec 2026 22:19:18 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: netdev-bot+sashiko@kernel.org
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	yuanfuxie@stu.pku.edu.cn,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] xgmac: disable tx timeout work before unregistering netdev
Date: Sun, 13 Dec 2026 22:19:17 +0800
Message-Id: <20261213141917.3543735-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179715487126.3136.14021378696688591220@kernel.org>
References: <20261212093116.2754438-1-haojiang@stu.pku.edu.cn> <179715487126.3136.14021378696688591220@kernel.org>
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
X-HM-Tid: 0aa26fc5b91d03a1kunm88b734a515c916
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQkMfVk0ZT0lMS0sdTkhNS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=TNHIG7vdd/RrqhrV2J1x6DL66YGdFe0S6vTCPExOYFD+ppLS7cRJpxP8Zi7WJRQzhcNEgYwQsqjfIwBYuNMeDp7LSrGSeYp0NCllJ8WY5O9LIvTnKK8lKrGhkl1Dos1g0E4hOIzAGXe4da9WQL17GRNbKsGzTQf9UMOz4CkZHD0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=QLixDN2gQTZIz6fGo2rsQWOFoMRkkiG7TfmXxOJjehM=;
	h=date:mime-version:subject:message-id:from;

Thanks for the review.  All points are addressed in v2:

 - [High] xgmac_stop() and xgmac_suspend() now mask and synchronize the
   interrupt and cancel tx_timeout_work before NAPI is disabled and the
   descriptor rings are freed; the INTR_ENA based NAPI test in
   xgmac_stop() is dropped because it races with the worker clearing that
   register around its own napi_disable().  unregister_netdev() ->
   xgmac_stop() covers xgmac_remove(), and the IRQs are freed after
   unregister_netdev() so that the synchronize_irq() in stop is safe.
 - [Medium] the commit message no longer claims a writel() page fault after
   iounmap(); it documents the real failure modes: double free or NULL
   dereference of the descriptor rings, the napi_disable() hang, and the
   use-after-free after free_netdev().
 - [Low] Fixes: is now 8746f671ef04, which introduced tx_timeout_work.
 - The netif_tx_lock()/netif_tx_lock_bh() issue is pre-existing, separate
   from this teardown fix; I will send it as a separate one-line patch
   instead of mixing it into this one.

v2 was posted as a new top-level thread (netdev v2 patches are not sent as
a reply to the previous version), so the patch itself is not repeated here.

pw-bot: cr
