Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670987;
	b=eRTFSbNfMNTevm2Ddk1FYlEvJgb/87n4LiXOKRj+1SkYSCZx3FNy//wxUpZNKcUGbl2W
	 4W/gdQbSJA8jdTh++3ENsoG8RnU/PQova+XRpdYDJm2icGL43qRj446Mu8nPOVl91a55c
	 kHAWHAB+2bXk8QD8oPEbs7cnpZrBMBhwxqgkoP27//sBm2B8w+MS1F1vJIXN4YPP1c/GR
	 b9UeCIJp9JRKBtfhuVviL+K9rFuNl3qCwhOrLcX/kcdjpMq+Ex9qfN7nCtkO1rkbHPoOX
	 kQi+LPrYRy+UAAr/FIfkc+z/Is9Gck3MZjlGAMiDzBPEE2VX+JRbxAUegfcq+2IHRUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670987;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=i6QbFIA70R3vySgutoeUEp4HWIzxBbotNJV8Q1VOFIM=;
	b=qCDsbr61rjAcz40pih7pojcE2ETxeqbmjJSN2tpEpu2BekKYu6Xr7k6vTpbyPWkAjhDJ
	 /mUZgWKhhVr504CXDRzU+kwFm4tzkq52AIIfLGoBF1AR9/GYI6lbg3RqNcoxd49amde+/
	 dCzX54TnU2xVltP7QVe7bpf2+jaX2Z6SFFboFE6w07Fq4DBxplwnxwTsmhn8Jr3KqjKiQ
	 WZc40irS0dDdrTTQ3QjA13bbA4FuxixkeIRxoKFQ5Y0oIx4JsVVDp2ElVWqdxKPL+Vq5O
	 19g7R4MbekOcrzAzsPkKL6xquQ6xJMHfdOz2LYpnABB9wwiYdGieBiaPmm9Rw8PfJag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=FmrqOI9a;
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCE7606A31F;
	Wed, 30 Dec 2026 22:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=FmrqOI9a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798670986; x=1830206986;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=i6QbFIA70R3vySgutoeUEp4HWIzxBbotNJV8Q1VOFIM=;
  b=FmrqOI9aIbbdoQvfBHM3PtetfB56RZ8n6L5HUS9d+3tgTU+tSmfVrhaS
   jU5ovrtbzer4KxV8Rbpi6ZFtXuZ06ejuyJLS+iGJFPPg/f8nSvTJWZO9n
   yyx85bLuiguf+puq2xtWbO3FXAzy9yzM28ZZACyZMSaOBYgtO+FWnOPDx
   pnnsdbyBjGUffs5goBGKHR6C24NfmVjM4kgjX67N00/jthjBrKJFlBR3X
   qMazYzEsiXO1vaTfv7HRU4mu2cDuB1tvtr3HSLj9/en87KKSkLRkjIcYE
   nO2Oz1MXcWH8roOeBY/EmMeq7U1lf2Da6p8rebbB/lMbfp53nrlYu5M3C
   A==;
X-CSE-ConnectionGUID: 6GLwtNiST/y9DJbwqLOfig==
X-CSE-MsgGUID: e1/sUr2VSfaHD9BFwJlebw==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38203197"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 22:49:46 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:27553]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.171:2525] with esmtp (Farcaster)
 id 669a26e9-d406-4dd0-96cc-67736d300a7f; Wed, 30 Dec 2026 22:49:46 +0000 (UTC)
X-Farcaster-Flow-ID: 669a26e9-d406-4dd0-96cc-67736d300a7f
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 22:49:45 +0000
Received: from dev-dsk-wanjay-2c-d25651b4.us-west-2.amazon.com (172.19.198.4)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 22:49:45 +0000
From: Jay Wang <wanjay@amazon.com>
To: Johannes Berg <johannes@sipsolutions.net>,
	<linux-wireless@vger.kernel.org>
CC: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH wireless] wifi: mac80211: fix use-after-free when flushing NAN stations
Date: Wed, 30 Dec 2026 22:49:35 +0000
Message-ID: <20261230224935.21344-1-wanjay@amazon.com>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Destroying the NMI station of a NAN peer also destroys the NDI stations
of that peer, in __sta_info_destroy_part1(). Both kinds are on
local->sta_list, so when __sta_info_flush() walks the list for the NAN
device, an NDI station can be the next entry that
list_for_each_entry_safe() has saved, and it is freed under the loop:

  BUG: KASAN: slab-use-after-free in __sta_info_flush+0x5f5/0x770
  Read of size 8
   __sta_info_flush+0x5f5/0x770
   ieee80211_del_station+0x76/0xb0
   nl80211_del_station+0x46e/0x9c0
  Freed by:
   kfree+0x1d7/0x620
   __sta_info_destroy_part2+0x395/0x500
   sta_info_destroy_addr+0x7a/0x140
   __sta_info_destroy_part1+0x8c5/0x1900
   __sta_info_flush+0x371/0x770

Remove the NDI stations before walking the list for the NAN device.

Found by reading the code, then triggered on an unmodified kernel with
KASAN and mac80211_hwsim in QEMU. With this change the same sequence of
requests runs clean.

Fixes: 27e9b326b674 ("wifi: mac80211: support NAN stations")
Cc: stable@vger.kernel.org
Signed-off-by: Jay Wang <wanjay@amazon.com>
---
 net/mac80211/sta_info.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index 99d777b4930a..7176aba9a86b 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -1904,6 +1904,18 @@ int __sta_info_flush(struct ieee80211_sub_if_data *sdata, bool vlans,
 
 	sta_info_destroy_flush(local);
 
+	/*
+	 * Destroying an NMI station destroys its NDI stations too. They are on
+	 * the same list and could be the next entry of the loop below, so
+	 * remove them first.
+	 */
+	if (sdata->vif.type == NL80211_IFTYPE_NAN) {
+		list_for_each_entry_safe(sta, tmp, &local->sta_list, list) {
+			if (sta->sdata->vif.type == NL80211_IFTYPE_NAN_DATA)
+				WARN_ON(__sta_info_destroy(sta));
+		}
+	}
+
 	list_for_each_entry_safe(sta, tmp, &local->sta_list, list) {
 		if (sdata != sta->sdata &&
 		    (!vlans || sdata->bss != sta->sdata->bss))

base-commit: 8a4df7805a923c5064cfbd342a3a37816f262368
-- 
2.47.3

