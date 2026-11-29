Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959894;
	b=kqY+IvmZg1fonay1e3l2+CyfNOd4zfshis3LH0kTqEh7fGI1OzgMztT2GNMRLOMHm6uu
	 KU/C1l0DsFqC32+PrrsV0xshONLfu9VW2p+zAfB5ubqMd5LK3zltv4on55hu7me39y2aU
	 Q2Hh++huPvEiAdZ9XH3BJ5KCUZMjnwnu/XEKuS04xrc7Tbqxa1hNTP0OpSS4Lf0oLZXfE
	 Xg6ZspNuA8dR4Snj0qTL33ROlW6RZzh8hLJMcHAcu22ybBht+MXSnH0nwJ989qcbaZqYS
	 lfZn8ABgmDYSmMe962qEbBA6HJMmPz9u8XFR816Bm6VtZBMByvQzedY5JoRL/2xqQ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959894;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+ohp0tnvGS0upu23E+zO5ASwbE3GpBMjScjLkXJZmBA=;
	b=XN77rqboTa4Odjoj4Fk9k2AYWg60dkAPIkfjk2gESzarsMllOZBLr5Rvb6zfaZ5yuogL
	 r5g62pD70SqJbE8dXxkneeIZ7m9iyUqTF3oCaa/NJRhoEGVCnhst2kto303KpPdS4wJ2Z
	 7o0IUnNR23qIm/hdZUYrPxAYffgjtQicPKYMB15E1DNrJgMfhYzywoTBvh+clMizGsHWj
	 r2dHliqjXR8qXbDNRsFGfuyAY9sJje9/LNszVMcitZrdmlte2HIBvVK2ee7DpjPO7y+pJ
	 sgn/USEKSRvl12eDBv5tYgZlTUsMojqqIgHfdeew/jw9MYBGAeHD7KLlEONQdlzCpSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=XUh3WIYh;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99019606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99019606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=XUh3WIYh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795959889; bh=+ohp0tnvGS0upu23E+zO5ASwbE3GpBMjScjLkXJZmBA=;
	h=From:To:Cc:Subject:Date;
	b=XUh3WIYh+AlI4CyyMSEtpnm8A2q2S6oWGE5TUqXVN7WiUEWp7UyrD+1z7g5/LOmjd
	 /B/wI19Jml0nod+QwTR3UFamLbArKUTa2gEykmVehPM5UQp3rXAtrC3iNM4fc3QhDe
	 SWZBQC1ZY/gE+3D+R0tvE1mawRI9lndwzkeK9IYg=
