Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798472842;
	b=S6jCACWhOpOTPC88oFO5eOcuDfVNjQYhImTE/BDKEYsdJ9wNrYxNN0O3tUCNmKw3olrR
	 Iauwz6FUC537mqmrdFb/x4Kd7xSjKLv54+c5+u5DVvJIDORwrWyYXycDmCtvt9WWUnRi7
	 7nk0gC811TxROPDqH/aqklFzgmvWhPJfyH0/aVyCVu2lCZi5O4d5AJwCqmnXN1Bv0Sw7F
	 iM5Gf+FkCSKXP43eMKq863LnKjxb4jiNVgVyMoYO2MAuu2zYb/qXl8O6v1vAdQHbYDoVg
	 oCV5t+Q0xxwPRwDz2rH4/3Uqbhs9023tP8aRTxyoOctZzAwhnpvB7c6gxSWNSK/wPcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472842;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=08+dTTNfc2KuxMmfulL8OdEV71gIfYefIXCzCCzYK5g=;
	b=LXH03hpJK8b+hSltA+rgGQsF4IqcNM4dNA2FOCHZDJ3hmUZIA2fBzEBE3LfmkxXM8odP
	 k+iBaIG8jn21iTLFHQ4wZSCzA+LW1gefOZCxxHHPfjGS0rs4HLh+pPsAuIrmW0v12QBbA
	 HmiATPavpTE95+Zw7J068GeYgBTR5feOUh27H853tvsmYNY/uAcxv2Y9XEyTuxZChZs7C
	 /f8/hmdnXQpBVzWq7UEZhKAf8nVyFYe1OWFRmgcUNJ6gWk53hldih5zel/uI5S5/TN2nE
	 LnoYr6W63I2elxLCN/RXCqceaLDJQ0Dcz0OeyCqS6JoDbfDBCuBPHBKSwlp+eiOnw9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIxVlW00;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB546606A335;
	Mon, 28 Dec 2026 15:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIxVlW00
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798472842;
	b=CZ5jskZlvPftGtzo+IXe/+0S05A6NGuQK/wAxlQECBvQad/QbAg8DW3Ytx61wlS1CyJX
	 2EJZ4tTJwe8sREenj5ykv7bx+MgfF9MNZEabBgRCxTwL3HzD5+Rf1n0THAEVlhD2WYNWA
	 t44S2YrAx1iABSooPTNJeh/kFOFusAjq/JolBxt1s9A2GFg54X9TrXIGcsW9GjBPVmlGh
	 +3lA16QVW/uH6sNrEKm5u9BohF19+WzvcqN4iee1hLQ2TxT1B/FdhBq1OWh1YEh7HBN6+
	 v9mWhz8bpVLo7SEnXQ8EtJAngXBtkHyBM6jkOdnmIcIwVnWlCSTZVCEjSyXKAjFARxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472842;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=08+dTTNfc2KuxMmfulL8OdEV71gIfYefIXCzCCzYK5g=;
	b=SMzzni4riSATciNCJ7S1dFrfRQuTC49Jsr52quwIHz1E8Z4IgJw9croVTzRFVPvVHBMM
	 hvmMFfy2qhS11aDwndpy8UoAfDx4x00xVmlkztu6S9EV+/Mo0ivCxnP1qZo+uNcH1BQH9
	 7KigijjkJh/aanC/LLcXt7ssYGOi0YwB/rslYCFnmRWotCrw/fUScxxZ2TN+uvc46ikSv
	 yZrcbR+RBjywlpmAcDHwbnXqvNlTAm9S4TRaWJPs9ObYMBIUoaJWArvmw4fdM1Y9y/OFb
	 BkDfqfRN/X99hvUf2iUvNHX6RbB+drFkDyOjOfggJHr9zukYZLZykgfbTAVQRG0WXQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC9181F000D9;
	Mon, 28 Dec 2026 15:47:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472842;
	bh=08+dTTNfc2KuxMmfulL8OdEV71gIfYefIXCzCCzYK5g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QIxVlW0009PGYc9meFIoeQlyQTfMGDnW+c9oVhYzJpEqQcJLYztz9BGe2dHUT7peI
	 ndMpUbV93BMJdGbUnq07dL0uV57yyXp39vIVM4xAXzIF+pUAl5Y72lc9KnVPuIpCSU
	 YZLXjnjyQax2jHrcJctRPKQAKgtSCISnC/XLAnSH7QMkPUGuU3DBBfljFtggOKTnzA
	 9k3jXjgk8ynndAHleDIo3C3na64EreollTr8dX8z8kRHIKl4d00lEkzIfx54wKbhgw
	 nZsL4FVzUQz7cfqd4RBVCtwbhOb9kM4js1yqK5tezGkFk6romXnhm0Z7c1S3aZu+D0
	 CK+B+dooBb9DA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80328583A8;
	Mon, 28 Dec 2026 15:47:21 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 09:47:21 -0600
Subject: [PATCH] phy: qcom: qmp-pcie: Fix the second lane PCS writes of the
 SDX65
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
Message-Id: <20261228-qmp-pcie-sdx65-lane1-v1-1-979e4642cf00@gmail.com>
X-B4-Tracking: v=1; b=H4sIAIiEMmsC/yXMQQ6CQAxA0auQrm1Ci4DxKsbFOFSp0XGYqiEh3
 J0Blm/x/wQmScXgXEyQ5K+mn5BBhwJ878JDULts4JIbYj7h8I4YvQpaNzY1vlwQQi7royeqKnI
 t5DQmueu4bS/X3fa7PcV/1xfM8wKJ7ANTeAAAAA==
X-Change-ID: 20261228-qmp-pcie-sdx65-lane1-2054c11331a7
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798472840; l=1756;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=YrVW1V/p6oQcpZecf5U7sJwWveoeo/CVL8ttVVbwfs4=;
 b=JN5UFs4k6JiJ9kt23exDQfYqYtIl2KdVsmyN7+mY8zOR4bGxMdoTvJNDGe4h4gK8TS4CvUsD6
 nq4/dTlsNUCCPh8iMWztd6ApA54Y3fUhHgCCIiJA2mIfr5gs/Kk0UTx
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

The init sequence of the SDX65 PHY sets two registers in the PCS block of
the second lane, at 0x1e24 and 0x1e28. They used to be in the PCS_MISC
table, with offsets from that block. When they moved to a table of their
own, qmp_pcie_offsets_v5_20 got the offset of the new block, but
qmp_pcie_offsets_v6_20, which the SDX65 uses, did not. Since then the two
writes go to 0x24 and 0x28 from the start of the PHY, in the TX block of
the first lane, and the intended registers are not written.

Add the offset. The SDX65 is the only user of qmp_pcie_offsets_v6_20 that
has a table for this block, so nothing changes for the others.

Found by reading the code.

Fixes: f9d35dd39bf4 ("phy: qualcomm: qmp-pcie: split PCS_LANE1 region")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
Compile tested only. I have no SDX65, so neither the wrong writes nor the
fix were seen on hardware.

This work was written with Claude, an AI coding assistant, from the
analysis to the text.
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
index 85c04c506..089bc48f8 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
@@ -4231,6 +4231,7 @@ static const struct qmp_pcie_offsets qmp_pcie_offsets_v6_20 = {
 	.serdes		= 0x1000,
 	.pcs		= 0x1200,
 	.pcs_misc	= 0x1400,
+	.pcs_lane1	= 0x1e00,
 	.tx		= 0x0000,
 	.rx		= 0x0200,
 	.tx2		= 0x0800,

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261228-qmp-pcie-sdx65-lane1-2054c11331a7

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>


