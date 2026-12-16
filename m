Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411795;
	b=WdkmLnObsCXMxuSLWxFIv9gAKGzRyS9vc4/Io5sikmHllIPLuT5JPbU63j9PFCD8QeaT
	 v8I+2cPWLtQI+KkYDp1zL3dkf6gw+UUK0/sQuBqZ/Xv/ZYoNpDA3tspljW/WT++5pyc/+
	 2M9LWag6N6+C4vjcMMFUHoc4a5viE43FGp3X+/UbFjguC8FBZUI+iKfuoZWXsb7p9Xw9m
	 B0TXbfGUs73VMMHIOf+/R+8/adLKNLyIn2rC68UeF104Syljd10FIoMRP58/364tk49Iz
	 4C0wJEjC9VKWuxP3CRxTDvekQjezYmY6+JDT0uX/6rMSuhCbJ4/EoEOQEpalrua3dsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411795;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JfRW0SPoALVVWDl2xAXTfh37dfRQmby6sb8WYvVZUog=;
	b=G/viFmITCUpXCoqM7AGFTLD3u/Hc+EwGJwFCQK3fOp3vLMYN3gVF1o84qIZW9UF+72Qx
	 9Mv1/Rh+iBel585fpUaVX+iEiaqg/G8oXD0DLmWmF5c2pBHtVFiaGWiU3Q2dhj3z5Bxbx
	 3wJI0b9H0aH/WD9ETVAnvANFB7QNR5CNLOMRQtdJb+7NZQF9jY8u1dVkRHPDG9ixXG32k
	 R3+I4YdXbfGvtzh1OPbomeneBVIjRj7UwQfqkTv+QDk4plYDDtXwzCSS1/5mIygOdXLqv
	 h1vWiNVM97i5UJMNcd9zZrTFp6WMi8t0xeuXWF1PjXfuz6vDgK9eHd/TlmuEdYkMHIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrGJoN6w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5BF606A6A7;
	Wed, 16 Dec 2026 09:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrGJoN6w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797411795;
	b=ifcSYrUQwplXJoGaHo3eOF6FkHTcuYfqtmHgiqWJXrgM8rfFuv1PJtBWT71vTSLy6Jyc
	 28F+m6lwM3tHWbExf5KulnXY+jEyO2RchW3bVnomkWBVH7wx/RJ63CSME5W8Vibcy5ZVB
	 J+Tuf9GOSoT2nRKWBtaYz0YTiIS40nfYo/9KzSfnndoPjyyJqL/+cFS+CwW0Wn8ePjN3O
	 he2jlxB14A3Gcd6bWYwHXXDUsKTldNhp8thETwHbrgHSXsAfCxjox/yyyqamUw2toLEY8
	 o5YFNs9pF1tPLIEfuyZx51lPZCjRHx3iRSw9pFOGY80UO2RXN3GmNtDWDQZ4kJVXyvQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797411795;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JfRW0SPoALVVWDl2xAXTfh37dfRQmby6sb8WYvVZUog=;
	b=Kp2wTWQBSBvHzBtnumCQ/SJbOWFnBWMDa07pu4aBYVPJVC43+UWQn1igcx5tL02Q3s+V
	 jRSedtk0TVtGp2kBVxjdpNDD14Xxcr3C9Yu+iR6loHjJTAINQWUchk7PIWDKH8eAUK3YE
	 K+foE17W3wKIyGdnhZGyAJYQUay+T0S7kwhql4QVYFzkLeHVj5h9qsqR1qArjwPSoWvmb
	 +JCjEV/Tg/f5jV3+D3j10yjdPDLSTR6kI45sn8XZDOWvO+vERvm+UDSz1JqjbFGkwN3vP
	 KUy5wOKyaP8SPcmnWstzAevfjpYaS80ayUVW55vwUwxrfQzYSjXy6ML6X5NRg7Qz+Mg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E5F61F01566;
	Wed, 16 Dec 2026 09:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411795;
	bh=JfRW0SPoALVVWDl2xAXTfh37dfRQmby6sb8WYvVZUog=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hrGJoN6w/UVmswCYkbJeCzFBEM0Z9WCHAxNN3VtLFOccqnl+nXN0l6JbZPY+iwULQ
	 ZIJkd32qUNdgh8R8JTVRI0YHyoMYVhH+3rriJ980RsB0IxblsLUEOp1zkN2pqFlv/d
	 dUTCfLwVAgyTTQJb0Q5uHBfChOREJjo1TZjtYrr3DOnP2BtZ7w7v1GAuhRbTvMtn6Y
	 UJQTk/hObbYaxXHwNFcK+sbDQbo39usqqKPC3mHz4GZB5MrklirdENNfl64zhXluf+
	 y8DY0MMmPHjXgoTFDLa3hDcR9teoaQLAKvexrfNPvh4NUADeATFdFV11FtX/xRUuD9
	 KYAvKRpwrVV4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 30264545D3;
	Wed, 16 Dec 2026 09:03:13 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Date: Wed, 16 Dec 2026 10:03:08 +0100
