Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788269;
	b=javSdIgGmDtPiKzOIQuHFudVpJ5xjBs9eNZKZPXM88/c2sP5D1l/HLyHxg6PE7PA0nNm
	 HtfjzF5Ge3elmZGw87Zo70/PhWUy1jHLMzVBJ0T0KmNXAm/PM+seTWob1KYGkMzSJFuuU
	 Cra7Mc2guuYXqVxg66/fveEVamMnNq8t1oP2mlRIQA//XzP8nsELzKf6cufrPdoTrtwXC
	 /0t1GCHGeRXnhAbmoZoTv03erM2y6RbH3kOsLX4QYm8FkO0qMROQ68Pc6BcpgDjvhFLU3
	 nIKT0kJi99O8mk/R/fZD0hx47t0zP3j3bHIvVB48igB2OefHqrFvuJK76+iWwE5ZS4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788269;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=GB9jplkVFHBdB5CrNAYZBkT/BGprtDVq23ggEOj3Khs=;
	b=Xb3uJ5ddbRkCepuAcwXz2l6TTqZ/izVIc040hr3pG1ST973mgcdPXo8kG25Mv2nGc2lG
	 x6F+mtWfVApguO3nNtsgof0mBFlolWpdo67Xp0OyZn+64O52gBKU2mFtZ/Bg/QtyJLtCW
	 gB7GAv8Uycyf0HqFqlQHEBHgeJryUcXvuQ/sbzjn1yneWYKs+tg+7tMaOS5VIFIcLKfnG
	 xgLIksgLwYGzEkGk4D2KsBH6AIIP/170sMj2t1PDf2O+gEtd18L/Uyv1DkCz8oqkBY6dO
	 ZGIu9cEQGgnJFDSHNmjQxFB/dt8x/xpgkIb8BpjFbx3yTNvxgOy868N+QZYBD75WcqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D320E606A683;
	Fri,  1 Jan 2027 07:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D320E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACH5j+VVDdr73uLAQ--.23831S2;
	Fri, 01 Jan 2027 15:24:05 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: netdev-bot+sashiko@kernel.org
Cc: kevinbrace@bracecomputerlab.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] net: via-rhine: pair full memory barriers on TX
 queue stop and wake
In-Reply-To: <179872803202.2435140.8183678533378861771@kernel.org>
References: <179851203060.207009.10057302332342784320@otcaix.iscas.ac.cn>
 <179872803202.2435140.8183678533378861771@kernel.org>
Date: Fri, 01 Jan 2027 07:24:05 -0000
Message-ID: <179878824582.2682872.7385708334992085037@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowACH5j+VVDdr73uLAQ--.23831S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Jr1ftFW8Ww1xXw4kWw17Wrg_yoWxCwb_ur
	n8Ar18tw45JF45J3yDAFW7JF4Yg3yxCryrKrWktFyFyry8JF93urWkur9Ig3Wxt3y8ZFy2
	yrn8ur1jy3s29jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb3xYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r1j6r4UM28EF7xvwVC2z2
	80aVCY1x0267AKxVWUJVW8JwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY
	62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7V
	C2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0E
	n4kS14v26r1q6r43MxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1x
	MIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvf
	C2KfnxnUUI43ZEXa7IU594S3UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Thanks, the new finding on zero-length completion batches is legitimate.

Both netdev_txq_completed_mb() and netdev_tx_completed_queue() skip smp_mb()
when bytes == 0, and skb_padto() does not increase skb->len, so a batch of
only zero-length frames advances dirty_tx and pkts_compl with no full barrier.
v4 adds an explicit smp_mb() fallback when pkts_compl != 0 and bytes_compl == 0
(keeping the normal bytes_compl != 0 path at a single barrier) and removes the
inaccurate skb->len > 0 statement from the commit message.

The pre-existing issues noted in unrelated paths are intentionally left out of
this fix. I am sending v4 in a separate thread.

pw-bot: cr

