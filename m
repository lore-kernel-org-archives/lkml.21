Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798014712;
	b=IvJuY39geaHbXuQF0JrpdES37Zwx/o32hHrbfZMKSLqGOgfGx3bh+kIYjkFdZz0f/kql
	 w2DU1eqYMC11j3KfRiJVsycVjcrW5Dj/SZULeONCUCz3b8u8ShoX4j7Y+U2N4xzNI/SEv
	 ZeyJjv5iOspbAqGFktwyfgLOLZIRhJ0NKYzorJ1f68GDTDKWHRX+ssmz5rNhxzwjIaPx5
	 3y7LwXONyyGBwROAtXJI4OS8lt+CIqREhecvf5yWtSxMhdh1OuC+agkhuEtmPO0QhLLEt
	 xVWM8nB5A8g5Km09A8Xaw366B/0oQKdG8bBtdo3hWBwTDPtKFuQ8wHXTfiSo+JVnFkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014712;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i7YZLyZ3cCGql0hcilaRs0EnB/AzST0aQYugvQGeGnM=;
	b=4HuG2ht/WOYfW0TolBk7TWCaEDu2x6m3oB3tcxU79NiNO3xriXsY6/TInE6YN/jc2v94
	 akAt8dAWVQOogppbkI1nTY+UIn2tgL9TakTWAl7YM0TdY3g+Cf1LqOiCroo8/iDKndNyN
	 oDGDzOPbKbI7el4F3UwKhFzV0QQWmCAMFh9iMDTSXOudEzzrtB11cIu3fYRrHSQ35V+jV
	 uhnAue9iADDxaGYTPQkdYKhiNucRyzSdSDOf4FMbiMeLlpw42jWedtBnFkIx/VqA4Rt2j
	 rm8h3j/TpsO0w3TNtmZnxZzGjuH0GmrJk92d5jUYklDMpuPHUCfpRkv3C6zIRs/Zu4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6lmm3EA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B889D606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6lmm3EA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798014712;
	b=BUrl4OihoWpdAI0axRAvK09HqQAaZaytRiMbGjXP57MFvOVfOthU3uoRtWsM53CrehYP
	 sJwNAGSKuSU7a8zwWn0YNsiK7SUza4tpLS7trAQcCCW664aTVIAkXbFRUoWrV+Lvkhmp7
	 0XQwvsejNgBKSfMcDxX3H9ZFkjWNx8lUnj9EmqnMnQ/NG08FU2NHSvWEV+T/TFJZ95lA6
	 1QGXVUlDiV5KO0TiGRTbBOutB0F6KU65xHB+vbAmHz1Bi9EpJDBTCMixDSVQ1JVDmC9oh
	 Wo5SD2C2ShRhIJnLGbmNLdhx4WK2yv5CKP4KzZ0e7ZxF5tD4/ZeSLq/br6G9B++Ioug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798014712;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i7YZLyZ3cCGql0hcilaRs0EnB/AzST0aQYugvQGeGnM=;
	b=sKZVSAduMwWRoTOswhA7wUcewxHYDFnN+zrPY5HQ3/H+e3Rr0GKOtkaaSQAx/R+l0vMZ
	 Zv83uCPJbnPmN0DwgV5re4dorEeZx96Yk89Zy5KKSmdS35sImV4f0GBYPF0NeV+BxawK1
	 S98TD+BOHE28xJfbZkAyVijCrWha6kFZZQl3Lk1mCz7Q6lFl7lWiw4Ib3WpkTHAJkAtjM
	 mL7cb5fhy/0Sfz4pfNKKhLTG9Tp+qTUy+RsrIPpbPvzVcztE30fsgHOXJ/jD/XpPAHxb4
	 2xX4z8enKV1QwFvVYLNBDj2tbNsJXnKWP6hONOirI0NXMZZiRRAdb6gS2DLxaA4LIjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C0DEC1F000DA;
	Wed, 23 Dec 2026 08:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014712;
	bh=i7YZLyZ3cCGql0hcilaRs0EnB/AzST0aQYugvQGeGnM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=U6lmm3EAE7oPfhXK2hH2UdN7Jgrs3mgxT/Sf+Prr+9nefS7UbVMSvxucszp89HAhN
	 gMC0knR8iwtOmmetZe1F07de565dl4i8h0iWxmBlpAt4FqPh98kUZzAeaBaFcyfs0Q
	 juLUTc7nrbktgY/Ka+2nxsaYQYqBvjZmJgK8NaUeIBYWk2IurDfI1YNBsdE9KWhU0H
	 rP9adEEYqElcS3fAbcotWsSq6fHUYRwlpCMoRlFdP5HUA/hyyuC/5lupDdze8ouWej
	 uBkD3DrlxSRYA7lNwOyPgLmyvu1aVYZERdqb75xrhgeNtyQ9STbI2v+T8ujkqQRRnH
	 6Ty1BAt2cnBoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 570DB56E86;
	Wed, 23 Dec 2026 08:31:51 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 23 Dec 2026 02:31:51 -0600
