Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893045;
	b=t8ATKOwb1DUkMD/7fRvo2FvYORbRQHRhATOQe2uNmCYke8djaSOnb/Uaj0HGuntrgUDM
	 gJOhtEwKGHBrGRyXzozAte5ULENEB3iMSDyK3BbfKOQbTpECiu1gwI6B3Rtg6DUoetvGU
	 eL9JvWMzAZjsagtXYEBDgrN8z1YgQH1AQoCartVnyCrCUYMBjsbA0LsTxp1dFREW7bNZQ
	 EQwUMnH8v01boch9SZyf2Lvv7jQ30I7UBft8yq4M7upCBneWR7MMNp98NmUt+jhnTWqhr
	 /+p5QMNe29baWNMIXtxaYOusd8lrY1mX8aljVJ7EL+TjkCak9Offeo1okqKFG58ZSLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893045;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=awLneXUf/VHBp3+0ELeZnZyPfwGcAiRaTBwhweAsc7U=;
	b=4KIwegB3qv09sq4+8p7SwvLQgcLQziuC4Lftsc3RA8aHZ+s/7L7bAMM36t5e794NB0tc
	 SkKMcGEoJr17p4EIalopAR8QOYKAX1tSlkLtRlriOATUxFvVd7W0aaWiqm/an8ggzZxMW
	 32BtqqSGDAs9HpfiVXlDNUlUIxqdP6XrAQAaUb8OTiP3dLwCDSD2zO16vbW6h6s58MQtw
	 +fYGyqOCoD4l1J5cZWSHxkjjhn5j7ahmw9GXQS3Tl7Zr4CrIcmxmRfNGAUtoPHL16IqTZ
	 a+eNzFfKeK84n1WN3w7/GGjpyoVCwsVFYsfoUvilOER4uIKdovhvNQy3Sbu26UtGHBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zp17nUIO;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B935606A31A;
	Thu, 10 Dec 2026 08:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B935606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zp17nUIO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3B2001A1A0A;
	Thu, 10 Dec 2026 08:57:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1023C604ED;
	Thu, 10 Dec 2026 08:57:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4B1E511ED056A;
	Thu, 10 Dec 2026 09:57:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796893042; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=awLneXUf/VHBp3+0ELeZnZyPfwGcAiRaTBwhweAsc7U=;
	b=zp17nUIONwktkVT1aYbkfrtKwcKhRUX2oVTbtwATt9kADiCuf9NXq3/l8D8jmrgzppUyJo
	YPXg4hh+XOqIuFtBmhW79qF1pM0lBSjZyDl3PmD1hrRA8zvY8Ii9C4Rjikeoed1qzWM6i8
	RlPpltAnldYFXnu4lPEEeug9Y7awxkICtr9g7RKmLslHzfxBxIhI5l2hNv6SZYMahwnp7b
	0g10fI937AzeXANEMIwD4Fhtb48oDd/Kr/KPPYqPmR17h80n/insQw8pnTTj7By0hKIKd6
	F8xYvS7zGv5C2/3uneFBAUQYCCEexwXn6c7wiU12/GvELczcmRI7H3JkS8fugg==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Thu, 10 Dec 2026 09:56:40 +0100
Subject: [PATCH] reset: remove incorrect reset_control_reset restriction in
 doc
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
Message-Id: <20261210-shared-reset-doc-issue-v1-1-8107a445b1ad@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrDuQBAzYq0gXafKr04XKjJaCe
 PfGdvkt3jvIoAKje3OQ4i0my1zhbw3lKc0jWEo1BReiD96xTUlRWGHYuCyZxWwHd6kFYofofKI
 ar4pBPr9x//jb9ucLebtudJ5fN5wwp3oAAAA=
X-Change-ID: 20261210-shared-reset-doc-issue-9a5ee69e601a
To: Philipp Zabel <p.zabel@pengutronix.de>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 "Paul Louvel (Schneider Electric)" <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796893038; l=3338;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=CRkUWdGPqj8QVGqUr59Y0h5+TuPPhk+OA+4J0CpQHf8=;
 b=CAICU/5nw/nZ0h61wtBW4xVWc5dMIJyTpYANTpKNxNXeffHqH/0VnNPn4tG0UVHIB8LmOpZRi
 0b7Bs56vOaNDK1gZsQFYzihSgObcYfbO7xIyYe9d+w/JBboGu9rCHIM
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

The kerneldoc for reset_control_get_shared() and its of_* variants says
that reset_control_reset() is not allowed on a shared reset control.
This has been wrong since commit 7da33a37b48f ("reset: allow using
reset_control_reset with shared reset").

Remove the sentence from kerneldoc, and also update the main reset
documentation to remove any ambiguity.

Fixes: 7da33a37b48f ("reset: allow using reset_control_reset with shared reset")
Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>
---
 Documentation/driver-api/reset.rst | 3 ---
 include/linux/reset.h              | 9 +++------
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/Documentation/driver-api/reset.rst b/Documentation/driver-api/reset.rst
index 932699c57d1e..9020d78141e8 100644
--- a/Documentation/driver-api/reset.rst
+++ b/Documentation/driver-api/reset.rst
@@ -108,9 +108,6 @@ Triggering
 
 Consumer drivers use reset_control_reset() to trigger a reset pulse on a
 self-deasserting reset control.
-In general, these resets can not be shared between multiple consumers, since
-requesting a pulse from any consumer driver will reset all connected
-peripherals.
 
 The reset controller API allows requesting self-deasserting reset controls as
 shared, but for those only the first trigger request causes an actual pulse to
diff --git a/include/linux/reset.h b/include/linux/reset.h
index 9c391cf0c822..51066448cf90 100644
--- a/include/linux/reset.h
+++ b/include/linux/reset.h
@@ -388,8 +388,7 @@ reset_control_bulk_get_optional_exclusive_released(struct device *dev, int num_r
  * about shared reset-controls in the reset_control_assert docs.
  *
  * Calling reset_control_assert without first calling reset_control_deassert
- * is not allowed on a shared reset control. Calling reset_control_reset is
- * also not allowed on a shared reset control.
+ * is not allowed on a shared reset control.
  *
  * Use of id names is optional.
  */
@@ -541,8 +540,7 @@ static inline struct reset_control *of_reset_control_get_optional_exclusive(
  * about shared reset-controls in the reset_control_assert docs.
  *
  * Calling reset_control_assert without first calling reset_control_deassert
- * is not allowed on a shared reset control. Calling reset_control_reset is
- * also not allowed on a shared reset control.
+ * is not allowed on a shared reset control.
  * Returns a struct reset_control or IS_ERR() condition containing errno.
  *
  * Use of id names is optional.
@@ -586,8 +584,7 @@ static inline struct reset_control *of_reset_control_get_exclusive_by_index(
  * about shared reset-controls in the reset_control_assert docs.
  *
  * Calling reset_control_assert without first calling reset_control_deassert
- * is not allowed on a shared reset control. Calling reset_control_reset is
- * also not allowed on a shared reset control.
+ * is not allowed on a shared reset control.
  * Returns a struct reset_control or IS_ERR() condition containing errno.
  *
  * This is to be used to perform a list of resets for a device or power domain

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261210-shared-reset-doc-issue-9a5ee69e601a

Best regards,
--  
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

