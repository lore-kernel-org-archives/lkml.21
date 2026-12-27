Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798349010;
	b=mrf/1y3brbOLRIPZEVZ2vqUnE+T9y0gIHHPvS+Bh6JhLxklooJzwlk4V1Rsa7EGAtdUh
	 10vlQ//54vqDgE72o/nCsuW+01VxGrVyPfUch81KPe6FvoqkPdP2cj0fhICuuRNxg7CTN
	 bJAsC59PPf8994smVNyRoxLwbGpozKkIgvFZdZ5Nglj//H94uIDvQtf77DS0O2alTHlnk
	 YPOnBrGP+6sCKQw6VxPCDWIJ0fAaGxZjisYhM8NxufDJBH5eI561jT0jX1jjZPbwFnZSy
	 LgjZcr6pjzKKKj9sZgO+ypTG/7GiHloHEchUgcUs/engfRMOC4m8eQZWoK6WBQOpHbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798349010;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zvk7ARpejQElWOvfosufimRKOHea+JpOMAhJqqIICIo=;
	b=WkXWO9+pzUi9O7M3qaRdDaybumqm3Tffe+26wxr8V4qVRTcjTXlNc9T98UTsqwoReIu7
	 IBxA5cCdiRBjC4142d24AaH8m1fwAULN+1InqkNbx9McjqAmQ3JLpnK2li1M5vwFW3njm
	 1AupDDdPH/q6ZyBChNaRgA95rrUbepvFn1FVLF1c44aKiN4iapL63zY31RvWXc4PPNeeu
	 jLuSseW5wd+mbadqmSYG0BEDnCyDyiRi36bp8FDDR6xM2IqYdT9s08quScPKQUBwB1doX
	 Fv//3VtR3OQOc/Jzs2bweWq08RqPP/1MKv/xFpF1Sn+FA2R8tfafZRw75bh7yQ6mEFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktdxOdkC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0CE606A31A;
	Sun, 27 Dec 2026 05:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktdxOdkC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798349010;
	b=VS2gpsexb/htRDY4k8WdGn3pCNZYShGjhu5nLLeNPNh1rl1ntxJ0YlBxi17nAPbxnTec
	 YbChsGdUEP28x21dkEiwi4z/Ugowv9DtIVt/HxZD3WGdBir8f9wagStgSKRLA2n12gQOn
	 s4XSoaP/UimxHNq/zGYh2yvbOJ5sM4YAznMB2SSsPwmMVyi4EV7nljswTzx6M+DHQoEBZ
	 7WNTXuk57WqEc8yz4+zkc+BerJcstXGBUytBBqpQKf/vJapGZsrEgeKkNsnYJR3UIM6dg
	 cyWrcu0ftNP/rvkjWaguAkbr8WA221+sV4M70q+I8i/viJ+Iih3b9oTvQJxaLLMIp6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798349010;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zvk7ARpejQElWOvfosufimRKOHea+JpOMAhJqqIICIo=;
	b=iJatptyZmYhjV9EnpmzMOsNSMEYRjQZtWwK2LMSuXB00w6MYzVmkGie4G5sw2g26DGn3
	 Yir8zbPbkqi8gtxA8m1ZECjkk/S4BCQqELdwkf1+AvqXVH4yEoYmv0OUbrgpJd/6DnM9J
	 4ez7Fh3jbfiMEK1+5M+1SZ/FFxzHV84N2mFcxR9wuKq8Qbd6982eKsAQiDfy5w4EZ9AjE
	 NGUkPn8gax2Ly/lD4n1ZWQ5EF05Ny/9yavfkLIQFHKsRdmGWj9NS9ekSnHpvVfefEyUJL
	 vqy0KnLyfaGShfe1nAE+GYXvT52HeL4Lfw6eej7GNexYf3kxlCvQZNRVx0x+Y2b7dRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F10A1F000D9;
	Sun, 27 Dec 2026 05:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798349010;
	bh=Zvk7ARpejQElWOvfosufimRKOHea+JpOMAhJqqIICIo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ktdxOdkC722D7fV24Ts63nMKH7GUJmTdHHPU94awyCTpVITGjl0HtxNNDr2QDAEH7
	 VN9+vR/ERSI8FGz7psOsuHFbKodJCGxOT6CTsHzBpleWnlS2H6YFGja8JQdsR0UzFF
	 KvkKq7Lr6iLX01CjtyhHxjsHQjWeD/N+yr/0C217c79j5N5W1Vw+a2BbI/diidsoZU
	 mBASjWYrVQG4wqNO1im2pRqzH4tTpQgu5zQxSuhHf/sezq80FzVC5pr+wQUW2xIiZs
	 WFvDk4tEDq14guK9kcOCwXb6poby10FaDM+96ZvYaOFZnplo0gFIeGaKx9/q6A/nnu
	 x/7gsimssjP3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E411857F90;
	Sun, 27 Dec 2026 05:23:28 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 23:23:29 -0600
