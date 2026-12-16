Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434354;
	b=nxXqAmb2DioR39iDnBq1tsGfvJ4RkPzTIrkl5OhhsVw2MAh9Ue/goeK3q9+jnfO/vEtn
	 QwvUZ7hENAL+hzIMMhbFL9Jkq6K+Dp4opup/mzmmg5E7Q31VMjwL3wYwCxbDzwteC25GJ
	 uNcISI2v99AYDQGaOmxXG72oGQ8IfpuePBexK6XyhECZglZJ+2Fl6NQQ+XITy7nKrxy3E
	 BUsaPK8DtksLK+zmKrzo9+FwZFypn/pP7iNpCgN6LqOPCruc/vdE4dvsaPjhz68pkJvJu
	 1S1F//6EUTHvd5sCI7jihHkFvIXOM0AlCLtlUqdIHywnIlXpFqxzS5uMFCB0DdxPdiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HdzMoJSQt4MQYXglbI6SEyd9yOkf2hsKbmF5UryBHZ8=;
	b=qYHHUozpY9Q7iUYSRbQkteloRzsMBARuZv/BMmK8arUq2WU4oxZWnQmqGq7ih00Lr3Nw
	 8QpuXbK4OyJyd/s4DKxcNiChrzuoFS18hbZcI2AbeurXjR97t3JY6DWqqgE9PuiEHTGhl
	 jvjcFKxNfgXATgukStkVvc/aWAGQmcv+oLpNCSACbEsuqsAT9PuO4SqkmBpxggpNwMp5d
	 pHaRyy146t5r62S5VAXStOdJPRTula5AE30ktcONupuhe5HgtCt0U9T2kserC8brwgbmz
	 eEr0Vmryujdr+eOkTi4F1uEqPZtpiN4uh1m/pCWs37evlY0W6egejoZ/GbIksq2+vcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oRxPDSJS;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894C3606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 894C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oRxPDSJS
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9243d1d479dso4468146d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797434353; x=1798039153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HdzMoJSQt4MQYXglbI6SEyd9yOkf2hsKbmF5UryBHZ8=;
        b=oRxPDSJSG7gzzpmIyMq5mylBu9gZaW3d3UiPWIVqx/GXKvUbiPUDle9E0lLSdaF/vX
         qhzWXIs7RIJnQ2qc9ZN6n8pTUZGhlpV6id0m+ksnh1lqecvvRnu82crhMuxCwT70L+rQ
         VsUfG+DWTEcOJw+I8oCyBgrraHrLZ02sFNnSycC4n7OOgHMkR4iavAiotl4f+JOusHU1
         9PiTAMAhPCRsYxnYCnmmmLXL/KarRxiUKiDjVk7TYVaWnnJzqxjGQGqnFUdlYa+mt7t5
         pzGFVQhgIz1oBDZCRWxFRBzFNq6q50ylVtrhEtxAFb3gFldYb4N6SNtRJJXTWFFcqV8e
         BA1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434353; x=1798039153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HdzMoJSQt4MQYXglbI6SEyd9yOkf2hsKbmF5UryBHZ8=;
        b=Tms19XklRXKwtelfLgXu0V53Kl0keFNxfcF2iPCK3uAY6qc51rEG8kAe8WIYVqSgGa
         82yu2t2bzHxIoPnucemqS0dOOuM93QWwjplpdKpJeSsvt7QSd6IU5OyLA4aLhTtuF0CJ
         v8Fx4CsR5VHiclq4BlBHJAb2LXb1ZDxXS7xmhb2ieGsnuPiYiG4Ctz2loTw7nnDJ2RxC
         9tgJK6AyG+dBTc5EX4PW1TtYodPXDs3+6NZVeLOsK82DbrppQoaRDCyMqIa7V3LdAJHz
         8T1RfGEwkjiL0LYYOgsM+m2xCWxeU+yrng3xz5VcrN/vv88Yo6dBFOJ7ldbjmCU9WhrI
         mntA==
X-Forwarded-Encrypted: i=1; AL+hErGRwDSJkyauVYoToelZkZR7OCgZtzk9Es3oAM+UCi4orVqLV+jhp1Jd5KhaveoTUMFQ9WJ6y3emDgk5gJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8PdbRjDieD5d9NOj0oXFDgOuwuieCMI8hwnznUhQNFDfSifP1
	grKQL50NJ/qqaCeoHi/9TOs6sSVnZbN7deQGS0OdT+BL+zG68Sb+mvkj1ZieFDF3+v4=
