Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872279;
	b=HZlBSitytGC7/k8Vy+eZBQ4R1egzzcvq9YzcxCuTPGheFawAvUByFoUgdhH4iiWNUIEU
	 qhOcgl4yZDXkZiPfzudu7BkREV8pn7X59mqXYvm0kABr5Gi4uLN6QyBYo6DjTMOuhFTvD
	 98GMfu9vsLFRA+rpVSSHzv23BBYPIHHHr3DLE+0ejvVILsXUZgfLMAMCtW+Xe3bAYKCHI
	 m6Pzvwc8Gfy1iBz/E2OAH7ksxCxavWXlYxba85z+0V60o8j76Gw3733H5UjLNGG+/oqKQ
	 uWypOq/3GHCArqEFVUVxhUVLf2qSBfmcFfTH1TyxKO905+QxfiwSgDcTkTTUVe4qGSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=14ibCe5sBx7sSURLkRUXoekvIVFZ/JZLhFBQ2yng8Ak=;
	b=U1wYyQQm1mRn8jaQPA47rB+5/0pMZYYFoUAvbothw5Je/cqH8Uwt/TlUcgasSbs6qAxm
	 0PDKCRIvXn6MRe9tIrB9QIxn7H0aNSeA69bVWzlLlZqJypDHK8xZN1dB/HEyubWvFBsph
	 7LNfEtOYRRRWGyyEzjDIK0WampvNe/RunMMa+dYF68qm9DjvV+lf2RG2El37wtau1N/bb
	 XK9StSm0kGB1kFOFOe2oVgTHfx1kmvSnJX7P2OLY8dYnbuXg30nW9957QCkxwW8IFGP3a
	 EWrLUYWdqo1GLEwPuhRQN3VzIfM8ldsRi5ZRxG3eccxOGAE5nffzMvv3XLCoRszCLEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SGqOiQto;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91777606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91777606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SGqOiQto
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so12644325e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796872277; x=1797477077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=14ibCe5sBx7sSURLkRUXoekvIVFZ/JZLhFBQ2yng8Ak=;
        b=SGqOiQtokpNeMGd/22rUoeajXnt5/vX0JxDwquXnMc5AS02/oq9i2F1yGCK8aBqOmO
         eO83QkYW6KsZAJaLharOvKEpbtqwMYwGX/b9TBXJKo8B9IQMa+koyTo8Kd1p94jqr7bx
         kOkDxC5Y0VBldwAWr35fdnrK5hPfV5/rQQBAcUqM1u6Qpa0CE3ANOSoNuP9QH2DXUSZN
         /XFf7x2b73rYvEabNUO8waEAE/FVIpHR/2nFxMaUJJ5Dd3XQKWDjgiW66fWqlUNAQFPH
         v+JGc6juNMZdVi8fsNVawKOjNRdnCgTw9oTSet+M0okfqQJMM7VzigdVq1WQ9z5hNEUp
         6ZIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872277; x=1797477077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=14ibCe5sBx7sSURLkRUXoekvIVFZ/JZLhFBQ2yng8Ak=;
        b=fD3ZsyDge61QMTg0YwgMPJIdfvPjLXiRT2ArKGTzmjiicTrG3s57iI87f2fwx4Nb3/
         xam+mn3lBlmLIS75T6/d4pe9wFoYSoRpQ66TcJp0ftGKF+qcNBZs+s35Hh1RFLXFZfuP
         hBI8C9yy19YSoblsPVt61WRpM/3cAhXWUQcJbVU+GXEhTsCbCZ/fy02KJjlveTkfTvKT
         a3+91eUwEXunVgO+or48CxXC+uadj6b0j7o5CGut4o4mZFkqDH7Ddo6rst5aHChNsLu2
         pxCPCN5if7VCJQKVr1g+kHjUsHYU9ZmICiGqQNsQ6yapVlGtXm7boW5klZFiJ7Xv/wrR
         2Qiw==
X-Forwarded-Encrypted: i=1; AL+hErH4fvQC6aM9oJCdb001Hbg6KrkjUbaU7+4v8sEcz43EnCUVMh0b6CmVRYmWjVRFJB4pWp+sEYj/zU3FBgM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/r1AjkOZ0/moOi1ZcVG9KOKX5yTst/uh1h1fyO/qBpcFpxmgpe
	KvM+jj0frqYPFUL0IjbEDPnmTVGg6Kvc+Mj+MwqMZFdC8jWMnSrgpZ0BsPXg9a5b8Bw=
X-Gm-Gg: AZFdTZcUdK4agGIKj2Tgg0bjfZuUrkS7E3T9EL4Vf8elCHGfLJJr7G+NxY/lBpPyHqS
	7eS+6Afx4UPW/+v2S9+dgqSZ/NhRXUbczrdDvAIuOlNdIeySdPMqFpREJ94nbTIfUPRgSFPsFEc
	vKnAcAOYPHilxx4DArC/sVol5mEjeBrN/RoAlY5feZ35H/+Rme3WkuVUWX4T6l+GcWDxfX6QYSz
	57vyqV5N2LaPKNYBjPdctFrlipqFm8toB/v7kUiEwKFsHoB9f/S2voHHDdI6Zo+TzSiDp+KeiS/
	hcY8++Hfl68XXh5XuqLf29yU3pXhQfzBYeu2f/12UELRLfsW8Jkz7gEubLledWMa+zi1vYD6KWS
	V9wLvx7PLKbXYwCd1haScNteZYGhg89wmRgdBK9JNDt5eE6lS3uG4xbNN5KmHYgOprEGGIg7ac/
	06pI4JsYK+mfYkC7Vef870UW7ZE8jl2hb9wK6RYJM/zAw82uMNpbdK4rsxZUB2aS4kG3jzQlDP2
	FE/aY+7PBVU3ksBc+nGQkAjqOTP9cF2OWcKkl35JiXDVxno/cR+4wjV5UGX1AKg0yaVgLO/2kdk
	qN6pEztFfTrRV4V7oa/Vs/Tuw+JxTV/unObsQE/HVRKEkJb8hI2YnQcLz56nplmbzJtkWDIei+U
	wshc1XzjeNB3muR7PghcwpC5KSeu68zmoXj7QvOUGkPS+V1G88CiUYkX7DY8kTczwS5K7/w1+7J
	iwmLzoCxO/zzvh0aUiqREEGzW3x8cTWp6bog==
