Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821874;
	b=sC3yna29u2/D0NQ+CztArGxZktf2S0w796O1K7CLPW1AxgBPnlkglDg/XGwwxzxSTOap
	 g5SaC8hPnrsKhjmpwiHty0tgS6cWB04HL1mV4kLk5rrDvCWPSLGfHEjJ1peQX977ZFVQK
	 WO9SdZbJB5jV1VpHD/ESE0xPxEa6iTAnlRPKu4OQfZi4i1G/epipBxTsjCJX8vF38DYta
	 hvVq7oCBJWWSujnRiVJs6yoXO1vaGoIcY1CdWC7qVmKYnkynGFODhXeqY7Kd85NO5j6oy
	 ZqCZYBElVprTVuhSo8A/TUkCxp5f2TkW31kFFy3bV9/e75U60WFnzwdxVfP4Gl3ffRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5sTBnEYd2/IT9/V2GNPA/t2VysO1X2th9taI19IoYJM=;
	b=eebiv82hl86vhBLNk+82Yqjd5hGtNfObqE63w7XFXja37DRAPMp7nmBrSUDGKr/usX+w
	 x5wlsf+KU4E46zVCnPMTekf5QwcDrHeS2MZHXZEhUUM/2ylWs0Y3uAzrjC2ssTdKqCoIk
	 Ug3RdBkYPXVI8gmzxoS/JDNBslFxI3+SuE7cdIdvDSzoZfJB2U+Kk5C4H23ZQuN/HfGYV
	 GqOXZSOdk/F99qEtmcYmT8K9hBd+lcYxF1wZlPg21d168lDODOqDojC/BOnLi6D8mmo+L
	 2dLAMXX3XZqQaFI6kxv4QXO6R6oV2Cxk5JWAPWFVq4/TgZAKiSdvQ4U1dv2ZxI3ojBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qj2sP5Hx;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65868606A681
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65868606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qj2sP5Hx
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so7663445e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821871; x=1797426671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5sTBnEYd2/IT9/V2GNPA/t2VysO1X2th9taI19IoYJM=;
        b=qj2sP5HxoZGLDnJLrRnVD+lIfbrouNE9jFYKOdKXAXKrb7v3374JGCGgZH83oto+DX
         lrGe30qADyiYsu5Y/jB0eczhzR4weHUI2Vy6UjK2OA6wM6CPlhR02Qf3bV373vsqLS3D
         A69LvS9SJYXsTO/8T2gZBZ1y8RfwzU56rluKnls0TnGDnYEZ68GybwHAwDINf1vBSWBQ
         DqkQu/50u7sfTq85NC1btssNtRMVaRx8jYbP8/H3Y1+EY5x+1GFVEb+BbRE3++lzRiu4
         H5squyVCY+QbWPCVp7HNuBfmSZV31Bs7W2UO48EJqKxh3FjZvQm7LZkE1oo80AWhUFmM
         DB+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821871; x=1797426671;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5sTBnEYd2/IT9/V2GNPA/t2VysO1X2th9taI19IoYJM=;
        b=XA+VleCEGZw+wBlTRO1OBSEj7rcTpgV6SHuuPOGNLdxQmYJn5fRbio4hO2ymcvtlhw
         R7/zGLihBS84DzdifMC1OaIgS1Fi/uHQrsR5tsU02bFeShP4W40VmORsaeMgr75GaF6U
         0VWu1lD3l3r/zEqa/GVnZ257giVjfANYvixTfb6dp4EA/s30wTfVJkAkH4u4dERx1ifd
         hYT/3Oci7g/fRmiXOVKDYoCwS4iFREM1odLBO/VVGieiB+btHqqAd8N9bRQeEzRJ0lcY
         VY4dZ9/QMs737Q3XMaVnA8bgENje8i7S8ljDRGkVX11Gilsj1dV2iz0vaQKe+Kp6/RqM
         PjSA==
X-Forwarded-Encrypted: i=1; AL+hErGF2kxZsjF9xKS7aBAX8UWyQP7WocjnQYGVmOBuVWp3XJ02vpzHegKfsC4bE9cV7XSFOG0pi1k8zH9rr5A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oKlrRplbvt8BGUNgxAKQLlCQGsNf2iNpPmIWSR0rlSFkxJDmh
	1SFgAnrv3aXbLyvW3Mlq0PvdjtcM0qaHkFroyPBx8JK/igp7y6+xJ5iD
