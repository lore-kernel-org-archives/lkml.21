Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895995;
	b=SgFc43bEciy0GYY2s7jW/vjmqnFWdv46BdmwCIXEiR2T9YtkVTyryAIeW/HJxYlFwwOn
	 5lVxnyB8GpEr7PmPmVkrYrPtM8RGaS6wk/ILZ9Ir9FAAb00vLV8ciKLr4/db1A3eV+7s0
	 GWlrkWn27G7s/lthK48XZkb2xG4UqTxWF675eq1O59maH3/wYXxTlYxO/IIG/v9mslHmV
	 HsFW2FXOivhcKId18AemimhjTpeX2mc2KMyYLQ1+aN/U/8sNPLTOVy6ekLcA8nGnIIVUx
	 jQMp4nJ2+2nFSGCFMLgcQnngYH1mXdEwlhGhLpjCd3lc/Qp77e6jO8tkaYhtRZe7WDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895995;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=IOTw1HLO6A1bwMhjeHcqne9iTQTd2Rby6VH1bWwD3FI=;
	b=2YpjfMVO9iiY5m79sy8DiCwUfgYLrNIMHE0KCw16kEQpAtB/tRkR3A13NXh5cOVSKxtW
	 9WBxjU25DT6jyZYkSWAicy11ozgJNiL7scD+A/7iZNFGUMV2p8TxOUTpThynEChkoWy8M
	 i/fYFZxTadm4T0C1MZ3WP1ccoXXU+jgasDxydp1EL65Elko4ZraqP6/Rus8/Vk8T/2xGe
	 NtwSwvTEPDvYLcLpcegsmhYvYCTvgg8cGQ0PYDqGbhyZW9OoxNVurjeUL1qBXAsQ9O87v
	 IluBO15n0Vu0NEZD1R2qsoIh870nsm0wwDIAQF1L/fafZBCKoAosYOH8fx2QpYgIVbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=B2H6tlfp;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB5D1606A31A;
	Mon, 21 Dec 2026 23:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB5D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=B2H6tlfp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=IOTw1HLO6A1bwMhjeHcqne9iTQTd2Rby6VH1bWwD3FI=;
	b=B2H6tlfpJ+qlatqYxLp2DmrWD9OkRisdX19awlOgaQBZLD8nAeKEZJxQyiCACp
	FTga0wKz+SW80tzgY5DpVP4BxKVKJ+8fnaoOzS1qjPMojgjB9y+NYzSCaE3i+9S/
	RxA/C8sTSmC4LDste5ryO2QhKbSnGo7r/QoZGqWZ7v6Ac=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgDn2CAwtylrhXa_AA--.64515S2;
	Tue, 22 Dec 2026 07:33:04 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wDnk1kutylrt2gzAQ--.48240S2;
	Tue, 22 Dec 2026 07:33:04 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH] wifi: ath11k: release conf_mutex around scan.timeout cancellation
Date: Tue, 22 Dec 2026 07:33:02 +0800
Message-ID: <179789598239.243262.8331506807951988639@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgDn2CAwtylrhXa_AA--.64515S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7Ar1fCF4DGw47ZrW7Xr17GFg_yoW5JFykpF
	Z0934DJa4UZayjvr1DXrWxuFW8G3Z8KFWUKr45t34rZF1kKF1SvF45Wa4qqFs0qr4DJFW2
	vr4YqrWa9ryvg3DanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62
	xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCF
	FI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx8S6xCaFVCjc4
	AY6r1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE
	74AGY7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr
	4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxG
	rwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8Jw
	CI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Cr0_Gr1UMIIF0xvE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUT5fHDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGspRmUIMwAAse

ath11k_core_post_reconfigure_recovery() acquires ar->conf_mutex and
calls ath11k_core_halt(), which calls
cancel_delayed_work_sync(&ar->scan.timeout) while ar->conf_mutex is
still held.  Meanwhile, ath11k_scan_timeout_work() acquires
ar->conf_mutex to call ath11k_scan_abort().  If scan.timeout fires or
is running while recovery holds ar->conf_mutex,
cancel_delayed_work_sync() deadlocks.

ath11k_mac_scan_finish() already transitions ar->scan.state to
ATH11K_SCAN_IDLE and completes ar->scan.completed under ar->data_lock,
so any running ath11k_scan_timeout_work() exits immediately once it
acquires ar->conf_mutex.  Move cancel_delayed_work_sync(&ar->scan.timeout)
to the end of ath11k_core_halt() and temporarily unlock ar->conf_mutex
around it, matching ath11k_mac_op_stop() and
ath11k_mac_op_cancel_hw_scan().

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/net/wireless/ath/ath11k/core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f4..689d92fcac7d 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2373,7 +2373,6 @@ void ath11k_core_halt(struct ath11k *ar)
 
 	ath11k_mac_scan_finish(ar);
 	ath11k_mac_peer_cleanup_all(ar);
-	cancel_delayed_work_sync(&ar->scan.timeout);
 	cancel_work_sync(&ar->channel_update_work);
 	cancel_work_sync(&ar->regd_update_work);
 	cancel_work_sync(&ab->update_11d_work);
@@ -2387,6 +2386,10 @@ void ath11k_core_halt(struct ath11k *ar)
 	spin_unlock_bh(&ar->data_lock);
 
 	idr_init(&ar->txmgmt_idr);
+
+	mutex_unlock(&ar->conf_mutex);
+	cancel_delayed_work_sync(&ar->scan.timeout);
+	mutex_lock(&ar->conf_mutex);
 }
 
 static void ath11k_update_11d(struct work_struct *work)

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

