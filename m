Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959782;
	b=krd4mf5nB/rv1ydyJQh6v7G3ULwTn7ojrBMRY0cSlGVWEJ/eZK6rPHDMC32aZ3k3d7rG
	 cHdj+PXdBF2/NkD3EvRnl9vLS5xRvJOgb3sX0J0IOoT568D4fFT+I9P9zMqQS7mTZ/nPI
	 hUQdiCLRDqy+nHLsG/mrWYQsgUG3eAb8hTbHREhBgRmUdeMG7E6msAwujcl9O4bOS2hS5
	 r0czstn92VGkzg7UTlpoFu/ig+luQkCdwInGLZRTzlNwOBkAX6SUIBXnGuz77NIK6DO9J
	 wGkM1ogRhgw0QDTcZlZeXFv4ZiT99Q7Aex1nhUeTTk3IgpwfnlwdwIroYgRSlbsI4rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wE9q7lxcYhd1DqDZ4jRNsZSmORAR7Iad/GzXQ/cTyBQ=;
	b=i+hpntnynLg4Vv8H14tJ36XNZNuKR54XVn4Q7kowCRm+FK0PEsBTsWvujm5IvMwa9J6g
	 orSUPRzLDweqF7pwA53/XJ8URsaiwDNcVJE9mN+s1uSPW9tsFem/3uSXimsso2smUXoXo
	 BHQK49arJH1vcI96KvOLpGD9ib3FnwyHSje4HynJJIB2sebS4xCrJyC6LFT8HO5x31zHS
	 iufYQvMPG3HWk+trHyugjMgYCqE3n8hVq5LWX6CWJEt2lyvRCH2JcR/xH2pD25+g1/ivX
	 Awb708SW1jRGCdIAF2kGMAmBVoZTmWWYVWMJtG9+BpZrlfwAPJx1bUJUTUTJBMNKopg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSrV24ZG;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6DF606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6DF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSrV24ZG
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94959217274so994463585a.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795959781; x=1796564581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wE9q7lxcYhd1DqDZ4jRNsZSmORAR7Iad/GzXQ/cTyBQ=;
        b=ZSrV24ZG9LNSF5woLmzMrBRIVNUnxPhyE7crlADtKnoy/hXwRWf9T5OLZ2SpqWQDX4
         uGG07EGnh6HwnmGc8Q1MszS4b3RRjVbMsmPz0Qc6VMWEgFU6cZMoRGBHKu7/v9kQql4a
         7pQoPa73688UNtP0wdVuCpwLhlr8DQUGUJ5bHSEvwozwPzXCmwQWasJpt2ZNpEYmFW9N
         vmSABqXk2PJX5zpnnXLZanIUcsfCbH6EerKs3gGU+HGqkLQNQM+LxLQEtjFsBzKBe5rt
         r5FW8wZr13KaIFxfhPGhvl1vAHr1Itt5DxjUolIj4Y0UY17kVn4eoZ/bE0idqvEovHYB
         p7BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795959781; x=1796564581;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wE9q7lxcYhd1DqDZ4jRNsZSmORAR7Iad/GzXQ/cTyBQ=;
        b=aGX9hHuRLKoJoGjZJpNCIzRpX0Gf7FEzRlMQN295uaMvhHFl7EbnARCGZISqUzk4BF
         KthaINDYaxoSL9vs7etQttw44iUrdM92WvYmsdltMi3F14pgqtg19HiQ6bVi495P4krl
         1j0WfZfWoiMqHJSH0gAPgNt9Y48NPddQozbJb6BA5mQGNEPYHr658PUfZHncdqTPv2Mj
         X3gfKPNSd+AdtVodZqctDjt0KFS/ktoIjPpfIlYTR7Ht4nlvyhI/QGJeKRePEB9iQHRY
         m85z5H3LbxhX1LZ+kbq2PfRsBVNRfJKUtkHe4c/onx8kPs7E4rErzO51ta52vMErvSxs
         2nqA==
X-Forwarded-Encrypted: i=1; AL+hErEEjhguFPFoz5kwMy7ecljzKE72hew6ZTjKSvp6XNlUMNfnPCkmxaldsZsjPyoZPt13QHn49y6YZ0pykaE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9i4VNnGly+TFBwKlpP1AXNmX9k/ZF7cMgNWhPt97XyaM2L8Yax
	pKls1xOR94SMxUARuBE5eRt8vmIVRyzzNaL0tq3jkCe9KLcdJhGj1P4=
