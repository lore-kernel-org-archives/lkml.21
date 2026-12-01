Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167731;
	b=MTpwPquef3LqA7APRMxH33JGsAB3t3hQYJmnRjK8azKtwxnelmhR6f4CXBpwff31NDYj
	 5oVHsh5HujugKxEj6d75KmpqAamsCUmQFEkIZTHbtPeONiUhNJKF9IL7TTRXG234Eg3XX
	 uenUta/xgsdNoPckwZEZyIiboWUm/9fW0nDmqzIy6cUC17jLBvxJnMR8vhtzNAD84V7GY
	 j9qawJHtBWXhwW7FYsXfsmLbrxqlQ666z6mEZ8F3IXvTqgSOJ48tBNKuYm12kNYi51eLD
	 4YJnw9mWitsQAtVeoGweAnjOc7wBC5GXLwDNvJzqZttc+BF9dQcBy7hPU8umH5WOwOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167731;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+RJAz7SAZBOWsR9glCBjWevCIPXtETICL0PkNQ0W6bo=;
	b=k5zUOxlNEwekEMhltJj9BN5qszi5cPd8Xh3h35kFIhjZuekh/Ov3sFZK+6Q7Z9MaMNu2
	 wrgDSJIQ2KV92FcqBUD2EQpXcBZO55QOQ4rN4fUMfaIzdc+DsjvFQuGDytqw4J1Cus1V7
	 Et3CYKXQGl8Zf+af+/XZEJIl/l7BexwBemKW2ECHEph71sqQgS4L72E6byveomQ0kiB/O
	 BJ9XWN/XnKMOSCQRl84jK9MAkMMDcAu3U9KzvrfVpqcgbc+fEgBV0fT482ikW2c8H/NKk
	 ChKTEUfJKRh2FZKG5y4Y0Pw1EukuXVv0UXZ8ptLarcO3paAJuYHGGFNXdOZYgDF+WuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzlovYBn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B092A606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzlovYBn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 673051F00897;
	Tue,  1 Dec 2026 23:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167731;
	bh=+RJAz7SAZBOWsR9glCBjWevCIPXtETICL0PkNQ0W6bo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WzlovYBnCIKKkvNd/MFLnofuDVjtzwJiWH6DCheUeSQwdRprsgywO1FMt9HrYC/5M
	 0ABuaas7zzNK6vFbc/29X0EkixzYXOgQms8Wd740BUIxF+6tirvdS1Om5xc8ZGmtvZ
	 j956mCrizLuSAWwv8d7iEmRUFwsvDK6+IQOfRjqRNLdN0jwBu6huddPE3eFR2jPB3L
	 oamAmBZi2OH+t0Cso0Mtbl8Sxih/j2qU0h5OeYCshMjvTgN1NZ4QfefWLOIpBj9CR6
	 qGCybvKqQjjTq94RI9rX+3UYCzH1N/QTGLw/dD7kV4aOmHR4uEuxTz6SymeOhjRsY5
	 we9Joejbu4AOA==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 1/1] slimbus: use dmaengine_desc_set_callback()
Date: Tue,  1 Dec 2026 23:28:39 +0000
Message-ID: <20261201232839.538015-2-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232839.538015-1-srini@kernel.org>
References: <20261201232839.538015-1-srini@kernel.org>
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

From: Frank Li <Frank.Li@nxp.com>

Replace open-coded assignments to callback and callback_param fields
of struct dma_async_tx_descriptor with calls to the
dmaengine_desc_set_callback() helper.

No functional change intended. Prepare make to struct
dma_async_tx_descriptor private to the DMA engine.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 drivers/slimbus/qcom-ngd-ctrl.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index 8da75c4b50e5..31e32aef3621 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -595,8 +595,7 @@ static int qcom_slim_ngd_tx_msg_post(struct qcom_slim_ngd_ctrl *ctrl,
 		return -EINVAL;
 	}
 
-	desc->desc->callback = qcom_slim_ngd_tx_msg_dma_cb;
-	desc->desc->callback_param = desc;
+	dmaengine_desc_set_callback(desc->desc, qcom_slim_ngd_tx_msg_dma_cb, NULL, desc);
 	desc->desc->cookie = dmaengine_submit(desc->desc);
 	dma_async_issue_pending(ctrl->dma_tx_channel);
 	spin_unlock_irqrestore(&ctrl->tx_buf_lock, flags);
@@ -642,8 +641,7 @@ static void qcom_slim_ngd_rx_msgq_cb(void *args)
 		return;
 	}
 
-	desc->desc->callback = qcom_slim_ngd_rx_msgq_cb;
-	desc->desc->callback_param = desc;
+	dmaengine_desc_set_callback(desc->desc, qcom_slim_ngd_rx_msgq_cb, NULL, desc);
 	desc->desc->cookie = dmaengine_submit(desc->desc);
 	dma_async_issue_pending(ctrl->dma_rx_channel);
 }
@@ -667,8 +665,7 @@ static int qcom_slim_ngd_post_rx_msgq(struct qcom_slim_ngd_ctrl *ctrl)
 			return -EINVAL;
 		}
 
-		desc->desc->callback = qcom_slim_ngd_rx_msgq_cb;
-		desc->desc->callback_param = desc;
+		dmaengine_desc_set_callback(desc->desc, qcom_slim_ngd_rx_msgq_cb, NULL, desc);
 		desc->desc->cookie = dmaengine_submit(desc->desc);
 	}
 	dma_async_issue_pending(ctrl->dma_rx_channel);
-- 
2.53.0