Subject: [PATCH v2] ipmi: ipmb: Stop the transmit thread before clearing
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
Message-Id: <20261223-kbug-l2310-v2-1-369c9585d216@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAPeGK2sC/22NQQ6CMBBFr0JmbU07GBBX3sOwsO0URgmYljYaw
 t0tuHX5kvffXyCQZwpwKRbwlDjwNGbAQwGmv48dCbaZASVWChHFU8dODFgqKWpjTo08U+kqCXn
 w8uT4vcdu7Y9D1A8y81bYjJ7DPPnP/pbU5v0NJyWUcLqplbNG1+SuPAw8ThyOZCO067p+AQS/p
 lW5AAAA
X-Change-ID: 20261222-kbug-l2310-7cc4908e3f60
To: Corey Minyard <corey@minyard.net>
Cc: Andrew Manley <andrew.manley@sealingtech.com>, 
 openipmi-developer@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798014711; l=1855;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=XCbjJ8Az+abqNJYk89MFelJQ8bVJO2Hd/cPQ4blb5hs=;
 b=scqyJPpU99pdr3QX3gL3CBWqKKTGbN4ShyE4vcxZm7o4Gze8kHQ9tJZmOYzm9VhHZfhSlUI/o
 XCEDC2YlD1rA9oTeG1LRYg464Yk/BS/qBxY11yrHVhF0zlWQ+a2etGh
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

ipmi_ipmb_cleanup() clears iidev->client before stopping the thread, so
a thread waiting for a response retries and oopses in i2c_transfer().
Stop the thread once the slave is unregistered, before the slave device
is released and the pointers are cleared.

Found by a static analysis tool.

Fixes: 63c4eb347164 ("ipmi:ipmb: Add initial support for IPMI over IPMB")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Changes in v2:
- Stop the thread after i2c_slave_unregister() (Corey Minyard), before
  i2c_unregister_device(), since the thread reads iidev->slave->addr.
- v1: https://lore.kernel.org/all/20261222-kbug-l2310-v1-1-fb971fdcb7ef@illinois.edu/

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/char/ipmi/ipmi_ipmb.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/char/ipmi/ipmi_ipmb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/char/ipmi/ipmi_ipmb.c b/drivers/char/ipmi/ipmi_ipmb.c
index 0396e024c1b0..fdbc4a33eb6b 100644
--- a/drivers/char/ipmi/ipmi_ipmb.c
+++ b/drivers/char/ipmi/ipmi_ipmb.c
@@ -445,12 +445,12 @@ static void ipmi_ipmb_cleanup(struct ipmi_ipmb_dev *iidev)
 {
 	if (iidev->slave) {
 		i2c_slave_unregister(iidev->slave);
+		ipmi_ipmb_stop_thread(iidev);
 		if (iidev->slave != iidev->client)
 			i2c_unregister_device(iidev->slave);
 	}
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


