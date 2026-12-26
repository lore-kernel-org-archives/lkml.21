Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298279;
	b=wTnVzAsjbw2farMCZy7vrW3rMggwV7EGw77rZdWPEnZVCPX7gj1pWAa85szLyXXFYvUZ
	 tGVbX4PacI2IuCmzZzkHY3Mhrrb7zbwTpclSJOkx7bdVjU75QbSGh1TAK5BO3qKP4HEf2
	 P6Hes/4qL30EVlGiSvWX8TR1GN/jDjzu/vXWKnRNZ8VI86sg5coZ6oo8FwslQMT7tz7jy
	 j+3uYgS5EHx7xJ3L4GKO6tiIMJcx2rb8GSqQgqgTUA0cK2MCqlQBrp+PjkkzXUrG24iQ+
	 6vrEwXtjlmYFV0/nLY3oFh+v32Va4GOTuTk9nJ4Od4eRWSlt/7j12v6IeuQvXGYVWBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S1ruACgydwAgGwpXnzYaIdXio0veNTnoxyYPiLS3Wk0=;
	b=UBsIE2dNzBzWwWnswsH6ZMZ4x3YOB+w8MExcGMSj9HZzlyAJ843jyyMR6GI3yyeOn9cj
	 PTmj2+u7Fm5XXkrckEZPsBg1t8EdclaQpDAp68teid/mvhRO0yRgB5h2W9dj9p5B3Oh/c
	 N0hX0PvxKovkz+oysnhCaOkjvtvnxtYZseHUxQE2Vrr10r6T8CvH59XiZEySyeaCn94Wx
	 KUbDXM5mG1N2HTVLHd3Fs18sORiYn7xDHal0JM3YcTx7/fquFETUUzTtzARsBIx7LW5f9
	 ndg+MZQ+Yqqz7rqCVFAr5yKw+B7x0P7g0omgNm6S34oAbfSjn858G1vaDIjU6Ty5+KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJQapylm;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31938606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31938606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJQapylm
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f72cbf9d45so28871355ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 07:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298278; x=1798903078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S1ruACgydwAgGwpXnzYaIdXio0veNTnoxyYPiLS3Wk0=;
        b=YJQapylmIfAkq46ZbQOI1mK1o8Rb4ig8Xu18ZybVD41NEin1NJO7sufkWSVj0uulbu
         O74IQYuEVxQU0knTg0phHY6FQhwWpZoTlHJGaVRLvvQuukI/bQPadfMDwtp8m8SRISzW
         0SrBO4mfhQLoa/4VEvAM7oh0WREFjqmqo8AuAkUn0RoNL9yRsgkQX2P/y0OEopcnygRT
         HvTv8Tn/uNSErPk0FTIEs0AeWmZuhHp35gB2X3RkR3EvsZ/tJ+aDlAuBiwUP5u9iJXTg
         yJA7gHgUNGkBBefjuaO4PJPVj5s7qMEQc9gafwV8H0BMADD62u75z3KarYygzvGbPoeP
         BDyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298278; x=1798903078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S1ruACgydwAgGwpXnzYaIdXio0veNTnoxyYPiLS3Wk0=;
        b=1hT9WS/eYGFE0XjOz8QXnrkY6g1N71sOqfP2zGKq8bTum/ID5HGif+yteJmZjQl6eA
         ODwRA1OI7Qc890zO35Z7PPGiGZwbMy4/KSqvahXdUV7zTIVHsf0M6QcyL56EXt2IldQ1
         s7XBKvMUMA2z+mCE82ekUjRiRzKd1z9L8tUoJh4YjF4RhNvJsfbVBbmGXJBD35ooLVT1
         Hn2CwJTyIkvqut08j2LUxleI6Y90Oyp60emeY2Xv1nEZWFUDZkhEfhTJm2szlabmarPa
         vU0lhmHxUd0Yby5+MX6as1j7KBmLX0TC3anXKF0QUPOaPbYo72gAOpWiX+Tl9efueXjt
         h9mA==
X-Forwarded-Encrypted: i=1; AL+hErGWmoRIoeAOpIcUy1iAK2bipmF7IzOdbTWdqHqMElMQnakQ3lS0XH7P73lEIDXWWXzUNofwOEggnXNx+wk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoBEgO8nR+ujOVaTCXBng+1Tgmmm/UsBp1NRrs6XykcZvie5y+
	kutDbvmuA7VPpYvrhIoraM7zvcPkh4A93+JP9pk8QHWq6AG8oXzjmnZ1
