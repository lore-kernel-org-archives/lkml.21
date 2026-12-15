Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363365;
	b=HfiOCU7WatnuYZ1cVUJ6Ld4WP6SBcFMWfDLJ513DcLw1JXFWdV3FXzb319RcNMwnlLCp
	 proV/EFqFhBAT/L6hCFUvQvLkBgFx+xMBTqPNPg6ZnlFrRVcL+9g+B0DNMd8S+ENX6p6Y
	 raRp+lq/Xnjc+pKOw3P5qBaW97ZojbxddxsPKEXOeBAxj/Pi8Mjl0kCaCvYk33w7eC5mV
	 +4FBRtT/s5+XQL9MZkfDNkf2MocoqI6UYs2BEeOorydA2cMYlq6Ty9wyegZY6u/JKmOUV
	 zGhKLuYldYYd2A01oQJ7Rosn14N6+VCG5DO4BZg2ZzrJtJKKSa5TWGFxbOtDSULRrNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363365;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=GB90rCXBQ2n4qXqXUPtGOZ7G4MR5trAoJA3vrrmAppY=;
	b=4/ZV1W4URwBuWoE90IsYqt776GxivfoXN8465zrueWpDWRgMRndiwGYE4m0pOVVv6xNs
	 FwR/Py680r7D0i3IYuBI/JPoi3MFdyMtCrDD637ESgyMA+Zhwow1opeUIsPAecftq2gGI
	 QOrB+6vtMLPyUpA2V5q01KPZdFxrdnx7Bh808siqVYrbE1PlMPOatHkGdB20hM4S/eFLD
	 9SPAxndFUTP/z7exldpMU4ClcEvnvNt7HgZbhmX/03YRu9zuzSyUu54LG9xiPuDzNvo/z
	 hTZaAz910MW/8lKASWDZJiHy8h8Kuu+ijbDHEvRaNiNEPi5KEdJM8301tM9n59P3oKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=bds2eAIK;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77148606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77148606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=bds2eAIK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797363361; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=GB90rCXBQ2n4qXqXUPtGOZ7G4MR5trAoJA3vrrmAppY=;
 b=bds2eAIK6LCjXw3p9gdK4V90Gruq9XxecnruCQNk6gKTo1a0FgyXpfRNPHi5k6pRM29do
 3fcgauRDN5xzaBNXtxaX8LXJ+2J+vLIlMSrymwzuJcqXujd2CUKdmkxJmbkPH7zY8OrTKsr
 /QGsq6cafRVoTLeuigDFTbwZmbaQw4HzVLXFWn4Hj92EYB8tCk1kNOfvQCdTbvVVbM37fzf
 X9CunvoguTCTWaocsPTjMk4VKY/piheaZiQtHJJGQsZ9zVF28AxtTB8YfdLQydtqQicVrVM
 tg4OV4v/OFYWEDk69PsxmrKMigRH1nq00Vn2ljKwx/YG2TCcNL18i87klA0A==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xdYJZ-4o5NDgrvgcK-e7yN;
	Tue, 15 Dec 2026 19:35:57 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH v2 2/3] HID: hp: Ignore out-of-range battery level reports
Date: Tue, 15 Dec 2026 16:35:45 -0300
Message-ID: <20261215193546.134076-3-sofia@schn.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193546.134076-1-sofia@schn.dev>
References: <20261215193546.134076-1-sofia@schn.dev>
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
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sd2jgnMRXI
X-smtpcorp-track: gXQdwufZ99bp.d6ui33OIM0TX.jffNhwOt0QF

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

