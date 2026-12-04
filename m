Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389500;
	b=IoOffO1acROQiI7ZAD6tvdBtI9aICFcigtRatm/9FQLui19ctK7eJBbd/FOM2U5HeRUc
	 mFsX4FewpTqRzXBnCAju+Dusq7P8O/limeT8bb5kdVx8jHbiFgC+85n69R6qxeBzUTEwV
	 FqYPG3oAezKtNe4/CcA5Kj1ePSt5GKoDczO4ILwkgg4TMvG6QlYGGuvJYJGJrE9ivQJo7
	 Kp4dJc98BVcSdRGyQshfTj8PZhzCVofGzlEBL/I/v2GTXqhWqJ+inicTtht7OPkNigNQJ
	 U5dKq+wtnej0yZwL466qi0BX6rtQDn6kNXpDJcQxi4SMlSwwACHUb9jsE20xPFZhNLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389500;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=OcH6yCosXwJWvpw3d/iqXQ/1cUU4XqscvJzHHXa8p4U=;
	b=Rk/9eZEh3qY0k+b+lcOu7iyJhNvl4JyrF3jfz3KfXjK9N75uX+bzxmXWvH2ZqvRGOWR0
	 nro/k17NggyyrbciFiLp1TlytSfNZ5mjvz7CIXDguwq3vK/x7V6mn0LE1HBdV5rpDj3sd
	 C1VCVDr5ugaADCl+OBWUyviydiiKfGZtPTJXaqJU3wa9j7kEj+qWLrv8ccW7/iuhAwCJ4
	 1Ej6U3C9gSMZNS+L3iPaYzWjhdDBNkG9gQgk23bvKrfUp7hv1jSLKKqIhdB4HBFSbUaOm
	 MMOLrRWuQV4G+IZnEuBB0h3Y5X0vuHeNFjr2JTaoWsAArJtfuhS4YIZTuEUCVq5q4mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="MNCB3/2E";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080CC606A322;
	Fri,  4 Dec 2026 13:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 080CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=MNCB3/2E
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fc25b0a6;
	Fri, 4 Dec 2026 21:04:55 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: andrew@lunn.ch
Cc: olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: dsa: mv88e6xxx: Fix potential IRQ domain leak in polling setup
Date: Fri,  4 Dec 2026 21:04:54 +0800
Message-ID: <20261204130454.2418852-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2412862af03a1kunm6e8f59b64d71f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGk8aVk0ZGhpOQ0pNTkhPSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=MNCB3/2EqW1v6kzxg+fYWar5u1y0DYjwQqQMz/K1g4tdQ/D8FNwFqtHmtc8FqaBcG+k7TVD9ouMNOnPq0IAhGqFS4ZKne/XZACL9FYr4742Aa5fZW0PK1RC5xk9kHWyu4kfusckBOTm3I73UWRhjHW0DHbqy/dvS9ZQvzQRqEqM=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=OcH6yCosXwJWvpw3d/iqXQ/1cUU4XqscvJzHHXa8p4U=;
	h=date:mime-version:subject:message-id:from;

Polling setup creates the common IRQ resources before starting its
worker. If worker creation fails, probe skips the IRQ cleanup path.

Release the common IRQ resources before returning the worker error.

This issue was found by our static analysis tool under development.

Fixes: 294d711ee8c0 ("net: dsa: mv88e6xxx: Poll when no interrupt defined")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/net/dsa/mv88e6xxx/chip.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
index a4a8c7e11bf4..8e3785ae590c 100644
--- a/drivers/net/dsa/mv88e6xxx/chip.c
+++ b/drivers/net/dsa/mv88e6xxx/chip.c
@@ -397,8 +397,10 @@ static int mv88e6xxx_irq_poll_setup(struct mv88e6xxx_chip *chip)
 				  mv88e6xxx_irq_poll);
 
 	chip->kworker = kthread_run_worker(0, "%s", dev_name(chip->dev));
-	if (IS_ERR(chip->kworker))
+	if (IS_ERR(chip->kworker)) {
+		mv88e6xxx_g1_irq_free_common(chip);
 		return PTR_ERR(chip->kworker);
+	}
 
 	kthread_queue_delayed_work(chip->kworker, &chip->irq_poll_work,
 				   msecs_to_jiffies(100));

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
