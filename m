Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521473;
	b=mNUwHooi3A5UCQVqgowsy9gbeKUA1FjkTG+wGKBFMhAg0rI1DdsO4q+invDS9YbKYf2a
	 z4suY2SyVjwaXQMU7TpL8MYpSg5PvaF7ofowM6G/3GlEjmnoXDM/8zRCxWinWb0FDsLjq
	 8Rgycl/X+QeaEbswnnVBo2R+IblsZShCAmpoFBHOrUxkLM54y9Nz7lRW1Cqd757mJM43H
	 i2fh2brUb2NEZMsfS6Foaokiwt6A0Vbr26u13yaVofQ9JozMSjULgYiwcqbs430261h8p
	 N6Q12yCsb+DW98AVdXZ2xQC9FegmJK6xwk1c3XLcn1Wub2B0q8FfdrJYdTIixu3dp7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j64oL2ZFNUXABTqQmCLrtge7vBQBUY4XqSoh+HxR5R4=;
	b=gOtbmB1RuUoV8RIjdCU7ACzNO0fXr8vP20s/Jt1deMnaT0nsFAJyWa+kAE1Bd57GZAax
	 LqtXbEfwyJfPDVzPZ1pAVmbybgd2LeLBgolchppcJ8Kf923UwLuLFvnPf1zseo6goCCtE
	 sahbnYc1wSryHgk2YTxv1clhyTFDLv9DiFlXQx2N41KBZExc4/zfihzG70LEXifJJNHQi
	 U45Fre2YdmceyM83nn838P/eaYL41CT8U8mM1hOU4suMlsCdp7mT5EEZjOjI7tpNFA2fU
	 TrPxzvX5CIYrBHpy0o4er2GaSXEER4tirfHZnfRRLEaZsCgH9mlJChsDvct6qs2v1CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMNVB5cC;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2A4606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B2A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMNVB5cC
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c5d07c20a7so2830052e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521471; x=1799126271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j64oL2ZFNUXABTqQmCLrtge7vBQBUY4XqSoh+HxR5R4=;
        b=wMNVB5cCL2DmaCzRnZu45lB9f7a3idN0YSQ347Uc5Hk/HXTWyWPyJncRPexsuWFBov
         WMJDqvquNnzUvdeYsqFhqGq2HNd+Le4Fhd1OlhW5c01tDGX/YdnHorv6tKv4r+gaWOqQ
         wKafQRS2h6aDMVlG9h0ncaLBTZSoCCJMiy1Tdh9JZpIvHFgHu2CtXvj/LH9I6MN6m9Zu
         P1+cp4FX95NsMLaZ3y0cwFf4fphNuBoRDgiyDGZ0vnuYU9jnaas9uKECNOV4mzG9NbO1
         CkbAIYgVX51tHpmq+qSS9pdQPpc1n8cwgEQ/ydRGMv3ui89Dl/Z5nfQCgobA9j7iwO2c
         wyZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521471; x=1799126271;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j64oL2ZFNUXABTqQmCLrtge7vBQBUY4XqSoh+HxR5R4=;
        b=lFcRiwYzOZZjwSLSpMewNEuBHB/n/JrE0B0zAnMtKZHsyyVk00JMIUbLXg1mpTexCZ
         zyTiXd2qZ1KWmSvrpDM18y+d/xgb8EZijMWbFJAaixxf8Fg0Z5e+9TJC3PO1RhOI/WY9
         H488oc5mW1cXucexGQJPL19JAwMk2SNaHBZPYpMkRsZ+0fyTn+ZUzWoyDebiOFKdnk0p
         n4mV03E7uls+PhaXnavX8D0DFS+CGa1AD5os8ufMrXnQDLguW8WaQ1xEzeBTJLfwmnpS
         bB2N0HcxVljcZeEqZQe3eiyRcnCNZVyzJ011CvbQEJT1DxSlz0hmdtpfSRsskzgCUY7j
         fq7g==
X-Forwarded-Encrypted: i=1; AL+hErEbRvA6ewLwR5FdPqmdE358UsjAoOE217FRpmZ4L4Q5wx/vc/kKNu4C6ouhWxBU1nvivyRvrl2H+TdNDjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFadlWdikCMseGqgW5t/Pg7eu0xpnE0tqZO7sMPfXpnQ3WodQ5
	TiDAztj5mquSk79kkMn+9yDFq4unIiD21yqui1aet3HHMlfosCYB9+WGnl/JTUj7
