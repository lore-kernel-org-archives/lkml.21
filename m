Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148297;
	b=whrShzUZUBJYpZh+/qZvcV8XQq/Sy557TjT8navNoYAfhhJV+CGF9FaBiim6dE67fL31
	 +EFVTcyg5szi8zgrUmQFWW3tVnK8lbxnykkpx0C6K1CWr165YYyNIIztbWIByU1F3ObMB
	 I745gW7mKhsEpF4lkSTmpiHdf51g+y4i9u//sXLn5zZoTsv4+cq4IzfDBXVPZBFXivfR0
	 NS6BeseQ4JnRKRHKWCacq6D3OFs0yjqf5+pykW75us7OgxSMjn6adrl14f88d6PkulDhm
	 VTEk5wVYItvgyg1AIxMMFKG94h1FW2yO1Eut/+cROV3JX/NqO6lVcLb0vlwafcKpxzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148297;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=GB90rCXBQ2n4qXqXUPtGOZ7G4MR5trAoJA3vrrmAppY=;
	b=BFhyf//VBWa5sYKVIVJ6oPYfx7flcqzu7Yy+f5ym03qjDU+xUcIK0eWiSggIqCrWr59S
	 2yWA2/nsEVWgVcK4DZa1iw7dmL93WyqbQ9JnDtQgYVZugbjvksbOoeI8aRCikAkHxLymF
	 GxY/I2Xep4EJOmHhesPztWcfVpDKcJxEmH6V99LZ7C6wgTOtOofWidoQ9H0ukdC66GhWJ
	 CIsisnHvACrTVumXWivKrj77ZQDGrLqJJQamilhHc8kuj1b4ZSFH/c7Kz5cQQ7chFd4Bc
	 SOOybiCzvNotpZG2hsVOVV2ci1dUPGJuaSrvRvc/Am+z7UtTB2VK//qL1MLb4xA2SNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=NtSeuGjS;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 709F7606A682
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 709F7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=NtSeuGjS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797148294; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=GB90rCXBQ2n4qXqXUPtGOZ7G4MR5trAoJA3vrrmAppY=;
 b=NtSeuGjSv4qmQub6yF1w8oB82CNBJwU2S0eiNfJK1xX6nLsSZqWvZjuqQtyqO+u5KB1Cd
 kda0CjZ7BOgLWHJMqE+3vgKTRVhxwnWykIRnHOf7yV04GU/bExD8kJ9HX8QTYUOiqijPkkV
 3j2MWuuM7+E/uTxKwoycp7kT8n8QEFPF5C1pZM/HEF9tLVYyl/V/Zxdtpkqyi33S0/UhiqK
 buPD5X2lryJ65WIQAUdUHJVlEznwvi0FdWa8r7Cn4i+ye0q5RPVAQjG7w7Nc4Eq4/ElKP55
 yWlaKbHfwGaEyNBNJO0x5Ultx6iFD2oo/Njc3P60y+zrTThH7rdOZsBC5njw==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xceMi-4o5NDgrr47U-nf1c;
	Sun, 13 Dec 2026 07:51:29 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH 2/3] HID: hp: Ignore out-of-range battery level reports
Date: Sun, 13 Dec 2026 04:51:14 -0300
Message-ID: <20261213075115.553207-3-sofia@schn.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213075115.553207-1-sofia@schn.dev>
References: <20261213075115.553207-1-sofia@schn.dev>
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
Feedback-ID: 1293540m:1293540aeMqBQq:1293540swXQT3SD-p
X-smtpcorp-track: RT5jdGX9Px2O.b_B7MuShXDuF.x5yfBQBP6-v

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

