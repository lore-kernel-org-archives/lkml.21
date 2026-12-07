Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628349;
	b=qtmvMK6jO2CGLmeV1yeLj71GX61jeNyLnrvSU6Mczg1yWSXD+cy4nZT5LfFZ69ruUJmA
	 uXgsdyxnV4A7tCF4UArsGYNJ+qeMCTbQ51tlJb04PmuW9OIn6bxTzwv36FHP81FpUMEgt
	 tNchrWtX7bp9ULZH71h0bRWWN+RQSPziYxsMSZA55cmVGTjCMdqDrR+U4ZlQsG/Uf550O
	 Kbayz27/FkbIXzBRfs4codvY8d7Z8bnsOYrKHwie0OafpTVOqkSZzLi1ckLULzbkfN42V
	 A4ucVmNwyDipO/5gShjT2CMUk3MsPHYHyQSVq7KSqqTzBTJK79TKfOsu0jcUSZyecCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628349;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=6ez8uIb7hb86ywyKz/C3U4mSasGh5xHzf1hPAkrYTOs=;
	b=a1gODPwIdl6+68hImhrqDJhq3tPw/v/tvUsQQBLddLX6+iMdF6GKhey2wXIR2jdZn3AY
	 5O5xQoNVBKnf/IhaCFGHxAn8sxH9+kxtzGq/MgYwMKAlov/V+Fv+3zEC4BJTZ2WQEKuyU
	 Ku3a4TCyO6hLpO20tVjC7WHKypxZQM5xyzqjy/wabBNVfHeyjlBRDe1/Axh+aXmxFmUu+
	 jFg3gaEfHuAVQRjdhBugPY4x3elIUsB9L4g9rAHclDQ5ZAg0GVjCKMEOKuE9N6uVb2Mp9
	 yEVN6GaFroXaKfMX9q/eudaW9q9FZSy1yfxw9u6vTL8oD1yRU7uKSZjmUlNzMkbb5hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RjvLyApH;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E936606A31D;
	Mon,  7 Dec 2026 07:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E936606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RjvLyApH
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6ff775a44;
	Mon, 7 Dec 2026 15:25:37 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: andrew@lunn.ch
Cc: olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2] net: dsa: mv88e6xxx: Fix potential IRQ domain leak in polling setup
Date: Mon,  7 Dec 2026 15:25:36 +0800
Message-ID: <20261207072536.2457908-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa24f64d3bb03a1kunm88a62ad9102ef4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSR1PVkhOTUhNTEkeHk0aSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=RjvLyApHiwdLKBPwUF5PmE/y3ZiQkV/ICLXZkrx42RmeaxOQVDESBUYacwR7btKBLRl+O/orpWlcZjHQfCYY6O6wibb5houxH/s5HGMij4OnoTJqIEqjVgfW4OKHZ6KBrkz3YCJwIJiQMqJ0i33yAHV9H+SxESSjzr+jR5TuylU=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=6ez8uIb7hb86ywyKz/C3U4mSasGh5xHzf1hPAkrYTOs=;
	h=date:mime-version:subject:message-id:from;

Polling setup creates the common IRQ resources before starting its
worker. If worker creation fails, probe skips the IRQ cleanup path.

Release the common IRQ resources before returning the worker error.

This issue was found by our static analysis tool under development.

Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
v2:
  - Drop the Fixes tag and target net-next, as requested by Andrew Lunn.
  - No code changes.

 drivers/net/dsa/mv88e6xxx/chip.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
index abef896b7670..2af7ae7ecd46 100644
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

base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
-- 
2.43.0