X-Gm-Gg: AZFdTZdnpDN5JQLdMnhh0+rJHhu3YKe4NCCOoN3OQD7DQZUMFxVYVhxAws1jGv5ETZ2
	btQp1qbtBeQ+l7Uyyc5yD+qYHOBntTNF+PX78M/mbTfTBusIPHT2XS1xaQWJccA3Qc6ssAWr3h2
	sC6bt3sd/ap4ZBKBstGiTuLvLJ3RJtJkPMBBfdGfPk9iNl1LnJwX5xTK6gO4+ySCp3Utk5PPCid
	920Ub8OFVyyZ4pi6jNaaFgQ73S/7DNG2JPf1c5GzeL2YT9JCoUUz5cKIydM7lHuG89g5mxuy9CS
	EopU5oyquY5KAWgwxVqvyvmpsTy+WvT8/Z7enjGv65uAD/TE+D9CS5fbYuTNQbriz0nHLqyFFH0
	arpmu9YOUtoueTC0vrLajN8h+ZGCiaWootKPEMxA/+jtdqfCZv9YWJdHLD70uvaEBS33jB0jvBO
	nA0fLiFNT6mSegmbzUh2YTLrp1I8RxhG8YhhcpKdqrryavGZQCceVmqIlkWbjyB5yhFxz9fdbki
	to7o4nMuwNg8PZJyf4DfJn/LEbZhuO8th0ZnjCZbOBs1mnQLecA3aEnJvzMxl4DWQI0kykwn7f1
	CVFPalEWu2gmjwE2Rh5y/6kk3phU9MBj1IfC8tdLNlAc2e+/x21nWZJl1CieWf1z1xqOZ7z0Jt7
	MwGkgcdST6wKPUd4ku0Qyaw==
X-Received: by 2002:a05:6214:3289:b0:921:c67e:e36d with SMTP id 6a1803df08f44-924367eb2fcmr45308876d6.50.1797434353425;
        Wed, 16 Dec 2026 07:19:13 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa9f0sm20945376d6.20.2026.12.16.07.19.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:19:13 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] nvmet-tcp: calculate receive data digest per H2CData PDU
Date: Wed, 16 Dec 2026 10:19:11 -0500
Message-ID: <20261216151912.84124-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

The receive path calculates the data digest using the entire command
buffer instead of the data in the H2CData PDU. In testing, an 8 KiB
write split into two 4 KiB PDUs failed the first digest check and closed
the connection. Calculate the CRC over just the data in the received
PDU.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: ed0691cf5514 ("nvmet-tcp: fix regression in data_digest calculation")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested with both patches on nvme-7.5 c39d0347ad6e in arm64 QEMU with
KASAN, port inline_data_size 4096.

A reproducer is available on request.

 drivers/nvme/target/tcp.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index 4757122617c5..fbadafcb2fb8 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -496,21 +496,27 @@ static int nvmet_tcp_map_data(struct nvmet_tcp_cmd *cmd)
 	return NVME_SC_INTERNAL;
 }
 
-static void nvmet_tcp_calc_ddgst(struct nvmet_tcp_cmd *cmd)
+static void nvmet_tcp_calc_ddgst(struct nvmet_tcp_cmd *cmd, size_t offset,
+				 size_t total_len)
 {
-	size_t total_len = cmd->req.transfer_len;
 	struct scatterlist *sg = cmd->req.sg;
 	u32 crc = ~0;
 
+	while (offset >= sg->length) {
+		offset -= sg->length;
+		sg = sg_next(sg);
+	}
+
 	while (total_len) {
-		size_t len = min_t(size_t, total_len, sg->length);
+		size_t len = min_t(size_t, total_len, sg->length - offset);
 
 		/*
 		 * Note that the scatterlist does not contain any highmem pages,
 		 * as it was allocated by sgl_alloc() with GFP_KERNEL.
 		 */
-		crc = crc32c(crc, sg_virt(sg), len);
+		crc = crc32c(crc, sg_virt(sg) + offset, len);
 		total_len -= len;
+		offset = 0;
 		sg = sg_next(sg);
 	}
 	cmd->exp_ddgst = cpu_to_le32(~crc);
@@ -540,7 +546,7 @@ static void nvmet_setup_c2h_data_pdu(struct nvmet_tcp_cmd *cmd)
 
 	if (queue->data_digest) {
 		pdu->hdr.flags |= NVME_TCP_F_DDGST;
-		nvmet_tcp_calc_ddgst(cmd);
+		nvmet_tcp_calc_ddgst(cmd, 0, cmd->req.transfer_len);
 	}
 
 	if (cmd->queue->hdr_digest) {
@@ -1302,7 +1308,8 @@ static void nvmet_tcp_prep_recv_ddgst(struct nvmet_tcp_cmd *cmd)
 {
 	struct nvmet_tcp_queue *queue = cmd->queue;
 
-	nvmet_tcp_calc_ddgst(cmd);
+	nvmet_tcp_calc_ddgst(cmd, cmd->rbytes_done - cmd->pdu_len,
+			     cmd->pdu_len);
 	queue->offset = 0;
 	queue->left = NVME_TCP_DIGEST_LENGTH;
 	queue->rcv_state = NVMET_TCP_RECV_DDGST;
-- 
2.53.0