Subject: [PATCH net-next v7 3/4] wifi: ath11k: Connect to the QMI server
 belonging to the device owned by this driver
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
Message-Id: <20261216-qrtr-multi-ep-v7-3-b7634376bfe6@oss.qualcomm.com>
References: <20261216-qrtr-multi-ep-v7-0-b7634376bfe6@oss.qualcomm.com>
In-Reply-To: <20261216-qrtr-multi-ep-v7-0-b7634376bfe6@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
 Jeff Johnson <jjohnson@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
 Eric Dumazet <edumazet@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org, 
 ath11k@lists.infradead.org, ath12k@lists.infradead.org, 
 Bjorn Andersson <andersson@kernel.org>, 
 Chris Lew <christopher.lew@oss.qualcomm.com>, 
 Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>, 
 Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>, 
 Juha-Matti Tilli <juha-matti.tilli@iki.fi>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4200;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=8jdd/IxbkpdXzxb0pbbCtVyl0Xl30Xp8Q0D9LtdyvhY=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrIlPOzUYMfmQTHUpL6SFhhq1E7vpWj8nq+q65d
 dW/OseHC9eJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayJTzgAKCRBVnxHm/pHO
 9f98CACgQNoAqe/p62kDGmxzRIC1Tg+ChJY1IjgW/WVlme1LeEWmoZoy1enuhfuXU766jpAeJH6
 Dr2KEF63Hp0FxFLrFrMvr4jGSO2C5aDpb22YSJyTWwwzkWQ8hF0TiDMavMt3+/CBpnav5kudgs2
 Bdnp7iT1NDAva4h7V0n1n5axMFth4Xr/cVP8RVGgIEPyMSCFijDLxOMn+k9nRcJNeY/qYm6oBLr
 5EMVhrHzfxWm28/+587Bg4NspoFD3MSZqUxuSQBRaWhosDS8bgI/hByIXXEmsavw2FKbtkM9kD5
 C9caOn3HsSDQ+OI9NxSiASKxApK/3iA6GGxtaqJYjLr211Yh
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for
 manivannan.sadhasivam@oss.qualcomm.com/default with auth_id=461
X-Original-From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reply-To: manivannan.sadhasivam@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

When two identical ath11k PCIe devices are connected to the same host, both
advertise the WLFW service with the same service and instance id. The QMI
lookup reports both servers to each device, so a device may connect to the
firmware running on the other device.

But now, QRTR provides each MHI endpoint a unique node id which is
different from the node id announced by the device. So use the same id to
pick the correct server. Add a get_qrtr_node_id() HIF callback that returns
the node id derived from the MHI controller index and zero for transports
that do not assign one. In the new_server callback, reject any service
whose node id does not match. A node id of zero disables the check, so
transports that do not assign one keep their current behavior.

