Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905583;
	b=ffqILxE4pE6HX0MJRqJ26I+Qk6ARI669inlUuBEH88fkkYQKt/Swoxgr6DrZJ31NosNU
	 sPgfTnoMKzMfK4drx/hEqEx82nwW1W6wMIfW/NXyj4b2eJ89Ptctbn1iezQWlH7c4QMke
	 EGByMq31li2KFE5iI09iKtWnjfLuRLnprBcLAfts7uzx+ZlmWz4S+HZbxwCzWii49ybtz
	 mKuNPzqhRD8/0l9c6z4IU7gC0XoC2dZsm+wFx9pk34AFK3Wc9NlW7MaBXUB1bePsIO1at
	 SNAGbaoADa7ctFxXalfCD9vzQD41/tPpKY6TnSh1t1GIsQbQQl0WhdL9u5JHKgrOZmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905583;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=k1Tw9++ipd19CleITFA8TPAJ8u0VgR0M18viVI8TMo0=;
	b=uAp1abm7oe7mpi2RzFQH0IwSzDeLIGbpMJ2ahObti3kC14sIgEqvIdCemv/VCQtP6Rmh
	 vcEoDf5yvvYeWL+/jqhhdiujuZs/SQQIwq0TRnfYshEpDKGIYQ/v/ygNwbBuMtfDlG7YP
	 8Ad4RhK+aoxusk9WFLeN+MK0vUhh8fN71LiIgTDPpk/X9N7iN5s0TkBrh/1YNe2TMLiVn
	 8GuMhMEK2s4Yp7LTbN80WV96EEGncAZDPCB0kOh54nbnP+GF/E0Nn6hDp/OiDqOoX4ygN
	 ZPmKjKwMhpvBwDmOTpm/WrMqp8FjmQCXLQh19AToeT6c8kXA6k/aaQSOhrt/79MPQCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=npCFnSjn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03212606A333;
	Tue, 22 Dec 2026 02:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03212606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=npCFnSjn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=k1Tw9++ipd19CleITFA8TPAJ8u0VgR0M18viVI8TMo0=;
	b=npCFnSjnN0rvJnrdeOT5PSe76zVdJ1Q1PSt8A9d4T7hyv1t8c1WKhKq45IKme+
	0+VZjmKzzFbwBGl8fiAOatXCjPlEV9gZfAiliw16D9MB7V/y0Q1yUWsir/pAzQJA
	SrGe83yJFKrImISbjIdxIMYWigiXSVSzUwzfqil86VRHs=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgBnFh6p3ClrI7q_AA--.13887S2;
	Tue, 22 Dec 2026 10:12:57 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wDn7l6m3ClrrPwcAQ--.3281S2;
	Tue, 22 Dec 2026 10:12:55 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com, linux-kernel@vger.kernel.org
Subject:
 [PATCH] wifi: brcmfmac: release bus_reset_lock before cancel_work_sync()
Date: Tue, 22 Dec 2026 10:12:54 +0800
Message-ID: <179790557429.243262.10609177313674512810@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgBnFh6p3ClrI7q_AA--.13887S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxtw13AF1DJw1DuF1kJr4xJFb_yoW7ZFWrpw
	13JFy2yr4UXrWDKrZ5GrZ7AF1Fg3WSk3srW3y8W3s3WFW5Ar18Jr1vkF129r1v9rWIy34a
	vF4xX343Zr42ka7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8E
	rcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4UJVWxJr1lIxAIcVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jdqXLUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYJCGspRmURfAAAsK

brcmf_bus_cancel_reset_work() holds bus_if->bus_reset_lock across
cancel_work_sync().  However, the reset worker brcmf_core_bus_reset()
calls brcmf_bus_reset() -> brcmf_sdio_bus_reset() ->
brcmf_sdiod_remove() -> brcmf_sdio_remove(), which drains
bus->datawork (and in PCIe/USB teardown paths or debugfs reset writes
can also reach brcmf_fw_crashed() / bus_reset_write()).  If
brcmf_sdio_dataworker() calls brcmf_fw_crashed() ->
brcmf_bus_schedule_reset(), it blocks on bus_if->bus_reset_lock,
creating a three-way deadlock with cancel_work_sync().

Move the bus_reset work_struct from struct brcmf_pub to struct
brcmf_bus (which outlives teardown draining and avoids freeing the
work item if SDIO reset detaches drvr), initialize it once under
bus_if->bus_reset_lock, set bus_if->removing = true under
bus_if->bus_reset_lock, and call cancel_work_sync(&bus_if->bus_reset)
after releasing bus_if->bus_reset_lock.

