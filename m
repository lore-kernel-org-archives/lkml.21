Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798046529;
	b=1m8BM68p6AC4+Ab3+IAkaKDlVbQLy4MscRGb8BVfB99RwAWandcpRW9uKC4Afhr/zCN9
	 ao6BLMSgVT/4o0UA730e4S8Albo98ZvTIZXBYu4Wo2xCI7CVn7AQb2/Q7elgRC/A2ZwaT
	 eX+5sG7EawvCmeNPFHbtMYWGI4s2uJeAgv+vFgRNlPKRlJuxk7GE6fx64gE84FGEGGzNX
	 DfOchs7cQsz2sfKjp5zG8Z1Q9NcxwhLApvqDcZX7cyHWm8Ign1UCuhpwYLjRcHKBdRfmC
	 hcSd2exUGiwh1RH2SK085dikLrliDYhTo1TKs1ANm1CpvS39JP9vkJDikMIsbTDod5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046529;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PC49YYwGa4VQtFQRWlpakDmu3XkmxiU124UoU6NPuxc=;
	b=i6P6nnTGQlzXQApaf0++weRGyp0KoNWHWVHqCljL/LKlhaEFdyVXozgLC3wI7u9KfFyj
	 F52BsfN3tXI+AdjkPWC1q9BtmKenANotmTCdwivmcBpMd9/O7rQulKNpt67min+96cJyp
	 fmNM+jPHmQIa9CDPiR384l8ef5H62ejvnfEd9FLBMSVeCJZdUmanbh50T2JkhKy4HHNpS
	 C5pFRl4Tp72A5L8R6lBq5mgRxMPQSEDqijirVGdtZ2yANNjwUiO+8Cq1rUhC5XbU7GEwF
	 B9RCftG6AumdFPsgl5SusW9r1xIusokFENevX6hsjf9YUkiPhmUvDMBnWDw0rGmGOZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gei/i1zZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10EF606A31A;
	Wed, 23 Dec 2026 17:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gei/i1zZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798046528;
	b=PkIkoPvpIEZGg8AGTFd1QYUuBu+DwQZ8S3DaFfitlOtHz+UetQjXfaVFyVnZxqjXJFyh
	 /0QXOX2fjuMKqiHhBK3by4szSsGdSeEgiu9zSaqoYIVuM1ioagqf4loNmkLT/EaPIV4Qp
	 yrFQsTnqx3hC4FOK/rVsGExnB5+WKuM8g8RvMzP+YtZUENEH4OoQ3JyTwJie8asTdfkwB
	 kn6C9eEGMsoEKah4TWewjWIXIYe3rY+A+zJyfzQZ7PdH8GIxZJVdCNbTGN+ll4OQPY4eo
	 liG48iVUQ08k/vke7UtIfnJ9dyZAO75/Sr3lfocA0BJkOX0D7Ob7nSbQbO0WEm/dpug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798046528;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PC49YYwGa4VQtFQRWlpakDmu3XkmxiU124UoU6NPuxc=;
	b=Ku8uMZK5qOzVgiyOu+l3SkETaJwPTQgITweTnEV3YiwQs+FrYVU/BsNOrsJq63UpfCHh
	 fLZ8c5JnIPWKBGh1Yl8eovp1VjLbYeajT1rTn8LqqvBnmykxx6f6g0rKikimIEaNF4JCT
	 eooeTgKVISZ871gwSKSIXNFM4OygWCvyqxFlZauLTGmR20M7WADLpvNE1gVEU9/96wvke
	 ORDx5/3139emej9J4cWFAieE0N+m/548VoX2jr/lE58e3icTR13n6Dblu33bJa4q8FU2m
	 FIrfzHJctkUxCCBESIsePs1zszrf2wwJiu32lwd6Spv1No6jZRdtpSgmjBu/Y5eL3Dg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA1DB1F000D9;
	Wed, 23 Dec 2026 17:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046528;
	bh=PC49YYwGa4VQtFQRWlpakDmu3XkmxiU124UoU6NPuxc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gei/i1zZ+AVeKiEjwBexaKJUsAglPPk44FOhhWMIGyJK12SNVVaz9GJ2y7YSDtNRM
	 gRUK9Ux5OjW+VsS0BYHexZQX1csLoeHe+C/pk4DuMyM2Wv/WcnU4RJxDObIqoS26Hx
	 tZdpIjnQtWZY4kJztT253ISBf4m5x0z0Bm1NjX1rb+CLFu62XTUc2d5yI9F3A1Djwl
	 oqgqf9oPGQeXI5Erhv+2og0XIyGJ1XRf+W2C8WJsJQg1Uweut+djjN79mfj/RtNX5W
	 xHSWHTaXq/ANhFPqE+7M4q+tCDof1RCpcfP946SnuUYFksWxOj+jG52sC5nq7gluaQ
	 cfrBi6rBK7jRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 161D957091;
	Wed, 23 Dec 2026 17:22:07 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 11:22:07 -0600
