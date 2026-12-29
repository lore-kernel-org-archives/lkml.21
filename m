Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584335;
	b=oXBDKmXvzUK75W4b2VVuehWbkYKjunC7Gu+hJVpAbGHYSoqY0X4U5zAQWaGPiPwtdeaT
	 9zwU00oLERm+vbTjdu+sw7iSKjhSENtEEI7uKc95qTL5pzg8qvSdkorYZYD6stzN+dNeF
	 rSzqNOvUoNCITEvFM9Yzv0IzuUSC7Cn8z3mrobT62jl/flzvFNFBYF7M9jr0UoydasTAL
	 xxpK+ubbe49bJnPUD4skycPW5TECaZ0cVmGN+ahV+aApe+WSjNS8RV1THFnz4nZ51nmQw
	 twCakTzABq9j/q0MSi9ASM0HR8bW6dRKcKXuYBSUghI3aIFE/Cod8rADpRn1Zg0aXew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584335;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yXudnYElA7exCwyh2d2tYqoG2SFEfuM5APddREHMED4=;
	b=J0ernMbcI+JIorrUqaBnkHOX+OhlWkBVy1nPSjeEBxGLKaeDnsiTj8Kx+k3ZMxU3atxw
	 a5J8B1009Zv+sE16frg9CMkH3GkEuKKNTn39WWsA55oWEMAgiBHGUYTXXrQQRzdendkZK
	 XMtzTqz4uATyJr+hJY0wvIhHLJk5Ox86eNcwRb+DehySZV95GKhvXKBWgye+hdaG8Zmu1
	 IrNGB1b3NHLez7M5Q3I1+6Em4ffjAh0h+2TmGP/G62yN8KecVNaXjLwPL071+H//YQbES
	 1hk5KzV/7UVsdBKKdUrQz1TNDzYGeak6WvTZBk50CIwYAyRoNWl3zSqkSeiZWn0tXQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b="c3G/HLU+";
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21F7B606A335;
	Tue, 29 Dec 2026 22:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F7B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=c3G/HLU+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=yXudn
	YElA7exCwyh2d2tYqoG2SFEfuM5APddREHMED4=; b=c3G/HLU+Tuf/VVmL86nCJ
	NFrbTP53wM4wTdda+s5GDWe4x+NxfSz9ru8wZxTxoAKemtaIdtUlR+Pr99dFGAIB
	SU8S4oo+/RJ2X3FyOmZYCbIFnlWoHOlp6BsNS1WBw9tfFgeHc5jt+LwBm/Hxxc43
	16eh9tc3+N/xsnCjJrdKnQ=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQCH4bb9NzRr_CwuAA--.24746S2;
	Wed, 30 Dec 2026 06:45:17 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Kalle Valo <kvalo@kernel.org>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless v2] wifi: rtw88: drain rate control work outside mutex to avoid deadlock
Date: Wed, 30 Dec 2026 06:45:12 +0800
Message-ID: <20261229224512.22019-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:yQQGZQCH4bb9NzRr_CwuAA--.24746S2
X-Coremail-Antispam: 1UD129KBjvJXoWxAFWrCF1xtr4kCFW3Jw1kZrb_yoWrWr4kpF
	45Kayq9a1fGr4kW3WUGa1xuFyrGa1xKryUuFs3Ka4fZFZ5XF1rZFyYgFW3Zr45KFykCaya
	vr4vqwnrGws0gFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVWxJr0_GcWlnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
	4lYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_ZwCF04k20xvY0x0EwIxGrwCFx2IqxV
	CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
	6r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
	WUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG
	6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUVvPfUUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQUQCWs0MH8DVQAAsb

rtw_ops_sta_remove() holds rtwdev->mutex while rtw_sta_remove()
waits for rc_work to finish. The rate control worker takes the same
mutex before updating the station, so neither can make progress if
the worker is already waiting for the mutex.

Cancel pending work without waiting in rtw_sta_remove(). Check
si->vif under the mutex in the worker so that a running instance
skips the update once removal has cleared the pointer. Drain the
work after unlocking, before returning the station to mac80211.

The other caller, rtw_reset_sta_iter(), runs during firmware
recovery on the same ordered mac80211 workqueue as rc_work. These
two workers cannot run concurrently, and mac80211 flushes the
workqueue before reconfiguring the hardware.

A static concurrency/deadlock analysis tool flagged this lock-order
inversion between rtw_ops_sta_remove() and rtw_sta_rc_work(), and we
manually reviewed drivers/net/wireless/realtek/rtw88/mac80211.c and
drivers/net/wireless/realtek/rtw88/main.c. The issue has not been
observed on physical rtw88 hardware in production; it was reproduced
in a 5-vCPU SMP QEMU VM (CONFIG_PROVE_LOCKING=y) using an out-of-tree
kernel test module (with a kprobe delay to widen the race window) that
queues si->rc_work concurrently with rtw_ops_sta_remove(), triggering
a lockdep circular locking dependency report (&rtwdev->mutex <->
&si->rc_work) and blocking both tasks. Not tested on physical Realtek
rtw88 hardware; verified with W=1 builds, checkpatch.pl --strict, and
the same 5-vCPU SMP QEMU concurrent test completing without deadlock
or lockdep warnings.

Fixes: bcafcb959a57 ("wifi: rtw88: use work to update rate to avoid RCU warning")
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
v2:
  - Specify the wireless target tree and mention the deadlock in the
    subject line.
  - Move si declaration above rtwdev in rtw_ops_sta_remove() to keep
    reverse xmas tree order, and collect Luka's Reviewed-by.
  - Note how the deadlock was found, reproduced, and tested in the
    commit message.
v1: https://lore.kernel.org/linux-wireless/20261228205055.69456-1-wang-p23@mails.tsinghua.edu.cn/
 drivers/net/wireless/realtek/rtw88/mac80211.c | 3 +++
 drivers/net/wireless/realtek/rtw88/main.c     | 5 +++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 0349fc5bc5cd..45db12857e5f 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -595,6 +595,7 @@ static int rtw_ops_sta_remove(struct ieee80211_hw *hw,
 			      struct ieee80211_vif *vif,
 			      struct ieee80211_sta *sta)
 {
+	struct rtw_sta_info *si = (struct rtw_sta_info *)sta->drv_priv;
 	struct rtw_dev *rtwdev = hw->priv;
 
 	mutex_lock(&rtwdev->mutex);
@@ -602,6 +603,8 @@ static int rtw_ops_sta_remove(struct ieee80211_hw *hw,
 	rtw_sta_remove(rtwdev, sta, true);
 	mutex_unlock(&rtwdev->mutex);
 
+	cancel_work_sync(&si->rc_work);
+
 	return 0;
 }
 
diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index e0aee595e470..2049c14c3af8 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -341,7 +341,8 @@ static void rtw_sta_rc_work(struct work_struct *work)
 	struct rtw_dev *rtwdev = si->rtwdev;
 
 	mutex_lock(&rtwdev->mutex);
-	rtw_update_sta_info(rtwdev, si, true);
+	if (si->vif)
+		rtw_update_sta_info(rtwdev, si, true);
 	mutex_unlock(&rtwdev->mutex);
 }
 
@@ -387,7 +388,7 @@ void rtw_sta_remove(struct rtw_dev *rtwdev, struct ieee80211_sta *sta,
 	struct ieee80211_vif *vif = si->vif;
 	int i;
 
-	cancel_work_sync(&si->rc_work);
+	cancel_work(&si->rc_work);
 
 	if (!vif)
 		return;
-- 
2.25.1

