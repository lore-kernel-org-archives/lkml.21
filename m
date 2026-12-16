Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452318;
	b=46kJ4f7Ubr4vAmEnhTu2FHu04Rzh8SOPhOPZLPEVgmMIpRhPYuKl9mFWz/F1MYfUOMpm
	 A7rdVeB3WATkpDlSxOMmYaLmAW4GL59/WzvvNZDMzqoNa0AV+MdmBHKU2vDGQQhvr54iB
	 BrbcM7YA2mvjOvAaZidJNhMoCZtfV8te7S4cSgovikJETlIQpOyUwSr9uAT870BT+ypBN
	 hJVBX+cYtLF893ujSMjyVGTYqAsj+1srcTjXKVUtbnK+VfDKFARXxUd1+tbDWKu4A67aP
	 kp44VfT/OwqkZWpfr1jGSjbUN11E3N+MdvQvpVhzesbXP41AFhL1AcDSi1UJ1hgvXKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452318;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=S/QOf0C+6DcCJVxKbMLsbOPbTVGGRgIv/6JJUdC+G/0=;
	b=lnqqJNlsE84OepZQTwDp5gfLUzirLSvqyyVqyso7kmphlSJW5Ne7PFH7d1+J44W/ynRH
	 v2q0jywk9CfK9VLAFcvSmsX9oJoAhWdEz0xNhCS+VZ4XFuKJ54PGbt2yAQnRgqPoqIZ44
	 TN//fxlokwzmKrbSgXdO1wv2olI/Qef+quy/omkIgOtV8o7qwv3zNk5ifjwUd4mVxWIzP
	 A5kgB+OucTUTLtvZu3CI2e4R78lK8QU2w/x4awYMlu4+2gSOGEqVsB7g7vdzlyo/9JS0q
	 0gYP0uFVdCa2ay62uO76hn/lEGYQ4HT91W4KqQs/FbPpRFRX+EMiRZxbXsClBRyDCVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=FBBopRct;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="oeuT/4VB";
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A87606A68A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A87606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=FBBopRct;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oeuT/4VB
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 2D6411300189
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:18:28 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:18:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452306; x=1797455906; bh=S/
	QOf0C+6DcCJVxKbMLsbOPbTVGGRgIv/6JJUdC+G/0=; b=FBBopRctR3DD8vCASi
	ZxdwM8qU6oHV6QKE4GU5jSAwK9iJByAlHERFelK0JBA3FylK8Rb6ydCCmvHYc2L3
	+LBL04PsFZ1RqiHe2/JHFgm8ZVQaKf4eAMdSp+qmY9pbSHj1nfmeYszhPYP6U50n
	uWCMjrSflwSacJKBipq89mh56RsSVsdhAMuZW9nA6AEhsrw0JTqWRALyzTPD+100
	xqJAp+h3l1Uwv+0cx8dxivPb4cqbg7F9TJMZMhtnIx5hvYZsF/QZz0dzFP2Sg5bb
	zFcKOQs6mjsbMUhCTobX/vTgWYB1I+qjIl0ip+YgHoJVfT6evaD5u+oa288eNw9m
	Edmw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452306; x=1797455906; bh=S/QOf0C+6DcCJVxKbMLsbOPbTVGG
	RgIv/6JJUdC+G/0=; b=oeuT/4VBHwIQUuPa3ZX5reijAQVyKiKb953wn0jBaRYz
	PGWcZ4GDL44Nl9J9eB+1hhec2Qh50EfyfTvlY1YswbHpZogMk8fpknIdXl5P9HH4
	rv6gycQeqstOAeQc14f1U/DsIn4jbXqQLEGAilpiDO2Js93XZvyy0kOlFRtaOZFx
	IVfMkHVPDpBdNybSPdFOS5v0CVYYE/COUtEuZtmhTtku0eh2VK5t1S80OB0hBS06
	0X2zpZJ965KKw4J5w7wy0dvvkFHj4QL2WsFxSUFZGFDhYiyd7HfN51RWHtKeuDXv
	RJc1RZrUGHGZxsovVbeve0RagUbcQ2x3qtv1PiBPVQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452306; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:ixbg8hHnznV4voWbAbdcnbdMz3LTMwUdkU5S/0GKyMoEZaH
	gWDKE5qTqH/184EX4F3z/WC0IrA9wNQg/Ewos8z4ZW4XkaXFh7wSqSK+xqzDGEp4
	PrlWbX7Ew4w8B4na3WM90BDEoM+23oLe3f3ApTcnapF7PccuPfE+p0UTZpYCTxT9
	Pjm99A1Du3Jnkr+x3D9XqHKLm6ebWA1k7LE5n8R56LeNyS4/mN+9gAEYERT+EkRv
	puysVQuwSfC9Ih/OdHSO4eimWwBXctsAIS0LHV9NoI6WG1/S/4nQKJg3dT49kStp
	eCEqrAPfcqDiIu/76i4ov1I30PmWiue+AF7MzZg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:79/F7YGGHWW7TzaiuuwCx8C7HxvCno61mXUiH36psJQ=:FHCbzMQZgwAawBxr/phMWHvZZ0CywIc1T8gYbY1r87I=;
