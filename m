Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796019759;
	b=ACyqfCnYJK3yXYFb1MV9EuET8ygkG2it5Y5tdstinpUcTfTDtEAMUxPxgfUbBTDxrs6j
	 gioIhnye1X0KMkBxBZYh+8uNACbsTVwZXa1ya4Fan9AWbyImFNYN0Bl7xIfuZz2UcIz/7
	 f+DGadMjbgaJEC7t3qLZnSELA4+SwhOf4wiUh/bIxK0h/M27RNVuwOluCVxLVWFlhlkDT
	 E6eoGvZlrUP/PHNAICiV0SCtXv5zMe/3ocUzvnc/CFpJcLk+LTzue/hVP6Rdvyt2ehp6d
	 k/WmE0L6WSUaE40Tes69XokzQArdIFFUfMoPe8HeAU0ixMVB/SRZfVmIoJXN9I3Ryyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019759;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CBttKxLJCZmKLoSmy3Y1uFSQZgoNBtxsu3HCsbBDU38=;
	b=OK1plpei3FT2n3OdEfbWwXVDAsmYnogcig4J3k4ojAhNfSF8dBCBvuQ0MKJ2BioOoueY
	 SrU4xsbmS/sF/d6bKNcSRJr5tGftStV3Fv+KKKcSXjVYCuvsr70Ql16pBGWmJ4uF0aJ/U
	 Xq2WbOZM2BgjqIYmosLXpQZ+AtLPu/9azzlZl8x/8oUcoqBZbyUWG6SWoHjAJH0R6N9+m
	 rUwdHPFiSzGQiPc+/ml5FHoM0PxBXIHEKENHJMyMeKg/f0DVpeZJmWrGifunZsyH+cl69
	 DZGbg7zg3KCUJTg0kc8GVWmCrkQ/XDNPw7EGk61GG8vi3D9cxWi8mKNzlvee+1aZ6JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lLclTh/0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD27606A336;
	Mon, 30 Nov 2026 06:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLclTh/0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796019759;
	b=qRoVtm49V54/bywv3GG97et4RA0jWYL2c7K5BI53dACVPnEyWbtvB1cd5o1k6FWY6/BJ
	 IvJMuQmaaXqPck7AUreo9RyrlaRMtQAu5tgx0hNsgrj1dK9Q+6FVN2YK6jfqsXDqs0P4u
	 GpgvIsDEP2Onl+ZzVKw9UAV+a8UAcW1CXP1LbP6FbrTuyZxKu00PQmbOVlDMbhFAdRxUF
	 QjxJMIrVYX5pIocb/voAPneO73Do/OGZvmPWcsCCDVc003vPKIkvAD+2ZTWEuQRK9NIlw
	 axCK/Izi7ZR8pHCgF3jykATRpWzaZsewh93lMlWqt6vSk9RwpCwqwVUeOviE+7+nkpw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796019759;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CBttKxLJCZmKLoSmy3Y1uFSQZgoNBtxsu3HCsbBDU38=;
	b=LbtgB36fnFvgkr1YheRc8LRxaO/ghjJw0l9po96ad+vcryU7n+n9Z/ttLoEX2YHoeC9I
	 u/0QgS0PdnWNeiT1NSN91T2JMIkEHhJV62CJVjMcmWdqkKdZEt50Sz+feAPwREWwRbOX6
	 Jb3a8sJiUaBH9WWdq9o+nt0GA4Hi0J0c1w7Nvy1YAUNAHz3QVhkCCU5gviwbyoOadRX9P
	 Pt1Que2yU5qbeNEZGaULOs/ja5hZsuBlTSYhzN/UUhyr1HgbxjWFITq5kBdWD+Nq7iI79
	 RO3kDyRk6CL6PcVlLtaTmpEHT0yvO+hKc8BHiHHPJ1qfmPnO1qd4W9vJwA4DBFMnxxg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 06AF41F00899;
	Mon, 30 Nov 2026 06:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019759;
	bh=CBttKxLJCZmKLoSmy3Y1uFSQZgoNBtxsu3HCsbBDU38=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lLclTh/0ATMabdOBxMFv1xUV5MB56KdsDTrwwzNaqBCvBeBgdK/hMfoItU8Rpbk+5
	 Cp/cm+bTdc3nA0OVnh4xRTdpb0a5hNiGmkEnY23xwhhW7xr7yVkdQTPMawvdciXCk4
	 ITXRujN1VY3k1yMROZ3UDrhLnJZCHNUpv/zQ2NgvjtYpiKWn/Ql5YygnnTXPCWZPlw
	 F9HLUg5ZPhYY4vfRcvwJXtK6hQq39Q/NP/QZABy4zVkw6HltzL5eycdCrZ8f+LuYrb
	 ToBIFCw9siNVU/KsmlHU4rzsm/Xkw5gzXhM4bOXwqGtdDTiOViFh0qllbaM/+Dxogc
	 qoe51x7qEpvvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8B0EE4E6E2;
	Mon, 30 Nov 2026 06:22:24 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Mon, 30 Nov 2026 07:22:25 +0100
Subject: [PATCH v3 2/3] wifi: wcn36xx: Do not enforce interrupt trigger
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
Message-Id: <20261130-wcnss-series-v1-v3-2-d8fb64bd551c@atlr-engineering.com>
References: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
In-Reply-To: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796019743; l=1390;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=shZkto0MbWzPOxIRxOIBtnonkQAYEZQsmsis4WB24k0=;
 b=xY9Z7f9ILpv1j8LCQb2+0KV98LTC1YxF1TXGTg+jKmGO0/l4Ix0fKmU9ihU9o/3tvuIov1OWb
 lVtUnW/TU9/DDc2T/0UghRKA/1YZsGJomAIC0N3iuMO0mBch6Y2gTm2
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
Every other in-tree qcom,wcnss-wlan node is level high; msm8974's DT
fix goes through the qcom tree.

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


