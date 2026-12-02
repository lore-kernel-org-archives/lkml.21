Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229480;
	b=0bXIWqy/mjV7C3VNwg5eRmNQmNJIRdGvfCFzgvz6I+F11Hlvt6+PKVV5N22eJdKzNfzX
	 /cl/ITvKVjppPPvr7Ob15wdh9tgKfXPsSg8Sv2NapBW1KkshFMZ9qyCFsfFxOfaB98Kg7
	 QkQ47PIbKaqwEOFqKxo+pSY6gjB/qR4+HbngHtYRZhDHsItEhlmFJB0xnV6eBUIU1t3f4
	 /cQSU8vWrMAfrgto+rhGPJEBpIYIONSxDD1BgHhu1TjU7U96+sUHmEaBWu8vf6EZfz1As
	 huPsgbOpC3YdehKIGmkDP5s0RnFqcVSDYvDQtI5SC4JnHkrSija3ekHaHwCLmWbjUEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229480;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=oiZYy2IV+B3ukYJzDGvTBigB9W+uI9H/cd3mM6s2CkU=;
	b=YT5Qvv0nAnDxQGC2b1SgzG/zQjQIlo9+g/krTvEEUZKHT9+NVk7SNDkvSZVdxqTGyGuf
	 jZIifu3dnUasxpRxQi5TMuxcE5LYDihFeNALyjJffA+xIg2LJ7lAzU52aX599oYSuddBu
	 28irJDY51BzXw7MgJoh3v47SH8ZTYn63/F9BkxcyOVz9giqKshK5kaHjufP0IkqvtNV+2
	 QJ7EIlkolfaMOcn9h0utTvc4hQTtvFdsNAC8JW9jBRS5L7Fo6iQdtR/S2cYkOw5g7MdVl
	 cOo/z77zuHWpCJeJ8C3l6geJyMVh2gKORbHXP0v2lM5iyplrMPsKkXQTn+uaasffJfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KupAWcFR;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A78606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A78606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KupAWcFR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796229480; x=1827765480;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=oiZYy2IV+B3ukYJzDGvTBigB9W+uI9H/cd3mM6s2CkU=;
  b=KupAWcFReWux80mtauQpiajOFUHgmZUvSxwAwsj2VkbmCNNPeggWEfLO
   pVfgLbWsMoRjS09AdHZhJD7S+RjT1HS6QLg/KmhyOI1pN+sp4yNjGeNdG
   SXH2jOusVSsISOxOal9MnAkRdtNGyomKz8nEq/T36KDpBzbqgWKseV24j
   ZhDcsfnIGqytemQG4hSy+gsUGZfJD/tybF00m3uyqZZiPEaO14jHeTYW5
   Xwb46SceHFJsnxYUH3k+7uzF6P+GR8AL+qNe+5OJF4lblBufKns2MNc/2
   UGtEDqQK/Cl2KN4VKqR9asFTnms7xkX27H6wQ48aToLoQ+L5af8msw0m/
   A==;
X-CSE-ConnectionGUID: fgLmziqZQP2640lcnHUdOA==
X-CSE-MsgGUID: 0wQx3x0eQZCHm6bC2SK88w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5166168"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5166168"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 08:38:00 -0800
X-CSE-ConnectionGUID: LjEvflTBT9y/BEgKJ+Dbnw==
X-CSE-MsgGUID: Thgj2nH1Tty8mREoZFkU5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13591975"
Received: from sannilnx-dsk.jer.intel.com (HELO [127.0.1.1]) ([10.12.231.107])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 08:37:58 -0800
From: Alexander Usyskin <alexander.usyskin@intel.com>
Date: Wed, 02 Dec 2026 18:37:39 +0200
Subject: [PATCH char-misc-next v4 1/4] issei: stabilize power-down state
 during event processing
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-issei_pm_and_itf-v4-1-70cc0f4613f5@intel.com>
References: <20261202-issei_pm_and_itf-v4-0-70cc0f4613f5@intel.com>
In-Reply-To: <20261202-issei_pm_and_itf-v4-0-70cc0f4613f5@intel.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, Menachem Adin <menachem.adin@intel.com>, 
 Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>, 
 Karol Wachowski <karol.wachowski@linux.intel.com>, 
 Alexander Usyskin <alexander.usyskin@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796229475; l=3364;
 i=alexander.usyskin@intel.com; s=20260315; h=from:subject:message-id;
 bh=rhWfqk5Q2XBAZULGE2TQKYgDRror+O9Bq5OnBaLM6vY=;
 b=DWCviqwdMUBHxkwLwMtlIbTHiVIkSiJZPC2+/avSvn2VIiLQu1zg+9Z+WSrSnP62dq3k+WU5X
 hKkAdB+LCupB2kxVC77n2NWRi/XFBW0aCLVT4EhUr6fkrA2qMyzANCB
