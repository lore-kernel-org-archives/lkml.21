Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872280;
	b=06Rlal+96LTU3TYvqYp07TvJZmm5k0SZGe7LzpT0cdkFxrDGXoeisy5qjXbQFURknQIP
	 zUDXnzpD7mQ9DUXpcDITuiy5B5JaWrYWabV0DUm7YhBqgRp8nuc7jabEccBep8elOQdsB
	 KVL/9x0oSXNrRG9OTB3us8F8CdllO8WFTdT2ZY+LtYZRRR4N9rKF7xoJmnGKiXTEgYFxw
	 vhcY+lVZMGhy9d9GnZrmq9LyHqDfyD0qR3Z1M6FalMpLcLKRtXlTnv8uCnE3ExDXEe03X
	 rBVzPZwUizjYImzJCsZlhj2+uapIh0jMwkDuZi+PBR52af+0cZEXew36zrQMzRFO3gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N/0eBeOim3ERaVdOzBaO0B6gv6Wru7SKL+zNjHNuepY=;
	b=w63DjWgw6LU9KAAEhXrUWJdLQ8OpAhbsF68yoreLS2wd0eycc0P5IzsaxtXey/tAu6KH
	 NUcQeSzROUF7e5ifcjYlLelJiDOoL8zB3/EPjBbBDerLEx6pudruxg1C+w0mvVc4f9Js5
	 qc5SwkELYApo4/fxSPXa+qYijyPNVV+FlX4KOZDjvDrSSRWVIHwrMh1kDPsrihBSfcfp/
	 Dj4m6hyaBq73VPNbiBYJxMt7IpAOauAWBED4ORDkjNMe5t2ySyo43M/QFmjUYfZXt8TfR
	 5HcpKJVQL/uD0yUcjzhS1zEuJsT4gJROG4hXL8HzVfzvGssUaD5iXT6aTas3Bh1K8vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ILJ5dPAT;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B62606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B62606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ILJ5dPAT
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso15570315e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796872278; x=1797477078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/0eBeOim3ERaVdOzBaO0B6gv6Wru7SKL+zNjHNuepY=;
        b=ILJ5dPATapcRuv6i7f7VIZ2W20S9axoDOl9nFizEJuF1cKwtx93bbnReSJEsXTdaLX
         vSw6gXwQsWOhVV7rSxFoZAvFKR4439o01UBQH7UEgdGxPJacIopNeETyPuua+INreHgE
         1zYBnucK41emEhroL5m/4RU9wliFUdbOoQX/0wJq6qt7JyCipocXOc/wT7+oCmjKI9p/
         oR84FXNXK33wx3PU7IKRHgOcb8PoiyzrTu4m0wEP2DCJW4feRsMAjQgXsXL7VR1Ld0Fx
         EGvM1bt4L1z/u+4RWZubQOZqy+hStaBrQ7Oq1sKrV5tZzifhBVUdT+rS1lC5FBTjk7hZ
         PaNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872278; x=1797477078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/0eBeOim3ERaVdOzBaO0B6gv6Wru7SKL+zNjHNuepY=;
        b=sgFvVKwzngo2Xb259e3pmiMeTaVO44zf8bVWQiLIItOIUyBx/GeQ0jPYhKvt4VFH8Z
         F9vCqJBrZc13oTrdQtiWP1jOD9D0mYgUgB3sBhuuSPPjp0bZ3YIEme0tVrDPP7ExtuwY
         VCst2bgTfrUcc39EHqr+iYJwbo1j8vVgy8dMrMOX6nDXd9DTqhPuEeh+Ycq15SDJ/sxk
         oZQiyvwyb6ESyjvsqC4VlSUJmjwO9CcqGa0uOSlGyFYg+UhP36ZTNBjzMf8CJdB1uBMX
         s+JhJ9QU5uXhDr0xegv+IEyJue4jvMrkz7rnpLu/qC4w1cJWexoawCu564ki1qhjJ/JU
         zOQw==
