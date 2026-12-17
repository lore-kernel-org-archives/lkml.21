Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544688;
	b=mWT/qCcZdSo+XEfKpyGYHgU5Bqcn3AVVTBWiTXyzwpuJ/45o4k7Jf7lM40Zh53Ceb8c7
	 7V4JOk1tDoR3UpBi/SWJ5iqEdPywVsh7pOZdyMtXM/tYQGRcIEDkt4UV4oKm7Ko2udaEc
	 5WaErWmq+5nD7wF21PfAE4v1+GoWK1mBHVzd9RYdss0lO08z05HkfB8ihLaEfIgmHnF+h
	 GajKOSz7MXRiUQh86ANrctqZgn8yZvbXbKhQzhxvgyAb5yJAIp4qHhDcBEb6XTiZV1KBb
	 aYVJHeUZDepZv3rGVWac2XY7zSEVqCSkdSgvzVFjOMjicq+vNy7/kqZdlykFax54pOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544688;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=GB90rCXBQ2n4qXqXUPtGOZ7G4MR5trAoJA3vrrmAppY=;
	b=tROOvQVi797VDuNrP7PSX2eRGAAK4L+6IHYthHTI4HeqZ8ECNuBGdbkyrDdNtljgpGft
	 erc7CkqHIjvC1gm18miUQO6McrrPzOf51DRozSUcW3T8Ld3nVBnLTGhBG5mnlj2g38IM3
	 L+AJnEscP5Nct4qKIhpCXotczhDmgIxIgPDfaXjdkqC7+zVisaBDv4tp+7QjBMd/tBoUU
	 lj0K6B0n68Kam3d4YnQ5JCj7HIZuooH92Z2IuuPt7CMGm172j9NKyoIFcK7Oz7idQZUE5
	 6SzVbyxSDvYoEd/avut/Xyc+o2NXMKPFSN6bqGEieerTteMGJJkLE4j3CqO2UadED1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=Uu8RCcf+;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0765606A680
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0765606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=Uu8RCcf+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797544686; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=GB90rCXBQ2n4qXqXUPtGOZ7G4MR5trAoJA3vrrmAppY=;
 b=Uu8RCcf+lzYYJwOvr6uyaDh0FelxZKIYPYIp8Osg5Ejj8UnV+jno09ZYJ+3pYtcDoi1PL
 asIT9+xhI89FskYDtnCyLRkcBksau5X3cmP03iGC35RMeVWxRslKXXEb+/HoTwtqrG4yhO0
 MImkq10kOJhgHD9MsFBHQySmSJc5UdM2JFBrxJEW1NDnKSXzdN4//iJRV3lJErWai1YhmVZ
 0tD6EkY7xFTw8BVlQuZZJSwzWOYq/gHt0mrKlsZ3nIIp02DA5a/xhhJtmRXbA3Sd9Um6/Wj
 JvO/Uu/5UncnzpHyPYQN2nccb4KpB5CAUs1LeiauewpwzZNCtSJEqFgcK5Lw==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xeJU8-FnQW0hPymoy-KhAX;
	Thu, 17 Dec 2026 21:58:01 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH v3 2/3] HID: hp: Ignore out-of-range battery level reports
Date: Thu, 17 Dec 2026 18:57:51 -0300
Message-ID: <20261217215752.707057-3-sofia@schn.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217215752.707057-1-sofia@schn.dev>
References: <20261217215752.707057-1-sofia@schn.dev>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540skRoDFb9V-
X-smtpcorp-track: N_qIAgZMmfen.ulV2UffQjmq6.Cgg12A55gA4

Check that the reported battery level is within 0..100 before updating
battery_level and notifying power_supply.

Fixes: cdda4107e527 ("HID: hp: Add support for HyperX headset devices")
Assisted-by: LLM
Signed-off-by: Sofia Schneider <sofia@schn.dev>
---
 drivers/hid/hid-hp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 70ab2cc341b4..01733e5c95ed 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -209,6 +209,9 @@ hp_headset_parse_battery_event(struct hp_headset_device *drvdata, u8 *data)
 	if (state1 == 0 && state2 == 0)
 		return;
 
+	if (level > 100)
+		return;
+
 	spin_lock_irqsave(&drvdata->lock, flags);
 
 	if (drvdata->battery_level != level) {
-- 
2.56.1

