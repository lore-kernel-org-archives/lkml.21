Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018216;
	b=cva7i0tTvqThcA2GMV8Xu3nv5eahK9RpNBN5m1Uziu4PnVPrT0CHwOwo3ztTjmamFxGA
	 BZY15H3ZVCkTw4HQuxhX5fnobHuj9lFmRm348ivyuWHbMc6SedFwjfbsOqr1OEuQ/g6JP
	 Y2Kpnr2yfzw9votHOGseI3jf1ZJKG7F42fIkbYktTCTgkyMqkXA8ceqhm4DHxMdaBf1ed
	 ceNXo0zbs/v3hx4uDr7WFLCPlub5NkLqF4UGdPaSik21cnnsoBxX6/02g4x8u5Q/lRain
	 H4iEIkG1+fBqcdTjg7RkgwIaAf/NET1yWdhBB+Y0DJPKH4CjQJGJMbdPmC+gSUYnZ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cvbg7ko4qmdRbCVk1bI6RlmWE33urGtDdR2bVval5Rk=;
	b=PY2EtXJPQlbppbDcPIHHMSoq/A/dZVKYs1nPOvnUxvYoRpu79DYVOHERN8jVhe6GQEyL
	 dzHKkB3MJ7/LvGvLonLlrRrjZgCLii+sISjW7C82QRbdzZvsXk8Bi0dELfatI3GjoVTgz
	 ovJF9S3Z2lILg3PlUdBZxneb+pCRAKUBpidYfl1/Mi0GcSuh/nFHKlr8MRBK/KXU7acmy
	 cAtNngR9oYeKHxGqb5Wr64eiBVVXWvPgckoCuO5TBNTXwtwXnpQiHGjDqMb+Pd4oo2eOx
	 69Kau5LoOo4QYTVOHMinIGjjJtLeGkWmKifj/5R3HcXbNVgIv59Zrca5d41Z3a5sbug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBF1gPVY;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E81606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66E81606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBF1gPVY
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so89844a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796018216; x=1796623016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cvbg7ko4qmdRbCVk1bI6RlmWE33urGtDdR2bVval5Rk=;
        b=aBF1gPVYmZom1OQN7rmTplxHCX9dXZMQKYDo3gFdg0s/9safJZiXk14x0DML6+/R/n
         cCdX2kYdXFcVPnst0hWBxyJuYMmqbHgPfvM8b6vHel+GUyM/r/tilTCpl3kZRmKsFATN
         bRm36/TbPSmiwsmm7Ig3dGqaUN0/AH6ioH+f1D80it+/R6LuP/7EtE2WJdzDKp4isvcV
         aZbaT6kW2LZcqoiHFtTH+YHQ200VGQ0t8Ao5nHIkT+B/mXkwmO9NDi7peDYeIhuxjxBU
         vb05LyGEDRHzR02UnWNhd7E0YwPZLXzaq3eVkAwVf4MT26NpvnXWAWm6qliW3UVMdZFT
         Y6jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018216; x=1796623016;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cvbg7ko4qmdRbCVk1bI6RlmWE33urGtDdR2bVval5Rk=;
        b=PY9NiqubUoWsYkyXSTFU3TH6dQOKU3jsDtYyBBFN/ynyk8D1gDqcAE8Dmg2AEoo/65
         S2sDQm15r+cBuaQv47SsxYAVRrJK7KsyUZoPwoY1k/VVxsy3zp14+UvTNiWSQAu9NCz0
         VTY1LSUx7eB1Swc7vUpsmCgXt7wquhsOUEAtidM/dTCrZeFMfh865UD01b0v5XAYt/xQ
         l2ho3PDTI/A5Am7rzBIIKTMK/AwUjGdpfgllkmS8k0rkB+Pgw2uN5Wyah2hlu6hU8Se4
         cymZBgAmdvJm1clJzdZB7FY4SWXLNhIcZ1c5WYV4pZnVHUFjTqIeQ0/T0FeCfqQqQEPF
         8K8g==
