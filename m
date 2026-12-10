Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915841;
	b=xGouo3Ozh3z1OuZqxALQgEzzLQJd8w6xCkCVQeSxG/J5PX0EKM/OQqUJtFOpKYc9SpRZ
	 2oYfDXqZ5iDC69aPpJrtEG7sDQ4fticCTjbfLaMNPw/BjDfd74NoyHYBF+F9uZhqzk1vN
	 7nEX4eVACYs+fVC55wp6yKOHU/k75pdOHX2DEPTlYzmcoL7N2DcYccdz2jw/DsHXsXxhX
	 vurpOT8IBbQDBuxNW4SWkOpaCeJ5ouM21kNwPosAM9n1GoEP4TUGACNO1NbbOMwJWMC5j
	 1nPv2bqBgM1sY9IQd2Td/oRjUb/nx6bYt73fuKdA25hhYyx6a3Z+VLdFaKKzaqqgUXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915841;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=GFq8rGGz0tt7VmBahPQuELiiJUylxmP9Zl+6XBDiPzQ=;
	b=qxb8v8HUoI8TmpGrPbG2teAh2ftG7GI2b8CbM9DMgrQz8pgtSD2O7s5b6oxXzD5Srp2k
	 XJsduEITB+nkRasoALTI7cCebLEsxavQ48+9jd/G0ZCOQOBiQVasf2pIDT1f3x7V+E2nb
	 CyQJtfDHfbiU8uWnauRAshU+/EJJncWWHEC6KcpjguLtDqfwE37MFNhvqMaWrtu0ZNEZE
	 ReUVbsJ4RJvnPMV7SvZqmnDMc1i2T8uxZ73h10PZaEQa45yclBY/H5B99Dgjz+Ksi8+xb
	 zhDc7b+KGdTAE8fLmrhggvDQB5UhjR8Obr75WWmoAliXw7psFUs8ICkrp5eOAKO076A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=eWZs9bIY;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BFE606A31D;
	Thu, 10 Dec 2026 15:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8BFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=eWZs9bIY
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7079acaea;
	Thu, 10 Dec 2026 23:17:16 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: linville@tuxdriver.com
Cc: hs4233@mail.mn-solutions.de,
	linux-wireless@vger.kernel.org,
	libertas-dev@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: libertas: Fix potential stale mesh pointer after registration failure
Date: Thu, 10 Dec 2026 23:17:15 +0800
Message-ID: <20261210151715.428784-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26087b42c03a1kunm01f781999a556
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHUxPVkNLGk4eSU9OGh5LTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=eWZs9bIYWiPzGzEVs89c01apKEL8K+NbPfoFItK8pcPuVgnpLt6rQzOm91DX/35rjsaCORDkcveVVBUSAJJT29roVfbhqWDCY5Bws/O3PVJgzvuTxE5uO3BUTsMz83tk1TdBjyowP2oW22wD7ovFt7z8A2PgK2YnXA9Faguy1yw=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=GFq8rGGz0tt7VmBahPQuELiiJUylxmP9Zl+6XBDiPzQ=;
	h=date:mime-version:subject:message-id:from;

Mesh setup publishes mesh_dev before registering it. If registration
fails, the error path frees the device without clearing that pointer,
so subsequent mesh removal can access the freed device.

Clear mesh_dev when unwinding a failed registration.

This issue was found by our static analysis tool under development.

Fixes: 78523daa86cf ("[PATCH] libertas: single out mesh code")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/net/wireless/marvell/libertas/mesh.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/marvell/libertas/mesh.c b/drivers/net/wireless/marvell/libertas/mesh.c
index fced7485d015..f3da149ebcc9 100644
--- a/drivers/net/wireless/marvell/libertas/mesh.c
+++ b/drivers/net/wireless/marvell/libertas/mesh.c
@@ -1034,6 +1034,7 @@ static int lbs_add_mesh(struct lbs_private *priv)
 	goto done;
 
 err_free_netdev:
+	priv->mesh_dev = NULL;
 	free_netdev(mesh_dev);
 
 err_free_wdev:

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
