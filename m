Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046981;
	b=JalDTsiC4QiDCm5LyAdU/jBZ7ekaqjPTg2sN+I75YKS6Pe3SCfZY1NBHL03FmGx/1o0R
	 0GDm3DHyCKO23tydRuk69zgmFjbxSVfN68xufO39m2JRIEijscNl1LG7UHnOq3YnBsa9N
	 Lcyw/x5ipqeOW1eQ9CXsZLq+s4BNJFwvP5BFPqdKG1N5dwJv8g0RNC3NX7VFCA76WenV5
	 QAU6YXCfQ1g2c5JPYf6uJasK6lNoLW8LJ4u0J1xAu7bb+YvCLCaAKlFjnsgwPQTZG/nDa
	 kj97sqRfVIAi2v9B5ho+pvXibxStEw7NW0YTmR0ibOAlYEBuVsyUcSJLg8ldyUsqrwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046981;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kxwWC6Phnxcr5S7FXf0q0yf4+bz+UCV1WEByIRWe6yA=;
	b=Eo3juh03vdERw8TT9cHPu4Ttv/vCqBc13/5XeJbHAtMOq7L8vhyNTlXYA719aVnLQ9pa
	 btdEgA/DNnd9KbdJBHAcpV6INSbRxsCD13BRrd9wle2K6MjANfB8zFHKC5Zrg6gfML+2m
	 F1sGeZ2TvlsrVcOgrfc60dbc8nfnc/+vA8kelgO8KysRoiVSbLRdVv1Lem1FObxhXU0dD
	 t4whHgI3vlGMTjYtmb6e4nKbeWBnpXsHWuJHapiMM0BcgQVU0cAblhawhugkjZ6tnJrmL
	 o9orvrsLOEGfJ8Xnt1md6UDQK8yVLrx+Oaz3hwh+mGPGjQz1hO7J7s84QBWh4kO495w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fajninMZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69624606A33F;
	Mon, 30 Nov 2026 13:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fajninMZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796046981;
	b=x75IlnijG+A570SwPl6XQceQ8ATqzHDYjCTR5Vg3gRaNDbeXHF12mjeLUAKLea8j4XOE
	 d5008FeYY66wj+F/UKQ52RUiXvF5C+wdpmqtwoh0p54/RgZaxLRhqj2o0nzwrctzrP4em
	 N022VjfmLf1fqIOzxEqrqnfB8rkW/5tKRp4ydld3J9ktwwWTxDo0to7epE+dW98+5C7bW
	 Oqw4ngh9MLlMTrpudOMoquw0LnPOHASyN7ERW6uTl0nqU9UQQFruQYSqheGVN22F0DM1M
	 G/blvGoB9H9cbVCfxSlm52A+typhdrVwDsK4D9/C+jRnT2snQTw50I0FA03pRZT9CUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796046981;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kxwWC6Phnxcr5S7FXf0q0yf4+bz+UCV1WEByIRWe6yA=;
	b=CLtPUQQxw/yTRVt4I4vM+0rdHTsupdvnc4ZxERvyokFLz+pQCk6ydbkujoec6lGQ2uDH
	 AhIfpdmo1wdpArNQ72MiTpO1I19f4CEQA56w6yAvTKHJzn81wNNuStIYBso77pSaB4uQv
	 h4jfgaQBCaZZoZF0U5wYge07Kf1jn01188AIACv+lIbqObx8rytNtNeFDfxgcrMYhg0Xq
	 Dd/jsmpnkv6HHqGLLn2MLDiHxE1RlKu0FtEhuY6BzE1wzVe2QgJVQkDNi9xz/ENETxS3/
	 jhRrHmtVniol6f1m2WbAO7g8AaVV322j4v1uiLtRFYlVlTz/SvRFojC0uUvUfQJTaGA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D5B521F00898;
	Mon, 30 Nov 2026 13:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796046981;
	bh=kxwWC6Phnxcr5S7FXf0q0yf4+bz+UCV1WEByIRWe6yA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fajninMZs+80cYWAm1nie8YsVqH5WHU08ZTcjMab28rZwcwOsOChK4kMGMUYex7Tr
	 xc+hXAK79ZV6y8/ahFHY3M+dqiGA3VSkyRVocjSk+WU77TVUMbvDyfKBjnEAgXOU8U
	 MB2R0ip5EsXCSq/F7wcpoyq/tLIm5TWbIwAIUxjI1MQjhBA6LlmwKXA4qzV9HVxFeh
	 w59j97BFOdRvnUJDh6vUAqXvagKsPKBqsrWuqoo3Kyh8+suo7KxbQId9bNZBAnt250
	 EFJMrEW2o0+iu3WcAwiq9RFwnHrwRngvHtUdyNJ3hN6xBsBRJYsKzn9zPYfL9Fm6Tu
	 itGzxpQ7XpCbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5F0FF4E8B4;
	Mon, 30 Nov 2026 13:56:10 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Mon, 30 Nov 2026 14:56:10 +0100
Subject: [PATCH v4 2/3] wifi: wcn36xx: Do not enforce interrupt trigger
 type
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-wcnss-series-v1-v4-2-83143e2bcd88@atlr-engineering.com>
References: <20261130-wcnss-series-v1-v4-0-83143e2bcd88@atlr-engineering.com>
In-Reply-To: <20261130-wcnss-series-v1-v4-0-83143e2bcd88@atlr-engineering.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Luca Weiss <luca@lucaweiss.eu>, Eugene Krasnikov <k.eugene.e@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, wcn36xx@lists.infradead.org, 
 linux-wireless@vger.kernel.org, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046969; l=1287;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=opg2pIdQt1BIXScPcwff7J+9nDVwePEaBNHsTBD8+xA=;
 b=XvW0qxngSQnUP/3QyO/JBresWHneg5PySFY9UNXah0muf4iPk795o1fxos3ltjsfH7LhIaJy4
 EBy49TkjFr+Agqk4+Hlzp15VyNTzqtRlnjD9ULUdZ1P6ReWUIJWBXf/
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

request_irq() with IRQF_TRIGGER_HIGH stores level on the IRQ mapping,
which outlives the driver, so a DT with another type gets "type
mismatch" and -ENXIO on the next probe. Rely on the DT, as ath10k does.

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
 drivers/net/wireless/ath/wcn36xx/dxe.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/wcn36xx/dxe.c b/drivers/net/wireless/ath/wcn36xx/dxe.c
index 801f1218ef89..7852f7136801 100644
--- a/drivers/net/wireless/ath/wcn36xx/dxe.c
+++ b/drivers/net/wireless/ath/wcn36xx/dxe.c
@@ -552,14 +552,14 @@ static int wcn36xx_dxe_request_irqs(struct wcn36xx *wcn)
 {
 	int ret;
 
-	ret = request_irq(wcn->tx_irq, wcn36xx_irq_tx_complete,
-			  IRQF_TRIGGER_HIGH, "wcn36xx_tx", wcn);
+	ret = request_irq(wcn->tx_irq, wcn36xx_irq_tx_complete, 0,
+			  "wcn36xx_tx", wcn);
 	if (ret) {
 		wcn36xx_err("failed to alloc tx irq\n");
 		goto out_err;
 	}
 
-	ret = request_irq(wcn->rx_irq, wcn36xx_irq_rx_ready, IRQF_TRIGGER_HIGH,
+	ret = request_irq(wcn->rx_irq, wcn36xx_irq_rx_ready, 0,
 			  "wcn36xx_rx", wcn);
 	if (ret) {
 		wcn36xx_err("failed to alloc rx irq\n");

-- 
2.43.0


