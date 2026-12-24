Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798091144;
	b=TNog+Uuxv3mZ/Ngd1ygDIkiTG2UIKDlze5HUtJeyWzd8TVKmRqS9vFST2jFHUMrQNgGZ
	 VcUD1hPBkFg+xBqFcivh8TVLKGMbbeAXfHeVhlB0iGz6Qzy261nVTP9feQrq6jpAWCOM5
	 hyF03DdBQ41aFBmDrUAeEEzvk9tQg1UDuLsh8BvRgZn4KuHkSXWTEXrplfIN2KWCKhtxn
	 F8BZzzz20Gt0VxQaBQW99fd//tUYM9ShXRsdeUSfGmR2YACCjCI3DOwi0fsbOrM/fK625
	 K4PFLSGK3tpgKEeGu9432OCzUmT5d4Rdmt7k+0eTgCqu8DVlvkT4wjIH/95lsZvSwNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091144;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oPttGk0tlVTOnShqI66pX5ge/63Yfp2agnSnZvsesdc=;
	b=fyM2sdw2RMynTssUWAnSb4/eijydw9W5PqPo4oTLpcGG1fmXdcO0xYfVeh/OMj27/ihF
	 tPAHDgi6ZgA20tw+My/d+f8xz2VSBxtOaA4HtX75lpktJWSdeKAAfrrpFZmbej2Q+sb8g
	 17rG5hvLAOp6GiImrj01UsMmuOJzHlA7h56Fr8VmXIS26Rca+/jVAxb2ZzT/T+YqrNZ0m
	 MSTkmQVoHSxL7ZrL/LKFTr4kp4WgOf3AkjJH7yGkPSq+YJKDpxzhqJc6rs3YXVyrOm+PF
	 4GNWe6rd462IJzO6XpFwoEihjLMAsMuV/3JWSb3WDYjJU1mUi+PzKDb2rsuP4D3pnkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkRf40nu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4264C606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkRf40nu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798091143;
	b=cXLOYZ3gIK/pV9NhNvZgr5JlXGzqqMY+nO4wWzDemMHHMEJsCDNiQpyKd7JDlvMBHqjX
	 G/+gwAH0xBbb/1KTDP2ekkBJ2xTrSPez+b9fv/pRJ/K3LcVcijs8rVlWv3/p375hnMzUu
	 c1qO6jtIfrOaU+uJImamnv3uxrzb69+7jK6Efe0hJ+v6gA/9k4+9rkaZYCRV0au/GUJU3
	 BHPgC0Jr41+L3SkKTVMYOuMHn2uDngG6Em3lQD4mZomDGXdE7ACScXk3i9vzQBX3VbTE0
	 GMap0/SIy/YaqWG/vqSp3wczvCSvX4kuxWqPfwUPrNPUgpg5ytqwkyQx7ZsTzbFJkyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798091143;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oPttGk0tlVTOnShqI66pX5ge/63Yfp2agnSnZvsesdc=;
	b=dHOmRd9Wc2//c2MZ/+QoCZ1dTgx5hB4GhwHZzGPsKNpYPrDsDV7AJXwe3W43QgPVvlNu
	 4y6pBZ1T0cKJwLBp5s3lyBLbPCJ2lPI9yIyIvLczPetKbewBD6Spi+uM5PNc2Gu7d57FP
	 i04b5IHXOnaGOviPjiIuLS6drhFOc83lxQFbz1FEJX8A558GwFUboO4KEAIC+WTRRaRPA
	 m/xkEaL7mX3T1XoQWjinIHOzoWHUaqEbCP03dONl4bu1qVjoLWXEulDH8x5aw4kz8yLgT
	 5/v0WBTrHk4FQAqEa+6IyUVbTsdfslXIdrOHjWuIUowkT6d7yjAVGYeezDTuyayhMzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 04EB01F000DA;
	Thu, 24 Dec 2026 05:45:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798091143;
	bh=oPttGk0tlVTOnShqI66pX5ge/63Yfp2agnSnZvsesdc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IkRf40nuGQS0U409KxHOoTEzfxQ9vbVt48nMc5gnktWDKOir9EPS46ypDz+lptism
	 sIYyOSKod1NR2I3mYO5wcWa2QWcthTvyzbFc3cOkMErwRdUgv7bd8DgC6Xyy5dByxN
	 bNyB09Bnu17oCGMAr482IUZ/mviP1yucN5krwznPsofqzQoKplKkEM8Ww8YM7DVhHm
	 k6oPEAjXCsiPLfbcIa8yh5KRrwUqSPRVaPSQQRPB5P6LBiuDaI17RtXt/2zywCkqrS
	 1268tWJFqaXUwC4uBqCcJkOkuAShigBfSfyWSN30T/TuGAmXYMJi3/uKUWY0wG1197
	 RFqdTbRIcOwOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 558D457374;
	Thu, 24 Dec 2026 05:45:42 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 23 Dec 2026 23:45:40 -0600
