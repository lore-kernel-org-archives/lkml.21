Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491066;
	b=ccUvHM0SfzErUYtvmjoGpql7lvbRjtemIgxsjboEzz5z9ldvTGt5A/RHv4XBl3G/Gb6e
	 nfj0SRBXyrui7m1o4POfPYahwrXBc7BP3SsNdUMj/0cXmT20C+nXOML2gijZfxOtWOURk
	 PsDM2S83UQi5i5jgxXO67oxz6cvrUi6UMB3XsSvYjsn8MXDSikEBGxYvwNKxllL6VBP9x
	 Wy6Z3tayt6jBQr0IkfYafkC85x3iFdyYjsw0HBrSTzi47NlD5bjX0loQ/uMXzrIDQ3Gj0
	 v4yXyqMKEHkge5zro/AS/oIZ1ekWZDDR0c4VYflQZX5JdHmJ2TAjwqWo2Ifn6gk77ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491066;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GscA4g8Q/F8cNEVYlisnM2s28N7laP6yCdtrWftTMuU=;
	b=0Wc9B/qR2yVfITzOFG0pH2+gWDbaVcHV+S+xfn3ZNeD4uTNEuVaU8gv0ErgPTNHAKzGb
	 fMsqPl2bLNrPRfUBBChFsX5P1Q2mBVul6EEkbmaj1vdGWMkOaUVQWEWKV/hvAPNxXR3J7
	 mJV5M+fjzchhXJGPYnsRdw7RR0gqd+bjmuGFQYMAtz60JKsnQFTb2f3KKhNLg0AFBJV/8
	 8HDHdsLYqPq8Ls2fslo11mzQu7XFbx+gNzoAp7bAnc+4bkFZVGOh1hvpvKZrtEi2wNmMr
	 7Ixyrnr5G03P495Ud9muhrPyxJFZih0QxMIPuuQr791jSa1tFY5jOAtvg3tGiZWc5JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gxih6QKs;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A364606A68D;
	Mon, 28 Dec 2026 20:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A364606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gxih6QKs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=GscA4
	g8Q/F8cNEVYlisnM2s28N7laP6yCdtrWftTMuU=; b=gxih6QKscmzd4PzCMs4cv
	YHHv3Yzw+bTE5PoVvl7kXEi5p3bBudoLUq1iOAQ6UHluzO49mOrv+9U6jfLEnGBo
	rVRKevkw6MmMOmkHzLFisrSbOtGX0IhYtjGAK9+nbnibzZHixOCmoRVdavB58ASF
	mbua2Kk+856sOcOKyI3UiM=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQDntzu3yzJrdz1EAA--.32653S2;
	Tue, 29 Dec 2026 04:51:03 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: rtw88: Drain rate control work outside the device mutex
Date: Tue, 29 Dec 2026 04:50:55 +0800
Message-ID: <20261228205055.69456-1-wang-p23@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQDntzu3yzJrdz1EAA--.32653S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCry7Xr43tF47CFy7ArWrKrg_yoW5GF1xpF
	4Yka4j9a13Kr4UX3WUGa1xuFyrGa1xKasruFZ3t3Z3ZFWkXF1rZFyYgFy7Zr15KFWkGFWY
	vrs0qwnrGws09FDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvab7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6r
	W5McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc2xSY4AK67AK6F1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2
	IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v2
	6r1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2
	IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv
	67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyT
	uYvjxUVH7KDUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/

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

Fixes: bcafcb959a57 ("wifi: rtw88: use work to update rate to avoid RCU warning")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/net/wireless/realtek/rtw88/mac80211.c | 3 +++
 drivers/net/wireless/realtek/rtw88/main.c     | 5 +++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 0349fc5bc5cd..3f1b08c18d9d 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -596,12 +596,15 @@ static int rtw_ops_sta_remove(struct ieee80211_hw *hw,
 			      struct ieee80211_sta *sta)
 {
 	struct rtw_dev *rtwdev = hw->priv;
+	struct rtw_sta_info *si = (struct rtw_sta_info *)sta->drv_priv;
 
 	mutex_lock(&rtwdev->mutex);
 	rtw_fw_beacon_filter_config(rtwdev, false, vif);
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

