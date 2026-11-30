Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034786;
	b=FylNdxBzN6+YRUjaJfOkxtVmQthtlrCmKxtq65U8amxIpp/5P2l1I+f+eLr32Da1TLXo
	 ojawkJL0D65ikHQJME5gVmNhlfxMM8yQcnwT2FC5pKaH1AQquJkalnACFQkrld3uRntOD
	 bmJ7QpWvlkLKW7m+sCW3RcJeb9zsHtzmCVbdldvRbrTBVc9MjgbSGzABItDTXjzR/C1pF
	 EmSGPNoGiJtY27ZtvO6u7LIt0txizQp5WPatj/q59u42XdEJ7AEHPTFgrBwPaq3FRFjpT
	 F5vOwEf+4GirKvmehyNj/aDTLLgcZdheXJjB38V8hbrlAQ5Lb/u9w10hTt7nDgZ5S6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034786;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=FmWACdY8FV3Mj7Z2CitHYpCgdzDTQWugBregYoCkaa0=;
	b=fPaKzMz1dt+1yVTxmTdwSlVXRRKm1X0+DR16gTxDqFS8gwqg43qw5QiEjwg77RUQjQiY
	 gN9YbSo7UFw6fUZQa8/j8iCA/5IBI7lDmyxsw0tWOVKSYJxFKX9e4RO1C/kqvushWVETF
	 FrvgfX2KglPkt184gWyOZEgjjxatt627E6s35jj8KCFoEdE3JLIY5WphzCOAQQTGQ5FhP
	 yU4nRfs9hnKCoKSlZe4JgXJiA8O6eJN7DifHKywsP8jtAXUjLNppz1bUjeJAteebUVHSY
	 +FQixCa0rqgNfqK6est/IrKyixEwIjLuh9UeYH3tuUh/cT/IVGP9yvDVmt1VDhIpFGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=e9VvC6OZ;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D2B606A31C;
	Mon, 30 Nov 2026 10:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D2B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=e9VvC6OZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Fm
	WACdY8FV3Mj7Z2CitHYpCgdzDTQWugBregYoCkaa0=; b=e9VvC6OZJB5TSzy0vK
	ZowvtGVQqPdZKio7grwkd/85YQnburAKag27r7ek54/N9+mFC6TbzpaeL+8N0NRq
	h4ZrvQE1vts5zUXdOIsLoA/jZTdM9Hhxq8RZE5soGMdcgZD+0RdQhEk9gLD5fP7p
	W2AUu/vu3ESgZEqzdP2Il50qk=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3f6rNUA1rJRL0LQ--.16248S2;
	Mon, 30 Nov 2026 18:32:46 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Dan Callaghan <dan.callaghan@morsemicro.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arien Judge <arien.judge@morsemicro.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: mm81x: fix multicast filter count truncation and allocation overflow
Date: Mon, 30 Nov 2026 18:32:45 +0800
Message-ID: <20261130103245.1383760-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3f6rNUA1rJRL0LQ--.16248S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr43KF4xKF1xZrW3ZFykAFb_yoWrJF4kpF
	1aka4Utr4ktF18GwsxJa12kryFqan8JFWa9FyxK3sY9F1jqrsxCanrGrW5tas5Zr4xX34U
	XrWj9F98AanxX3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZcTQUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Q5ltWsNUM57YgAA3S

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

Found by LLM-assisted static analysis. Compile-tested on x86_64 with
CONFIG_MM81X=m; no hardware test.

Fixes: b1906cea00b0 ("wifi: mm81x: add mm81x Wi-Fi HaLow driver")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/net/wireless/morsemicro/mm81x/mac.c | 37 ++++++++++++---------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/morsemicro/mm81x/mac.c b/drivers/net/wireless/morsemicro/mm81x/mac.c
index cd0bb4d21..3310fd626 100644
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
@@ -1615,26 +1617,29 @@ static u64 mm81x_mac_ops_prepare_multicast(struct ieee80211_hw *hw,
 	struct mm81x *mors = hw->priv;
 	struct mm81x_mcast_filter *filter;
 	struct netdev_hw_addr *addr;
-	u16 addr_count = netdev_hw_addr_list_count(mc_list);
-	u16 len = sizeof(*filter) + addr_count * sizeof(filter->addr_list[0]);
+	int addr_count = netdev_hw_addr_list_count(mc_list);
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

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