Received: from ws006419.mbzu.ae ([5.195.0.150])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id B2F3A80E; Sun, 29 Nov 2026 21:44:47 +0800
X-QQ-mid: xmsmtpt1795959887tk6gjfwgo
Message-ID: <tencent_C5BEA8E814525717C58919D0F197BDD2AF05@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJ7kDaCEARlm0uENVRVHdH6ZQuqRuXRdi/u8WNhUAQgK7JR67m4J
	 ZWnicsG8t+aEjETpmWiABuxu/MUB6p2EF+XYSRTLo6JG/Pw4DeAMIkhpIfEBuHaVLQgwYNa/Ljg5
	 iBUjZsn7a/ioe3x6fYhHioO/u/ds1bLtyJySnI6PJ/u0vrML18b3v8aUkXl4zB3aj8JnwUTeCSmU
	 v6ZXsoPRBungPAdrtdQhezx6GYr4KHp4WUhWGH+gEZOlpW5MeDrDhwY0t2mSKOkoPt9BySWz8EMk
	 nDnJU4Ue1YtRTvez+wzRWXWAJ6lA0/JxELMq2m0l+oo5LgfjhDD7QT4kiE75CpZ7qkbFmygs8xGN
	 Uc+Uu24IZYtYBXfu6os662GDhCdElwTrOudLamFPA/vlHj9gQa8MD9FvBMRuY2SasvkUDVFN6pxs
	 lRlCklraVybQ2/VNCyI1+Ako7TujQBTAFDp3qHjlg+AdhPzrZXElBujFBJGKeYvnPg5PJS8D0IvT
	 EVAiXTsm/KFr4eU1AcJr3Jm9Kui1wtdEz5QeRCCZ7M7jyJFKBHOjMlvuGJza12mykS1RfJEze7U+
	 MtYDVkrmXcsUPS0KTOzjl+01CwCFJDv3vKni6V/8oN2V2x3NGuAhgVWfA+cWog8h7NVgqtSZ53Wi
	 GEH7IKdb6O2w3ctVR+mR3XIDscJGmGCtO7RVoB9VF/7QpI0DcV3eOt1AyFruQoWVBNO4xJ9QcNCO
	 yXFHZXJQWhPEPpW3QnCV8nHD05kBnD9n7j2d+x3KJ3HODzlU5gTd1rO9IDIW2rOBi04hEjd1+mA2
	 HpCmbODf1QeuJqyRpUZGFE/8RuZdQ+t6IEQk1wpx8MhKsaICNJ79ln0IAKushpMIvDhp3BLfRDLX
	 0GM+vyIieJ8GreSszHFP6l+wQh6zQpIMHYISx6GLCpPn5qOOUKiINy2rV9Ho8PYN/IznyXHlTjy5
	 3CZKMEyba2r2hxSOmwNboTETSQdDUu/cUWAvI5LIOnl2GjK298hZ8Ol88rokMIBZx/A6nL3HbHOw
	 FOIzpS2P3mzC6TmUPM1Te5yjOtmOSEbl1C9ne4b2L8Wfu2/RA1ad3KAhnaDstQz73OjifFAK5aUA
	 Wy8aI1
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Jiawen Liu <1298662399@qq.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Jassi Brar <jassisinghbrar@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] mailbox: arm_mhuv3: fail frame init if cleanup cannot be registered
Date: Sun, 29 Nov 2026 17:44:46 +0400
X-OQ-MSGID: <20261129134446.1603695-1-1298662399@qq.com>
X-Mailer: git-send-email 2.34.1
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

For an AutoOp Full frame, mhuv3_frame_init() asserts OP_REQ and then
registers a devres action that withdraws the request. If registering the
action fails, the reset helper clears OP_REQ immediately, but the ignored
error lets probe continue and publish the mailbox controller.

Propagate the registration failure so the controller is not registered
after the operational request has been withdrawn.

Fixes: ca1a8680b134 ("mailbox: arm_mhuv3: Add driver")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/mailbox/arm_mhuv3.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/mailbox/arm_mhuv3.c b/drivers/mailbox/arm_mhuv3.c
index e4140005a662e..5d101c6d7df37 100644
--- a/drivers/mailbox/arm_mhuv3.c
+++ b/drivers/mailbox/arm_mhuv3.c
@@ -813,7 +813,7 @@ static void mhu_frame_cleanup_actions(void *data)
 static int mhuv3_frame_init(struct mhuv3 *mhu, void __iomem *regs)
 {
 	struct device *dev = mhu->mbox.dev;
-	int i;
+	int ret, i;
 
 	mhu->ctrl = regs;
 	mhu->frame = readl_relaxed_bitmask(&mhu->ctrl->blk_id, id);
@@ -838,7 +838,10 @@ static int mhuv3_frame_init(struct mhuv3 *mhu, void __iomem *regs)
 	/* Request the PBX/MBX to remain operational */
 	if (mhu->auto_op_full) {
 		writel_relaxed_bitmask(0x1, &mhu->ctrl->x_ctrl, op_req);
-		devm_add_action_or_reset(dev, mhu_frame_cleanup_actions, mhu);
+		ret = devm_add_action_or_reset(dev, mhu_frame_cleanup_actions,
+					       mhu);
+		if (ret)
+			return ret;
 	}
 
 	dev_dbg(dev,
-- 
2.34.1

