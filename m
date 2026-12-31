Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728272;
	b=h6MvKpiCHD5WcAOIVXtaKBlgaBNwJ+gP9tSXg/2dfMhmzgHiHj+1RcsQmbfHgpKPyOHU
	 9lBuc7OVy/FK514lSSRBWH1ehuswQeT140BfHYNsSnUAChqKACcRXSKmVXFxWK+Ybc/mp
	 q/0Nhxd/UWvBcrY3SiLZ32e8VLyg//NVUEJ96mz6d7ZPtWK0XwH1N63RdH8IDajvu4GLV
	 LTT/kut2xwHDb71KELXLBlmYcltZjkWja7sWZZTuVbFaXPv/uQs1iJCy4PnbntejCPxSB
	 0CYKD31ZhPqNRKvqqmi+NKJtcq3NSU8t6L7fQoMskt83uD3OklXZ1Vz/DUJMZLZqrJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728272;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=NBMCWsaxgW+S8lEEtVRO+MLfaHHpMHoeK5DIzZKMWkI=;
	b=uV11D9cGW5n5ScIizrBd2Z0c/X0rk0umRwq8qF/ZLGmVWfyRp34jwLSX1b3US+oOxzHf
	 xrHAtJSXmSDITba0ScxLWcV++EXXU3mqAOm94IYqDNObIGgTbgv0Vss88jursd9In4X9B
	 byj9Pkq/nKh96VLE0XEP5aVPdjnl0wpdshOpQnx8olOXY4KxuU5Ko17SfK70HVrDpcgz4
	 /kGl0fCmp7xJc9XgC8EsWvXb0YiQb/+A8letBYvdZ2XzfhREcvtnuKUubKWLA7uKD7MW3
	 2yJx9lVcP3nzb4s8TXnFjKzUTe8S4B4qpHW7pb9j295k4DqY2hodzgqdN/VzAiJixYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74470606A684;
	Thu, 31 Dec 2026 14:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74470606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowABnV5A6ajZrl4A4AA--.24624S2;
	Thu, 31 Dec 2026 22:44:10 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: netdev-bot+sashiko@kernel.org
Cc: romieu@fr.zoreil.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, hdanton@sina.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4] net: sis190: fix lost TX queue wakeup between xmit
 and completion
In-Reply-To: <179870652526.2435140.4482255652810982785@kernel.org>
References: <179851203077.207009.14027593771425007674@otcaix.iscas.ac.cn>
 <179870652526.2435140.4482255652810982785@kernel.org>
Date: Thu, 31 Dec 2026 14:44:10 -0000
Message-ID: <179872825011.3164963.8498569355375442254@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:qwCowABnV5A6ajZrl4A4AA--.24624S2
X-Coremail-Antispam: 1UD129KBjvJXoWrtr4DGr1xZFyrJFyDtw4fXwb_yoW8Jr4kpF
	W8KayDArn2y3Z5Zw1fW3WxCF4I9ay3ZFy5C3s5W34jkw4UCFnY9rWakaySvay7Gw4kJF4r
	Xr4jy393Zr4j9rJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxG
	xcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6ry5MxAIw2
	8IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4l
	x2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrw
	CI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI
	42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z2
	80aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5JnY3UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Both new findings on v4 are legitimate; thanks for catching them.

1. [High] Missing release/acquire ordering for slot reuse on tp->dirty_tx:
   In v4, sis190_tx_interrupt() published dirty_tx with WRITE_ONCE() followed
   only by smp_mb(), and sis190_tx_avail() read dirty_tx with READ_ONCE().
   On weakly ordered CPUs, sis190_start_xmit() could observe the updated
   dirty_tx before memset(desc, 0) and Tx_skbuff[entry] = NULL completed,
   allowing either a clobbered Tx_skbuff[]/descriptor or a stale OWNbit read.
   v5 publishes dirty_tx with smp_store_release() (keeping smp_mb() after it)
   and reads it with smp_load_acquire() in sis190_tx_avail().

2. [Low] Ring-full warning placement:
   v5 moves "BUG! Tx Ring full when queue awake!" to the entry
   !netif_subqueue_maybe_stop() guard per Documentation/networking/driver.rst
   and rewords the OWNbit branch to "BUG! Tx descriptor still owned by device!".

The pre-existing items reported in unrelated paths (cur_tx ordering,
tx_timeout, remove_one, rx_interrupt dma_rmb(), dma_map_single() failure
handling, and half-duplex descriptor status updates) are intentionally left
out of this fix. I am sending v5 in a separate thread.

pw-bot: cr

