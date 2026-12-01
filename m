Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086678;
	b=qLFwK8ei4lkUtYxe+H8z2NcpHe8/w+1xLdaefIFn4u+7OJCkTnDltX3CF5sUEe387Ob6
	 /rdWwJV23UD1eunCBQQKLXbQtQX6FT9uwKLrGyfIuIJuoYsgdInmuygzDt67HvMpgiDr6
	 7VTdmQp+TGTD3V3Yj9m/WIx5k0beblAWwwVaC2Ud2JAz2jkoSo/CJYqyCOKivXzxU/LT3
	 +fS2m4r0mY3QWu5FA+HoYK/kA32vmJXdsYUXB4lHlWwyMC77+Ew0oz8jxVIhRLS3Jr3oE
	 y2uAvhO3eBYCbqf6LaljYQz28LYzKvLJdRQ5Am3y6omYqyGLEikzYSDzVfrNunYLv7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086678;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Outbound-Client-TLS:X-Outbound-SMTP-Client:
	 X-Outbound-Node;
	bh=9w2pZKTchcJIygtwpNMncfyeDceRgvb7LmvuPn/3B0Y=;
	b=AnTS/fg9IerDHkNxhsLSVgkveofgwXQoReZGciJIJ77OOyBHnaLmNUjeFaJDjzFIaqIO
	 EQLxkIKE5pzGizggDHyRp3236VY89bchsasCwCPew4UIqg+VFJZSYUccYShOO6IkrQoNY
	 0PJYo/oYrFsgJnkp4pb+c+0M3fzUXpXiUDCM/ZA5a6rwwudWL8G7Dwpz0LHOmnetJiu7l
	 YmFnMJph1SjG5ZN6SIu602ZXgqBG+7ewRsSUWTFRCCssxIjaSNNlvBgCDa59oayqJhQaF
	 6rP0M74yoeCSI9dItzTnNMIiNPb5Teq9cFjt6VfDVaFgNxt1lL8Nwa/5j89CZI1tFKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=h7YBIwVP;
	arc=none smtp.remote-ip=173.37.86.78