Subject: [PATCH mt76] wifi: mt76: mt7915: report lost frames of a station
 to mac80211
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
Message-Id: <20261223-b4-mt7915-report-lost-frames-v1-1-22fe48c6b5d9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAD4DLGsC/yXMQQrCMBCF4auUWTtgRm2MVykukjrRiG3KTFqE0
 rsbdfk/eN8KypJY4dKsILwkTXmsYXYN9A8/3hnTrTbQnlpDdMBwxKFYZ04oPGUp+MpaMIofWNF
 bE8yZHEfroBKTcEzvH99BvbVw/a86hyf35SvDtn0AHsxPvIYAAAA=
X-Change-ID: 20261223-b4-mt7915-report-lost-frames-a71b1829ef79
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798046526; l=5773;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=P29Hm1W3GUpW2HkY56O2//fi8DOjPryH4xljDTyTVfY=;
 b=3zCrqLGHhqfDnrbGEgp6+LUUPz9xtliHUoEEt9THwpBN9+FFtKimAiJUP6jo6xzOz8ZDiZ7gg
 Y5cQ2vSFNyxAZ0WzWuovODXSn9nG3Yacn3ONKJfemBsTpSLKrgB4CQ7
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

A station that leaves without a deauthentication, as when it roams to an
AP of another make or walks out of range, stays associated on mt7915
until hostapd's inactivity timer ends, five minutes by default. All that
time the AP sends to it at the lowest rates, each frame with all its
retries.

