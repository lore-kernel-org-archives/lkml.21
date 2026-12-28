Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491055;
	b=eaqjiL6H+Rnw3EwxkXTed3kUpabOH8iGoTyp3dXXmbi++oDaTzavIJxs2FqEjFlW6Tej
	 KR0wIi/SzbNPvjOijbfu+vXbqz/TkAbFn4toa8qS6oFvfgloRX592+IXWmPHaaolXOyWq
	 Bs+BpjDIS0lAXVmDxr5xd5wasM0nhdDhx2zj903/VpGpn3dVk9NsoPeGV5H9qqDOKnn/x
	 9xjlR2BNOt1EvqJ9kpAMWUYMsWSBJbIzdjcH4xsZF+ONJuNiUkmaFYzVLUoevlc23XiOb
	 8gelUhokQgoMLztulxQEr/03zF6BJvTvMDVz2fRzaRPoC/E5xi5727sZNVJYjxektlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491055;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=19KVq9Z5CbjyVOz5R4kiF02DnOtwe+UorSg2A4wPI2c=;
	b=1b1bM16uVgNp0KiVNrIbY4tmxeklHe0c/VGS06aDAoHWGKL8SUvEG7ntG1p8y4WevHcc
	 ckvjNTtaoqWKU/V1go12oJuunfwqsRQI8cJp8tjw/AEc5n7D9cHtTnI2Ef/SnD5YjzNPc
	 lNnjXojiFRBXpFDug+3n9G6zDCyrXoFxfy7ryCErZMCYr0ZJJ3RoMLr+Pt8zzmsiLMljG
	 1VC5nAWJ3jjRlXxPrW5532JlURrelqTBLfEObAl4Ffr48q6bx9XpneCtRJwgMm7YQQciF
	 eODAPuc9JnKvranCMsCJsIRJnBI+sTvVlX1z0o6Yq5YEmiXsvvw7eKq+hEQoeUam7Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=p36rxs0n;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF54A606A31F;
	Mon, 28 Dec 2026 20:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF54A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=p36rxs0n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=19KVq
	9Z5CbjyVOz5R4kiF02DnOtwe+UorSg2A4wPI2c=; b=p36rxs0nnOhVW5u0MIHt6
	r9tl++b5uUSSe31QZrJaZy2cNMBdiUhpyRxz+UFiqNxkbHdwYEqULyVi3fjtFqNI
	9amxykgSDoh1FsJE0ktYhQv/1Ul+z67pxKcWMXh3vIfX8KbWyPGuypVHG/NARxGf
	wGeWPRA1dHsvqzMr3ihKxg=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQD3e7edyzJrxw1TAA--.37690S2;
	Tue, 29 Dec 2026 04:50:37 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Chris Snook <chris.snook@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Zekun Shen <bruceshenzk@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: alx: Cancel link and reset work after dropping the mutex
Date: Tue, 29 Dec 2026 04:50:33 +0800
Message-ID: <20261228205033.69420-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:yAQGZQD3e7edyzJrxw1TAA--.37690S2
X-Coremail-Antispam: 1UD129KBjvJXoWxuFy5tr4fKrWUXr1DCF1UGFg_yoW5Gr4kpF
	sxG3yUtrW0qrW0qw1DKr4kZFySgw43ta9rCryxGa95u3Z3JF4jkrWUtF409rW5K3yvvr4a
	yF45Z347Zrn8JaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6r
	W5McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6F
	1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUVqg4UUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/

Commit e89df5c4322c ("net: alx: fix race condition in alx_remove")
moved synchronous work cancellation into __alx_stop() to keep the
workers from using freed NAPI queues. Both stop and suspend now call
__alx_stop() with alx->mtx held. A worker waiting for that mutex
cannot finish while the caller waits in cancel_work_sync().

Keep teardown under the mutex. Once alx_free_napis() clears
qnapi[0], a worker acquiring the mutex can tell that the queues
are gone and skip the link check or reset. Drain both work items
after releasing the mutex in the stop and suspend paths.

Kernels predating commit 4a5fe57e7751 ("alx: use fine-grained locking
instead of RTNL") need a different backport as the workers there
take RTNL.

Fixes: e89df5c4322c ("net: alx: fix race condition in alx_remove")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/net/ethernet/atheros/alx/main.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/atheros/alx/main.c b/drivers/net/ethernet/atheros/alx/main.c
index 3ca69fd14a5c..efdc0a5f9b20 100644
--- a/drivers/net/ethernet/atheros/alx/main.c
+++ b/drivers/net/ethernet/atheros/alx/main.c
@@ -1259,10 +1259,6 @@ static void __alx_stop(struct alx_priv *alx)
 	lockdep_assert_held(&alx->mtx);
 
 	alx_free_irq(alx);
-
-	cancel_work_sync(&alx->link_check_wk);
-	cancel_work_sync(&alx->reset_wk);
-
 	alx_halt(alx);
 	alx_free_rings(alx);
 	alx_free_napis(alx);
@@ -1367,6 +1363,9 @@ static int alx_stop(struct net_device *netdev)
 	__alx_stop(alx);
 	mutex_unlock(&alx->mtx);
 
+	cancel_work_sync(&alx->link_check_wk);
+	cancel_work_sync(&alx->reset_wk);
+
 	return 0;
 }
 
@@ -1377,7 +1376,8 @@ static void alx_link_check(struct work_struct *work)
 	alx = container_of(work, struct alx_priv, link_check_wk);
 
 	mutex_lock(&alx->mtx);
-	alx_check_link(alx);
+	if (alx->qnapi[0])
+		alx_check_link(alx);
 	mutex_unlock(&alx->mtx);
 }
 
@@ -1386,7 +1386,8 @@ static void alx_reset(struct work_struct *work)
 	struct alx_priv *alx = container_of(work, struct alx_priv, reset_wk);
 
 	mutex_lock(&alx->mtx);
-	alx_reinit(alx);
+	if (alx->qnapi[0])
+		alx_reinit(alx);
 	mutex_unlock(&alx->mtx);
 }
 
@@ -1911,6 +1912,9 @@ static int alx_suspend(struct device *dev)
 	mutex_lock(&alx->mtx);
 	__alx_stop(alx);
 	mutex_unlock(&alx->mtx);
+
+	cancel_work_sync(&alx->link_check_wk);
+	cancel_work_sync(&alx->reset_wk);
 	rtnl_unlock();
 
 	return 0;