X-Gm-Gg: AZFdTZd7hppg3wrulUvTLLEM1YOep3mbZSp0NlB5rIZ4kO+FnEOBBWYsLWzMhN0/2i6
	k4C/BDPluaxeQZSNqsMvCo8BCjaFKofcaB5aZ8Fz9OwqR7pvHUx2ld55x1MWqlyGu+siwz2SjfW
	OpxQtoHtOnxMDy8NIqBK8uOJVwvJ50SNa1RR5VpIq47wW/J25iJvUg0R7IjyzRN5lLgE7AGRt9T
	KVT4Io3Qcw+RV6Zj2Vl+T1ktNWzHnJAuQsdq7LZ5oO0htcllWFu7f7MK6F2l67yfug9LwfBm8sz
	SEbCrZKuBEr2F/9xn1gZ3iqkvnvj43pdm8SeoAoBebAUAkPMtmHkKiRFhjgonPlHnfxwjiphT3R
	Li5Zizg43oJ+gkgOW+zK9aKs9Wy1P3ScVCt5CcoLqkp+JKNCbWKQ8/xRYe0lp9TFnQJ0UejXB4y
	MIbb0DbMSivnJCTDXpNNPqXzDUsvsHRlbUHP50nPS6+nKpTzZYc/y4VQJmvxQvJ6rYotAAVXzZz
	A+M5IccoqsNlJhmEjUP8BGyJiaq1Xw3/QqtVyKGP2KWXQ+JAeyh/+0/xmlhsZVyI9B+AqggEPWX
	gcYFeC6tg0T55BcqOJ1z89StMhkjHa9hIi5SZZ9RCh/zw9NN0FDONlJ/1EutH+ur9Y1i/OocXdO
	K0Ski6oi1VF4E5gI=
X-Received: by 2002:a05:620a:3188:b0:93e:869c:43e2 with SMTP id af79cd13be357-949baa0d797mr5022479785a.50.1795959780542;
        Sun, 29 Nov 2026 05:43:00 -0800 (PST)
Received: from Ixchel.lan (bras-base-mtrlpq3328w-grc-01-70-49-63-180.dsl.bell.ca. [70.49.63.180])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca6a0693sm2062678285a.20.2026.11.29.05.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:43:00 -0800 (PST)
From: Vlad Banea <montrealtango@gmail.com>
To: netdev@vger.kernel.org
Cc: hkallweit1@gmail.com,
	javen_xu@realsil.com.cn,
	nic_swsd@realtek.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] r8169: recheck the TX descriptor after a vector-map interrupt
Date: Sun, 29 Nov 2026 08:42:57 -0500
Message-ID: <20261129134257.2722047-1-montrealtango@gmail.com>
X-Mailer: git-send-email 2.53.0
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

With the vector-map interrupt model, the TX interrupt can arrive before
the descriptor write-back is visible to the CPU. rtl_tx() then stops at
a descriptor that still looks owned by the chip, and completed packets
stay unreaped until BQL stops the queue and the watchdog resets the
chip. The legacy handler is not affected because it reads IntrStatus
before polling.

If the first pending descriptor still looks owned, read the vector-map
interrupt status register, which makes the write-back visible, and check
it once more. RX was checked the same way with a request/response test
and showed no stranded descriptors, so it is left unchanged.

Fixes: 677f8f8c4c5f ("r8169: add support for new interrupt mapping")
Signed-off-by: Vlad Banea <montrealtango@gmail.com>
---

Notes:
    Changes in v2:
    - read ISR_VEC_MAP_REG instead of IMR_CLEAR_VEC_MAP_REG (Sashiko)
    - say why RX is left unchanged (Sashiko)
    - v1: https://lore.kernel.org/netdev/20261125022643.1169045-1-montrealtango@gmail.com/
    
    Javen Xu confirmed that the RTL8127A, the chip upstream uses this
    interrupt model for, is affected:
    https://lore.kernel.org/netdev/d672fb6d16b04fb4a1c9b3202d276662@realsil.com.cn/

 drivers/net/ethernet/realtek/r8169_main.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index f151ab681393..844c48119028 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -5228,6 +5228,7 @@ static void rtl_tx(struct net_device *dev, struct rtl8169_private *tp,
 		   int budget)
 {
 	unsigned int dirty_tx, bytes_compl = 0, pkts_compl = 0;
+	bool recheck = tp->irq_nvecs > 1;
 	struct sk_buff *skb;
 
 	dirty_tx = tp->dirty_tx;
@@ -5237,8 +5238,18 @@ static void rtl_tx(struct net_device *dev, struct rtl8169_private *tp,
 		u32 status;
 
 		status = le32_to_cpu(READ_ONCE(tp->TxDescArray[entry].opts1));
-		if (status & DescOwn)
-			break;
+		if (status & DescOwn) {
+			/* The vector-map TX interrupt can arrive before the
+			 * descriptor write-back is visible. Reading the
+			 * interrupt status register makes it visible, as in
+			 * the legacy handler; look once more.
+			 */
+			if (!recheck)
+				break;
+			recheck = false;
+			RTL_R32(tp, ISR_VEC_MAP_REG);
+			continue;
+		}
 
 		skb = tp->tx_skb[entry].skb;
 		rtl8169_unmap_tx_skb(tp, entry);

base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
-- 
2.53.0

