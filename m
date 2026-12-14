Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223257;
	b=aqMCu/QjXqjfceGQxEwa5zOKR/PIbmqcc4VPtv7OCtUWZ/V3qWU4Z7e/2y21fLlSIAEu
	 OeHzCshIzASb3PEHHAw7+cZv2KuRN3BAjK0s7//N/2jvIIASc6HU58MeUOco8iK3CYeWB
	 aEwb6H1w0UXI4f3A8SaMPSqGy/eb50y7ypsDrpQenTvsl9PPPoRvWJxC5FhDxG7A1raLN
	 5nl08itp5EZfsqsJoYV8RK2blUqfDpJ11piv5ZZK/KY7p2jvjU17YOFgleeJtzUPZnB45
	 LsR2+Xf5ZDJhfFMEIlkK9Lswzwis5EijyyQzmF3I0uGLWRoqBqjIbfBoHzSicyDhEgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223257;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=c6B7UHIZDc6B1/+ghpeeCzdPIiOnTxl2/LXKheU+mx8=;
	b=m3UyUhZTn64DPT0fmYXWoVKssmgTZje+xVFpNMd6UvcMfdB7rjBeA2UcydT6czYuMlmd
	 1yRuZRPYY4DFqJv6M9mbJnzh78X5eBqNbkggvGmk0XBNDzWh/+dhXq8/WKKQWz556UsOu
	 MwXjpVFddA9HwkQUYn/pj80NioEXLm3LVx51nXRLZS6eXCMOb6ZVMbPGzt5tfQV5Yqqbo
	 x/2zUAuPU2k/79cKxInhqT/8Jfo3B3eJ6NfAW3mFRlApavmMthF6IS8wWTNSQj2Jfnzva
	 XpNCcY8A6Gc8BtWbTdDjc5QrlLNKEBu6S/Nr6W0ySr6SeWQw9G8ApQXBAYPHViPdjbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FpQ6cH4z;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8A0606A31D;
	Mon, 14 Dec 2026 04:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE8A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FpQ6cH4z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=c6
	B7UHIZDc6B1/+ghpeeCzdPIiOnTxl2/LXKheU+mx8=; b=FpQ6cH4zg8m8rl/nZo
	AMMX2Mn096Jo6sBk2VR0427KMbtUbU/y3/HhlS7LYe3zg0bCBhEoy8ij0DPCEK+0
	S+WMZjSqjKxN6jf/wdX5ssaOgXkwBPX7ajgkp/1iJXpIDNy9TRpCoCp4vm2SVd+t
	2T7O+9EjVuSraRVmhb+8mkp0k=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3P0w4cx9rx54gPg--.41579S2;
	Mon, 14 Dec 2026 12:40:24 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Dan Callaghan <dan.callaghan@morsemicro.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arien Judge <arien.judge@morsemicro.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] wifi: mm81x: fix multicast filter count truncation and allocation overflow
Date: Mon, 14 Dec 2026 12:40:23 +0800
Message-ID: <20261214044023.209167-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3P0w4cx9rx54gPg--.41579S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr43KF4xKF1xZF4xXr48Crg_yoWrWFWDpF
	1ak34Utr4kJF1UGwsxJa12kF1Fqan8Jrya9FWxK3sY9F1jqrsxCanrWrW5ta4kZr4xX3yU
	XrWq9Fn8AanIq3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07juc_-UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hqN3WsfczqL5QAA33

mm81x_mac_ops_prepare_multicast() stores netdev_hw_addr_list_count()
and the computed allocation length in u16 variables before checking
addr_count > MCAST_FILTER_COUNT_MAX:

1. With 16383 entries, len wraps to 0; kzalloc(0) returns ZERO_SIZE_PTR
   and writing filter->count = 0 faults.
2. With 65536 entries, u16 addr_count truncates to 0, passing the bounds
   check after allocating only sizeof(*filter) while the subsequent
   netdev_hw_addr_list_for_each() writes all list entries out of bounds.
3. MCAST_FILTER_COUNT_MAX evaluates to 256 while struct
   mm81x_mcast_filter.count is a u8, allowing count to wrap to 0 at 256.

