Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745329;
	b=gvE/5NepyQ3xyAjY25FUnYQu/GR8q9DrTKtzzMdTmbsFs17a3KHcJtBMjuRWYQgn3FMH
	 1H/YIzVGoGpao2YVHS2G6fdvswFM3BeDMIxrkIHA/hjiSjCAR2SPsXHikjZggcndpZWau
	 loEjxrLSBl49ix8rqfDKs73sDN0TXwRdNNF21R7FJJCRBddR0Z1t+C1XlCxejK7doVRh9
	 kOAIAXUSMKA+4uP8LBniie9eNY5+pBKnWhvzW0MizhkrWJ/vwNRxDm/Ee2dykkRN8CkLk
	 W6Nl8b9OHO5Id7YfKq4o8e+Sm1wzgYE/eowuYBilDEbE2z9qPrcYzFGPKQTCsQsXFPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745329;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=vlIQNoQ/V1d0mxFVI/wAImzlRSUVLaFx332gcKD2fmk=;
	b=pkzW1hc3uAVmDppYkZtbV1+zXe6zaW4kKc9PVEwoan9ukhWOLGz/q/BZedbOKjVR8FRF
	 GhOzrWgvVQIia4RdE2cLjAphlz7zshP6Elt/fiZ1ZCHVM3EtqZTpUyMHkp42cAv2rn5GJ
	 1RY3ggoMlUtvISpH5DuT+fWiBUZbpkstgkXFIbO6V4VKJ87pV7eKKxbdYPehIu7CJiaFv
	 Rbnep/ejK1UeLBhdku3NcfxXV/5V40qs98Z9UiuqaLFNgAkNOlYhZTYgHuNEQcqoC346R
	 koJYAlxM98Wg4AZpj0SS+dKPzggC8SISgXUEDkVTcEpAMpM8JpoMBTioi1Bna+PNyMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=TBfdS4jQ;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9E1606A33A;
	Tue,  8 Dec 2026 15:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE9E1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=TBfdS4jQ
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddf06a;
	Tue, 8 Dec 2026 23:55:25 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 2/3] wifi: ath11k: check ar for NULL in ath11k_wmi_tlv_fw_stats_data_parse()
Date: Tue,  8 Dec 2026 23:55:22 +0800
Message-ID: <20261208155523.34570-3-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
References: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa2565deb0603a1kunma333471f7767
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTUJNVktPS0oaH0pPGUhNQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=TBfdS4jQDdLzOXouCx6ur/L8Y8ecWZMoYKE/xd9Ova/70WdcTaI9/YDktXavTUPRfgKpPIrhqUK9+Ym0GhX4OJIISO/Xe7QE8oiaE/g2s2sEJTQLU8C74YqI6OqinGTqCtmE2tU5m4CpzECm6HK72EBH9oiBW5ql3d3EM3gr/dI=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=vlIQNoQ/V1d0mxFVI/wAImzlRSUVLaFx332gcKD2fmk=;
	h=date:mime-version:subject:message-id:from;

ath11k_wmi_tlv_fw_stats_data_parse() looks up ar via
ath11k_mac_get_ar_by_pdev_id(ab, ev->pdev_id) and passes it directly to
ath11k_mac_get_arvif(ar, src->vdev_id) in the vdev stats loop without
checking whether ar is NULL.

If a WMI_UPDATE_STATS_EVENTID arrives with an invalid pdev_id or before
the pdev is active (for example on single_pdev_only targets before
pdevs_active[0] is published), ath11k_mac_get_ar_by_pdev_id() returns
NULL and ath11k_mac_get_arvif() dereferences ar->hw in softirq context,
causing a kernel panic.

Check ar for NULL right after lookup and exit via the RCU unlock path,
consistent with ath11k_update_stats_event() and other WMI event
handlers.

Fixes: c3b39553fc77 ("ath11k: add signal report to mac80211 for QCA6390 and WCN6855")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 431f0d9..710431e 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -6706,6 +6706,12 @@ static int ath11k_wmi_tlv_fw_stats_data_parse(struct ath11k_base *ab,
 	rcu_read_lock();
 
 	ar = ath11k_mac_get_ar_by_pdev_id(ab, ev->pdev_id);
+	if (!ar) {
+		ath11k_warn(ab, "failed to get ar for pdev_id %d\n",
+			    ev->pdev_id);
+		ret = -EPROTO;
+		goto exit;
+	}
 
 	for (i = 0; i < ev->num_pdev_stats; i++) {
 		const struct wmi_pdev_stats *src;
-- 
2.34.1

