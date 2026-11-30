Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029383;
	b=gC+94U8E3v3INQimVw5h9eGHxFfBdkzg+URQpbq5pt3dUqKsWMKk2ajGKMU87Z5sirmA
	 d1TPw4QmDX4N0RQHSVo8v2cQ3H7Y3wXq41m249eZ1JfpsxICJcGlQVOlDNn+IC6UigIoS
	 Dq66uqJ2P7XdmrgecwfploIDIyWesdHy540C2mnoyx/QQpd2DgTQw5O4yQU8n7Qf77Swb
	 e4P/5p+j7zPRanz2bQd3X0NC7Jj+itkeZC8R34yCb9r35GfORTRax0M55Zd2QkLJsFQn+
	 GOo/qm/EeCJsFWqWDp0YfPfMsWJpl/u8yKIWEkXZhiXQ2neHfqLD3sEVXILJ+wIN8tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029383;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bZHWBu+HEfp/ZnDTRiRwpl6/R5RIxrrQOUuzum9RG78=;
	b=noQ4tN6puhXPoAFoi5xGy7I9p8ULj9PAAxscWh5G9u5S6x/Xkyx749gA2YUmPK3sNC6y
	 Hg79GmXX73F4WhKpUNwOMEZaXGjss2PzaZnXOSCPxke16uBiQcUSAPlY+2qYXV+1mZPIQ
	 HR5z/N4+F+H9ciWbTCARIvcDzhdicSzBngxVaxFZdEPAXobU9WVG7+O2GRDMKWGsvWnGi
	 67HQSwE/ovl+1ABZjK3I1bhwQ2Z6P29SUhJc0rkpWCW4nai2PfLMlNWOBnT76DMJjqNM2
	 j9pzBgwPQ5EdTaDnHu3Dd6QXBpiqrLfpqfHnZI2x/yb67XpOBKCrR9Ds9Ps1AQA9rcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hXnghCzN;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDC0606A331;
	Mon, 30 Nov 2026 09:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CDC0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hXnghCzN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=bZ
	HWBu+HEfp/ZnDTRiRwpl6/R5RIxrrQOUuzum9RG78=; b=hXnghCzNf2OdAjtFXh
	ZKNgeGYDNxgABJRS9lRmJu7TBT6oefZ1Lv3UsccXayq6DmAqPsCclRcCWWKnDuy1
	SMvZAjJcZ2r6uLucCX9b6PXWH6IggSC6qluPCYcPHOPQtbDzVxb6s/HDK99m+tTh
	0dIpXBoXl6fK+7BQzAyCheMGw=
Received: from colol4bi5.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3_72VOw1rGSO_MA--.3566S2;
	Mon, 30 Nov 2026 17:02:13 +0800 (CST)
From: Binbin Deng <18983559317@163.com>
To: jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Binbin Deng <18983559317@163.com>
Subject: [PATCH net v2] net: sched: fully initialize tcf_chain before  publishing it with RCU
Date: Mon, 30 Nov 2026 17:02:11 +0800
Message-ID: <20261130090211.153867-1-18983559317@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3_72VOw1rGSO_MA--.3566S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr17tr1kXFW5CF45WrW5trb_yoW8Ww4Dpr
	sxW34kK34UW34xXrs5J3W7Gr1fKw1xW3WUurZ5Kw4jyrnxWrsrG3Z8Ka129F95Gr42yrnF
	qFWfX343Zrs8AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piLF4tUUUUU=
X-CM-SenderInfo: jprymmytvvmjmrxbiqqrwthudrp/xtbC+xYS9WsNO5ZO1AAA3b

tcf_chain_create() publishes a newly allocated struct tcf_chain with
list_add_tail_rcu() before initializing chain->block, chain->index and
chain->refcnt; mutex_init(&chain->filter_chain_lock) also happens after
the publication.

tcf_chain_lookup_rcu() walks block->chain_list without any lock and
reads chain->index for every packet that is classified with a tc chain
redirect (TC_SKB_EXT) attached. A concurrent lookup can therefore
observe a half-initialized chain, e.g. match chain index 0 against a
chain whose index has not been stored yet, or fail to match a chain
that is being created; traffic falling into the window is transiently
dropped or steered into the wrong chain.

Fix by initializing all fields before the RCU publication, so a chain
is only ever visible to readers fully initialized.

Fixes: 437192981932 ("net: sched: Change the block's chain list to an rcu list")
Signed-off-by: Binbin Deng <18983559317@163.com>
---
 net/sched/cls_api.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
index c47d2ee13641..a3302dffd3c4 100644
--- a/net/sched/cls_api.c
+++ b/net/sched/cls_api.c
@@ -520,13 +520,13 @@ static struct tcf_chain *tcf_chain_create(struct tcf_block *block,
 	chain = kzalloc_obj(*chain);
 	if (!chain)
 		return NULL;
-	list_add_tail_rcu(&chain->list, &block->chain_list);
 	mutex_init(&chain->filter_chain_lock);
 	chain->block = block;
 	chain->index = chain_index;
 	chain->refcnt = 1;
 	if (!chain->index)
 		block->chain0.chain = chain;
+	list_add_tail_rcu(&chain->list, &block->chain_list);
 	return chain;
 }
 
-- 
2.43.0