X-Developer-Key: i=alexander.usyskin@intel.com; a=ed25519;
 pk=X+qoF/nFCdDOV04IForWSxnkyoCAbUE10egZi6PSfcU=

A change to the power_down flag while the process thread is handling an
event can cause the reset flow to observe inconsistent state. This may
lead to a partial power-down sequence.

Snapshot power_down at the start of each event-processing iteration and
pass that value through the reset state logic. Changes to the flag are
then handled during the next iteration.

Signed-off-by: Alexander Usyskin <alexander.usyskin@intel.com>
---
 drivers/misc/issei/main.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/misc/issei/main.c b/drivers/misc/issei/main.c
index 5987fb340250..8aaf2d47392b 100644
--- a/drivers/misc/issei/main.c
+++ b/drivers/misc/issei/main.c
@@ -24,7 +24,7 @@ static void issei_rst_state_set(struct issei_device *idev, enum issei_rst_state
 		wake_up(&idev->wait_rst_state);
 }
 
-static int issei_reset(struct issei_device *idev)
+static int issei_reset(struct issei_device *idev, bool power_down)
 {
 	int ret;
 
@@ -34,14 +34,14 @@ static int issei_reset(struct issei_device *idev)
 	issei_fw_cl_remove_all(idev);
 	/* No need to check for overflow here, the counter is used only for info */
 	idev->all_reset_count++;
-	ret = idev->ops->hw_reset(idev, !idev->power_down);
+	ret = idev->ops->hw_reset(idev, !power_down);
 	issei_dmam_setup(idev);
 	if (ret) {
 		dev_err(&idev->dev, "hw_reset failed ret = %d\n", ret);
 		return ret;
 	}
 
-	if (idev->power_down) {
+	if (power_down) {
 		dev_dbg(&idev->dev, "powering down: end of reset\n");
 		issei_rst_state_set(idev, ISSEI_RST_STATE_DISABLED);
 		return -ENODEV;
@@ -87,24 +87,26 @@ static int issei_process_thread(void *_dev)
 {
 	long timeout, old_timeout = MAX_SCHEDULE_TIMEOUT;
 	struct issei_device *idev = _dev;
+	bool power_down;
 	int ret;
 
 	while (!kthread_should_stop()) {
 		dev_dbg(&idev->dev, "process_work in %d\n", idev->rst_state);
+		WRITE_ONCE(idev->has_data, false);
+		power_down = idev->power_down; /* to save state */
 		if (!idev->ops->hw_is_ready(idev) && idev->rst_state > ISSEI_RST_STATE_HW_READY) {
-			if (!idev->power_down)
+			if (!power_down)
 				dev_dbg(&idev->dev, "HW not ready, resetting\n");
 			idev->rst_state = ISSEI_RST_STATE_INIT;
 		}
-		if (idev->power_down)
+		if (power_down)
 			idev->rst_state = ISSEI_RST_STATE_INIT;
-		WRITE_ONCE(idev->has_data, false);
 		dev_dbg(&idev->dev, "reset_step in %d\n", idev->rst_state);
 		timeout = MAX_SCHEDULE_TIMEOUT;
 		ret = 0;
 		switch (idev->rst_state) {
 		case ISSEI_RST_STATE_DISABLED:
-			if (idev->power_down) {
+			if (power_down) {
 				dev_dbg(&idev->dev, "Interrupt in power down?\n");
 				break;
 			}
@@ -115,7 +117,7 @@ static int issei_process_thread(void *_dev)
 			idev->ops->irq_clear(idev);
 			idev->ops->irq_sync(idev);
 
-			if (!idev->power_down) {
+			if (!power_down) {
 				idev->reset_count++;
 				if (idev->reset_count > ISSEI_MAX_CONSEC_RESET) {
 					dev_err(&idev->dev, "reset: reached maximal consecutive resets: disabling the device\n");
@@ -124,8 +126,8 @@ static int issei_process_thread(void *_dev)
 				}
 			}
 
-			ret = issei_reset(idev);
-			if (idev->power_down) {
+			ret = issei_reset(idev, power_down);
+			if (power_down) {
 				dev_dbg(&idev->dev, "Powering down\n");
 				return 0;
 			}

-- 
2.53.0

