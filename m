Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745330;
	b=PNLeVZ4BDZNbzb8Dh65AdsMuMWFgejZ+Wc/aZdG8mEJfUggtLkUzeiWdzVGcviOyt0fa
	 iHbB4kGgBR+BSQfHAGrxKJU7UsspbvGqgZtKYEGAkY7QrBSspROYvjTsSqWoCGTjqFct9
	 lyivUxSHxAzwQSeXbGTIz/mZ0pPNkYK33nNCmF2rpJa20aRBYxs/S1T70OQNCl88h9HfW
	 /e4Zra0bead4PZv+TOscy5DJ2GzU2h92Sm7e0iABsqc7z1yMCI8ChW0gnArz16cuZG5od
	 zlstzZTc/dRzS2yuSTHyHJw1fLlGK+e8xq5+MX/1QNRSBX3rtvWqoQ9XlpbhofV0n6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745330;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=0XB6OzKsxScwFj73pcXoBOWrNaayYo4giYysGYfJRJ8=;
	b=s0VYOiroKu8JQtmgHBhsNNqyNVqSKniv73uMEbWo3Rzdf/krgutvjB5hg+Z7P9iA90Mo
	 v/j523FfjPcrUIcwv5ZP9cK3O90qs9VWDjGyMVQtoNYYBXBfRz/xxUaiIc0g0uJAea50y
	 ru7EYaZTT6AOQ0w65ylJXHBQiZ0lOffrLi96pYUQYr5WtA8MUhI6R+ZX6Yx+u9+rMP0b2
	 1OcchZ1yRzWXpeWPZ7KUmDWh2I6JbJS2z+vkIzfkzb0AriOaIYIj3/puAm8Qp8e2+cPgj
	 g72lqYBRuZC353SplRygJjFGVoEXKUjXH23eOpYx9xRbdF9eHEgrEWC2kzOlE/3dQ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=o6M0vvQw;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8C8606A689;
	Tue,  8 Dec 2026 15:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD8C8606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=o6M0vvQw
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddf0bf;
	Tue, 8 Dec 2026 23:55:26 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 3/3] wifi: ath11k: check ar for NULL in ath11k_wmi_tlv_rssi_chain_parse()
Date: Tue,  8 Dec 2026 23:55:23 +0800
Message-ID: <20261208155523.34570-4-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa2565deeb603a1kunma333471f776b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSEtOVkNOTE8aTxhNThoaSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=o6M0vvQwzwTfPWcNwhF3UyRlXgc4BUgMrP25UznT5gNf2fLmBCTsfA4TKZeMMMSetb0GbgLOjQW1QSqPZott/xmdRn9vqFPUmQYv3zYtbOBhGlrgQyVIYIo0dDs2SA7Exe+FoKI2OXZ5gMrgO+jthc2g8dcFTqTCvJP1T++zNLE=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=0XB6OzKsxScwFj73pcXoBOWrNaayYo4giYysGYfJRJ8=;
	h=date:mime-version:subject:message-id:from;

ath11k_wmi_tlv_rssi_chain_parse() looks up ar via
ath11k_mac_get_ar_by_pdev_id(ab, ev->pdev_id) and passes it directly to
ath11k_mac_get_arvif(ar, stats_rssi->vdev_id) without checking whether
ar is NULL.

If a WMI_UPDATE_STATS_EVENTID containing per-chain RSSI TLVs arrives
with an invalid pdev_id or before the pdev is active,
ath11k_mac_get_ar_by_pdev_id() returns NULL and ath11k_mac_get_arvif()
dereferences ar->hw in softirq context, causing a kernel panic.

Check ar for NULL right after lookup and return -EPROTO via the exit
label so RCU read lock is released cleanly.

Fixes: b488c766442f ("ath11k: report rssi of each chain to mac80211 for QCA6390/WCN6855")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 710431e..727cff3 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -6634,6 +6634,13 @@ static int ath11k_wmi_tlv_rssi_chain_parse(struct ath11k_base *ab,
 	rcu_read_lock();
 
 	ar = ath11k_mac_get_ar_by_pdev_id(ab, ev->pdev_id);
+	if (!ar) {
+		ath11k_warn(ab, "failed to get ar for pdev_id %d\n",
+			    ev->pdev_id);
+		ret = -EPROTO;
+		goto exit;
+	}
+
 	stats->stats_id = WMI_REQUEST_RSSI_PER_CHAIN_STAT;
 
 	ath11k_dbg(ab, ATH11K_DBG_WMI,
-- 
2.34.1

