Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353720;
	b=bwUl8KKLuBh8cs+lBzh9JrVRkr4vRx5MxA49bxcAWH/I+2YCwjgcilZJ2CGAr5rVyprA
	 U0lt/fa2rYyjXpv+ON7mxUws/XpCq6kHTv+55PqW+2zPlqQWjJZ6I412U9Zso5gWA+kiv
	 U3WqQlk/2Elzpq+FdYfLT3Hdk1Mcr2TVC2uZWZazygmFvqyfeskr1qyX5OBAT9zVNIKPW
	 Kp7Jx/V9wUhVV/uiqbP/qDtWIzFMKwkvDPrJ6nW3xvIo4Jmy7Li29MMlxMIdbt2N7se6a
	 aOYSaWKYO48XV5ufC/7hxFls4QTpp1kahR0MtH3Gxg/bg7dggb3D07ziy5Heva/w5tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353720;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Avjkbw0/wOCsOhpaIIl7xgaaVvHrO4hf5TZ5h0XiKdQ=;
	b=voWy/4plqEKBqAk8vdWZeCpiAEEhNrfJW17gWWpcDAiCpI5Kn9sfmYe3mLtPTI9GMvO2
	 iD60MbY6ebwhZua2WabRrpp8Smwz69NPA2EreeWCK5XDEnieM3WoMnl6zrmb6/zDurdaQ
	 o8DTQ+g71zedSsAmJzpRQu1z5EgxcpVrCFj8Y8E4KHfHK+TRpdsy8kpyVeCscV+ZwbNdK
	 kQ4lQo8KUWjHOniJLr9w6NBI049ZDndMa5sGtOM6RaRvkdwewJ2bQ8sfkUQPJAPk9tSjw
	 oYxa3JmNKQezHqwJRR4wIK9LHFRXMHTnx4NoMuNI7VGa3RMyJmfME+bAar+6T1W1TZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HGEyY0UV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA00B606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA00B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HGEyY0UV
Received: from pengutronix.de (p20030102af17cb0001c2620096965fa7.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:1c2:6200:9696:5fa7])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F157D205C79;
	Tue, 15 Dec 2026 17:55:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797353714;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Avjkbw0/wOCsOhpaIIl7xgaaVvHrO4hf5TZ5h0XiKdQ=;
	b=HGEyY0UViY54BVR6Liia65Oc/ajNqCfeLNWgpQeEGNg7Cul7rloMFT+1IbUq4pdQhhtmNi
	a2h1HZ+xf1i3kDLiaU5Qlowbm2grtCvAazBu43GC68c2cKMqOdzAWgkIrRbrN2EreUUs5S
	gEVN52n7dTRwWGEQVn3IyM3Xs6E7Z4EbrZWrY7GiVRBbxBImj8X2pxXhof45Qea9rYzxeh
	VoFgQk8A22TTinOsKQCv6wmXJP5Mjxg2qJoSNvQ+vzxh7MnsO7m+yxprVnVsPRMP5HCL7F
	XGY/526x7lq0wOx4HZGzS43e/PuJBIXJCTiWBz30SWD2CAe0XSCsZHYxSBI1Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797353714;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Avjkbw0/wOCsOhpaIIl7xgaaVvHrO4hf5TZ5h0XiKdQ=;
	b=fb8R9cnJLpxdR7NUM4FTB+Bb7sqBzeMQEiHWbJRLIVkwZIFuoh/0swHw1D0eVRsxn5LAsC
	gu6YQC3PlRgWpgIjby1ofSpAfbYQk8/UWB/UHQIedCmU8PZKQFgcWZwXevzfCxIzvzuJAQ
	xzGD/LncWMcouETzBKDJP6bMcOy1sVTamuR/jkLUraejiC6HgguU4+wwkCf2CM4R6QWaXz
	EKYP97oF4LQiuQKbxWFtXntn4xj5X6CkL6tFiQY8l31IAx/7BR/uA/6sPgzyI1rnw/u+a2
	CG9YR9hTSvfAF4ndh6W1v1BI4f0FG4vPJ4WlzKdVnhwom4U8/aW3U5/0SdD+rA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797353714; a=rsa-sha256;
	cv=none;
	b=fLnxaQ2llDGz4Uu6Rd1qBxVE6XWHceGIvB9xVPcNsJPYpxAy/jG2YvKuIfwlK8CmVQ2akQ
	F1H0VI7C7BI6LKcJZFM67PCWackvpgiAL9SacXhowpzrEKZW2Pax83fev2lHxDIB5GMvgs
	dDlBNQ7pC5U1qpa8IAezO6IqmD58BC4EeTxOD63KfNeX1WhT8PbZvEHfJByfhCDPLOf2GW
	4ct7LP8Znc8A7WipPgXDSp8DhD9OVDcHbyjO25EW9f+YriuuItb+If2VeyF/XvtPnDSN7l
	WWCH0nr+0Y+dDTOMvm2xxPUW3IPKs4I8wwyWeggIiuITqco107P5fWzAIlmeqA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 17:54:54 +0100
Subject: [PATCH next 2/3] siox: siox_master_release(): fix memory leak of
 master buffer on device release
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
Message-Id: <20261215-b4-siox-fixes-v1-2-dd1090dfb875@pengutronix.de>
References: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
In-Reply-To: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
To: Thorsten Scherer <t.scherer@eckelmann.de>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@pengutronix.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Gavin Schenk <g.schenk@eckelmann.de>
Cc: kernel@pengutronix.de, linux-kernel@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Haotian Zhang <vulab@iscas.ac.cn>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1094; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=89Dw21iT7P7tGuzE1k0J+24NPleqDO889V6ozr4YPyU=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWLHjWZsKy4dhaJ1GufJ9ne0vqkhc68s0qWsp8a89p5
 4mn35Sc7ihlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBE4t8w/Pdel16ekv9Iem7l
 /mj/9YsKGidHnOq5vT7G5/Pmjxl8etMYGRqeido4MnKcdrbR39nWFtjpUMkfUyL2tEWaVVtPZtJ
 hTgA=
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Haotian Zhang <vulab@iscas.ac.cn>

siox_device_add() grows smaster->buf with krealloc() when the first
device is added, but the buffer is never freed. siox_master_release()
only frees the siox_master structure itself, so every unregister of a
master that had at least one device leaks its transfer buffer.

Release smaster->buf in siox_master_release().

This patch has been created with LLM assistance.

Fixes: bbecb07fa0af ("siox: new driver framework for eckelmann SIOX")
Signed-off-by: Haotian Zhang <vulab@iscas.ac.cn>
Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
[mkl: convert Assisted-by Tag into prose]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/siox/siox-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/siox/siox-core.c b/drivers/siox/siox-core.c
index ea1ef0a5c991..bd50ee9bfce9 100644
--- a/drivers/siox/siox-core.c
+++ b/drivers/siox/siox-core.c
@@ -673,6 +673,7 @@ static void siox_master_release(struct device *dev)
 {
 	struct siox_master *smaster = to_siox_master(dev);
 
+	kfree(smaster->buf);
 	kfree(smaster);
 }
 

-- 
2.53.0