Received: from rcdn-iport-7.cisco.com (rcdn-iport-7.cisco.com [173.37.86.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E46606A332;
	Tue,  1 Dec 2026 00:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E46606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=h7YBIwVP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=4861; q=dns/txt;
  s=iport01; t=1796086677; x=1797296277;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=9w2pZKTchcJIygtwpNMncfyeDceRgvb7LmvuPn/3B0Y=;
  b=h7YBIwVP8abBOMsA7m91VUQ2464VJw5ZrPgmy4dzEZ1rlB/MBCOAXSGs
   K7zAkq4A33Aio6a8NBHcvzLI0Oj5r46F5X5bsIqa7RdaxIXA+Z+525/Y2
   XKHsN45HCwSJgFRmMZoRee03g4GH62wtI/Jys8XmQBocbh2kpO6kAngQF
   G+4dluEIfz6rR2fjSG1kLoN5AvhHPPj80u5CVX6ApjdA0F5kTk7KlD5EP
   RgTUsC4GhgHIPeX+zZgrZooFlNfjTQMshrykJ4iwFhTDMSRY3nEk1uC4X
   sdJ+0v8L65wcIoFvYs1yeLtDZRjWhUGxPtbID0rnNAf0PTP8LCVE+3JiD
   w==;
X-CSE-ConnectionGUID: lF0/WKARQEec1EJZFhjbHw==
X-CSE-MsgGUID: m2xz701jT2yIrOFlulzRVQ==
X-IPAS-Result: =?us-ascii?q?A0AaAAAHGw5r/4//Ja1aHAEBAQEBAQcBARIBAQQEAQGBf?=
 =?us-ascii?q?AcBAQsBglaBVUNJhFeIG4c4giGeLIF+DwEBAQ9RBAEBhQUCjiMCJjQJDgECB?=
 =?us-ascii?q?AMCAwEBAQEBAQEBAQEBAQoBAQUBAQECAQcFgQ4ThlyQEwIBAyMEUhAlAiYCA?=
 =?us-ascii?q?kUBEAYBEoMCgnUDuiR6fzOBAYR+2UuBaAELFAGBCi4BhXOCbgGBcYQJO4RDJ?=
 =?us-ascii?q?xuBSUSBFYNqgQUBgxmEAIJqBIMcEpkmCT+BAhwDWSwBVRMNCgsHBWNSMwMgC?=
 =?us-ascii?q?gsSEhgVAhQdEg8EFjIdcAwnEikXL1gbBgWBHHMUBBOBEoEDW4ErJl0BIYEGg?=
 =?us-ascii?q?XYCglGCAAIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZwgDGgVAA?=
 =?us-ascii?q?h8IAg0McjkQMBwkLwUXJjwbB4EMJx0bFw4CKAYVIQtuGA1IESwUIwYPGQQ9A?=
 =?us-ascii?q?W4HlDSDHoEECyUmYQGBADCWXkmNXWuhEYQrgWigEDOXapMJmQgjo2lQhGqBa?=
 =?us-ascii?q?DyBWTMaCBsVgyJTGQ+OLgsLkx0Bvx0mMj0BAQcCBw4DC4FokBGBbQEB?=
IronPort-Data: A9a23:r/GoNKy9Ql3FhjqhDgd6t+flxyrEfRIJ4+MujC+fZmUNrF6WrkUOx
 jEYDT2COKmLZ2Okctl/YIm+9kwE65SHy4dnHAtlr1hgHilAwSbn6Xt1DatR0we6dJCroJdPt
 p1GAjX4BJlqCCKa/lH9aOWJQUBUjcmgXqD7BPPPJhd/TAplTDZJoR94kobVuKYw6TSCK13L4
 4yaT/H3Ygf/hWctaTpMscpvlTs21BjMkGJA1rABTagjUG/2zxE9EJ8ZLKetGHr0KqE8NvK6X
 evK0Iai9Wrf+Ro3Yvv9+losWhRXKlJ6FVHmZkt+A8BOsDAbzsAB+vpT2M4nVKtio27hc+adZ
 zl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CCe5xWuTpfi/xlhJEUYZcon2c9NOExD/
 qU1CgIjbhKJp/3jldpXSsE07igiBNPgMIVavjRryivUSK54B5vCWK7No9Rf2V/chOgXQq2YP
 JVfM2cyKk2cOHWjOX9PYH46tPyhmnjkcz5YgFmUvqEwpWPUyWSd1ZCwbYKKJI3aGZo9ckCwo
 zjW7TuhWxMmbs2+0x2r9m+olNXxpHauMG4VPPjinhJwu3Wfz3IeDTUaXEW2pP2+hFL4Xd9DQ
 2QZ9jcrpLo/6GSoQ8P7Uhn+p2SL1jYcXMBVCMU55RuLx66S5ByWbkAHUzRIQN8rrsk7QXotz
 FDht9rvCSZir/6TRG6R+6m8qS60P24eLQcqfSYOQA0Ey8PurIE6klTESdMLOKq0iMDlXDL92
 TaHqAAgiLgJy80GzaO2+RbAmT3Ejp7EUgI4+C3JUW+/qAB0foioY8qv81ez0BpbBJySQl/Eu
 D0PnNKTqbhQS5qMjyeKBu4KGdlF+sq4DdEVunY3d7FJythn0yfLkVx4iN2mGHpUDw==
IronPort-HdrOrdr: A9a23:iaXe56iK+bK56gNhKNbKhgKTDnBQXvwji2hC6mlwRA09TyVXrb
 HLoB19737JYVcqNk3I9ursBEDtexnhHNtOkOss1NSZMzUOxlHJEGgK1+KLqAEIWReOldK1vp
 0NT0ERMqyUMbEDt7ec3CCIV/A93dKA7Kekwc3az3trUEVWTpsI1XYeNu5eeXcGPDWvwvECZe
 Oh2vY=
X-Talos-CUID: 9a23:zqXDdGB9j/ouohX6Ey1JrAkrOekfS1DQxy79AX2WCWRjaKLAHA==
X-Talos-MUID: 9a23:dZLdiwRfuMuFgOirRXTp3iFwa58x4Zj0GWEXtrsCps2WDxJJbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="550769847"
Received: from rcdn-l-core-06.cisco.com ([173.37.255.143])
  by rcdn-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 00:57:56 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-06.cisco.com (Postfix) with ESMTPS id C508F180004B4;
	Tue,  1 Dec 2026 00:57:55 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Mon, 30 Nov 2026 16:57:32 -0800
Subject: [PATCH net-next v5 2/6] enic: serialize V2 VF mailbox requests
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
Message-Id: <20261130-b4-enic-sriov-v2-vf-receive-control-v5-2-323229a0fd0b@cisco.com>
References: <20261130-b4-enic-sriov-v2-vf-receive-control-v5-0-323229a0fd0b@cisco.com>
In-Reply-To: <20261130-b4-enic-sriov-v2-vf-receive-control-v5-0-323229a0fd0b@cisco.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Satish Kharat <satishkh@cisco.com>, 
 Hyong Youb Kim <hyonkim@cisco.com>
X-Mailer: b4 0.15.2
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: rcdn-l-core-06.cisco.com

The VF stores one expected reply and uses one completion for mailbox
requests. If two VF control paths issue requests at the same time, the
second request can replace the reply state for the first.

Add a request mutex used only by the VF. Hold it from before a request is
armed until its reply or timeout has been consumed. Recheck registration
in the unregister path after taking the mutex. Clear pending state on
send failure so a later request cannot inherit it.

PF-side request processing is unchanged. Unsolicited PF notifications
and their acknowledgments bypass the VF request mutex.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic.h      |  1 +
 drivers/net/ethernet/cisco/enic/enic_mbox.c | 49 +++++++++++++++++++++++++++--
 2 files changed, 47 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/cisco/enic/enic.h b/drivers/net/ethernet/cisco/enic/enic.h
index a4f9f58c1adf..15f17019c076 100644
--- a/drivers/net/ethernet/cisco/enic/enic.h
+++ b/drivers/net/ethernet/cisco/enic/enic.h
@@ -344,6 +344,7 @@ struct enic {
 	 * the requester.
 	 */
 	struct completion mbox_comp;
+	struct mutex vf_mbox_request_lock; /* serializes VF request lifetimes */
 	spinlock_t mbox_state_lock;	/* protects expected reply state */
 	u64 mbox_expected_msg_num;
 	u8 mbox_expected_reply;
diff --git a/drivers/net/ethernet/cisco/enic/enic_mbox.c b/drivers/net/ethernet/cisco/enic/enic_mbox.c
index a1f8138d0bbd..d1b6f13c8002 100644
--- a/drivers/net/ethernet/cisco/enic/enic_mbox.c
+++ b/drivers/net/ethernet/cisco/enic/enic_mbox.c
@@ -226,6 +226,32 @@ static int enic_mbox_wait_reply(struct enic *enic, unsigned long timeout_ms)
 	return err;
 }
 
+static void enic_mbox_vf_request_start(struct enic *enic)
+{
+	mutex_lock(&enic->vf_mbox_request_lock);
+	reinit_completion(&enic->mbox_comp);
+	spin_lock_bh(&enic->mbox_state_lock);
+	enic->mbox_expected_msg_num = 0;
+	enic->mbox_expected_reply = 0;
+	spin_unlock_bh(&enic->mbox_state_lock);
+}
+
+static void enic_mbox_vf_request_abort(struct enic *enic)
+{
+	lockdep_assert_held(&enic->vf_mbox_request_lock);
+	spin_lock_bh(&enic->mbox_state_lock);
+	enic->mbox_expected_reply = 0;
+	enic->mbox_expected_msg_num = 0;
+	spin_unlock_bh(&enic->mbox_state_lock);
+	mutex_unlock(&enic->vf_mbox_request_lock);
+}
+
+static void enic_mbox_vf_request_finish(struct enic *enic)
+{
+	lockdep_assert_held(&enic->vf_mbox_request_lock);
+	mutex_unlock(&enic->vf_mbox_request_lock);
+}
+
 int enic_mbox_send_link_state(struct enic *enic, u16 vf_id, u32 link_state)
 {
 	struct enic_mbox_pf_link_state_notif_msg notif = {};
@@ -631,6 +657,7 @@ int enic_mbox_vf_capability_check(struct enic *enic)
 	u32 version;
 	int err;
 
+	enic_mbox_vf_request_start(enic);
 	WRITE_ONCE(enic->pf_cap_version, 0);
 	req.version = cpu_to_le32(ENIC_MBOX_CAP_VERSION_1);
 
@@ -638,11 +665,14 @@ int enic_mbox_vf_capability_check(struct enic *enic)
 					ENIC_MBOX_VF_CAPABILITY_REQUEST,
 					ENIC_MBOX_VF_CAPABILITY_REPLY,
 					&req, sizeof(req));
-	if (err)
+	if (err) {
+		enic_mbox_vf_request_abort(enic);
 		return err;
+	}
 
 	err = enic_mbox_wait_reply(enic, 3000);
 	version = READ_ONCE(enic->pf_cap_version);
+	enic_mbox_vf_request_finish(enic);
 	if (err) {
 		netdev_warn(enic->netdev,
 			    "MBOX: no capability reply from PF\n");
@@ -664,15 +694,19 @@ int enic_mbox_vf_register(struct enic *enic)
 	bool registered;
 	int err;
 
+	enic_mbox_vf_request_start(enic);
 	WRITE_ONCE(enic->vf_registered, false);
 
 	err = enic_mbox_vf_send_request(enic, ENIC_MBOX_VF_REGISTER_REQUEST,
 					ENIC_MBOX_VF_REGISTER_REPLY, NULL, 0);
-	if (err)
+	if (err) {
+		enic_mbox_vf_request_abort(enic);
 		return err;
+	}
 
 	err = enic_mbox_wait_reply(enic, 3000);
 	registered = READ_ONCE(enic->vf_registered);
+	enic_mbox_vf_request_finish(enic);
 	if (err) {
 		netdev_warn(enic->netdev,
 			    "MBOX: VF registration with PF timed out\n");
@@ -692,16 +726,24 @@ int enic_mbox_vf_unregister(struct enic *enic)
 
 	if (!READ_ONCE(enic->vf_registered))
 		return 0;
+	enic_mbox_vf_request_start(enic);
+	if (!READ_ONCE(enic->vf_registered)) {
+		enic_mbox_vf_request_finish(enic);
+		return 0;
+	}
 
 	err = enic_mbox_vf_send_request(enic,
 					ENIC_MBOX_VF_UNREGISTER_REQUEST,
 					ENIC_MBOX_VF_UNREGISTER_REPLY,
 					NULL, 0);
-	if (err)
+	if (err) {
+		enic_mbox_vf_request_abort(enic);
 		return err;
+	}
 
 	err = enic_mbox_wait_reply(enic, 3000);
 	registered = READ_ONCE(enic->vf_registered);
+	enic_mbox_vf_request_finish(enic);
 	if (err)
 		return err;
 	if (registered)
@@ -719,6 +761,7 @@ void enic_mbox_init(struct enic *enic)
 	 */
 	if (!reinit) {
 		mutex_init(&enic->mbox_lock);
+		mutex_init(&enic->vf_mbox_request_lock);
 		init_completion(&enic->mbox_comp);
 		spin_lock_init(&enic->mbox_state_lock);
 		enic->mbox_msg_num = 0;

-- 
2.43.0

