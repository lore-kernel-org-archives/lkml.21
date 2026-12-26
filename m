Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310515;
	b=Et6DYx5v5nKR+2Cc2NJmeyEFLUptdD4h6s2az7+FpPRQji/3o6qfiElbrrDL0Cmr7Wzd
	 aJcgj6Nx+tms1iFuv/NfvzT/z93/xdg7wHrZJAIBgoJFlgoBG0R6XHhtwshN9f5zD1xlq
	 0XM+c1dYkOuEwVhlZPNPth88VuXpVYEMxcG9QV8XXYeFXJ4Y+fKr/lckhC1vd+RXwAZHp
	 nkQuLIbIXllWTGGvfe5SEkQ/XbT/Xzp1CgUOtN/XAul5Fwp92/nDYj1xdFyGWchMs0QqQ
	 FcmaPQSlndw9sGITd9NSOaXShVmpgOND8oIWq/yLT6ey4g9EU219hCOfDdvM1fElNyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310515;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tBSWU3OqTHnWxQiOQpZTtptPdLuylbDQMD3paX4g9ws=;
	b=uDl6rQq0FYI8AeiZCEhqxVoDsDjtA/G67WJLBjXmTr5BK29RiBEP6C3UHzHwn1Fs5G7b
	 3DKK+6t4xhhy660hBb+3wPrxrOdAgsnzIu7fCBOk7aJl9b+qIwRlBBoJDNXRLW7JlDBeb
	 hKa1d38JAY2e8Shgnoq0GSUZbh+Y+cJT5+9GLi6e+HyMj0uTA6jgjlDrPXsI/wh631Hgf
	 wBAz+sdBPqt5FBcSkOSFRbsC5a9gQctlRbU9MjGpn52+j/gWK3oDF5CycGAx+0qErHRL+
	 y1Ou6SYp5VBoDhO+rB+IaYpHobLSoFtpyPOygDQQA98f4BB/voYgcLesr21/DfZXksA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DE7rjU8h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5248606A31A;
	Sat, 26 Dec 2026 18:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DE7rjU8h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798310515;
	b=xM71AbmVmbg8d75eq0y5GW7aKSMmvugbuuYvTF1V5DzGxAeMOCxpbkplgvqJfS0JHCEo
	 1oXuDqMlJ6T6Mm1Wn3G+5IdDGH9ECmNcU9g94RDKpy6hKI+yAiECSAqLEOHLElSkVMaaT
	 Pf0uaVhe7tCNL83tNyFysEZCSFW26uESLCsN/Cjqyy+FtCgFtdupg/3PpDjqdquuUlxZ6
	 7p1snxEtfnZvj6fnccocbWx95ah6ybUCb08F+s3qcyS7VL3im05d1YYZPfr9RZql1+f/+
	 29c56vbUM4SSdPQjLWnHFWuxscVCFEZfSfQBgAIExkIzmlMaBjxG+I/fPDrlJ55P9Qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798310515;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tBSWU3OqTHnWxQiOQpZTtptPdLuylbDQMD3paX4g9ws=;
	b=P5+1OF8XcV5Fnzg6AWKktekRGHTWG5WGJZVj5GWpfdb6A+2/Yv+aHzqM6mNfu4BTnC9h
	 I0zzYDae82luUBR4oZazjOYIwusYH6rbZx7MVEwog2H2ERN5rOZJQhXVYqO1LYC1AwhsC
	 C7e8dqGtiL45YO/v9KaL5hHOnBGIhasof9nRTKBlGM+6vO+eRo0t1RYQSN9J2wJMKrr+q
	 18qfevvCfrfAizsSly+CHMalVzuriZw31CMkTrlI3SqTNqj8F8MUi1/5KgiFmPIGOlX9r
	 G/NIg37jVRM7d/gEA/phi+A2VRJaNwFEG+izEWHZQqqUpbRpMYYO8G2knHXWZy+4Y6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E74401F000D9;
	Sat, 26 Dec 2026 18:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310515;
	bh=tBSWU3OqTHnWxQiOQpZTtptPdLuylbDQMD3paX4g9ws=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DE7rjU8hTy/DfwDSzjtHFjk3ma//9Sq7d5usfWvudG/eUejbNwzbTGgkemZKGCFps
	 2Z/VFh/ApSph/seEnjc2FqJNZ2hmxopKiem/ExEy1i0rBuaHL+FWMwm2JXaoxio6km
	 +j+X6CzTH2Ed7rqJQbdbbRYnwNM2+FLvbQBNRUAq4GnBZBXpVYusJGc4+ArvedWwpi
	 3dpFRbHzpkDeR8vf7AvcvxYXLrNPmFB0sqruQ9Zf0nsP+WSSwlqIP7m6eKXHyjC7gR
	 acxXQDuy9ZQQme3O8iSwC9fM+wki8ArfoOUveeCxOsdchpERahqWUbZ/eNXK+eDpHu
	 DFr+B01L7a0kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5AD4B57DEA;
	Sat, 26 Dec 2026 18:41:54 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 12:41:54 -0600
