Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047133;
	b=mn6c3GVGh92O22R4Yv0HFGU/mLdy5z7rHlkM/x3QcSIIkUQ2RAgf1WYl+exg7iGwB+U5
	 kPQxlCnV6IG/9U8nRPHVvk0FsmuXyd+recsuCutpxY/ZFb4NBIEfygGNGSxUj3iEocOrn
	 +1MBSb6ILhgFPa5fxn35oFSp6YL6szv8utiUf63bGiNmIXvAEjZgxdKVBgwPuatA0aiwG
	 DdFgH/FpwpdRjtwVF9rYKD/kAm+TBEIucgwie/Y1Ipz5YJljpxTFj3dHgjelk4dFNpLfQ
	 UlhCOS4x2syQmp/i2V4+dHBFd66jP9Ni6mTtVr3UvNrfKSY2Cd+8bETuU58xQWOdtpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047133;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=9w2pZKTchcJIygtwpNMncfyeDceRgvb7LmvuPn/3B0Y=;
	b=CHLUL76lAygb0cespnsGferJCBjmhizMe3Rgg4NmJNhL23WhA13ALklanmnaxtRE94GN
	 z/QNbMu2sKqJP5wQP0ccIttUy2rs7ejED4qhYnhQDPsCHR5uEe++v8bpK6F5wNhwDAzVK
	 MwJ3huygsAXfyqDiVZVJEaoJGB4A2oEYtrHfS9qhdDj5kFYH262W0GwIC+qA0OfVoir3C
	 9lY2p0fHMPxFd3TodY3izAkEENfYhqB0ZXIV0gYa+EzKvnCZFQ8J5cACQJx6sfYBiKIXv
	 V++AUzadCUztxrVqIWDM/MtxgKKtApOfw+pfDqDzC0QD2kbnDi3HgtJWy8IEctPzVug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=Pkai0Crx;
	arc=none smtp.remote-ip=173.37.86.78