X-Forwarded-Encrypted: i=1; AL+hErE5iHHO0ZEXDBfjLxv/k6vjuxhGpfJZWlEJalf9fan6eVeDjm/R+lIAuPKI99iiBLA7KDWQTYHj9qdORpM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XXhtFqWhyjRdAoXfQR2wc20GggBr6hhs2nF67mbMFFbeFPyQx
	DD8ITTi4n+258vSL8AgVCmbc2WeG+rO5qVputIy6cUQVZdD8MusfiwWI
X-Gm-Gg: AZFdTZdmG25WjaI/UjpBNIeVrgtzka4de6ssc0uSaWZk8B3T1pMd5e341fzFH2mHnMM
	CFW93gXVg8ekNVNraOGprhn+eKMRSS/jLodrTyPlDsgWilnOqkEpyPcLSRLoajwCmVe3ZrEEbxE
	pIpsbbz9Nz1ptsHuJwZp2c2tZiF9krBHrpiCT78KvAUHhe13yi89wdrPiS130IOXIbV5CWQubyE
	Rc/zMZR0D+bUQiAJIKDLVRz9nXbUkn57vVa7XvJ9FR+BOW6SVPyq0oBEQFOene9fx1AmvEnlVLG
	qCcD1jUKQka4VFbOaQBhvPxIlkUHebmA0CWL31zanXMD5GEqekkdvzzQLbxDD0k/4siRtrVIJlj
	r0TgOi+BPU82g3uKjbKTIVbAQhjDu74Ifn0dfPYR1cCIkT6DKzZCOfU8OkvR6ZNqQfqYljnrNrA
	swwMqOHNmHjyZJfVJj98xcSsJEWQIT6E3rc0Ii1Bjf/Fv9EQDhRTm6eJqp0qSyxSTeznI6IijnY
	fcp1zp+7GDcHII6V2AF8xAF77COoMIPl8f9xy1f7B/vABdwWnFVx60StXb8iqqi2GU4kb66Vjf1
	6SbvoGsVCklXEK5li1nBu0wcU1wr0qspGIhJR1+ePnr+wG+RyVBl82zR2DRv/SBPmpzv2dAEC+w
	xzth12jy0Gw1w
X-Received: by 2002:a17:90b:248e:b0:3b5:35eb:5e85 with SMTP id 98e67ed59e1d1-3b535eb5f39mr7412796a91.2.1796018215672;
        Sun, 29 Nov 2026 21:56:55 -0800 (PST)
Received: from d20be28ee783.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm50685765a91.4.2026.11.29.21.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:56:55 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Breno Leitao <leitao@debian.org>,
	Willem de Bruijn <willemb@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 0/1] netdevsim: fix the inverted queue count check in flow control
Date: Mon, 30 Nov 2026 14:56:49 +0900
Message-ID: <179601706910.5004018.0000.310885856232254824@gmail.com>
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

nsim_start_peer_tx_queue() can wake a TX queue past the end of the
peer's TX queue array after the device is relinked to a peer with fewer
TX queues; KASAN reports a slab-out-of-bounds read in nsim_poll(). The
cause is that the queue count checks in nsim_start_peer_tx_queue() and
nsim_stop_tx_queue() compare the RX device's TX queues with the TX
device's RX queues. The patch compares the right pair, which also keeps
the woken queue inside the peer's TX queue array.

v3: fix the comparison in both functions instead of bounding the index
    (Willem). Jiayuan's Reviewed-by is dropped because the fix changed.
v2: https://lore.kernel.org/netdev/179528809256.2009509.5007624677973207521@gmail.com/
    send the patch inline instead of as an attachment (Jakub).
v1: https://lore.kernel.org/netdev/179505710275.3511681.13434978152402269948@gmail.com/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype. With the patch, the reproducer from
v1 no longer triggers the KASAN report. Tested on net e2fb9368a416.

Kyuwon Cho (1):
  netdevsim: fix the inverted queue count check in flow control

 drivers/net/netdevsim/netdev.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.43.0