Fixes: 43b25879f004 ("wifi: brcmfmac: drain bus_reset work on device removal")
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

 .../broadcom/brcm80211/brcmfmac/bus.h         |  1 +
 .../broadcom/brcm80211/brcmfmac/core.c        | 28 +++++++++++++------
 .../broadcom/brcm80211/brcmfmac/core.h        |  2 --
 3 files changed, 19 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
index 9371c1489948..1318b0cd73ae 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bus.h
@@ -182,6 +182,7 @@ struct brcmf_bus {
 	bool wowl_supported;
 	bool removing;		/* device removal in progress; quiesce async work */
 	struct mutex bus_reset_lock;
+	struct work_struct bus_reset;
 
 	const struct brcmf_bus_ops *ops;
 	struct brcmf_bus_msgbuf *msgbuf;
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
index 92ec269f43b2..62f40dff89e8 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c
@@ -1171,24 +1171,29 @@ static int brcmf_revinfo_read(struct seq_file *s, void *data)
 
 /*
  * Serialize arming from debugfs reset and brcmf_fw_crashed() against
- * teardown.  The remove path sets ->removing and drains the work while
- * holding bus_reset_lock, so a racing armer is either drained or skips it.
+ * teardown.  The remove path sets ->removing under bus_reset_lock before
+ * draining the work outside the lock, so a racing armer is either
+ * drained or observes ->removing and skips scheduling.
  */
 static void brcmf_bus_schedule_reset(struct brcmf_bus *bus_if)
 {
 	mutex_lock(&bus_if->bus_reset_lock);
-	if (bus_if->drvr && bus_if->drvr->bus_reset.func && !bus_if->removing)
-		schedule_work(&bus_if->drvr->bus_reset);
+	if (bus_if->drvr && bus_if->bus_reset.func && !bus_if->removing)
+		schedule_work(&bus_if->bus_reset);
 	mutex_unlock(&bus_if->bus_reset_lock);
 }
 
 void brcmf_bus_cancel_reset_work(struct brcmf_bus *bus_if)
 {
+	bool has_work;
+
 	mutex_lock(&bus_if->bus_reset_lock);
 	bus_if->removing = true;
-	if (bus_if->drvr)
-		cancel_work_sync(&bus_if->drvr->bus_reset);
+	has_work = !!bus_if->bus_reset.func;
 	mutex_unlock(&bus_if->bus_reset_lock);
+
+	if (has_work)
+		cancel_work_sync(&bus_if->bus_reset);
 }
 
 void brcmf_bus_allow_reset_work(struct brcmf_bus *bus_if)
@@ -1200,10 +1205,10 @@ void brcmf_bus_allow_reset_work(struct brcmf_bus *bus_if)
 
 static void brcmf_core_bus_reset(struct work_struct *work)
 {
-	struct brcmf_pub *drvr = container_of(work, struct brcmf_pub,
-					      bus_reset);
+	struct brcmf_bus *bus_if = container_of(work, struct brcmf_bus,
+						bus_reset);
 
-	brcmf_bus_reset(drvr->bus_if);
+	brcmf_bus_reset(bus_if);
 }
 
 static ssize_t bus_reset_write(struct file *file, const char __user *user_buf,
@@ -1300,7 +1305,10 @@ static int brcmf_bus_started(struct brcmf_pub *drvr, struct cfg80211_ops *ops)
 #endif
 #endif /* CONFIG_INET */
 
-	INIT_WORK(&drvr->bus_reset, brcmf_core_bus_reset);
+	mutex_lock(&bus_if->bus_reset_lock);
+	if (!bus_if->bus_reset.func)
+		INIT_WORK(&bus_if->bus_reset, brcmf_core_bus_reset);
+	mutex_unlock(&bus_if->bus_reset_lock);
 
 	/* populate debugfs */
 	brcmf_debugfs_add_entry(drvr, "revinfo", brcmf_revinfo_read);
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.h
index 399b6810e394..20242ad3e30b 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.h
@@ -139,8 +139,6 @@ struct brcmf_pub {
 	struct notifier_block inet6addr_notifier;
 	struct brcmf_mp_device *settings;
 
-	struct work_struct bus_reset;
-
 	u8 clmver[BRCMF_DCMD_SMLEN];
 	u8 sta_mac_idx;
 	const struct brcmf_fwvid_ops *vops;

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