X-Forwarded-Encrypted: i=1; AL+hErFdfFSYvoJ1dCHdkXo7T8rOfeYHQOPA8HlPN/+GNb0b0ZrYIIyISPM8b8a5EUCQnO/bbmIvGPfZKDj9H+U=@vger.kernel.org
X-Gm-Message-State: APuU4Z90/WWGCN7wxhO+ILtq2QNv6Rc5jskHA5EcNLmfGh9sn5Gr0Siu
	1vSvle7+2hYALsdzyMqn/tXy+l6RgYMLKdRes9aIcnM9voNYecTICnWv
X-Gm-Gg: AZFdTZcAdp0AyEVHAz6yUPxMvNppyNcNTuZwF8eO1c7S98M6KNVtcZS0XgfFKQuUuiW
	hcQQa2rMMoVGzZBsLRWvs7xKLaNRbLuCovhs7WcDKXQRdSX5Lx5z+KNof9u5IGmWDKaiJVBTwKq
	1WHQeecW5u0FzI/5nK+TcngeHvQSBnlba4h3+Qr3UjdD4EFMi99kGX7aggPUHA8XLc+aOAzMml8
	5zvC441fwqLjSaHm5SuxvdCO6CXYO/NUIMLohEaxzieRXW7V0mGhRGl3Mev5yCcLy7vhTo7aC3D
	0WMDD1UHmWGAR+ZG8yw/qfRxVXXcJ8q+RMECVRlas/yIBT2dXTQxABj+sGtjV529+FRdHjSIK7F
	lISZqSBIioiQ5aGkHy90WAYTmhT4Wb3uFzZFqeqziMbmafpJAATh5+DuiwN1Ft1/GJKJA7i1qAw
	W9T2HxllEe1lCutBdNrLzWPwq0y0x56k+Ko8inKuO5n116Uc7Kl2qMcJCN73CVK1okKmGcLF8ZK
	AvR87FLWMgQCYqVg8C3KB8SQVjwktRKkAiAY1jic9JWMA+oFHab3TlDwn1x2Vd2mxZ3moaVrc9q
	7y3N4IrVdQklfkcQoG9+9gl1rgwwhI7uOG4NBMTwt3Hq3bMJoEopo8uhwm2cn+lEI0l870+WaYB
	KECAP72ogIeHSYuwHcgeJs34hgwQLMEeTiKqxlh1Qf57GP2xxFESsYFalNPzKNk+BcwLPGSTXUQ
	YiRXcSO29XVBqEvXoBkjWvQWPOx+hQ1XEQxQ==
X-Received: by 2002:a05:600c:c16a:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bc13918b06mr42859805e9.20.1796872278043;
        Wed, 09 Dec 2026 19:11:18 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a12c1f6sm30152825e9.0.2026.12.09.19.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:11:17 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] NTB: ntb_transport: Do not turn the peer check off on one mismatch
Date: Thu, 10 Dec 2026 06:11:04 +0300
Message-Id: <20261210031104.2544-4-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210031104.2544-1-kaynak.oguzhan0@gmail.com>
References: <20261210031104.2544-1-kaynak.oguzhan0@gmail.com>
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

The live-link check is turned on at link setup from one read-back of
the VERSION we have just written to the peer. A mismatch there can also
be the peer clearing its scratchpads for a new handshake, the case the
check is for. The link can then come up without the check, and if the
peer cleared after it had read our info, it waits for a VERSION that
we do not write again.

While the read-back does not match, retry the setup up to
NTB_PEER_CHECK_TRIES times, NTB_LINK_DOWN_TIMEOUT apart, then go on
without the check, as before. The count starts again with each link.
Once a read-back has matched, keep the check on.

Also arm the 1 s timer only when the check is on, and round it with
round_jiffies_relative().

