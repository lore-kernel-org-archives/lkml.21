Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899208;
	b=gUEvl8Sfsb2Py1iaMjDpJQeE6bmr+a0f3Gon6Sa9xlQRAC5QR8GFslgzMRQAYccmEV+V
	 FkZTw427rLQNUQyBOdsFQuIpRJ/DaIt9cY1HO1iNXifdRFi1sDyzBxcAww+DRYwUoMfPK
	 U9GBOgtonaVGKX7MT8J/A5/O/4nzhabiaDFL5dvK/YIdYJBetee/g342MbKXOit3+L3Kk
	 OyC7h+wr6EYHNIMSum7FySID1zCtx4/Op3mbsTnNdA4/7+ClC8m9EMmy2DNxMvcB/yYh8
	 usrK4kJ7GfsCjMKnXexVguUryTxxJVD4xItcJfHGBOsJrKqpSYZefc5q1BkDSPcJtFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899208;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M9ZMDYF8R6wnDwXmtDoMaQ9KqmRBYEJxAsUaESxAKOQ=;
	b=G7nuukmubjdrVO7FfhZ8EuFh9pd0oBocygNoG25VXQ7wAb5GrrcSH9rN42b0KQUmZx6W
	 v1FoTeY6XnJftZ8A+cWToY4FOlizp66q1P2sNE5LCAO+vIlsYLCzxxd6iAHqBYouxH6fv
	 P08LB4QbOgsctH/AgnVtIcswpVu/kWlz9oeDjH8Z7Qv0WswNWNlZkvIdV5hZLUJhKgHDe
	 8EIJuC5JEHHpao/Ko5Bmmt5gRSun/HPDx1k369h+PnCsQ0+7FjDd8EGywARmLijAApUZY
	 Hit+6GLJR4oRbML0sT9Pgb8pU5+LliqWhWwo3KNe6l4IEueSbQKFjbWp8H3qhNAt6pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Mc6By+4Z;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A612606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A612606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Mc6By+4Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796899206;
	bh=WvkJ8EJsIKbfZ4Y0jwg9CPZ6tMLjpjORUqo/Rsxop2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Mc6By+4Z+IEzWlZ8nqmyE1bmRP5UB5eomDyqTDfFS9NGu++D/gGERwJr/IVdfhckV
	 N5N/t5/TcII+LaS570+fav9plwH8JvutzsnhVMqTSopsCjPgC8WtbGFjdK5nt+E3a9
	 8liiWzxAaelbZRlxUkX4K5rUyLdjTYcuwAaJUw0Vr2Fr4PtFdqd7RJ6pgpgILH68ta
	 KLhmIZklgghxb29WolotfF1JwfwEBPHPxFq9zcXApe9tX75r5sJ/VfwPFaKUU0dMcc
	 KYqsFjRB3/CvR16YbucYj8R6IPUgeUv3V9vnrFIw7O2I5rMj3/HOkD57iftkkJ2Mzz
	 xNXCMeKzkkcjg==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B422417E02C7;
	Thu, 10 Dec 2026 11:40:05 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: abelvesa@kernel.org
Cc: sboyd@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	nfraprado@collabora.com,
	gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	kernel@collabora.com
Subject: [PATCH 1/3] spmi: mtk-pmif: Fix bank register offset calculation for RCS irq
Date: Thu, 10 Dec 2026 11:34:38 +0100
Message-ID: <20261210103440.11083-2-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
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

Each SPMI_SLV_xxx_EINT register holds four interrupt banks, with
eight interrupts per bank, where one interrupt line is one bit.

The bank calculation erroneously divided `bit` by 7, but that
variable is supposed to be [1..8] and not [0..7] as per what the
find first set function returns.

Fix the calculation by correctly dividing `bit` by 8.

Fixes: 078117963b2c ("spmi: mtk-pmif: Add multi-bus support for SPMI 2.0")
Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
---
 drivers/spmi/spmi-mtk-pmif.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
index 4d5c5f2b9543..bc36855eba91 100644
--- a/drivers/spmi/spmi-mtk-pmif.c
+++ b/drivers/spmi/spmi-mtk-pmif.c
@@ -513,7 +513,7 @@ static void mtk_spmi_handle_chained_irq(struct irq_desc *desc)
 
 		while (val) {
 			u8 bit = __ffs(val);
-			u8 bank = bit / 7;
+			u8 bank = bit / 8;
 			u8 sid = ((i - SPMI_SLV_3_0_EINT) * 4) + bank;
 
 			val &= ~(PMIF_RCS_IRQ_MASK << (8 * bank));
-- 
2.56.1