Subject: [PATCH ath-next] wifi: ath12k: fix a NULL peer table lookup during
 firmware recovery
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
Message-Id: <20261226-b4-ath12k-peer-table-recovery-v1-1-a4594ae44415@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHEKMGsC/yXMUQ6CMBCE4auQfXYTW0HUqxAf2jJI1RSyLQRCu
 LtVH/9M5tsoQjwi3YqNBLOPfgg51KEg15vwAPs2N+mjPiutK7Ylm9Qr/eIREE7GvsECN8yQldt
 Lfao61OZqS8rGKOj88vMbyj8OWBLd/0uc7BMufXna9w/M1RDniwAAAA==
X-Change-ID: 20261225-b4-ath12k-peer-table-recovery-d8735fe7a9b4
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jose Ignacio Tornos Martinez <jtornosm@redhat.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798310514; l=6191;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=DE2aONu5piEdTsn/fSFbGqHz3DvxmH+lkLtleeSzwKI=;
 b=Dzks8YJH83Fw+7DWmDEarjE1GCoKXe/9rW/vdZ2Qa77Lj1xkIzhyBM9FSGs1aRMtPbZAf4uWh
 9DiJhjBlYDbBMirdBpcKSHI4x6cdguETQHWtABkwTxKjj4i8Bik/9zZ
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

When the firmware of a radio crashes, ath12k_core_reconfigure_on_crash()
runs ath12k_dp_cmn_device_deinit(), which frees the address table of the
link peers and sets dp->rhead_peer_addr to NULL. ath12k_dp_setup() makes
a new table once the firmware is up again. In between, mac80211 still
has its stations, so a request for station info looks a peer up in the
NULL table:

  Unable to handle kernel read from unreadable memory at virtual
  address 0000000000000000
  Comm: hostapd
  pc : ath12k_dp_link_peer_find_by_addr+0x28/0x374 [ath12k]
  Call trace:
   ath12k_dp_link_peer_find_by_addr
   ath12k_dp_link_peer_get_sta_rate_info_stats
   ath12k_mac_op_sta_statistics
   sta_set_sinfo

An access point with a station on the crashed radio hits this with
nothing but hostapd running.

Return no peer when there is no table, as ath11k_peer_find_by_addr()
does. That alone leaves a use after free, because the table is freed
without dp_lock, which the lookups hold: take the pointer away under
dp_lock before the table is freed, and set the new one under it. For
the same reason initialize dp_lock only once, when the dp object is
allocated, and not again in every recovery.

Tested on an access point with an IPQ9574 and three QCN9274 (ath12k from
backports 7.2), with forced firmware crashes and one associated station.
Without this patch, 2 of 2 crashes ended in the oops above. With it, the
radio recovered from 7 of 7, each with about 2000 to 3000 station dumps
during the recovery. On ath-next this is compile-tested only.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: a88cf5f71adf ("wifi: ath12k: Add hash table for ath12k_dp_link_peer")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
This is separate from the "fixes to improve MLO station stability"
series, which guards other mac80211 callbacks during a recovery, and
from 70231dcd7822, which guards the destroy of the same table.

A second firmware crash during the recovery of the first one can still
oops in ath12k_mac_op_set_key(). That is another bug and not addressed
here.
---
 drivers/net/wireless/ath/ath12k/dp.c       |  3 ---
 drivers/net/wireless/ath/ath12k/dp_peer.c  | 27 +++++++++++++++++++++++----
 drivers/net/wireless/ath/ath12k/wifi7/dp.c |  6 ++++++
 3 files changed, 29 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index d49576d29da9a..2a6f900cd8284 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -1537,11 +1537,8 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 	spin_lock_init(&dp->reo_cmd_lock);
 	spin_lock_init(&dp->reo_rxq_flush_lock);
 
