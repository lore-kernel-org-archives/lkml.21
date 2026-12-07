Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662352;
	b=VkbIa8Y0sCgdmcbvaTyLnEzsYtSS3qYRX3pmi/p9mEAuYM11FegbjMNqIN/o5NyGGPrc
	 tycuaiFQL9pDA0HyPHqPmcaCrmfFkTfl4zq/F5oXmsFVpSFtTV+JgJ5E3ztV4unEDSUim
	 4wOpSfMUVyVaDgezci0p14goVFlIe4k+rti/E8sM0iMnQdkUnutAfjkKe/CavQCe+Tz0O
	 LQOVGWH9yaBSovn62ccE0ihQYEmLmVEufwgGGZc0HJI3dZyga8DLPZtukv47h7zKevCCJ
	 yXIDA6oEu88NRTWLNdejVy6XfWHNRk7lVGAub8ycjeOIpPsyfJNuSsyS7JgKKTu+lyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662352;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=3a2Dy4R0YxHlHna1QdxY0fUiUd7J6o4DXdI5zSGPs3U=;
	b=rg5pkepTuvv63Cz8ncPhkIoQluOzFT9PF/l0zgd0D/CgHYcMU4gS/yBgzTWLdywN2NKz
	 jjTHbEbtpK0VIfh6lAesef+RLgb1927tsyVPtyf1qpCD4tfuU2ueTsAmw7cMG9pCj/a27
	 5MRjkQtnf4BiQgm0w1RQvKTMSWgf61+ygdFZtv2mu6dVzDaRJISqYH8zEZAYLH9RhbtmU
	 g2/JHmeq/afCvVpsEpLVxFnec5MWxH+pCtcdPsTpI3GyTapUhp8rhK9+MUGTN1xPWeUna
	 /F5x8RBv+XauYg10oZEoZgpgYiWqACBaCl4Am/D+suiQtx79w8Bsdm6UxCjAQnMwbcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WFZq74PQ;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCEE60A2609
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCCEE60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WFZq74PQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B1B954E418F5;
	Mon,  7 Dec 2026 16:52:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7F44F60435;
	Mon,  7 Dec 2026 16:52:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 206C611EA15EE;
	Mon, 07 Dec 2026 17:52:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796662349; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3a2Dy4R0YxHlHna1QdxY0fUiUd7J6o4DXdI5zSGPs3U=;
	b=WFZq74PQarM/yexLM0sLkP1eP+SH+lK6U5m9yzR3pCQWRyg73cxFn9BJ7f+f6B3y6rakIe
	acgKeg/oOiaPnPgIafDlo3AmMCGT0nbiVZD2N5dDAqETYSV+wZgE9aKHEvTFCb/yZ8zZoM
	E2m4VVzvq5tjWU4YZmgdVTgts4DzzlD+qHxn7/17FndeQ90YRbZ7hfKDBgn+IK2mJ7nnkV
	YpGSpRnOXkFgsORZKvxlwcr8zb8VfMZFLoVJ0NnHHJLYks+iZ984CAyhwMTNezcvM80oPG
	Qdzm8KT4RS1lcNrDNqsOCJhnR3G41LVqlzqOk6PA+kO/h1CRlNdrW3tdsxFasA==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 07 Dec 2026 17:52:03 +0100
Subject: [PATCH v9 06/11] mfd: cgbc: Use PLATFORM_DEVID_AUTO for child
 device registration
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
Message-Id: <20261207-cgbc-i2c-storage-devices-support-v9-6-4fa27a0815d3@bootlin.com>
References: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
In-Reply-To: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Since parameters are now passed to the i2c-cgbc driver via platform
data, the I2C driver no longer depends on the platform device ID to probe
the correct I2C buses. Drop the hardcoded cell ID in favor of
PLATFORM_DEVID_AUTO.

Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
 drivers/mfd/cgbc-core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/cgbc-core.c b/drivers/mfd/cgbc-core.c
index be5893889d0d..1b45a1e41b03 100644
--- a/drivers/mfd/cgbc-core.c
+++ b/drivers/mfd/cgbc-core.c
@@ -71,13 +71,11 @@ static const struct mfd_cell cgbc_devs[] = {
 	MFD_CELL_NAME("cgbc-hwmon"),
 	{
 		.name = "cgbc-i2c",
-		.id = 1,
 		.platform_data = &cgbc_i2c_i2c0_pdata,
 		.pdata_size = sizeof(cgbc_i2c_i2c0_pdata),
 	},
 	{
 		.name = "cgbc-i2c",
-		.id = 2,
 		.platform_data = &cgbc_i2c_ddc0_pdata,
 		.pdata_size = sizeof(cgbc_i2c_ddc0_pdata),
 	},
@@ -350,8 +348,8 @@ static int cgbc_init_device(struct cgbc_device_data *cgbc)
 	if (ret)
 		goto release_session;
 
-	ret = mfd_add_devices(cgbc->dev, -1, cgbc_devs, ARRAY_SIZE(cgbc_devs),
-			      NULL, 0, NULL);
+	ret = mfd_add_devices(cgbc->dev, PLATFORM_DEVID_AUTO, cgbc_devs,
+			      ARRAY_SIZE(cgbc_devs), NULL, 0, NULL);
 	if (ret)
 		goto release_session;
 

-- 
2.53.0