Keep addr_count as int, cap MCAST_FILTER_COUNT_MAX at U8_MAX, validate
addr_count before allocating, and size the valid buffer with struct_size().

Compile-tested only on x86_64 with CONFIG_MM81X=m.

Fixes: b1906cea00b0 ("wifi: mm81x: add mm81x Wi-Fi HaLow driver")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Reorder local variable declarations in mm81x_mac_ops_prepare_multicast()
  in reverse xmas tree order (Lachlan Hodges).
- Trim commit message testing note as requested (Lachlan Hodges).

v1: https://lore.kernel.org/r/20261130103245.1383760-1-zihengw03@163.com
 drivers/net/wireless/morsemicro/mm81x/mac.c | 39 ++++++++++++---------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/drivers/net/wireless/morsemicro/mm81x/mac.c b/drivers/net/wireless/morsemicro/mm81x/mac.c
index cd0bb4d21acf..98d706663e6c 100644
--- a/drivers/net/wireless/morsemicro/mm81x/mac.c
+++ b/drivers/net/wireless/morsemicro/mm81x/mac.c
@@ -10,6 +10,8 @@
 #include <net/ieee80211_radiotap.h>
 #include <asm/div64.h>
 #include <linux/kernel.h>
+#include <linux/limits.h>
+#include <linux/overflow.h>
 #include "hif.h"
 #include "mac.h"
 #include "bus.h"
@@ -21,7 +23,7 @@
  * the command does not exceed page/MTU size. This will be far greater than
  * the number of filters supported by the firmware.
  */
-#define MCAST_FILTER_COUNT_MAX (1024 / sizeof(filter->addr_list[0]))
+#define MCAST_FILTER_COUNT_MAX min_t(int, 1024 / sizeof(__le32), U8_MAX)
 
 /* Calculate average RSSI for Rx status */
 #define CALC_AVG_RSSI(_avg, _sample) ((((_avg) * 9 + (_sample)) / 10))
@@ -1612,29 +1614,32 @@ static void mm81x_mac_ops_bss_info_changed(struct ieee80211_hw *hw,
 static u64 mm81x_mac_ops_prepare_multicast(struct ieee80211_hw *hw,
 					   struct netdev_hw_addr_list *mc_list)
 {
-	struct mm81x *mors = hw->priv;
+	int addr_count = netdev_hw_addr_list_count(mc_list);
 	struct mm81x_mcast_filter *filter;
+	struct mm81x *mors = hw->priv;
 	struct netdev_hw_addr *addr;
-	u16 addr_count = netdev_hw_addr_list_count(mc_list);
-	u16 len = sizeof(*filter) + addr_count * sizeof(filter->addr_list[0]);
+	size_t len;
+
+	if (addr_count < 0 || addr_count > MCAST_FILTER_COUNT_MAX) {
+		dev_warn(mors->dev,
+			 "Multicast filtering disabled - too many groups (%d) > %d",
+			 addr_count, MCAST_FILTER_COUNT_MAX);
+		filter = kzalloc_obj(*filter, GFP_ATOMIC);
+		if (!filter)
+			return 0;
+		filter->count = 0;
+		return (u64)(unsigned long)filter;
+	}
 
+	len = struct_size(filter, addr_list, addr_count);
 	filter = kzalloc(len, GFP_ATOMIC);
 	if (!filter)
 		return 0;
 
-	if (addr_count > MCAST_FILTER_COUNT_MAX) {
-		dev_warn(
-			mors->dev,
-			"Multicast filtering disabled - too many groups (%d) > %u",
-			addr_count, (u16)MCAST_FILTER_COUNT_MAX);
-		filter->count = 0;
-	} else {
-		netdev_hw_addr_list_for_each(addr, mc_list) {
-			dev_dbg(mors->dev, "mcast whitelist (%d): %pM",
-				filter->count, addr->addr);
-			filter->addr_list[filter->count++] =
-				mac2le32(addr->addr);
-		}
+	netdev_hw_addr_list_for_each(addr, mc_list) {
+		dev_dbg(mors->dev, "mcast whitelist (%d): %pM",
+			filter->count, addr->addr);
+		filter->addr_list[filter->count++] = mac2le32(addr->addr);
 	}
 
 	return (u64)(unsigned long)filter;

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25

