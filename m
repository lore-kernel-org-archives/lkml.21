Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389433;
	b=XEeZIE6tT9e9Q7Mev4TN66sVlyi2fFW//OVnNxh61Ve8y1c9Sr3ETGWxjfUtDYVtUQpf
	 qF/KE39KV7iTZ7Qxp8+rElFyf0/VK12HNGU8XWzbv5x4v2BlALVggsovg6JnhHSVEM4Gx
	 1GQL53Xh/zLwSXljdJDTcUKnfaq2mpBTE3lEOXUZ0AUobwQLuH/PhKdOuRlJ8R+n6ecI7
	 5Z4MjSVbkpog2FJTFOH4AQ+r27MZ5CpRK4SZ7uE9QVf95gzQ5ebloj4bIMVqus/J8YYM+
	 LnXqQEGWTU9KMS2STnLx0jsmi7b1Om3Axl9P7QoRAJxC+t+I9OK3eQVSBEpmaUCL6Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389433;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=CuMb9fAQY4TEnBxORNG0C/pPcXsP2EatYPLA/TeR2Pw=;
	b=JcC8h+7lYlP349rvGDi5yKG4aIPX47XZfpPpCLIDzleaSkHqH3GLwwLj6r0dgoaBGn0d
	 4tmW7SfVYtQlXt0Eo9vMRenr/Q1kSozkiXw5SpRl6Bb4F6EHQPiMU2X+4cg/23y4JbQg0
	 315nLJFqk3abRsgTxN2j+W7aV6DS1nwLbdYTQhsRl/Xa90T/PWUoAfUzIoUFsCfiROFJe
	 P3yyCoP0cdgUE6bCxKNlR/5e4hsbuScEXhSEJqbadwPINO3cn8jhIYIRrhwQZfDsPXhWB
	 aTA82VeRjSl/mw0Wo6waPMLOqz0A+Vau19cCRUCxA6aTNm7sPjqZ71pIlE/d8KGqXQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=QZ2GtWWM;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23766606A32C;
	Fri,  4 Dec 2026 13:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23766606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=QZ2GtWWM
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fc254e45;
	Fri, 4 Dec 2026 21:03:45 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: shshaikh@marvell.com
Cc: manishc@marvell.com,
	gr-linux-nic-dev@marvell.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	himanshu.madhani@qlogic.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] qlcnic: Fix potential interrupt table leak on setup failure
Date: Fri,  4 Dec 2026 21:03:44 +0800
Message-ID: <20261204130344.2418717-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa24127503c03a1kunmf93ad3c04d620
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHUweVk4aShgaSEweSUsZTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=QZ2GtWWMsul2QeIHwuGiuhmBq96KMkJaHAQCdPjoZUb1+QTZeH0YJEE7uRoggZBwhE/5QLhy4UggayqXsp8SOL5KqHD94NUL0Y3dIq0SYpaNb0VjeZfG8bpL38FdugH073boSAp2I4FLaxbUmhYJFnpEWOLdN87fz+cCdAXdYlA=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=CuMb9fAQY4TEnBxORNG0C/pPcXsP2EatYPLA/TeR2Pw=;
	h=date:mime-version:subject:message-id:from;

The 82xx interrupt setup leaves intr_tbl allocated when firmware
configuration fails. A later open allocates another table and overwrites
the saved pointer.

Release the new table and clear its pointer on configuration failure.

This issue was found by our static analysis tool under development.

Fixes: 012ec81223aa ("qlcnic: Multi Tx queue support for 82xx Series adapter.")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
index ff4f7cd20c79..ddd0c51dca10 100644
--- a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
+++ b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
@@ -897,10 +897,13 @@ int qlcnic_82xx_mq_intrpt(struct qlcnic_adapter *adapter, int op_type)
 		}
 
 		err = qlcnic_82xx_config_intrpt(adapter, 1);
-		if (err)
+		if (err) {
 			dev_err(&adapter->pdev->dev,
 				"Failed to configure Interrupt for %d vector\n",
 				ahw->num_msix);
+			vfree(ahw->intr_tbl);
+			ahw->intr_tbl = NULL;
+		}
 		return err;
 	}
 

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