Subject: [PATCH v3] ipmi: ipmb: Stop the transmit thread before clearing
 client and slave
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
Message-Id: <20261223-kbug-l2310-v3-1-00b4d006371f@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAISxLGsC/22NwQ6CMBAFf8X0bE27lQKe/A/jwbZbWCVgKDQaw
 r9L8aLG4yRv5k0sYE8Y2GEzsR4jBeraBdR2w2x9aSvk5BZmIEBLAOA3M1a8ASUFz63dl6JA5bV
 gi3Dv0dNjjZ3Obw6juaIdUiEtagpD1z/XtyjT7m84Si65N2UuvbMmR3+kpqG2o7BDN7LUjvBpq
 y8bFlvp0pZZkTmQ+see5/kF5jIM6/cAAAA=
X-Change-ID: 20261222-kbug-l2310-7cc4908e3f60
To: Corey Minyard <corey@minyard.net>
Cc: Andrew Manley <andrew.manley@sealingtech.com>, 
 openipmi-developer@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091142; l=2189;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=1RoIfCaNQK1l6ti33nGLaDpvoK8Pjwmp9zaHUHLR7gI=;
 b=lbkhjCA1jTSSij44AdKFCNWtRdLOTycgz++cFRTiGL9yS8z3Dv4mNbaN9jU4ckplOwKTH6ZHf
 kWN2x2q1+hZDPH01ndGg/BJB04MXiVf5Mxuq50xCJc/Kr9mKKSZdRqr
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

ipmi_ipmb_cleanup() clears iidev->client before stopping the thread, so
a thread waiting for a response retries and dereferences the NULL
client. Stop the thread once the slave is unregistered, but before the
slave device is freed, because the thread reads its address.

Found by a static analysis tool.

Fixes: 63c4eb347164 ("ipmi:ipmb: Add initial support for IPMI over IPMB")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Changes in v3:
- Stop the thread unconditionally (Corey Minyard). It stays before
  i2c_unregister_device(): that frees the slave, and the thread reads
  iidev->slave->addr in ipmi_ipmb_format_for_xmit().
- v1: https://lore.kernel.org/all/20261222-kbug-l2310-v1-1-fb971fdcb7ef@illinois.edu/
- v2: https://lore.kernel.org/all/20261223-kbug-l2310-v2-1-369c9585d216@illinois.edu/

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/char/ipmi/ipmi_ipmb.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/char/ipmi/ipmi_ipmb.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/char/ipmi/ipmi_ipmb.c b/drivers/char/ipmi/ipmi_ipmb.c
index 0396e024c1b0..6e796165351d 100644
--- a/drivers/char/ipmi/ipmi_ipmb.c
+++ b/drivers/char/ipmi/ipmi_ipmb.c
@@ -443,14 +443,13 @@ static void ipmi_ipmb_request_events(void *send_info)
 
 static void ipmi_ipmb_cleanup(struct ipmi_ipmb_dev *iidev)
 {
-	if (iidev->slave) {
+	if (iidev->slave)
 		i2c_slave_unregister(iidev->slave);
-		if (iidev->slave != iidev->client)
-			i2c_unregister_device(iidev->slave);
-	}
+	ipmi_ipmb_stop_thread(iidev);
+	if (iidev->slave && iidev->slave != iidev->client)
+		i2c_unregister_device(iidev->slave);
 	iidev->slave = NULL;
 	iidev->client = NULL;
-	ipmi_ipmb_stop_thread(iidev);
 }
 
 static void ipmi_ipmb_remove(struct i2c_client *client)

---
base-commit: fa24f871aa15441dc509b2642318b82d7f5bbf0d
change-id: 20261222-kbug-l2310-7cc4908e3f60

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