mac80211 has a check for this: after 50 lost frames in a row, and a second
without an ACK, it tells hostapd, which drops the station ("disconnected
due to excessive missing ACKs"). On mt7915 it does not see the data
frames. The driver gets the result of each MPDU in the TX free event, but
only adds it to its own counters. mt7603 and mt7615 report it with
ieee80211_tx_status_noskb().

Do the same from the TX free event: one status for each station in the
event, with an ACK if any of its MPDUs was acknowledged. A failed
aggregate then counts as one lost frame and not as many.

mac80211 leaves sleeping stations out of the check, but it does not know
which stations sleep on mt7915: the firmware buffers for them and tells
only the driver. So do not report what a sleeping station did not
acknowledge.

With WED the driver does not see the result of the offloaded frames, so
nothing changes there.

Tested on an OpenWrt One (MT7981, WED off) with Linux 6.18 and mt76
2026-10-28 as in OpenWrt, with stations that roam to another AP without a
deauthentication. They are now dropped 5 to 16 seconds after they came,
on 2.4 GHz and on 5 GHz. Before, they stayed for five minutes. No station
that was present was dropped. No station slept while it lost frames during
the test, so the check for sleeping stations has not been exercised. On
this tree the patch is compile-tested only.

This patch and message were written with Claude, an AI coding assistant.

Fixes: e57b7901469f ("mt76: add mac80211 driver for MT7915 PCIe-based chipsets")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
mt7996 has the same gap: its TX free handler counts the failed MPDUs and
does not report them, and the firmware's power-save state does not reach
mac80211 (https://github.com/openwrt/mt76/issues/1196). I have no such
hardware to test on, so this patch leaves it alone.
---
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c | 47 ++++++++++++++++++++++---
 1 file changed, 42 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
index e9b1704d12897..89c02b0f977b9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
@@ -866,6 +866,30 @@ mt7915_mac_tx_free_done(struct mt7915_dev *dev,
 	}
 }
 
+/* mac80211 tells hostapd to drop a station that has gone away once enough
+ * frames in a row were lost. Feed it one status per station and event. It
+ * does not know which stations sleep (the firmware buffers for them), so
+ * leave out what a sleeping station did not acknowledge.
+ */
+static void
+mt7915_mac_report_ack(struct mt7915_dev *dev, struct ieee80211_sta *sta,
+		      struct mt76_wcid *wcid, bool acked)
+{
+	struct ieee80211_tx_info info = {};
+
+	if (!acked && test_bit(MT_WCID_FLAG_PS, &wcid->flags))
+		return;
+
+	info.status.rates[0].idx = -1;
+	if (acked)
+		info.flags |= IEEE80211_TX_STAT_ACK;
+
+	spin_lock_bh(&dev->mt76.rx_lock);
+	ieee80211_tx_status_noskb(mt76_phy_hw(&dev->mt76, wcid->phy_idx), sta,
+				  &info);
+	spin_unlock_bh(&dev->mt76.rx_lock);
+}
+
 static void
 mt7915_mac_tx_free(struct mt7915_dev *dev, void *data, int len)
 {
@@ -876,6 +900,7 @@ mt7915_mac_tx_free(struct mt7915_dev *dev, void *data, int len)
 	struct ieee80211_sta *sta = NULL;
 	struct mt76_wcid *wcid = NULL;
 	LIST_HEAD(free_list);
+	bool acked = false, lost = false;
 	void *end = data + len;
 	bool v3, wake = false;
 	u16 total, count = 0;
@@ -903,6 +928,11 @@ mt7915_mac_tx_free(struct mt7915_dev *dev, void *data, int len)
 			struct mt7915_sta *msta;
 			u16 idx;
 
+			if (sta && (acked || lost))
+				mt7915_mac_report_ack(dev, sta, wcid, acked);
+			acked = false;
+			lost = false;
+
 			idx = FIELD_GET(MT_TX_FREE_WLAN_ID, info);
 			wcid = mt76_wcid_ptr(dev, idx);
 			sta = wcid_to_sta(wcid);
@@ -915,18 +945,22 @@ mt7915_mac_tx_free(struct mt7915_dev *dev, void *data, int len)
 		}
 
 		if (!mtk_wed_device_active(&mdev->mmio.wed) && wcid) {
-			u32 tx_retries = 0, tx_failed = 0, count;
+			u32 tx_retries = 0, tx_failed = 0, count, stat;
 
 			if (v3 && (info & MT_TX_FREE_MPDU_HEADER_V3)) {
 				count = FIELD_GET(MT_TX_FREE_COUNT_V3, info);
+				stat = FIELD_GET(MT_TX_FREE_STAT_V3, info);
 				tx_retries = count ? count - 1 : 0;
-				tx_failed = tx_retries +
-					!!FIELD_GET(MT_TX_FREE_STAT_V3, info);
+				tx_failed = tx_retries + !!stat;
+				acked |= !stat;
+				lost |= !!stat;
 			} else if (!v3 && (info & MT_TX_FREE_MPDU_HEADER)) {
 				count = FIELD_GET(MT_TX_FREE_COUNT, info);
+				stat = FIELD_GET(MT_TX_FREE_STAT, info);
 				tx_retries = count ? count - 1 : 0;
-				tx_failed = tx_retries +
-					!!FIELD_GET(MT_TX_FREE_STAT, info);
+				tx_failed = tx_retries + !!stat;
+				acked |= !stat;
+				lost |= !!stat;
 			}
 			wcid->stats.tx_retries += tx_retries;
 			wcid->stats.tx_failed += tx_failed;
@@ -952,6 +986,9 @@ mt7915_mac_tx_free(struct mt7915_dev *dev, void *data, int len)
 		}
 	}
 
+	if (sta && (acked || lost))
+		mt7915_mac_report_ack(dev, sta, wcid, acked);
+
 	mt7915_mac_tx_free_done(dev, &free_list, wake);
 }
 

---
base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
change-id: 20261223-b4-mt7915-report-lost-frames-a71b1829ef79

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>