-	spin_lock_init(&dp->dp_lock);
 	INIT_LIST_HEAD(&dp->peers);
 
-	mutex_init(&dp->link_peer_rhash_tbl_lock);
-
 	dp->reo_cmd_cache_flush_count = 0;
 	dp->idle_link_rbm =
 			ath12k_hal_get_idle_link_rbm(&ab->hal, ab->device_id);
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
index e945e4fc7b596..0a0f25cfbc007 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.c
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.c
@@ -64,6 +64,10 @@ ath12k_dp_link_peer_find_by_addr(struct ath12k_dp *dp, const u8 *addr)
 {
 	lockdep_assert_held(&dp->dp_lock);
 
+	/* The table is gone while the device recovers from a firmware crash */
+	if (!dp->rhead_peer_addr)
+		return NULL;
+
 	return rhashtable_lookup_fast(dp->rhead_peer_addr, addr,
 				      dp->rhash_peer_addr_param);
 }
@@ -278,7 +282,9 @@ static int ath12k_dp_link_peer_rhash_addr_tbl_init(struct ath12k_dp *dp)
 		goto err_free;
 	}
 
+	spin_lock_bh(&dp->dp_lock);
 	dp->rhead_peer_addr = rhash_addr_tbl;
+	spin_unlock_bh(&dp->dp_lock);
 
 	return 0;
 
@@ -301,14 +307,21 @@ int ath12k_dp_link_peer_rhash_tbl_init(struct ath12k_dp *dp)
 
 void ath12k_dp_link_peer_rhash_tbl_destroy(struct ath12k_dp *dp)
 {
+	struct rhashtable *rhash_addr_tbl;
+
 	guard(mutex)(&dp->link_peer_rhash_tbl_lock);
 
-	if (!dp->rhead_peer_addr)
+	/* Lookups run under dp_lock: unpublish the table before freeing it */
+	spin_lock_bh(&dp->dp_lock);
+	rhash_addr_tbl = dp->rhead_peer_addr;
+	dp->rhead_peer_addr = NULL;
+	spin_unlock_bh(&dp->dp_lock);
+
+	if (!rhash_addr_tbl)
 		return;
 
-	rhashtable_destroy(dp->rhead_peer_addr);
-	kfree(dp->rhead_peer_addr);
-	dp->rhead_peer_addr = NULL;
+	rhashtable_destroy(rhash_addr_tbl);
+	kfree(rhash_addr_tbl);
 }
 
 static int ath12k_dp_link_peer_rhash_insert(struct ath12k_dp *dp,
@@ -318,6 +331,9 @@ static int ath12k_dp_link_peer_rhash_insert(struct ath12k_dp *dp,
 
 	lockdep_assert_held(&dp->dp_lock);
 
+	if (!dp->rhead_peer_addr)
+		return -ENODEV;
+
 	tmp = rhashtable_lookup_get_insert_fast(dp->rhead_peer_addr, &peer->rhash_addr,
 						dp->rhash_peer_addr_param);
 	if (!tmp)
@@ -335,6 +351,9 @@ static int ath12k_dp_link_peer_rhash_remove(struct ath12k_dp *dp,
 
 	lockdep_assert_held(&dp->dp_lock);
 
+	if (!dp->rhead_peer_addr)
+		return 0;
+
 	ret = rhashtable_remove_fast(dp->rhead_peer_addr, &peer->rhash_addr,
 				     dp->rhash_peer_addr_param);
 	if (ret && ret != -ENOENT)
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp.c b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
index fbdcb5bf05ab5..f8a6659921547 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
@@ -176,6 +176,12 @@ struct ath12k_dp *ath12k_wifi7_dp_device_alloc(struct ath12k_base *ab)
 	dp->ops = &ath12k_wifi7_dp_arch_ops;
 	dp->global_peer_id_supported = false;
 
+	/* Not in ath12k_dp_setup(): that runs again in a firmware recovery,
+	 * when the locks can be in use.
+	 */
+	spin_lock_init(&dp->dp_lock);
+	mutex_init(&dp->link_peer_rhash_tbl_lock);
+
 	return dp;
 }
 

---
base-commit: 6c17058df51333bde765894cdb421862187d8c9d
change-id: 20261225-b4-ath12k-peer-table-recovery-d8735fe7a9b4

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>


