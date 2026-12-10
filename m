Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915860;
	b=O86j4/R9545SDu0UyRfQVWHJBkSKg6ekiJzg0Uz/4+gzaVlQbTsach/MA8bDIM1m8UFV
	 k71L3NS0Uic59oI62IKXk4sUPdnp/jygca9749DyFuounigRad3ePfOiGT6q4eS69u57x
	 8MI5XGqeKrdhKhx44CCoHKRS26/0nQ6lKJw03RxRGDJCxvScw57sv5/pWTuhyFK0H1oQw
	 2q2G93R4EemxtfqavFR3h9oULTigynRqGKkkdOSXiDI9YQds0fp/jlxNcWQuBgo2K+Fnr
	 BJwFC4Jk2oF27TpmiBQ7xUD1cHDm/FH5rONkoRm8Tj25Gwe+h4Xtbglnv+i6f/5fGeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915860;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=71RzFt8TKjiwJhX+DxcTdlCK0yYLZP5we4S8q1nHdRk=;
	b=QTjsFeec/b0AQVNTrrn2jTVUXZvr6vKLMfLSdwdNEEqUGMi02SQJ5fEzbJGcuAZgnoG8
	 tLg71x2ClUODAkU0kVe7JZcnHvXDUJgUJKi1xv571b3uwZbd2UoMBRgxFH7HtDi3lboW8
	 z3Qmt57x1quKK0oHQZeEG4UIxaZkJzHzZb3xQ4JneZENxrWXOnoygiY54H6d0D7mlKPMG
	 bjeMOg0C7ZS/Sgs4LQIDdFKQhgLXLShcQd+cotl9uIA6wRm7BDYOMyF3p+xqncCsBshxX
	 f88EufF/bp6Ce5EMicjIdL3PWopVe7kQCvkL8rrPOL72fZSAiJGddWE/AxeAkkzHOLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bWW3oXXr;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20950606A33C;
	Thu, 10 Dec 2026 15:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20950606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bWW3oXXr
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7079ad4f2;
	Thu, 10 Dec 2026 23:17:35 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: sgoutham@marvell.com
Cc: rkannoth@marvell.com,
	gakula@marvell.com,
	sbhatta@marvell.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	jerinj@marvell.com,
	george.cherian@marvell.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: octeontx2-af: Fix potential NULL access during reporter cleanup
Date: Thu, 10 Dec 2026 23:17:34 +0800
Message-ID: <20261210151734.429482-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26087fed503a1kunm6abeaa4c9a595
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGRoaVk9PGU5NT01JQ0waTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=bWW3oXXrvi5357GeFCesMpVe1CDCMne+ojNLSDLzzKvr94kSvaPGsMPb0pcWWfcx3RK0p10AFOtl1HWnjnxD6h++6Zl4kCkzPRAOW+40SGxz2/RGPddSE0ar9E3i468ZuUP9nsPGg41yBOOZbl8TsAozNJ2OUSvBiJ/zHjuYQ1o=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=71RzFt8TKjiwJhX+DxcTdlCK0yYLZP5we4S8q1nHdRk=;
	h=date:mime-version:subject:message-id:from;

Reporter setup can fail before allocating either reporter container.
The shared error path still destroys both containers and dereferences
their RAS reporter pointers.

Check each container before accessing its reporter fields.

Fixes: f1168d1e207c ("octeontx2-af: Add devlink health reporters for NPA")
Fixes: 5ed66306eab6 ("octeontx2-af: Add devlink health reporters for NIX")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
index c7c7230dc588..246d0d544e01 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
@@ -581,7 +581,7 @@ static void rvu_nix_health_reporters_destroy(struct rvu_devlink *rvu_dl)
 
 	nix_reporters = rvu_dl->rvu_nix_health_reporter;
 
-	if (!nix_reporters->rvu_hw_nix_ras_reporter)
+	if (!nix_reporters || !nix_reporters->rvu_hw_nix_ras_reporter)
 		return;
 
 	rvu_nix_unregister_interrupts(rvu);
@@ -1142,7 +1142,7 @@ static void rvu_npa_health_reporters_destroy(struct rvu_devlink *rvu_dl)
 
 	npa_reporters = rvu_dl->rvu_npa_health_reporter;
 
-	if (!npa_reporters->rvu_hw_npa_ras_reporter)
+	if (!npa_reporters || !npa_reporters->rvu_hw_npa_ras_reporter)
 		return;
 
 	rvu_npa_unregister_interrupts(rvu);

base-commit: b6c8f45ed340f00bf2004d407cf7316fe3e24c48
-- 
2.43.0

