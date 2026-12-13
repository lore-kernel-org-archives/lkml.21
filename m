Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171628;
	b=o0qoJ+0Je46LHX8SoKpwSxw5rj5XT0S6ql2r+ZiPaLPJCHvs5LZ+1wli5u0oBbz78l9F
	 tblDUtqQjI7FJVYWphqDC3fW9TD1Y5rvnDPUkaJbMDk2ng5NecJL9cQf3vTn28dBq727R
	 opjKZBr0H/o/VPwKAqlROGTuGOrWCmbAS6zQRLrKMwOmusWGrr6f9k5AIqNJ5Xzvd3F9j
	 ivOcrcpMICKYdRu1Y7/c8SNKE3qaI1XnBfG5/XO4qJXRKehc3UNOx2ukquc2RYDnCnKh3
	 kLI6X245UsjYKPh+BhGs4dyIfDG/rdQNSbgqYDxayAoVZqXopZfHR+evKcVNdPQfErA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171628;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=5QRn+aRtlC7tTBEsEDYWjs148O2SGKUhQGuZeddv8n0=;
	b=ZYaeN+iZEzGSOXE3nE7VNFZSvdsD0m0m5hrCCkVbv2jr1nb3P5H+pfARzd1rBOoz9BOj
	 0CdHLrsMVM54HYq9MSDx1CVPgzeKGGMwKsf6YP4ThGRF6LWkbipmAFaV3IrBWucE4NJAO
	 /TisVyQnNdj7fo5K+Rm//6fFEydZNkoIhjbx6UI1EAnoKmPQmDbact+NuJlIcHSbmXJ72
	 VTub5PIJdfqytjv+jMOW6cMkGiaunKdIVixlqvQFT05x8565jmEYEmnB2w/8/+djDq4CX
	 jW6gw0NFaUEdeqrcGiy9eGbMwtxtpRCUidpA4J2c1GM9i6Q7l7fNtr5O+SzOqXj2o0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=WpnfrKG7;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FA5606A31D;
	Sun, 13 Dec 2026 14:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78FA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=WpnfrKG7
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70bb20464;
	Sun, 13 Dec 2026 22:20:23 +0800 (GMT+08:00)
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
Subject: Re: [PATCH net] net: enc28j60: cancel work queues before freeing the netdev
Date: Sun, 13 Dec 2026 22:20:17 +0800
Message-Id: <20261213142017.3543768-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179715430895.3136.205271966866140049@kernel.org>
References: <20261212093123.2754510-1-haojiang@stu.pku.edu.cn> <179715430895.3136.205271966866140049@kernel.org>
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
X-HM-Tid: 0aa26fc6b79a03a1kunmb8851e0f15c9aa
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQkhIVkhDSEMfGEkaHhlMSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVQkJJTk
	tVSktLVUpCS0JZBg++
DKIM-Signature: a=rsa-sha256;
	b=WpnfrKG7rukkqY38+36iCx8ckkn086uRWVYlc7YcILvii9lvAlA3cpO9Gwq7x4zIIbtNoHC2yaLkDXiEkmlAAvxy7829YhthiUouMDKjcgyzO62IjCGESCyj/mKwjUYygaj+boX9E5ZG7t3W50EMVcMcU9XA31zbREao4FZ68Bk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=5QRn+aRtlC7tTBEsEDYWjs148O2SGKUhQGuZeddv8n0=;
	h=date:mime-version:subject:message-id:from;

Hi,

Thanks for the review.  This issue has already been fixed in linux-next
by commit bafe532bae92 ("net: enc28j60: cancel deferred works on remove
to avoid use-after-free"), which cancels tx_work, setrx_work and
restart_work before the netdev is freed.  I am dropping this patch.

Thanks,
Hao
