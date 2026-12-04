Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389577;
	b=oa4Cc/B96NUdxCmIgTKnVWH9gbhJPkB2bptOoX4a5iHINy0wK+y0jIyeuf2JVWFErhwi
	 UVFwyeO+rYI+Ts0A1NQn5JvpsTleIw4YfSTCo4NHgCuyFa9mP/WFj/DTNaIeMqFRkmc+w
	 9R86VmvCQMbCKXbF0wBv1xp8FyxO1n+5B9ozPPex75VAIIYyu7eKe5UUVqlFje58zxd2z
	 kM+gK0UEuaLDx+H3kohpubZvGzALCAQHYJBXehRI+fvXeBxMvDbvbOUMe4kms/ssBESgF
	 jDUrJzH7K48cpWExRk2N8vbT2ZAAvJLMDn4RycLxN41MS6ULDetIEiSQ0hwZKkoa6Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389577;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Kc3Ep2R6RABLrplXmTNGo+ODKhHIrBl8J90du0FvBGo=;
	b=KZC1IMcxHEkJ6NYGd1fQasjFnBbHQe0ZNEcw+JYBxks8xIBDboNQ4vIhoY7/fu3OHzU6
	 BdNyO4EUz48J5E5m7vd1ZBnQpuweBgaL8dnoR0PK5mf+PQMXkguUTG4JWR6ST8u6O3yQv
	 dm6kmUTjyj6Kd5y5xm+7Sfx5y7r4EkEZKPdPqx7kFY52fsyo1mDldA50UrsJi5FL/Sd/U
	 SjzjNXVX9AWmTHYljRVzqGaxEcbNc7+XfxMOjUke5Po09Ypavb5CJzwODfEJ5L782por9
	 WE+OWPW7FW1/wh0f5lMq9LtVmzL5p8aaChr2eUHbno5Fcpf78NlmSyW5JT+2yotrRJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GdUlP6Dk;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBDE606A322;
	Fri,  4 Dec 2026 13:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EBDE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GdUlP6Dk
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fc2614df;
	Fri, 4 Dec 2026 21:06:11 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: alex.austin@amd.com,
	andy.moreton@amd.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	alexanderduyck@fb.com,
	weiwan@google.com,
	hannes@stressinduktion.org,
	netdev@vger.kernel.org,
	linux-net-drivers@amd.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] sfc: falcon: Fix potential stale NAPI thread references on channel copy
Date: Fri,  4 Dec 2026 21:06:10 +0800
Message-ID: <20261204130610.2419077-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa241298aeb03a1kunm8c47b1a24d82d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSkMeVhlMGE0YSBkfSEpCTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=GdUlP6DkBGJ6hYZB/h8Sk95+OM2TIqVIAFaaWanpGQcxGU4FK+OGCL/QkPQfY9XNqiwcbiL7d1dobRtbrmpirPzZzHHPPbH+ZTbOL+yM3eR4OBuaaI8oQ1LGV2IROazC62zhg/34Sq8THhXCpskIPYDmWTtTVgd5eV3o0Ej91y8=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Kc3Ep2R6RABLrplXmTNGo+ODKhHIrBl8J90du0FvBGo=;
	h=date:mime-version:subject:message-id:from;

Channel cloning copies the NAPI thread pointer without acquiring a
reference. If threaded NAPI is disabled by an earlier thread creation
failure, a later cloned channel can retain that old pointer. Removing
the old channels then leaves it pointing to a stopped thread.

Clear the thread pointer before initializing the copied NAPI context.

This issue was found by our static analysis tool under development.

Fixes: 29863d41bb6e ("net: implement threaded-able napi poll loop support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/net/ethernet/sfc/falcon/efx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/sfc/falcon/efx.c b/drivers/net/ethernet/sfc/falcon/efx.c
index 0c197b448645..d4431b706475 100644
--- a/drivers/net/ethernet/sfc/falcon/efx.c
+++ b/drivers/net/ethernet/sfc/falcon/efx.c
@@ -466,6 +466,7 @@ ef4_copy_channel(const struct ef4_channel *old_channel)
 	INIT_HLIST_NODE(&channel->napi_str.napi_hash_node);
 	channel->napi_str.napi_id = 0;
 	channel->napi_str.state = 0;
+	channel->napi_str.thread = NULL;
 	memset(&channel->eventq, 0, sizeof(channel->eventq));
 
 	for (j = 0; j < EF4_TXQ_TYPES; j++) {

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
