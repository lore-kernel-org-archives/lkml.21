Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831122;
	b=j+GMFXEDnkPsWzxWtYm6b63T9iusX5eIKX1qfCiKAu1QyYI/O982kCD8qqU5N3Hy69T/
	 vcx4l21/eaAVolaHuG6cVFQvlJknvD2s3nRxhg0/c82NbDy2Hg+djIISCVQsxP09jL6FX
	 FIR/gk/T+6uScV9Zbac7e9DTf+QEvVZnFr1Fq1zR/GupZ/xuTYmaCoBKdjay2mNpUckOx
	 bH+lXlCnVvwweMplkz0SZMGEiRatkHp294dIKk1Lap2UDGy3/Wyl7Z3MApZV/SxxfXRiP
	 rWSt9qbQHydaROwT2yhZMH7ETyQmo5oWMcorVb8Yp+d/tPI7XmwyLBYqB+uba2nf2ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831122;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kKwrHtSuUMKrmtvWQjHOdyXNrFNrcutkmKLDHVhW5vg=;
	b=JFVXbOZoQmvqd6UsZ91SmgQ7LasK1+i0XG7+nx4/PlpZ9YCAg+uEn9vRmXvchlAMBSLg
	 B2NPmMspIT7V3rF1yBaYxtZg8zqJMf4ev5rm+GL0KtQyPN/T+xInfa9gXSiciOvn70H5L
	 OC7UPX8SF3XM1xv5JvWcrSDysNh+h9Ut6rtX3LG/Ph/xd5hvbgVx7ZuNtQ5PnbbnC5w60
	 K4yJQwiPludQx87GcQ9sjF7zMy8nDTS5kuF2ppdVzADleVLivV052trEyH27xmEXrPqB9
	 wIUTq126lt96DBIW0ADmU3srY+tt0niXwCU7L8D+LfnSLhg3Mgrq3LryOy9cQ4YWrzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=L5b4YtR4;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B97CD606A333;
	Mon, 21 Dec 2026 05:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97CD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=L5b4YtR4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=kKwrHtSuUMKrmtvWQjHOdyXNrFNrcutkmKLDHVhW5vg=;
	b=L5b4YtR4JtVvKWaWBkSKhBhxpGS0sWP6PHQ3ljwXSCW1ws2A9sXXWtEM161uJh
	T9l3UWBQAn0PImBrn1dg+5oSbkkD0TLvFWVVJ3nxz0W84yDUGB7tc9cWvB2PSOY4
	cZCIOxRvgVwu9Hg1+LG8klzHtSfWErAozt1tCS8VkX2ZY=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgD36CDNuShrKfi9AA--.62662S2;
	Mon, 21 Dec 2026 13:31:57 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wAXHl7NuShrPNoaAQ--.38346S2;
	Mon, 21 Dec 2026 13:31:57 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: mac80211: avoid cancelling restart_work synchronously
 under rtnl_lock
Date: Mon, 21 Dec 2026 13:31:57 +0800
Message-ID: <179783111737.187511.9947793249592806905@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgD36CDNuShrKfi9AA--.62662S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxAr13Zw15JFWUWr4kuw45ZFb_yoW5Cr1fpr
	nIqrW5KF4UJa4rZws3Ww18WFy8C3y5Kw45CrW8AFsxAFnxZF93Aw12kF9IqF98JFs7XryS
	vFZ8tFy5Cr4qkFDanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkYb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8x
	CEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0U
	Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx8S6xCaFVCjc4AY6r
	1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AG
	Y7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2
	IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAwCIc40Y0x0EwIxGrwCI
	42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42
	IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280
	aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUnXeOtUUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQcICGsn9OUbqgABsr

debugfs reset_write() acquires rtnl_lock() and wiphy_lock() and calls
__ieee80211_suspend() followed by __ieee80211_resume() ->
ieee80211_reconfig().  When local->in_reconfig is set,
ieee80211_reconfig() calls cancel_work_sync(&local->restart_work),
assuming system_freezable_wq is frozen as in system suspend.  However,
debugfs reset runs without freezing workqueues, so if
ieee80211_restart_work() is active and waiting on rtnl_lock(),
cancel_work_sync() deadlocks on rtnl_lock (and wiphy->mtx).

Use cancel_work() in ieee80211_reconfig() and have
ieee80211_restart_work() bail out if local->in_reconfig has already been
cleared after acquiring rtnl_lock() and wiphy_lock().

Fixes: 43d6df007c0c ("mac80211: use freezable workqueue for restart work")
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

 net/mac80211/main.c |  5 +++++
 net/mac80211/util.c | 10 +++++++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index 76e85754deff..7da05af6bfb2 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -483,6 +483,11 @@ static void ieee80211_restart_work(struct work_struct *work)
 	rtnl_lock();
 	/* we might do interface manipulations, so need both */
 	wiphy_lock(local->hw.wiphy);
+	if (!local->in_reconfig) {
+		wiphy_unlock(local->hw.wiphy);
+		rtnl_unlock();
+		return;
+	}
 	wiphy_work_flush(local->hw.wiphy, NULL);
 
 	WARN(test_bit(SCAN_HW_SCANNING, &local->scanning),
diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index 44feb80274c6..08f437cf0718 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -1959,11 +1959,15 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 	 * In case of hw_restart during suspend (without wowlan),
 	 * cancel restart work, as we are reconfiguring the device
 	 * anyway.
-	 * Note that restart_work is scheduled on a frozen workqueue,
-	 * so we can't deadlock in this case.
+	 * Use cancel_work() rather than cancel_work_sync(): during
+	 * real suspend restart_work is on a frozen workqueue, while
+	 * debugfs reset calls this under rtnl_lock()/wiphy_lock()
+	 * without freezing workqueues and would deadlock waiting on an
+	 * active restart_work.  Any in-flight restart_work will see
+	 * local->in_reconfig cleared once we release the locks.
 	 */
 	if (suspended && local->in_reconfig && !reconfig_due_to_wowlan)
-		cancel_work_sync(&local->restart_work);
+		cancel_work(&local->restart_work);
 
 	local->started = false;
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

