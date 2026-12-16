Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404932;
	b=bjP66EsGBZ3bmUPcSGTU9tykXqv64KONJjUm+7nl+mxQ8EXBlYKW4ffG1+YxbhnpNIOg
	 KYCByej9YT+a1bHFHy2ZlLzor2dAduWdEkvFOSIs/HdHDHKOh4kn/rpd4H9AAXnNzVzHE
	 yN97kp/UHbrHh3lz15zUumEIh0z0XyzI2cp5TKfeYypRBvFxyHRwzIHSSmZobUZS4GS9i
	 R0fVrzMSWFTPV1vgZMrxEyE0kcd9m+77ObNJ9JW7biZvX6balg+1jVv1cFw/W4EbnUi6g
	 CX6dr+UoMlrIinbk6KvGgE7AB7WWhzrqG/59UkV8/SHTUUhHRsv4o82LISswBzT+UOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404932;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zoaddTZDFtrVwNkvGqSYL0rvY9/N/fYY3w81GEtdrX0=;
	b=ummNJXzdZcLjWv/GEFFQ1Bzzl+fEaDjl4844hA6T0DOblzxx8R2WiMKloZ+l8kC3CDoA
	 GQOxaAjQvdF2h8owqFeTWdlcMhQZX/eoExXX1WuPIijyTklyWpe2rxEf6XlrlErtZWgQk
	 HlsWeqHMKjHC0i4LzAXN8Y2M3jM1P5chrRs+Bq2n+bOJzJjkE32ghISrLIG+ZXj4nhD6O
	 jw2JeZGvIZgIZ/y746iaDyQMjbqrG1SUbzxk1pGZu6GfMqw2WuiuTvXMO7WJdhv2fQZyY
	 n0wvQXTefy+6EMoydOnPBiF0k37E8gUIDanJrDC+NrUU5K8ZQkb5KL3bsiVXB8cCc5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TYXCk6o7;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D276B606A31D;
	Wed, 16 Dec 2026 07:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D276B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TYXCk6o7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zo
	addTZDFtrVwNkvGqSYL0rvY9/N/fYY3w81GEtdrX0=; b=TYXCk6o7/fcDzMNfR6
	kGkFyyikjR8u2leOyA9e/F/NbgGoTpC1sLoygJQThlYlo7BAhGaM/OKq6Pb+4ekP
	byDq+xKXM7lj9Gddcta2OHsYddES3X1eksKIEOAPH83FZEpD0ue2j9qitqDIktFj
	xXx2/Jd29JKg2SRgJe5kEDbdY=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgD3vy_pOCJrqeOpLQ--.4067S2;
	Wed, 16 Dec 2026 15:08:26 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Dan Callaghan <dan.callaghan@morsemicro.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arien Judge <arien.judge@morsemicro.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] wifi: mm81x: fix multicast filter count truncation and allocation overflow
Date: Wed, 16 Dec 2026 15:08:24 +0800
Message-ID: <20261216070824.401610-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <b74nn45ognuit5sczufuvme3awd7wzcuq6fzpcef4wi2sw53bs@uvtanfhqhenc>
References: <b74nn45ognuit5sczufuvme3awd7wzcuq6fzpcef4wi2sw53bs@uvtanfhqhenc>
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
X-CM-TRANSID:PSgvCgD3vy_pOCJrqeOpLQ--.4067S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr43KF4xKF1xurW8Cr17ZFb_yoWrAF1UpF
	42k34Utrs7Jr48JwsxGa1akr1Fqa1DAFyagFWxK3sY9Fn0qrsxCanrWrWYqa97Xrs7X34U
	XryjgFnxAFsIq3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jeD73UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Qur+2siOOtS0wAA3t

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

Keep addr_count as unsigned int, cap MCAST_FILTER_COUNT_MAX at U8_MAX,
clamp out-of-range counts to 0 before allocating with struct_size(), and
populate addr_list only when addr_count is non-zero.

Compile-tested only on x86_64 with CONFIG_MM81X=m.

Fixes: b1906cea00b0 ("wifi: mm81x: add mm81x Wi-Fi HaLow driver")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v2 -> v3:
- Store addr_count as unsigned int instead of signed int and drop the
  unnecessary addr_count < 0 check (Lachlan Hodges).
- Drop the redundant filter->count = 0 assignment after kzalloc()
  (Lachlan Hodges).
- Merge the overflow and normal kzalloc() paths into a single allocation
  and only iterate mc_list when addr_count > 0 (Lachlan Hodges).

v1 -> v2:
- Reorder local variable declarations in mm81x_mac_ops_prepare_multicast()
  in reverse xmas tree order (Lachlan Hodges).
- Trim commit message testing note as requested (Lachlan Hodges).

v2: https://lore.kernel.org/r/20261214044023.209167-1-zihengw03@163.com
v1: https://lore.kernel.org/r/20261130103245.1383760-1-zihengw03@163.com
 drivers/net/wireless/morsemicro/mm81x/mac.c | 26 ++++++++++++---------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/morsemicro/mm81x/mac.c b/drivers/net/wireless/morsemicro/mm81x/mac.c
index cd0bb4d21..859f3c942 100644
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
+#define MCAST_FILTER_COUNT_MAX min_t(unsigned int, 1024 / sizeof(__le32), U8_MAX)
 
 /* Calculate average RSSI for Rx status */
 #define CALC_AVG_RSSI(_avg, _sample) ((((_avg) * 9 + (_sample)) / 10))
@@ -1612,23 +1614,25 @@ static void mm81x_mac_ops_bss_info_changed(struct ieee80211_hw *hw,
 static u64 mm81x_mac_ops_prepare_multicast(struct ieee80211_hw *hw,
 					   struct netdev_hw_addr_list *mc_list)
 {
-	struct mm81x *mors = hw->priv;
+	unsigned int addr_count = netdev_hw_addr_list_count(mc_list);
 	struct mm81x_mcast_filter *filter;
+	struct mm81x *mors = hw->priv;
 	struct netdev_hw_addr *addr;
-	u16 addr_count = netdev_hw_addr_list_count(mc_list);
-	u16 len = sizeof(*filter) + addr_count * sizeof(filter->addr_list[0]);
+	size_t len;
 
+	if (addr_count > MCAST_FILTER_COUNT_MAX) {
+		dev_warn(mors->dev,
+			 "Multicast filtering disabled - too many groups (%u) > %u",
+			 addr_count, MCAST_FILTER_COUNT_MAX);
+		addr_count = 0;
+	}
+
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
+	if (addr_count) {
 		netdev_hw_addr_list_for_each(addr, mc_list) {
 			dev_dbg(mors->dev, "mcast whitelist (%d): %pM",
 				filter->count, addr->addr);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