X-Gm-Gg: AZFdTZehVusnsxEsH0UuMswsE6NtH6YB1cG/DhtRaZgwyAgQ8iABEh0bY/Z7lHWVRub
	0KW95ff3IGoRc4p2gfJ1pZw5h4yUTB1c61pNXmEn89DseNXbepuKXnVd3jqZpX26ombJdXcloPH
	S3HDNMherNtXDmMyzH/uWKs13Jzx5UB7ERN/fVMRLeIPXFWnKdXWJLbxAaVS0BWMJefWO6/f4rG
	xzRBj/D0pjBMmp8e+V4o/Jdg5POB5AUC8GkfTpjmiNsb4j+FjXJM4CYDGMWskhATETLQ57H0aIw
	GJ9QagsswYkrbx7S013SPB7ImLF9X5gxkR1DPfWYtvgMKMZ23CEBA0+6WjqzKIrb13KrvPPUMS9
	BpzmX+sfqLAf/vXX7Tq0HNhTi/TEUOX4a2M/W7hk5oOop4d0aprG4/Kqiv1uod1TYM8ZEmInktl
	Kutp5qjutGf2kn4onRVWtbv9K9d8ZNzJAJSx3ovzVZFlbNBIUH1pk4sDF1HvWMaRO1a5FbnJ0rP
	F+gMNNu0u2B7AzrQXJT9lNw+5IROY711HjeAiPE4qYvtyyiTnc69nJvlhtbBwuGVJWp++gShHg9
	j3+29ld+mG9dMfy+qUwnASzzEeQ=
X-Received: by 2002:a05:600c:3f0d:b0:4bb:76f6:d23a with SMTP id 5b1f17b1804b1-4bc0ed3d1b5mr51048105e9.21.1796821870655;
        Wed, 09 Dec 2026 05:11:10 -0800 (PST)
Received: from metepc ([46.197.185.3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d90bb9sm29997745e9.5.2026.12.09.05.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:11:10 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Moni Shoua <monis@mellanox.com>,
	Kamal Heib <kamalh@mellanox.com>,
	Amir Vadai <amirv@mellanox.com>,
	Doug Ledford <dledford@redhat.com>,
	Haggai Eran <haggaie@mellanox.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiayuan Chen <mrpre@163.com>,
	syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
Subject: [PATCH v2] RDMA/rxe: hold req_pkts lock in get_req() to fix data race
Date: Wed,  9 Dec 2026 16:10:07 +0300
Message-ID: <20261209131052.1265957-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

get_req() calls skb_peek() on qp->req_pkts without holding the queue
lock while rxe_resp_queue_pkt() concurrently calls skb_queue_tail() on
the same queue. As skb_peek()'s documentation requires, callers must
hold the appropriate lock. Fix by holding req_pkts.lock around the
skb_peek() call.

  BUG: KCSAN: data-race in rxe_receiver / skb_queue_tail

  write (task 578, cpu 0):
   skb_queue_tail+0x80/0xa0 net/core/skbuff.c:4128
   rxe_resp_queue_pkt+0x3e/0x70 drivers/infiniband/sw/rxe/rxe_resp.c:53

  read (task 65, cpu 1):
   skb_peek include/linux/skbuff.h:2179
   get_req drivers/infiniband/sw/rxe/rxe_resp.c:62

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Reported-by: syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=96410bbea3c2f06f292f
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
v2: Hold the queue lock in get_req() instead of adding READ_ONCE() to
    skb_peek()

 drivers/infiniband/sw/rxe/rxe_resp.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_resp.c b/drivers/infiniband/sw/rxe/rxe_resp.c
index 02b16e2b49b8..776b46bf4aa1 100644
--- a/drivers/infiniband/sw/rxe/rxe_resp.c
+++ b/drivers/infiniband/sw/rxe/rxe_resp.c
@@ -58,13 +58,17 @@ static inline enum resp_states get_req(struct rxe_qp *qp,
 				       struct rxe_pkt_info **pkt_p)
 {
 	struct sk_buff *skb;
+	unsigned long flags;
 
+	spin_lock_irqsave(&qp->req_pkts.lock, flags);
 	skb = skb_peek(&qp->req_pkts);
+	if (skb)
+		*pkt_p = SKB_TO_PKT(skb);
+	spin_unlock_irqrestore(&qp->req_pkts.lock, flags);
+
 	if (!skb)
 		return RESPST_EXIT;
 
-	*pkt_p = SKB_TO_PKT(skb);
-
 	return (qp->resp.res) ? RESPST_READ_REPLY : RESPST_CHK_PSN;
 }
 
-- 
2.56.1

