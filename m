Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.38.203.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398185;
	b=PKKM1uXDfX+aMlXxofv9cdKkOnRB0itk1QLOn0IeZHQO44FLCNU4lRr/fIHMtRRZ/Qv5
	 yHDi4Vb97pHqpF+zr38lzMXUW7QSZEbvws2YOYoUzvmf9To0sHdxBua/8pe7atQLP04gQ
	 40hrBRk4aLVUuw3L2xuuE/RcFkmxRnB6618jlk+QKKduzAzw4Jx+WELtUCDDPHYrkXNR7
	 ER+R8G8B5VHK5RZnSsHA7VQyP60KWoc4i5HOh4AFmQCQGb8zeipnfZaDaHV51t8eis+Jm
	 X5de9e5Rl6+/O6C2ChDZm4M+5WTUU12j3e1WFtdfwiUGiZrRMUxFZI7GrrvmycZ0aYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398185;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=9aIQ9LPTZBCYdi4zbvnPMtW+74zB6l3gig8i5iIugAU=;
	b=vROhZD57r0Xei5ty7LmQATJ8TBZ6boxOOje27mxipgEu2hmeNdPz4vpkHXrPOITLJXuL
	 GUHH6+e3wMiRi+yBZGvOeL6RokKzlYA+Y/RGBJBzUWzQl6No6wPsrX9OqtKtuuEsQzMQ7
	 B8RvCNX7ENVmBT7mUQP6Yl6UqAa3opDXe5qT7+622gclNwkwfPby6uTML8HCUiAwjDebC
	 LEIpVSH1zzLpP72qMYKZQ1+3i/SC5ndbimGOSSju7kN7UBCnb2G3OdJC0xZ3XeknFGVXo
	 z7qA415s9x3Um52QlBmpl9jtKNGzZLMbTnQncjzZ1/11+LyhcHOm8MFE557H+/sl0ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=KcHEDv+y;
	arc=none smtp.remote-ip=173.38.203.51