Written with an AI coding assistant (Claude); not tested on NTB hardware.

Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 drivers/ntb/ntb_transport.c | 41 ++++++++++++++++++++++++++++---------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 8ee52dcc1..3872b671c 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -257,6 +257,7 @@ struct ntb_transport_ctx {
 	unsigned long link_flags;
 	/* Reading back the peer's VERSION works on this device */
 	bool peer_check;
+	unsigned int peer_check_tries;
 	struct delayed_work link_work;
 
 	struct dentry *debugfs_node_dir;
@@ -296,6 +297,8 @@ enum {
 #define NTB_LINK_DOWN_TIMEOUT	10
 /* How often a live link checks that the peer still holds our VERSION */
 #define NTB_LINK_CHECK_MS	1000
+/* Setup retries per link while the VERSION read-back does not match */
+#define NTB_PEER_CHECK_TRIES	3
 
 #define NT_LINK_DOWN		0
 
@@ -1046,6 +1049,7 @@ static void ntb_transport_link_teardown(struct ntb_transport_ctx *nt)
 	lockdep_assert_held(&nt->link_event_lock);
 
 	atomic_set(&nt->link_is_up, false);
+	nt->peer_check_tries = 0;
 
 	qp_bitmap_alloc = nt->qp_bitmap & ~nt->qp_bitmap_free;
 
@@ -1078,6 +1082,13 @@ static void ntb_transport_event_callback(void *data)
 	mod_delayed_work(system_percpu_wq, &nt->link_work, 0);
 }
 
+static void ntb_transport_schedule_link_check(struct ntb_transport_ctx *nt)
+{
+	unsigned long delay = msecs_to_jiffies(NTB_LINK_CHECK_MS);
+
+	schedule_delayed_work(&nt->link_work, round_jiffies_relative(delay));
+}
+
 static void ntb_transport_link_work(struct work_struct *work)
 {
 	struct ntb_transport_ctx *nt =
@@ -1109,11 +1120,11 @@ static void ntb_transport_link_work(struct work_struct *work)
 	 * link alone and check again later.
 	 */
 	if (atomic_read(&nt->link_is_up)) {
-		if (!nt->peer_check ||
-		    ntb_peer_spad_read(ndev, PIDX, VERSION) ==
+		if (!nt->peer_check)
+			return;
+		if (ntb_peer_spad_read(ndev, PIDX, VERSION) ==
 		    NTB_TRANSPORT_VERSION) {
-			schedule_delayed_work(&nt->link_work,
-					      msecs_to_jiffies(NTB_LINK_CHECK_MS));
+			ntb_transport_schedule_link_check(nt);
 			return;
 		}
 		dev_info(&pdev->dev, "peer reset the link, setting it up again\n");
@@ -1164,11 +1175,21 @@ static void ntb_transport_link_work(struct work_struct *work)
 
 	/*
 	 * The live-link check needs a peer scratchpad read that returns what
-	 * we wrote. Without one, a check would tear down a healthy link.
+	 * we wrote. Without one, a check would tear down a healthy link. A
+	 * mismatch can also be the peer clearing its scratchpads for a new
+	 * handshake, the case the check is for: try again a few times before
+	 * going on without the check, and once a read has returned what we
+	 * wrote, keep the check on.
 	 */
-	nt->peer_check = ndev->ops->peer_spad_read &&
-			 ntb_peer_spad_read(ndev, PIDX, VERSION) ==
-			 NTB_TRANSPORT_VERSION;
+	if (!nt->peer_check && ndev->ops->peer_spad_read) {
+		if (ntb_peer_spad_read(ndev, PIDX, VERSION) ==
+		    NTB_TRANSPORT_VERSION)
+			nt->peer_check = true;
+		else if (nt->peer_check_tries < NTB_PEER_CHECK_TRIES) {
+			nt->peer_check_tries++;
+			goto out;
+		}
+	}
 
 	/* Query the remote side for its info */
 	val = ntb_spad_read(ndev, VERSION);
@@ -1226,8 +1247,8 @@ static void ntb_transport_link_work(struct work_struct *work)
 			ntb_transport_schedule_qp_link(qp, 0);
 	}
 
-	schedule_delayed_work(&nt->link_work,
-			      msecs_to_jiffies(NTB_LINK_CHECK_MS));
+	if (nt->peer_check)
+		ntb_transport_schedule_link_check(nt);
 	return;
 
 out1:
-- 
2.34.1