X-ME-Sender: <xms:EvIia43gMjJM5qAAXyGQ9QdINUgr-otFd4tVonvZsqep5GAclv48lA>
    <xme:EvIia94d8zhd5KiN6QUfaqRb-ZJd2DpLoyq-30sFhSCr8CxTy4WpDNQ-bHw06_chn
    wxUT0qsHD4n-3lVEcMKZzF8CSQh3q-ElW-19aEws4i6YnE8j1cAUz4>
X-ME-Proxy-Cause: dmFkZTFEsgX/pAdjYc54xQIpwocDhhejJOEECio+OIpaEQzgOECyqsVw6YNqL2iaduT7d2
    3ohhCSAxuaZ/H1tSPPwYv88qIBZtOTWiYtjuiDn4v2eUsIFA/KR3PznOou+tlRyksnfFKM
    yII/z83oNaTqJLIHIA668AG7BWmZ5JcHOWwhdzAkkrFwvexIbirUT6TDdQXSCXlcl3QqPY
    1NIxB0SgveDRTac1SxQjXYDJdJcD2slZRk3HQPFNY5qEfhodu5lKefdnx8byl+5JvIKHKR
    Iy5+TthTzw0svF56TKVemV10hw0HdvB7jxODiA5CXrWCyhwF6zEDmftzW1zcrOcV1mM3ja
    jwIH8MXbucXiUWvxFDD3lULi0izXkS2kN0+MPR5D/9TJmxpO5NJn8FDaVOfGD1OEBZ5VJ0
    qwSpOLHYMEHDeAUeGRl+z3OAkEaD2U3mVLz82SGFop+1KN+4AEWADH7C89fvaWZQym9v7P
    uWLhSZNm3MrgKRJA3KtYWQHrcDN3V4yBr5rsSDcIDrimWa2BL/OvOm87/EgKvDIfYkvBiL
    IK22DMvZeCJ0+N79+3XoO6wPDkaqdBxG9dlBKFe/1bD9qyH96Z/X3yO88mkmSG23wU6VK5
    VNEe7Kch98D2DAvdqBvEl7wxSTIg4kMBqypyYME+s3lNjYwiNawPYrN/7zIw
X-ME-Proxy: <xmx:EvIia6fKP1UJ8q-k0sEM6i5pNPcfDF3q1zE-YUsDgXhphQNHPv9u7w>
    <xmx:EvIia-SyfJJaxg8_lRMviT8-gdoZ_e13IQbsC4ZQuurjabmMbPsCLw>
    <xmx:EvIia7Ze232gsdrgND5ptevGVclZL3U3TFZKd30AOkAd5KQoGz_w-g>
    <xmx:EvIia5fSr18cCBrgvPP3FNdZ6uck42iR-zv_L4ZyPrtpKGtN8IR70A>
    <xmx:EvIia6VdJenftaAEOBgVLQ084EBSAGlc-Hcke09Lva9IO8ZIICXYYuBW>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 656A0B6006E; Wed, 16 Dec 2026 15:18:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AEbrjoHZBCtJ
Date: Wed, 16 Dec 2026 15:18:06 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Karol Wachowski" <karol.wachowski@linux.intel.com>,
 "Andrzej Kacprowski" <andrzej.kacprowski@linux.intel.com>,
 "Dawid Osuchowski" <dawid.osuchowski@linux.intel.com>
Cc: "Alexander Mikhalitsyn" <alex@amutable.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Message-Id: <20261215-b4-ivpu-kuid-v1-1-5171ee0e741b@bacik.io>
Subject: [PATCH] accel/ivpu: store the user id as a kuid_t
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

ivpu_user_limits_get() stores the raw value of a kuid_t in a uid_t, and
takes 0 for root.  If somebody makes kuid_t bigger, that cuts it off, and
other users could get the limits of root.