Subject: [PATCH ath-next] wifi: ath12k: fix a NULL ar in set_key when a
 restart fails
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
Message-Id: <20261226-b4-ath12k-set-key-null-ar-v1-1-70b1d97c5a06@gmail.com>
X-B4-Tracking: v=1; b=H4sIANCgMGsC/yWMwQ6CMBAFf4Xs2U3oSoj4K8ZDWZ+yQqppi8EQ/
 t2qx8lkZqWEaEh0rFaKeFmyRyjgdhXp4MMNbJfCJLW0TqTlvmGfBycjJ2Qe8eYwTxP7yM2h03q
 vnUI9lf4ZcbXl9z5RaThgyXT+mzT3d2j+rmnbPmFh7p+HAAAA
X-Change-ID: 20261226-b4-ath12k-set-key-null-ar-489c03c9ceca
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jose Ignacio Tornos Martinez <jtornosm@redhat.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798349008; l=4007;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=jznLBl2CwVABbI81BH+FZlttQQ7L8t5I951IaYxkuOw=;
 b=rnzqcsr/mxoXenluvXfxk0eBOkYTGONJkN1RtV5AZ2cCWZBgMB2mzehkN8JR8epVMTRgu8CpB
 ZSvcf6AzL/EBSlqhZaB7loIleiMVATglMWvz15qb/hWDGmXvoC6qcRF
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

When the firmware crashes a second time while mac80211 restarts the
hardware after the first crash, ath12k_mac_vdev_create() fails with
-ESHUTDOWN and sets arvif->ar to NULL. ath12k_mac_op_sta_state() warns
about that, skips the link and returns 0, so mac80211 goes on and
installs the keys of the stations again. For a pairwise key,
ath12k_mac_op_set_key() passes arvif->ar on without a check:

  Unable to handle kernel read from unreadable memory at virtual
  address 0000000000000000
  Workqueue: events_freezable ieee80211_restart_work [mac80211]
  pc : ath12k_mac_op_set_key+0x58/0x328 [ath12k]
  lr : drv_set_key+0x8c/0x120 [mac80211]
  Call trace:
   ath12k_mac_op_set_key
   ieee80211_iter_keys_rcu
   ieee80211_reenable_keys
   ieee80211_reconfig
   ieee80211_restart_work

The commit below replaced a lookup of ar that had this check. The path
for group keys still tests arvif->is_created.

Refuse to set a pairwise key on a link that has no ar, and skip such a
link of an MLO station. No key is lost: the restart that follows the
second crash installs it again.

Tested on an access point with an IPQ9574 and three QCN9274 (ath12k from
backports 7.2), by crashing the firmware of the 5 GHz radio again within
10 ms of the restart request, with one WPA2 client. Without this patch
the one run that got there ended in the oops above. With it, 4 of 4 such
runs went through the new check and the radio was back after the next
restart, with the client in the 3 runs where that was read. MLO stations
were not tested. On ath-next this is compile-tested only.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: 25e18b9d6b4b ("wifi: ath12k: modify ath12k_mac_op_set_key() for MLO")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
This is the oops that I mentioned below the patch "wifi: ath12k: fix a
NULL peer table lookup during firmware recovery" [1]. The two patches
do not depend on each other.

The tested modules had both of them, and the series "wifi: ath11k,
ath12k: reconnect the stations of an AP after a restart" [2], which
makes the client come back with a new key.

A second crash can also hit the restart earlier, in
ath12k_mac_op_start(). mac80211 then gives up ("Hardware became
unavailable during restart") and the radio stays down. That happened in
one more run and is not addressed here.

[1] https://lore.kernel.org/r/20261226-b4-ath12k-peer-table-recovery-v1-1-a4594ae44415@gmail.com
[2] https://lore.kernel.org/r/20261226-b4-ath-recovery-reconnect-ap-clients-v1-0-4873737b2b2b@gmail.com
---
 drivers/net/wireless/ath/ath12k/mac.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..e8cdadcf28423 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -6465,6 +6465,10 @@ int ath12k_mac_op_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 					 */
 					continue;
 
+				/* no vdev, see below */
+				if (!arvif->ar)
+					continue;
+
 				ret = ath12k_mac_set_key(arvif->ar, cmd, arvif,
 							 arsta, key);
 				if (ret)
@@ -6479,6 +6483,13 @@ int ath12k_mac_op_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 		if (WARN_ON(!arvif))
 			return -EINVAL;
 
+		/* The vdev could not be created again: the firmware crashed
+		 * once more during the restart. There is no peer to set a key
+		 * for, and the next restart sets it.
+		 */
+		if (!arvif->ar)
+			return cmd == SET_KEY ? -ENOLINK : 0;
+
 		ret = ath12k_mac_set_key(arvif->ar, cmd, arvif, arsta, key);
 		if (ret)
 			return ret;

---
base-commit: 6c17058df51333bde765894cdb421862187d8c9d
change-id: 20261226-b4-ath12k-set-key-null-ar-489c03c9ceca

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>