Received: from rcdn-iport-7.cisco.com (rcdn-iport-7.cisco.com [173.37.86.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD0D606A31C;
	Mon, 30 Nov 2026 13:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD0D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=Pkai0Crx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=4861; q=dns/txt;
  s=iport01; t=1796047132; x=1797256732;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=9w2pZKTchcJIygtwpNMncfyeDceRgvb7LmvuPn/3B0Y=;
  b=Pkai0CrxdHZ8DA+kAqGpTseNtWJlQEYnAOzc/2zaBySSNfsqDyU5XWQx
   AwTfgxG3xFVDLimXwbGFx2v9NPY9Kpzxm7COA9Ac9zDXRMCCVSF6jwQvo
   4pBXn/7U8vc+aRLVW3DfqrYk7cpgoPyE9yqZMCLiPEPWr4lNJwtnGStS+
   mcThvVqfGB0sQikKaB5omlGy7RRpit3lT14YGvXeIv3jaq83ymjE+R1+z
   LLzDK+VIwZS94QTOEzKtOtNwFRlo+4IMMwfqKO2+FrfqfQrtYTMUFfvJL
   FUiRamCAXa+fUcryak+JZGaABv1B4Iymc8XnXAdb7cgUu4NpaIt8YgBZn
   A==;
X-CSE-ConnectionGUID: XwbrkfozTuaKMENVp1fIYw==
X-CSE-MsgGUID: 1BnWRjsERKSdBtsC4MT0hw==
X-IPAS-Result: =?us-ascii?q?A0AaAADBfw1r/47/Ja1aHAEBAQEBAQcBARIBAQQEAQGBf?=
 =?us-ascii?q?AcBAQsBglaBVUNJhFeIG4c4giGeLIF+DwEBAQ9RBAEBhQUCjiMCJjQJDgECB?=
 =?us-ascii?q?AMCAwEBAQEBAQEBAQEBAQoBAQUBAQECAQcFgQ4ThlyQEwIBAyMEUhAlAiYCA?=
 =?us-ascii?q?kUBEAYBEoMCgnUDuUZ6fzOBAYR+2UuBaAELFAGBCi4BhXOCbgGBcYQJO4RDJ?=
 =?us-ascii?q?xuBSUSBFYNqgQUBgxmEAIJqBIMcEpkGCT+BAhwDWSwBVRMNCgsHBWNSMwMgC?=
 =?us-ascii?q?gsSEhgVAhQdEg8EFjIdcAwnEikXL1gbBgWBHHMUBBOBEoEDW4ErJl0BIYEGT?=
 =?us-ascii?q?oEoAgaCS4IAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCAMaB?=
 =?us-ascii?q?UACHwgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC0MYDUgRLBQjBg8ZB?=
 =?us-ascii?q?D0BbgeUEoMcgQQLJSZhAYEAMJcnjV1roRGEK4FooBAzl2qTCZkII6NpUIRqg?=
 =?us-ascii?q?Wg8gVkzGggbFYMiUxkPji4LC5MdAb5eJjI9AQEHAgcOAwuBaJARgW0BAQ?=
IronPort-Data: A9a23:wTNaqqjPBMqHBxLi3916bBeIX161jhEKZh0ujC45NGQN5FlHY01je
 htvDDvSO6rcZDH8c4hxPY619kgOvZHVzt5iQVQ6/C43HnxjpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeAULOZ82QsaDxNsvnb8EoHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqUo5extAm9J5
 8AFIRMoQza9n7u44YOkH7wEasQLdKEHPasFsX1miDWcBvE8TNWbHuPB5MRT23E7gcUm8fT2P
 pVCL2EwKk6dPlsWZg1/5JEWxI9EglHkeiFZs1KWpYI84nPYy0p6172F3N/9J4HSG5QKwhvIz
 o7A1z3TBC4gNsey8xm+/liwncSTuB+jWJ1HQdVU8dYv2jV/3Fc7BBQIWF6TrfCnh0u6XNxDb
 UoZ5kIGsqk28EGuRPHyWBq3pHPCtRkZM/JdH/A/4ROA1oLX7hyfC2xCSSROAPQms9UzXhQp2
 0WPktevAiZg2JWWVHiU3rSZtzW/PW4SN2BqTSYCQREI/JrlrZ0/gwznSstlFui+jrXdATj6z
 jaLhDIzi7UakYgA0KDT1VTGhS+845vEVAg44i3JUW+/qAB0foioY8qv81ezxfBNMIqUUHGfs
 3Ue3cuT9uYDCdeKjiPlfQkWNKui6/DANHjXhkRiWsF8sT+s4HWkO4tX5VmSOXtUDyrNQhexC
 Ge7hO+bzMU70KeCBUOvX7+MNg==
IronPort-HdrOrdr: A9a23:EILif67O/XmEWwl03APXwD7XdLJyesId70hD6qm+c20wTiX+ra
 GTdZUguyMc5wx9ZJhNo7q90ey7MBHhHP1OjrX5Q43DYOCOggLBR72Kr7GSoAEIcBeTygcy79
 YET4FOTPD9ElR+i9/3+02bH8ZI+qj/zImYwcrT0HtpSxhncOVb7wl/AhuGCUEefnghOXNALu
 v62uN34xy9ZH8QcsO3QlMBX+TFupn3saiOW29/O/bigzP+9w9BL9XBYmOl4is=
X-Talos-CUID: 9a23:pTM2x2MvmDaXGe5DaDZt7k0aHdIZb3T+6Vr2HVfhB0dYV+jA
X-Talos-MUID: =?us-ascii?q?9a23=3App97Xw1fzMvZw9/elpqHBlo3ZDUjuo6oN3oPirg?=
 =?us-ascii?q?8mPKIHzBrEGu4sGy3Xdpy?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,242,1787011200"; 
   d="scan'208";a="550697458"
Received: from rcdn-l-core-05.cisco.com ([173.37.255.142])
  by rcdn-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Nov 2026 13:58:45 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-05.cisco.com (Postfix) with ESMTPS id DD470180007F9;
	Mon, 30 Nov 2026 13:58:44 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Mon, 30 Nov 2026 05:58:27 -0800
Subject: [PATCH net-next v4 2/6] enic: serialize V2 VF mailbox requests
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
Message-Id: <20261130-b4-enic-sriov-v2-vf-receive-control-v4-2-5858d5a9ecb1@cisco.com>
References: <20261130-b4-enic-sriov-v2-vf-receive-control-v4-0-5858d5a9ecb1@cisco.com>
In-Reply-To: <20261130-b4-enic-sriov-v2-vf-receive-control-v4-0-5858d5a9ecb1@cisco.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Satish Kharat <satishkh@cisco.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796047122; l=4988;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=dm2zMu0EbM/izbMrtz/fhjOC+EHaJz2ZMFWhesPlQ5c=;
 b=0issn1DbTgyFowVftVzBxlMeplbg8hgexy6vJIoLjKcLmD5lXJ/gCNBEUFH7wcITZ5gJh5Mc5
 b4bninyD8qsARGzkcP0JTA9JMPV8cfAmXi6LyYx0qSwecqPWG/a/hBm
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: rcdn-l-core-05.cisco.com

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