Received: from aer-iport-1.cisco.com (aer-iport-1.cisco.com [173.38.203.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9427606A685;
	Fri,  4 Dec 2026 15:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9427606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=KcHEDv+y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5300; q=dns/txt;
  s=iport01; t=1796398185; x=1797607785;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=9aIQ9LPTZBCYdi4zbvnPMtW+74zB6l3gig8i5iIugAU=;
  b=KcHEDv+yjkQ0aqXYJlu8T1GWXdHGUrQvS/nJ9u6DTIvVN5Pti+bE1PyG
   a+Kbg9eot2LhSfTawvrBqGO0s+Q6PcwCjTdOrO6wltzA57MZfQmWWFr5p
   ZxRj/V7cvogwHythCCM6LuY+EwOPMaiz9XoK+X27Hs+j9B+UQ2XDj1VTV
   dNwGOAd1zuZcuAn4e2Aze0Dsm6XICkQO6/toN50T1cdu47rmcWwqoSPAP
   R4gXRzAePQOugwhPoG4aTa9Ox9KribYfyPRfYzeBDlcn+UtGrLzmiozGo
   NKfASfbyvPWBTuA+996NL2kgZG9Q3htJO4riuL88vmUYP1Xosy4Lwl/Ge
   A==;
X-CSE-ConnectionGUID: ZWvrEvVpRVO+Uk24F4lkVg==
X-CSE-MsgGUID: 8sf/rGFRT6u9uZmAW2Tj8A==
X-IPAS-Result: =?us-ascii?q?A0AnAAA52xJr/85K/pBaHQEBAQEJARIBBQUBgXwIAQsBg?=
 =?us-ascii?q?laBVUNJhFmIG4c4giGeLYF+DwEBAQ9RBAEBhQUCjiQCJjQJDgECBAMCAwEBA?=
 =?us-ascii?q?QEBAQEBAQEBAQoBAQUBAQECAQcFgQ4ThlyQEwIBAyMECwFGECUCJgICRQEQB?=
 =?us-ascii?q?gESgwKCdQO5Bnp/M4EBhH7ZS4FoAQsUAYEKLgGFc4JuAYFyhAo7hEMnG4FJR?=
 =?us-ascii?q?IEVg2qBBQGDGYQAgmoEgxwSmgQJP4ECHANZLAFVEw0KCwcFY1IzAyAKCxISG?=
 =?us-ascii?q?BUCFB0SDwQWMh1wDCcSKRcvWBsGBYEccxQEE4ESgQNbgSsmXQEhgQZOgSgCB?=
 =?us-ascii?q?oJLggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcIAxoFQAIfC?=
 =?us-ascii?q?AINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQsaBQc0GA1IESwUIwYPG?=
 =?us-ascii?q?QQ9AW4HlHqCLAJfEnsJCyVaLQEYaDCWXkmOSKERhC2BaaARM5dqkwmZCCOjb?=
 =?us-ascii?q?ANNhGuBaDyBWTMaCBsVgyJTGQ+OLgsLkx0BvAQnMj0BAQcCBw4DC4FokBGBb?=
 =?us-ascii?q?wEB?=
IronPort-Data: A9a23:UTGEKqK6nAipkekrFE+RLZQlxSXFcZb7ZxGr2PjKsXjdYENSgj1Rz
 WsZCD2BOP6DMDageNp3ao6/8xtUu5LcxoMxSAcd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnc0
 T/Oi5eHYgH8gWYoajt8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN1cM18sEJMm4txJJiJz9
 qZEBmwJbS6M0rfeLLKTEoGAh+wqIdOuOMYUvWttiGmES/0nWpvEBa7N4Le03h9p2pwIR6uCI
 ZVFL2A3MnwsYDUXUrsTIIk3gOazhnr/WzZZs1mS46Ew5gA/ySQvjOa3aoSFIbRmQ+0FhUjfv
 E3oxVinH0AHBtm29mC58CKF07qncSTTHdh6+KeD3vJjnlCW7mAaFhATUVy1vb+/h1LWc8lTJ
 WQa/S8vpqg/6gquQ7HVQBy8pHOBtDYTXN1fF+B84waIooLZ7xucD3oJUhZCZcYguctwQiYlv
 neJmMnsHhRsvaeTRHbb8a2bxRuxJCIcBWwPfykJSU0C+daLiIg1ggjCUZVlHbK5g8PdHSz2x
 XaBrEAWn7wZgMgK/7+28VDOn3SnoZ2hZgo04BjHG2Go9AV0YKa7aIGyr1vW9/BNKMCeVFbpl
 H4Jh8ST8sgQApyX0i+AWuMAGPeu/fntDdHHqVdiBdwlsj+q4XPmJd0W6zBlL0AvOcEBEdP0X
 HLuVcpqzMc7FBOXgWVfOupd1+xCIXDcKOnY
IronPort-HdrOrdr: A9a23:8kuvNKyGcL9hLvM68JnZKrPw2r1zdoMgy1knxilNoNJuA6ilfq
 eV/cjztCWbtN9/YhwdcLy7UpVoBEmsl6KdgrN/AV7dZmnbUQKTRekI0WKh+UyCJ8SUzIJgPM
 lbAs1DIey1IFRkgcP9+QWiV/Qt0LC8gdmVrNab4ntzQQRtcq16qz14BAGSD1FsSGB9dPwE/e
 Knl616jgvlX2gLZcKmAXRAde3Cq9rX0K/CW3c9dmYaAM3kt0LT1FY8eCLopSsjbw==
X-Talos-CUID: =?us-ascii?q?9a23=3ATHZm22uf4Q6P6sfXnaUPQb2z6IsXTWPH4WnuO3W?=
 =?us-ascii?q?GLiVUS+fJZwOU+51rxp8=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3AefuqlQ1gDj0jQp3XXCglwLMWmTUjs7+gT1oiv68?=
 =?us-ascii?q?65dTVKB51EgjHsDbna9py?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="64622683"
Received: from aer-l-core-05.cisco.com ([144.254.74.206])
  by aer-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 15:29:38 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-05.cisco.com (Postfix) with ESMTPS id C975718000230;
	Fri,  4 Dec 2026 15:29:34 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Fri, 04 Dec 2026 07:29:22 -0800
Subject: [PATCH net-next v6 2/7] enic: serialize V2 VF mailbox requests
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-b4-enic-sriov-v2-vf-receive-control-v6-2-ca38950bbe07@cisco.com>
References: <20261204-b4-enic-sriov-v2-vf-receive-control-v6-0-ca38950bbe07@cisco.com>
In-Reply-To: <20261204-b4-enic-sriov-v2-vf-receive-control-v6-0-ca38950bbe07@cisco.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Satish Kharat <satishkh@cisco.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398167; l=5435;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=6G2X43eDlY14g8jMZqe4/lyNfcEdVR21wjLdchaVMtg=;
 b=diCrTQ5ra3j4QjrdFehFh/Dvv14kzYRNMJRf3F3ulbLjbghPZpifwaffy3oLDfZd0v7q7Q9va
 lt8ktR2jHgcA+DYR5r+e3HFSDQ/Mh0b9jsx+7gFWfWipuJLqwcoHWiT
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: aer-l-core-05.cisco.com

The VF has one expected-reply slot and one completion. Prepare for the
additional VF configuration requests introduced later in this series
by serializing the request lifetime with a VF-only mutex.

Hold the mutex from before the reply slot is armed until the caller
consumes the reply, timeout or send error. Recheck registration after
taking the mutex. The sender already clears an armed reply on send
failure. Unsolicited PF notifications and acknowledgments retain their
separate paths.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic.h      |  8 ++---
 drivers/net/ethernet/cisco/enic/enic_mbox.c | 49 +++++++++++++++++++++++++++--
 2 files changed, 50 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/cisco/enic/enic.h b/drivers/net/ethernet/cisco/enic/enic.h
index a4f9f58c1adf..2ea2d22373b6 100644
--- a/drivers/net/ethernet/cisco/enic/enic.h
+++ b/drivers/net/ethernet/cisco/enic/enic.h
@@ -338,12 +338,12 @@ struct enic {
 	/* MBOX protocol state — mbox_lock serializes admin WQ sends */
 	struct mutex mbox_lock;
 	u64 mbox_msg_num;
-	/* MBOX request-reply state.  Existing request callers allow only one
-	 * request in flight.  The state lock arbitrates reply acceptance against
-	 * timeout invalidation, while mbox_comp publishes the accepted result to
-	 * the requester.
+	/* The VF request mutex serializes ownership of the reply slot.
+	 * The state lock arbitrates reply acceptance against timeout, and
+	 * mbox_comp publishes the accepted result to the requester.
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