X-Received: by 2002:a05:600c:310b:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc0ed41087mr88549525e9.16.1796872276921;
        Wed, 09 Dec 2026 19:11:16 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a12c1f6sm30152825e9.0.2026.12.09.19.11.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:11:16 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] NTB: ntb_transport: Check that the peer still holds our link info
Date: Thu, 10 Dec 2026 06:11:03 +0300
Message-Id: <20261210031104.2544-3-kaynak.oguzhan0@gmail.com>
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

From: Dave Jiang <dave.jiang@intel.com>

The scratchpad handshake has no ack. A side that has read a valid set
from the peer finishes setup and stops writing. If the peer clears its
scratchpads after that, for example on a link-down it sees later than we
do, it waits for our info and we never write it again. Only a new link
event on our side would recover it.

While the link is up, repeat the VERSION check from the link event path
once a second. A missing VERSION means the peer has started a new
handshake, so set the link up again. The cost is one peer scratchpad
read per second.

The check needs a peer scratchpad read that returns what we wrote. Read
VERSION back right after writing it during setup, and skip the check,
on link events too, when it does not match. A device without such a
read then skips the check instead of resetting a healthy link every
second.

While the link is up, the check wakes a CPU once a second. On an idle
system that costs some power. If it matters, the timer could use
round_jiffies_relative() to share a wakeup with other timers. Or the
check could move to its own deferrable work, which does not wake an
idle CPU.

Seen on qemu-ntb with one end's view of the peer's link state delayed by
300 ms: the peer finished setup against our early writes, our late
link-down cleared them, and the link stayed down. With this change both
ends logged the reset in such a round and set the link up again.

Signed-off-by: Dave Jiang <dave.jiang@intel.com>
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 drivers/ntb/ntb_transport.c | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 40d1fdf36..8ee52dcc1 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -255,6 +255,8 @@ struct ntb_transport_ctx {
 	atomic_t link_is_up;
 	/* NT_LINK_DOWN: set by a link-down event, cleared by link_work */
 	unsigned long link_flags;
+	/* Reading back the peer's VERSION works on this device */
+	bool peer_check;
 	struct delayed_work link_work;
 
 	struct dentry *debugfs_node_dir;
@@ -292,6 +294,8 @@ enum {
 #define QP_TO_MW(nt, qp)	((qp) % nt->mw_count)
 #define NTB_QP_DEF_NUM_ENTRIES	100
 #define NTB_LINK_DOWN_TIMEOUT	10
+/* How often a live link checks that the peer still holds our VERSION */
+#define NTB_LINK_CHECK_MS	1000
 
 #define NT_LINK_DOWN		0
 
@@ -1097,15 +1101,21 @@ static void ntb_transport_link_work(struct work_struct *work)
 		return;
 
 	/*
-	 * An event while the link is up. We may have missed a link-down the
-	 * peer saw: it then cleared its scratchpads, including the VERSION we
-	 * wrote, and waits for us to write them again. Otherwise leave the
-	 * live link alone.
+	 * An event or the periodic check while the link is up. The peer
+	 * clears its scratchpads, including the VERSION we wrote, only when
+	 * it starts a new handshake: on a link-down we may have missed, or
+	 * one it saw later than we did, after it had already read our info.
+	 * It then waits for us to write ours again. Otherwise leave the live
+	 * link alone and check again later.
 	 */
 	if (atomic_read(&nt->link_is_up)) {
-		if (ntb_peer_spad_read(ndev, PIDX, VERSION) ==
-		    NTB_TRANSPORT_VERSION)
+		if (!nt->peer_check ||
+		    ntb_peer_spad_read(ndev, PIDX, VERSION) ==
+		    NTB_TRANSPORT_VERSION) {
+			schedule_delayed_work(&nt->link_work,
+					      msecs_to_jiffies(NTB_LINK_CHECK_MS));
 			return;
+		}
 		dev_info(&pdev->dev, "peer reset the link, setting it up again\n");
 		ntb_transport_link_teardown(nt);
 		/*
@@ -1152,6 +1162,14 @@ static void ntb_transport_link_work(struct work_struct *work)
 
 	ntb_peer_spad_write(ndev, PIDX, VERSION, NTB_TRANSPORT_VERSION);
 
+	/*
+	 * The live-link check needs a peer scratchpad read that returns what
+	 * we wrote. Without one, a check would tear down a healthy link.
+	 */
+	nt->peer_check = ndev->ops->peer_spad_read &&
+			 ntb_peer_spad_read(ndev, PIDX, VERSION) ==
+			 NTB_TRANSPORT_VERSION;
+
 	/* Query the remote side for its info */
 	val = ntb_spad_read(ndev, VERSION);
 	dev_dbg(&pdev->dev, "Remote version = %d\n", val);
@@ -1208,6 +1226,8 @@ static void ntb_transport_link_work(struct work_struct *work)
 			ntb_transport_schedule_qp_link(qp, 0);
 	}
 
+	schedule_delayed_work(&nt->link_work,
+			      msecs_to_jiffies(NTB_LINK_CHECK_MS));
 	return;
 
 out1:
-- 
2.34.1