X-Gm-Gg: AZFdTZfVNqGrvQlcIdfbg/XjQ+auBqGtLrQRO2dtXkhD8fnOp09lTI/qrtOi+6h8uC3
	WmGD0E/y2Z9CDiZ8XHdNHtmfZZ5KjLAJQRpX2N61WwRL5NdYC9SyYbjLYpVzo4d5RnPIk4aDnVn
	GzvE3Ti5kQNy2yBtYjP1Q2e9BCZH5EQgA9XNcVQeiwXTUarP4aFU/9aMctWF1aH/G175UW5lTKj
	TIx6iikSCG8FfbR57ANN39eJunUZLL+It/zdCqyDcbcYNTninApCaKvu+J3qr+JSSe/Gog6YwE0
	fM/O8O1V2FIKjBK8oJ+uey5JMY8EGbb1q8LouApwHNA8IBGlMcpt/jFJVBmRfzmjDxDANqIxG63
	4TqG1oFORrmalqsKo9JEOzVCQQmSGzJLrKKUASJFmEfvHQI8n+5K1H77JlhkuGfGN01FKsfzQow
	3gR5mDrCV3HCV+AsWyuygZOo7TxcM19Il3LaryEUg+rmVsBqLj+y55beuNsEIzb9qcTsp9ThAWj
	p5dHVRqCn5UUlj/f0vP+FehqRI5V0FBTMEw0/XlJo8kc9j8wqI+LnLkCH5tFbE7T2kJKlfu9Rha
	g+kwAhgkLT7rG/JcGjIikGokISb1qhMFmklKAg9eoRJy6/v3Nys+5vrjTayRI9+5O2br
X-Received: by 2002:a05:6512:2381:b0:5c5:cee9:34bf with SMTP id 2adb3069b0e04-5c5cee937a9mr3044543e87.44.1798521471159;
        Mon, 28 Dec 2026 21:17:51 -0800 (PST)
Received: from localhost ([185.169.100.78])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5bf512517sm3943563e87.80.2026.12.28.21.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:17:50 -0800 (PST)
From: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtlwifi: rtl8192ee: load the reserved page from its own buffer
Date: Tue, 29 Dec 2026 08:17:47 +0300
Message-ID: <20261229051747.3212-1-i.t.akhmetshin@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

When a client connects, the driver loads a page with frames for the
firmware through the beacon queue. It fills only the frame descriptor, but
this chip finds a frame through a separate buffer descriptor, and that one
is left as it was. The page is never loaded, all five attempts of the
driver fail.

After the radio has worked as an access point, the buffer descriptor still
describes the last beacon. If that beacon was not sent yet, the chip takes
it, with a length that does not fit and from memory that is already free.
The transmit DMA then stops (register 0x210 reads 0x6020): the client
associates, but the key exchange times out, and the queues stay stuck.

Fill the buffer descriptor too, as for every other frame. RTL8192EE is the
only chip in rtlwifi with separate buffer descriptors.

Tested on a router with an RTL8192EE (big-endian MIPS, Linux 6.18 with
backported wireless and other rtlwifi changes). The hang comes at random,
so the state was forced: the OWN bit of the old beacon was set by hand
before the client connected.

- without the fix the first connection hangs, 0x210 reads 0x6020
- with the fix 3 of 3 connections work, 0x210 reads 0

In a QEMU model of the chip the page is loaded in 3 of 3 connections with
the fix and in 0 of 3 without it. On Linux 7.4 this is compile tested only.

Fixes: b1a3bfc97cd9 ("rtlwifi: rtl8192ee: Move driver from staging to the regular tree")
Signed-off-by: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
---
 .../net/wireless/realtek/rtlwifi/rtl8192ee/trx.c    | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
index 658591b..3f26aa1 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
@@ -834,6 +834,9 @@ void rtl92ee_tx_fill_cmddesc(struct ieee80211_hw *hw, u8 *pdesc8,
 {
 	struct rtl_priv *rtlpriv = rtl_priv(hw);
 	struct rtl_pci *rtlpci = rtl_pcidev(rtl_pcipriv(hw));
+	struct rtl8192_tx_ring *ring = &rtlpci->tx_ring[BEACON_QUEUE];
+	u8 *bd_desc = (u8 *)&ring->buffer_desc[0];
+	u8 temp_one = BEACON_QUEUE;
 	u8 fw_queue = QSLT_BEACON;
 	dma_addr_t mapping = dma_map_single(&rtlpci->pdev->dev, skb->data,
 					    skb->len, DMA_TO_DEVICE);
@@ -845,7 +848,11 @@ void rtl92ee_tx_fill_cmddesc(struct ieee80211_hw *hw, u8 *pdesc8,
 			"DMA mapping error\n");
 		return;
 	}
-	clear_pci_tx_desc_content(pdesc, txdesc_len);
+	/* The chip finds the frame through the buffer descriptor. Without this
+	 * it still points to the last beacon that was sent as an AP.
+	 */
+	rtl92ee_pre_fill_tx_bd_desc(hw, bd_desc, pdesc8, BEACON_QUEUE, skb,
+				    mapping);
 
 	set_tx_desc_offset(pdesc, txdesc_len);
 
@@ -878,6 +885,10 @@ void rtl92ee_tx_fill_cmddesc(struct ieee80211_hw *hw, u8 *pdesc8,
 
 	set_tx_desc_use_rate(pdesc, 1);
 
+	/* flushes the descriptors before the queue is started */
+	dma_wmb();
+	rtl92ee_set_desc(hw, bd_desc, true, HW_DESC_OWN, &temp_one);
+
 	RT_PRINT_DATA(rtlpriv, COMP_CMD, DBG_LOUD,
 		      "H2C Tx Cmd Content\n", pdesc, txdesc_len);
 }