Reviewed-by: Simon Horman <horms@kernel.org>
Acked-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/hif.h |  9 +++++++++
 drivers/net/wireless/ath/ath11k/pci.c |  9 +++++++++
 drivers/net/wireless/ath/ath11k/qmi.c | 11 +++++++++++
 3 files changed, 29 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/hif.h b/drivers/net/wireless/ath/ath11k/hif.h
index 017fed1b4bd1..f432fa4890be 100644
--- a/drivers/net/wireless/ath/ath11k/hif.h
+++ b/drivers/net/wireless/ath/ath11k/hif.h
@@ -32,6 +32,7 @@ struct ath11k_hif_ops {
 	void (*ce_irq_disable)(struct ath11k_base *ab);
 	void (*get_ce_msi_idx)(struct ath11k_base *ab, u32 ce_id, u32 *msi_idx);
 	void (*coredump_download)(struct ath11k_base *ab);
+	unsigned int (*get_qrtr_node_id)(struct ath11k_base *ab);
 };
 
 static inline void ath11k_hif_ce_irq_enable(struct ath11k_base *ab)
@@ -159,4 +160,12 @@ static inline void ath11k_hif_coredump_download(struct ath11k_base *ab)
 		ab->hif.ops->coredump_download(ab);
 }
 
+static inline unsigned int ath11k_hif_get_qrtr_node_id(struct ath11k_base *ab)
+{
+	if (!ab->hif.ops->get_qrtr_node_id)
+		return 0;
+
+	return ab->hif.ops->get_qrtr_node_id(ab);
+}
+
 #endif /* _HIF_H_ */
diff --git a/drivers/net/wireless/ath/ath11k/pci.c b/drivers/net/wireless/ath/ath11k/pci.c
index a163168f3617..d40c057e130c 100644
--- a/drivers/net/wireless/ath/ath11k/pci.c
+++ b/drivers/net/wireless/ath/ath11k/pci.c
@@ -10,6 +10,7 @@
 #include <linux/of.h>
 #include <linux/time.h>
 #include <linux/vmalloc.h>
+#include <net/qrtr.h>
 
 #include "pci.h"
 #include "core.h"
@@ -900,6 +901,13 @@ static int ath11k_pci_start(struct ath11k_base *ab)
 	return 0;
 }
 
+static unsigned int ath11k_pci_get_qrtr_node_id(struct ath11k_base *ab)
+{
+	struct ath11k_pci *ab_pci = ath11k_pci_priv(ab);
+
+	return qrtr_host_node_id(ab_pci->mhi_ctrl->index);
+}
+
 static const struct ath11k_hif_ops ath11k_pci_hif_ops = {
 	.start = ath11k_pci_start,
 	.stop = ath11k_pcic_stop,
@@ -921,6 +929,7 @@ static const struct ath11k_hif_ops ath11k_pci_hif_ops = {
 #ifdef CONFIG_DEV_COREDUMP
 	.coredump_download = ath11k_pci_coredump_download,
 #endif
+	.get_qrtr_node_id = ath11k_pci_get_qrtr_node_id,
 };
 
 static void ath11k_pci_read_hw_version(struct ath11k_base *ab, u32 *major, u32 *minor)
diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 7dc07339b957..09c23ddffb38 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3170,8 +3170,19 @@ static int ath11k_qmi_ops_new_server(struct qmi_handle *qmi_hdl,
 	struct ath11k_qmi *qmi = container_of(qmi_hdl, struct ath11k_qmi, handle);
 	struct ath11k_base *ab = qmi->ab;
 	struct sockaddr_qrtr *sq = &qmi->sq;
+	unsigned int node_id;
 	int ret;
 
+	/*
+	 * Identical devices advertise the same QMI services, so connect only
+	 * to the QMI server on this device's node. A node id of 0 means the
+	 * transport has not assigned a unique node id, so accept the server
+	 * unfiltered.
+	 */
+	node_id = ath11k_hif_get_qrtr_node_id(ab);
+	if (node_id && service->node != node_id)
+		return -EINVAL;
+
 	sq->sq_family = AF_QIPCRTR;
 	sq->sq_node = service->node;
 	sq->sq_port = service->port;

-- 
2.43.0