X-Gm-Gg: AZFdTZd7R7Fok/VNLLrXwf9z/t9yvey1lWds4MH2X3I3mpi4D7kqAq9wgmxOyimIcT6
	yJEbaN/jtyiq1eGlo+jQEtXDONDiCr2utoMfGOqbpzt/xnrgx+AGpDluPBRT4mgleZzI3higZ3t
	/s+UMp+n8hji1u2UvFwQCnsaKKzPDTqxJaDxVz8jxqggRdpVPe9WibmT5ORoW1hD4uhdYxNQBhi
	otA0Y+SfRcGeky8vS5Nu0CTacJmMQlZXY9fjtMIxBJ7V2wPBJFpuGCAy0lIHamLrsCvnruHnTrj
	g9ObSsCL+5Jpq/gHKUhtfFfyd8Y5S1LRvkNXPBkviTViM7Ypg66H1Q1tVmAqnOvRKGB4UNk4alR
	tZtgQPOK58nnZrRrKsxTM7sJ4fLWca7fNwvQ65pHsjh1kCVqMnndXlj8CnA8APsxUd3NeWf4bCC
	GwIwA+Z0HBecejbgcFflMKGdPLv4ut7JaGGjhihu9C1YjzyQqDdyo+hfE8vAQPH6UlFIBUf2+lS
	ouGlknZsDBrlLSeiqOw6g5FDPDJbIsxa39sD1DOvkAYBmAH81QsUkSUQKslqloqccLVbWSZxssb
	WXhjS+ZVnO9H7uahGzoCPflEpG4evsjWQ2Ig7rxkJxuBOA==
X-Received: by 2002:a17:903:3783:b0:2f7:77fc:1794 with SMTP id d9443c01a7336-2f777fc1796mr150427265ad.58.1798298278412;
        Sat, 26 Dec 2026 07:17:58 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b814c1e4sm45439855ad.65.2026.12.26.07.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:17:57 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Derek J . Clark" <derekjohn.clark@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: hid-oxp: validate raw event report size and collection count
Date: Sat, 26 Dec 2026 22:17:52 +0700
Message-Id: <20261226151752.1098692-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

oxp_hid_raw_event_gen_1() and oxp_hid_raw_event_gen_2() index data[]
and cast it to struct oxp_gen_1_rgb_report / struct oxp_gen_2_rgb_report
without checking size, causing a slab out-of-bounds read on short HID
reports. oxp_hid_raw_event() also passes a fixed OXP_PACKET_SIZE to
dev_dbg("%*ph") regardless of size.

Additionally, get_usage_page() dereferences hdev->collection[0] without
checking hdev->maxcollection, and raw events arriving before
oxp_cfg_probe() finishes can dereference a NULL drvdata.led_mc.

Validate report size against the required offsets and struct sizes,
clamp the dev_dbg() dump length to min(size, OXP_PACKET_SIZE), and
guard hdev->maxcollection and drvdata.led_mc.

Fixes: 84910c459d65 ("HID: hid-oxp: Add OneXPlayer configuration driver")
Fixes: 252c4bf1d931 ("HID: hid-oxp: Add Second Generation RGB Control")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/hid/hid-oxp.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-oxp.c b/drivers/hid/hid-oxp.c
index 2b6432fec1ea..440a163eee1c 100644
--- a/drivers/hid/hid-oxp.c
+++ b/drivers/hid/hid-oxp.c
@@ -308,6 +308,8 @@ struct oxp_attr {
 
 static u16 get_usage_page(struct hid_device *hdev)
 {
+	if (!hdev->maxcollection)
+		return 0;
 	return hdev->collection[0].usage >> 16;
 }
 
@@ -318,6 +320,9 @@ static int oxp_hid_raw_event_gen_1(struct hid_device *hdev,
 	struct led_classdev_mc *led_mc = drvdata.led_mc;
 	struct oxp_gen_1_rgb_report *rgb_rep;
 
+	if (!led_mc || size < sizeof(*rgb_rep))
+		return 0;
+
 	if (data[1] != OXP_FID_GEN1_RGB_REPLY)
 		return 0;
 
@@ -391,7 +396,7 @@ static int oxp_hid_raw_event_gen_2(struct hid_device *hdev,
 	struct led_classdev_mc *led_mc = drvdata.led_mc;
 	struct oxp_gen_2_rgb_report *rgb_rep;
 
-	if (data[0] != OXP_FID_GEN2_STATUS_EVENT)
+	if (size < 4 || data[0] != OXP_FID_GEN2_STATUS_EVENT)
 		return 0;
 
 	/* Sent ~6s after resume event, indicating the MCU has fully reset.
@@ -402,7 +407,7 @@ static int oxp_hid_raw_event_gen_2(struct hid_device *hdev,
 		return 0;
 	}
 
-	if (data[3] != OXP_GET_PROPERTY)
+	if (!led_mc || size < sizeof(*rgb_rep) || data[3] != OXP_GET_PROPERTY)
 		return 0;
 
 	rgb_rep = (struct oxp_gen_2_rgb_report *)data;
@@ -435,7 +440,11 @@ static int oxp_hid_raw_event(struct hid_device *hdev, struct hid_report *report,
 {
 	u16 up = get_usage_page(hdev);
 
-	dev_dbg(&hdev->dev, "raw event data: [%*ph]\n", OXP_PACKET_SIZE, data);
+	if (size <= 0)
+		return 0;
+
+	dev_dbg(&hdev->dev, "raw event data: [%*ph]\n",
+		min(size, OXP_PACKET_SIZE), data);
 
 	switch (up) {
 	case GEN1_USAGE_PAGE:
-- 
2.25.1

