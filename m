Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167585;
	b=271EPS0eipp16lfMA2Hbrr5YZsMJPlZThaSj7sjBob0KDTwmlhNoZULG6Oc70zmvDt9A
	 FV8DCZghUGn7e3HKlBwjJt80GsSArRy3HjvQdp3c096YB7JL/PFZlxZhLKR2snEWomJxg
	 gRXWWjqOUeUK2o7BzmG76LW8t7AJdOHhHxCBcue53Q5QhWHNfQgTVjxljbTl7hCdm3Wzb
	 LPTRDHUBdPzzDxAJ3f6pKHcfNMahVsKFcX7pVgmR9UrvZUlbjtSupCC9lUX8xrzHXpR2H
	 Q7wNDt/4BxMyzTMREqEqyE6D17KImAenM0eWuVGctxYFiWrTS0C1HzkuZq6fVlsaphQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167585;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5zRVrVZ7i27HN42605htVZEPtB9SVDfz6rFgfbAU6HY=;
	b=3T0isfv8+iSra9aeV9aue3F/1dEYgfhlpWQDWwAqORo4iJVTZj/XUFxxzmqsbKEcsP7A
	 eAtTG0TRC2mUm/LsHkRL6Yq5NIKi0iWUCjnxPISrFsB7m8+i+il7P/3qG1vHLROl830EI
	 i8vuVEHtqzeXLv7S0f10Q65AHHabegwEwkqfTLUFmHuplIpfJTVdp4K/mJlr1OjnkBvl3
	 7wwGhT3uVKcwHGl3tOeYjQN5Bfcf1WqUaN7iDTzmupdl3H/xBVkHJb/rMsvVgpkgIS73u
	 H15GaXbdlXZUaiXthyXmW64CLRxffOudz3efGha46usKsQ9f1YK+G8zrr650nD3n/Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXZi44kK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60E1606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXZi44kK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 647A11F000C1;
	Tue,  1 Dec 2026 23:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167585;
	bh=5zRVrVZ7i27HN42605htVZEPtB9SVDfz6rFgfbAU6HY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HXZi44kK8P0O+UQc1I4APx0nWxYY5aUCf5AI+HmZY9iaeTWeEnXxWop6aNQSQiET1
	 HrV+qnnvbBtJfPTe+XU/isgaQH1R67g6TBx0vWCorYdEQEMPIv/zFuAxgsFQLz8EGq
	 r13kQwMNiJRKZPH3XEs2d+InrPPZgDcb7bXwat1oudl5Z7Xa0VediLRBFDE8+z5Kwk
	 YT9fitnd6D2c8JHNowexKP/ddmehKBTEQomF6XjAJh78osjgFDmY74bywaMcazIx2H
	 /GqyC/Svgk/aDZ/Af37cdTALXyXCXgTRUnvle60ryF0Imel8iPlcwea5JTeCoFAJqt
	 rsCynAiRjEoyA==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
	Tyler Baker <tyler.baker@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 3/5] misc: fastrpc: move ADSP duplicate session creation to the driver
Date: Tue,  1 Dec 2026 23:26:01 +0000
Message-ID: <20261201232603.537558-4-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232603.537558-1-srini@kernel.org>
References: <20261201232603.537558-1-srini@kernel.org>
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

From: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>

For ADSP, only a limited number of FastRPC context banks (CBs) are
available. Each CB supports a single session, which means only a few
processes can run on ADSP simultaneously. If all sessions are consumed
by fastrpc daemons, no session remains available when a user application
starts, causing the application to fail.

To work around this, qcom,nsessions = <5> was set in DT to duplicate
sessions inline during fastrpc_cb_init(). This policy does not belong
in DT and should be handled at the driver level instead.

Remove the qcom,nsessions DT property read and the per-CB duplication
logic from fastrpc_cb_init(). After all context banks have been
initialised in fastrpc_rpmsg_probe(), append FASTRPC_DUP_SESSIONS (4)
copies of the last successfully initialised session for the ADSP
domain.

Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Eliza EVK, EL2
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 drivers/misc/fastrpc.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 811aeeb181f6..1d4a0d268bf1 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -35,6 +35,11 @@
 #define CDSP_DOMAIN_ID (3)
 #define GDSP_DOMAIN_ID (4)
 #define FASTRPC_MAX_SESSIONS	14
+/*
+ * Extra ADSP sessions duplicated from the last CB, as each CB supports
+ * only one session.
+ */
+#define FASTRPC_DUP_SESSIONS	4
 #define FASTRPC_MAX_VMIDS	16
 #define FASTRPC_ALIGN		128
 #define FASTRPC_MAX_FDLIST	16
@@ -2465,7 +2470,6 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 	struct fastrpc_channel_ctx *cctx;
 	struct fastrpc_session_ctx *sess;
 	struct device *dev = &pdev->dev;
-	int i, sessions = 0;
 	unsigned long flags;
 	u32 dma_bits;
 	u32 sid = 0;
@@ -2475,7 +2479,6 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 	if (!cctx)
 		return -EINVAL;
 
-	of_property_read_u32(dev->of_node, "qcom,nsessions", &sessions);
 	if (of_property_read_u32(dev->of_node, "reg", &sid))
 		dev_info(dev, "FastRPC Session ID not specified in DT\n");
 
@@ -2495,16 +2498,6 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 	if (cctx->domain_id == CDSP_DOMAIN_ID)
 		dma_bits = cctx->soc_data->dma_addr_bits_cdsp;
 
-	if (sessions > 0) {
-		struct fastrpc_session_ctx *dup_sess;
-
-		for (i = 1; i < sessions; i++) {
-			if (cctx->sesscount >= FASTRPC_MAX_SESSIONS)
-				break;
-			dup_sess = &cctx->session[cctx->sesscount++];
-			memcpy(dup_sess, sess, sizeof(*dup_sess));
-		}
-	}
 	spin_unlock_irqrestore(&cctx->lock, flags);
 	rc = dma_set_mask(dev, DMA_BIT_MASK(dma_bits));
 	if (rc) {
@@ -2830,6 +2823,22 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		goto err_depopulate;
 	}
 
+	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
+		struct fastrpc_session_ctx *last_sess;
+		struct fastrpc_session_ctx *dup_sess;
+		unsigned long flags;
+
+		spin_lock_irqsave(&data->lock, flags);
+		last_sess = &data->session[data->sesscount - 1];
+		for (i = 0; i < FASTRPC_DUP_SESSIONS; i++) {
+			if (data->sesscount >= FASTRPC_MAX_SESSIONS)
+				break;
+			dup_sess = &data->session[data->sesscount++];
+			memcpy(dup_sess, last_sess, sizeof(*dup_sess));
+		}
+		spin_unlock_irqrestore(&data->lock, flags);
+	}
+
 	return 0;
 
 err_deregister_fdev:
-- 
2.53.0

