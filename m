Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494866;
	b=4HGeePvonmXqSbwY/vOHbYRqPhwIIet18rQ/Wo7kzaVry2F/exG8mBL1+NLVTOJM8PMS
	 qWiL0rEziP3cIQIrCRVz+VVz9nysTgDupXx3PDWaUIPau+mpkfSVXlI5urOWNiQzOB6Zz
	 EQPRf44wR8MLMe3s6plpt+yJTOddU+9a0LN9QzfYDXS+GxgIjbK0GRb3u58/D9Ycwc2qW
	 C5BWe0SIRW2y69C5iEtDDUIw/5SsTjaP1nCx0eO417m5s4EQE+qwBSfV0TlrBq/x0kl2n
	 QhAMI8uIWvdRyi5gDHcTDaAZoskQPfydHJhCOUeWLvuNmJXsSURhKCuNLZeA6n6VP5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494866;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=l1WdsEocgMibXbdvSFtCWImjf+jKiKccwSoBw+QMup4=;
	b=0EytSOLltjEHlCARjPQoOHFYQ0z5TnY4pDMdAtYt4R43dINzeMkGCrCQVaDIhYpBpn1W
	 bK1sxgn2RYnx1sL2aIAGmZiHYv4o08kitJYw5+1OTcszHdtCEtQUqb4yESWWyE1+dhMLO
	 RsoB7zGa73sMNezVr+zGMU6AO/rR5u+dQky2SJf10/Q8+sZEB9f7zvjcSbstMzp/GnozF
	 ceTLNUGu6hIwX0bnhrBri5UeJ0oRp2lrXiCfAKJ1Kn/jcxYE8giWm+7Ig45MDU974q0ar
	 H6Kv0l5hfD7x4VJVaYLCMCq72Xms7/bIppbKnMKqo5ODjZQyi0Z5J+RmyZNPxZEpdYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Sskeep11;
	arc=none smtp.remote-ip=115.124.28.97
Received: from out28-97.mail.aliyun.com (out28-97.mail.aliyun.com [115.124.28.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0BC606A339;
	Thu, 17 Dec 2026 08:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A0BC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Sskeep11
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797494851; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=l1WdsEocgMibXbdvSFtCWImjf+jKiKccwSoBw+QMup4=;
	b=Sskeep11Tw1ez0uNpwZLu8YZQcOT+vCRKyxYOQ+8BtptiBdb5CapLA8FJQy+R2s5Ax85NgYSMb4jswewOxm4dnfnXORrWgGp3Gcw9CsWLOWCfDRRd6IAgxvxzdhrCJ8Li9DuYn4P+RGTlzm+W+Lyi+9bKN94NU1I+eRbEuHSb+g=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08022898|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_social|0.0205342-5.57404e-05-0.97941;FP=10877032799356361843|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kQ1h3xQ_1797494850;
Received: from 127.0.0.1(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kQ1h3xQ_1797494850 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 16:07:31 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: netdev-bot+sinfo@kernel.org
Cc: Iyappan Subramanian <iyappan@os.amperecomputing.com>,
 Keyur Chudgar <keyur@os.amperecomputing.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: xgene-v2: drop RX descriptors whose length
 exceeds the buffer
Date: Thu, 17 Dec 2026 16:07:30 +0800
Message-ID: <179749485021.2814839.13907834743656357388@xiaopeng.com>
In-Reply-To: <179749243918.3303.10609848965754912891@kernel.org>
References: <20261217072121.2322695-1-guozh23@xiaopeng.com>
 <179749243918.3303.10609848965754912891@kernel.org>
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

Hi,

Thanks for the reminder.  The two missing pieces of information:

 - How it was discovered: an internal static analysis scan of the kernel
   tree flagged the unchecked length taken from the RX descriptor in
   xge_rx_poll(), which was then confirmed by manual review against
   torvalds master (db76e4b3b62c): the length comes from the PKT_SIZE
   field written by the device and is passed straight to skb_put() on an
   skb allocated for XGENE_ENET_STD_MTU bytes.

 - Hardware: the change has not been tested on real hardware; no X-Gene
   v2 platform was available.  The overflow was reproduced with a
   userspace copy of xge_rx_poll() built with AddressSanitizer: a receive
   descriptor with PKT_SIZE 2000 calls skb_put() for 2000 bytes on an skb
   whose end is 1728 and ends in skb_over_panic.  The same copy with the
   length check applied drops the frame and refills the ring.

Thanks,
Guo Zihao
