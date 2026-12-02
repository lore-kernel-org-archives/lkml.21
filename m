Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796249478;
	b=uQePJQwJLDVbjpCJ9fK4uUrJQVecfLYAOWXlDHfqTz507T4eoDPgDB49Gf63pI6RQ7aP
	 uRI5ZatzqkYPaW98tYzfiZDDWm5uosmOeSDwXFm/9sWupIEpaUe5UQKvDA7P4aLrwU3Nk
	 +DsMM5u0iZ5yQFFdSPI0PMFSQhoufCFPKBZ5gg6MIAUs3rF3ykig6x/W8zPLEGuyZIrRG
	 v7x7+MTaLyaDGv33NAHtuTKbtIYqsAFzmxBClrou7dBfuSq+0yqCSAwzfONO7RN9tEhPk
	 llKNQ4YBi5QZ8sxu/fJq7FqTN4kDD4InPNl+9M9CaFVaPatxwZcjCNQQoWH2nsqoyDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LEaOPScAKj0LXbH2S/7sOxK55wYrzxGYHr3IKcbpvWU=;
	b=UbmhL0TGn11r50A15xCafRYHfWAc4IwRNliPBFByfGM21e/+7qJ0RrOj0HUXPNaFISSd
	 wEeAqHOciQp2aPDdR2ioN5lP0+Mk7IeVhb0Gc4h7BqUkfrUB8rcb+mQVhgS8AHazTLi8X
	 QJhuP1llemPdsBgnUQD/xc3JEPdVu6mPe6+d7GfVrp7KJ1+j6JtGHGwxdUia4QJonUWNY
	 /UYAMVuQLBLA+ZfkJqd/+WBYleJL8EudpXka51dOffXYRiSGh+TbKjth3uZ2Ua0h6kZQQ
	 27yhVSVPH2eTn/vGcfrj3u0HYgWxTj3istvKlUl5hu8jUlQHpMHKS/hZEZC3dxFWC0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Cir0mWHq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E08D606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E08D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Cir0mWHq
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3A18A205BD6;
	Wed, 02 Dec 2026 23:11:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796249465;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=LEaOPScAKj0LXbH2S/7sOxK55wYrzxGYHr3IKcbpvWU=;
	b=Cir0mWHqJAe5Ejg9m2ngR5/9z9GlvAAzAfPMBC6qwoFS8m7+V12XeuCw3x91PxZo5rMEDY
	rW3Cn5JuuuWsiKQjEgepQESb1AUEFbS8OuklxNmrsSovKWVWG23m/3UlxyEdeaskgXUu34
	trc6AOPLR5tCT3ozj2P1JSphQMRVQ3Md6+gRC480YjRxWdBu+JXKRFm1QKP2/8Gdi3BBoy
	qOn/P6Ek4/9MHSl/KTu8MNHser4UxCM1J0YDT1exDKiByv8f9yb5+Ze5e8c1RZ9sjKUWou
	UytDFEaDcbwzMAD/XWwDvWogYnsHwjh13hyDmIRCvScpa6ohsE69NiztFDKowQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796249465;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=LEaOPScAKj0LXbH2S/7sOxK55wYrzxGYHr3IKcbpvWU=;
	b=R2paVBAxHi9/M42ykwSZlfSgSttL3vysydXKFlG0uDGA5oEKHD8WXUdZRPDIOYAz0yTGnL
	ctsY5WU6y4DiPBKTRddk5+htrowLT3GtjXoquypgz4zw223lc/VmITwpT6smJqs6aYbO6v
	gBF+/oIM+R9Lu7lHeT+59tniXiSxrTXGPZsmk2CS2y+DmNPgqNXoMm0f5+ds1eZ5lCdoNN
	TMiHtXTI/sBPw41ydsv8qR4Ni7982ldHrEATrQhub94YK7l4B++ntrVkzyyeqPd7zhi2sq
	2NAWI/IzYLwKwpQvISDEOstnUN5tmbd2jHC/4SyXrBDmkNgRhlJQpIoDnHgmJQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796249465; a=rsa-sha256;
	cv=none;
	b=Dnz48DDnLEGpg/dZtIAlzqtY/X7t3It5MH9Cu1l3ZYxvbREVAy4jd2g1A4GbVCvo5ALxsR
	UxAbVYRWTexCD9GVP/VHvVrNnWmpV5AgDlzHXCL0Iyg3uxgw8VwIy80QPSMjs40M6ffN6k
	EE3F6jOR1CXWdYh6WlcF9yXgmUjlIO4OGfxyksI63SGGl6w56d8bRDvNJcbI3olq59g/L7
	q6bGv86q4QuPlUirLmsR1+Deo7quPBRpkBG367N4ZZl1ejXimE4WUBuFXUYzWtIe4uFcaX
	8Llb3UMSkoZlCIawYunOIBUfyLUmkU4eLi3LU8DVumj+UT3GE7Ue6sgg3kAZqA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=l.stach@pengutronix.de
Received: from dude02.red.stw.pengutronix.de ([2a0a:edc0:0:1101:1d::28])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <l.stach@pengutronix.de>)
	id 1xYsXZ-002Zjf-0N;
	Wed, 02 Dec 2026 23:11:05 +0100
From: Lucas Stach <l.stach@pengutronix.de>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Russ Weight <russ.weight@linux.dev>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kernel@pengutronix.de
Subject: [PATCH 1/2] firmware_loader: document missing "firmware-invalid" error
Date: Wed,  2 Dec 2026 23:11:03 +0100
Message-ID: <20261202221105.943808-1-l.stach@pengutronix.de>
X-Mailer: git-send-email 2.47.3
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

Commit a066f906ba39 ("firmware_loader: Expand Firmware upload
error codes with firmware invalid error") added the new error
code, but failed to update the testing sysfs documentation
accordingly.

Signed-off-by: Lucas Stach <l.stach@pengutronix.de>
---
 Documentation/ABI/testing/sysfs-class-firmware | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-class-firmware b/Documentation/ABI/testing/sysfs-class-firmware
index 44ca1b78a0e1..0a7dcd771041 100644
--- a/Documentation/ABI/testing/sysfs-class-firmware
+++ b/Documentation/ABI/testing/sysfs-class-firmware
@@ -29,8 +29,9 @@ Description:	Read-only. Returns a string describing a failed firmware
 		where <STATUS> will be one of the status strings described
 		for the status sysfs file and <ERROR> will be one of the
 		following: "hw-error", "timeout", "user-abort", "device-busy",
-		"invalid-file-size", "read-write-error", "flash-wearout". The
-		error sysfs file is only meaningful when the current firmware
+		"invalid-file-size", "read-write-error", "flash-wearout",
+		"firmware-invalid".
+		The error sysfs file is only meaningful when the current firmware
 		upload status is "idle". If this file is read while a firmware
 		transfer is in progress, then the read will fail with EBUSY.
 

base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
-- 
2.47.3