Use kuid_t and its helpers instead.  No functional change.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 drivers/accel/ivpu/ivpu_drv.c | 16 ++++++++--------
 drivers/accel/ivpu/ivpu_drv.h |  2 +-
 drivers/accel/ivpu/ivpu_job.c |  2 +-
 3 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
index 247ed6b2ff62a..f1bab656841a0 100644
--- a/drivers/accel/ivpu/ivpu_drv.c
+++ b/drivers/accel/ivpu/ivpu_drv.c
@@ -109,7 +109,7 @@ static int ivpu_ip_gen_init(struct ivpu_device *vdev)
 	return 0;
 }
 
-static struct ivpu_user_limits *ivpu_user_limits_alloc(struct ivpu_device *vdev, uid_t uid)
+static struct ivpu_user_limits *ivpu_user_limits_alloc(struct ivpu_device *vdev, kuid_t uid)
 {
 	struct ivpu_user_limits *limits;
 
@@ -123,7 +123,7 @@ static struct ivpu_user_limits *ivpu_user_limits_alloc(struct ivpu_device *vdev,
 	limits->uid = uid;
 
 	/* Allow root user to allocate all contexts */
-	if (uid == 0) {
+	if (uid_eq(uid, GLOBAL_ROOT_UID)) {
 		limits->max_ctx_count = ivpu_get_context_count(vdev);
 		limits->max_db_count = ivpu_get_doorbell_count(vdev);
 	} else {
@@ -131,7 +131,7 @@ static struct ivpu_user_limits *ivpu_user_limits_alloc(struct ivpu_device *vdev,
 		limits->max_db_count = ivpu_get_doorbell_count(vdev) / 2;
 	}
 
-	hash_add(vdev->user_limits, &limits->hash_node, uid);
+	hash_add(vdev->user_limits, &limits->hash_node, __kuid_val(uid));
 
 	return limits;
 }
@@ -139,15 +139,15 @@ static struct ivpu_user_limits *ivpu_user_limits_alloc(struct ivpu_device *vdev,
 static struct ivpu_user_limits *ivpu_user_limits_get(struct ivpu_device *vdev)
 {
 	struct ivpu_user_limits *limits;
-	uid_t uid = current_uid().val;
+	kuid_t uid = current_uid();
 
 	guard(mutex)(&vdev->user_limits_lock);
 
-	hash_for_each_possible(vdev->user_limits, limits, hash_node, uid) {
-		if (limits->uid == uid) {
+	hash_for_each_possible(vdev->user_limits, limits, hash_node, __kuid_val(uid)) {
+		if (uid_eq(limits->uid, uid)) {
 			if (kref_read(&limits->ref) >= limits->max_ctx_count) {
-				ivpu_dbg(vdev, IOCTL, "User %u exceeded max ctx count %u\n", uid,
-					 limits->max_ctx_count);
+				ivpu_dbg(vdev, IOCTL, "User %u exceeded max ctx count %u\n",
+					 from_kuid(&init_user_ns, uid), limits->max_ctx_count);
 				return ERR_PTR(-EMFILE);
 			}
 
diff --git a/drivers/accel/ivpu/ivpu_drv.h b/drivers/accel/ivpu/ivpu_drv.h
index a713f3645bfd1..d3b7f5ee6d51b 100644
--- a/drivers/accel/ivpu/ivpu_drv.h
+++ b/drivers/accel/ivpu/ivpu_drv.h
@@ -131,7 +131,7 @@ struct ivpu_user_limits {
 	struct kref ref;
 	u32 max_ctx_count;
 	u32 max_db_count;
-	u32 uid;
+	kuid_t uid;
 	atomic_t db_count;
 };
 
diff --git a/drivers/accel/ivpu/ivpu_job.c b/drivers/accel/ivpu/ivpu_job.c
index 3d1ba1aa7eeae..033ad13124571 100644
--- a/drivers/accel/ivpu/ivpu_job.c
+++ b/drivers/accel/ivpu/ivpu_job.c
@@ -219,7 +219,7 @@ static int ivpu_register_db(struct ivpu_file_priv *file_priv, struct ivpu_cmdq *
 
 	if (atomic_inc_return(&limits->db_count) > limits->max_db_count) {
 		ivpu_dbg(vdev, IOCTL, "Maximum number of %u doorbells for uid %u reached\n",
-			 limits->max_db_count, limits->uid);
+			 limits->max_db_count, from_kuid(&init_user_ns, limits->uid));
 		ret = -EBUSY;
 		goto err_dec_db_count;
 	}
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-b4-ivpu-kuid-e67f2cf6b1d7
