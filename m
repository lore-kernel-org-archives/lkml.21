Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204323;
	b=3Tpl/jCfOPNPuxf/iVUCVTbf0OszBhX8vSJpjHD/1PMjwUaBgSKDzra9pS67TXqWqcU7
	 BeW+AhKLJ2p7W5NWV78ZwfjfClMlfMLnDhPbd3hkEtN8oSX5CCv0G00wpdXYtWU+PY6YZ
	 U+f/2zK55S06ZjEAltSUxx7PRDJbaAUkkdfeukDPbHn+/sZrvCoq/jvIvvH2ZEhlU/LE8
	 fkhIJzWhDx+XNwCXXFOLsix+29rJCqFMYfZXJ+JBgt67NGecB5xvvsh78ZN/4SLsGp9um
	 t63Eug21bo5TTO1M96F6QSfNd2Gvk2UwTQV3o2Mi6PgJ38XpDYM7+WM6Nvoi5hXg4uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204323;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BCUDsbTdfmb97QA1kxZcxFSslQRwQL8zsrhCqYQ2kJU=;
	b=Vf4H/B3nkyqr/C3qqn2h3yWwaH3Ou4JKOndKyqHE6TLHV5kNGZZBqCd2rmhDVIUXqKK9
	 R0fvEf259V7CjHEMTH2IaQuZhs6dk4gL1/wTQbwkOUYAzispHHt4c5wNzebUOG2nS135y
	 RHg/s/K9swapAvG2Z/3IWbi/EM4dmdXBVlyABwLZiD/LwNcZoUgCNFuYbC9qNV4zuR1Dg
	 ymnBQuKa20rWG/PNNHBUUCTrYioTNm8WcNhCMhy5psqQfk0v3i9NSywDYodo0QGiR/B/9
	 SlROSfkJeS9wmIrynGRZmIj2jr8jMSHh4cEJn2x8GvG8mVPoXMlR633dTJZn8dJvEiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSDpBMek;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F70606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSDpBMek
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3E361F000C1;
	Wed,  2 Dec 2026 09:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204323;
	bh=BCUDsbTdfmb97QA1kxZcxFSslQRwQL8zsrhCqYQ2kJU=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=PSDpBMekvGNX4Ch+Y3rrTugJgKv3o8FsEvtzqOP+IcZ/Gvn5m6kv1LVJgc9zrsNrp
	 vTyk+9/bQ1OH8SgmOpBjRczLJFztikx9va/zhT0SUFm6lWXlwjNdE1GfFU5HorYT0c
	 s+OxdEBtC7MCOO71p55r1TCIVMWsq5HbwTFKk51p5+9JiTyUQNrtw7puQmsbnZSHSS
	 PRFwvWjuLDH4lplmzaOqJvxDPHoaoYbpZdSk7h4wwTQO3Dc/JRjRSfARRTINiLIC84
	 aRMlAnoUaNiu0b5uU8fcFoKUJReUVmdkAOrHD2X81DmoC+DBWYc5mq4P12eZZGhLg9
	 hEqT9HoDlsxgA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Bogendoerfer <tbogendoerfer@suse.de>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6/6] w1: sgi: Add timeout to sgi_w1_wait() polling loop
Date: Wed,  2 Dec 2026 09:36:48 +0000
Message-ID: <73bf707a95347961ea15d0cee241188f8c2b848d.1796204137.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796204137.git.lee@kernel.org>
References: <cover.1796204137.git.lee@kernel.org>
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

sgi_w1_wait() busy-waits in an unbounded loop until MCR_DONE is set.
If the hardware fails to assert MCR_DONE due to a fault or missing
clock, the CPU hangs indefinitely.

Replace the open-coded loop with readl_poll_timeout_atomic() using a
10 ms timeout, and return 1 (no device present / bus idle) on timeout.

Fixes: 74ded38a8e18 ("w1: add 1-wire master driver for IP block found in SGI ASICs")
Closes: https://sashiko.dev/#/bug/linux-e5c06baa-f504-46e1-80df-e43a94a75fa1
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/w1/masters/sgi_w1.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/w1/masters/sgi_w1.c b/drivers/w1/masters/sgi_w1.c
index 2bc2459b3605..744a06741a7e 100644
--- a/drivers/w1/masters/sgi_w1.c
+++ b/drivers/w1/masters/sgi_w1.c
@@ -6,6 +6,7 @@
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/jiffies.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
@@ -27,10 +28,12 @@ struct sgi_w1_device {
 static u8 sgi_w1_wait(u32 __iomem *mcr)
 {
 	u32 mcr_val;
+	int ret;
 
-	do {
-		mcr_val = readl(mcr);
-	} while (!(mcr_val & MCR_DONE));
+	ret = readl_poll_timeout_atomic(mcr, mcr_val, mcr_val & MCR_DONE,
+					0, 10 * USEC_PER_MSEC);
+	if (ret)
+		return 1;
 
 	return (mcr_val & MCR_RD_DATA) ? 1 : 0;
 }
-- 
2.56.1.911.g883d8bcb20-goog

