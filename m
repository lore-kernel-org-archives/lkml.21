Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090879;
	b=094EJvViC48tn265s3gFLm1WXZdeI70gU+Y9m+9px8xltStkHNvu4NzV1bkuaVZ0JgQk
	 N7OmPpvrxVxlBNpho/GdTSnx1i5l/ZVZdiwNKkyu9qJOhyTdlWq/1gwtoBxQXnQwArKOy
	 cdRYkOsQfWx4a+C5C86C9eSDHMlflVjXkD9N7F+zu06OzKQtU/P4pke1a1AsgcAxbmoig
	 z+2YEM+Hhc+OhNxnRLpF2rvnMA2o5QThA6foVCAFeFplo18BnuJVB399JB/SviFeZWKyj
	 8BbzaUNXsXnjdQEQBI6TiGKG1PpxhydmuGKrwnfUkmTfcrNgz5uj7epo3JoMINvwVfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=scTQFb12GSt2pJtMfnXbIutuDG+N8VrXLzmBqsVIVak=;
	b=5nGaG0WmtzUsFs1Durss1cbvkGmnJlfLkZTOrCyuO+oICNGmYnFnQ+iYUZlzmU/0SBxH
	 3wG7VVFyjfJiQzTvuOnLYP0LWziKz+yvZuIiVsBxFII+dfBASuwYVraA3H1/KGhmVH507
	 69s/XBLaGZsiSFShFQC2UHyT2E7tPVuITcV96/UrI+2VkssZvqv87YQ3d7wMnD+4csK4J
	 I4QEQVbnXXJSuZP0TvD0UQr8XUQ4EQUZxzWrm/6wfMQJfWe0poMwUIvC4TlmmNGNhEnMV
	 3uylqgDLmRMmU2fXkNvElucJB7tyCY//P5OiwYIx9cYWg66eU/ya5Dkt2zgWFicV7bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkF241rk;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E437606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E437606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkF241rk
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so5363656b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090878; x=1796695678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scTQFb12GSt2pJtMfnXbIutuDG+N8VrXLzmBqsVIVak=;
        b=PkF241rkUF4i6RMAjZcZVx648SKRcbRo/YPBkv+guFaHlUctUpFZDTA/PIg+0TydwF
         3o2HkMPRlNcrcA6H4hwt3pUoR+Hjsql6th9kRipUqK6TPJNjBbFBSz8atJ6aIrse4glQ
         5PnQyZCBeeWK9XJt2LGe+YwNZfDWTaGEG/DnoucHPFPjJg4VhAc65jiRBAUUzOEGz2ki
         W1sXPzqSG+vTuPaEctxsfV7TSlmr3R35SsS6404m/OGGwRQQ6YRn8G5eNabJrNebXN22
         QpJQi/97nEMTJG/p7osYuCHepwawxt4V+m6eROkqvgWdHctd/m0mpDwVqHn39fBaeg4l
         coTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090878; x=1796695678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=scTQFb12GSt2pJtMfnXbIutuDG+N8VrXLzmBqsVIVak=;
        b=WeSD6230k7Hc84t4Y9YPzqAEy0DP5Py+OjcbAI29T8zfak7hzcAIlWEJW0eJc5pz2A
         1gpocpLTMdT+qgSjKyuaSqQQFbvKUBNy7FWAsSe8lsp8RBNthRmPtO39hlYop9XHqN5Q
         4bQZGIHgDQAPcrTXYOCXg8OAVjwYVKmekS1SzG4h4wyKktvq8j0pn65QmL1eKA8Z1BIF
         /rlDzf0QgS8Cdl2boNB5oZ3tLOGavspRye9upyvBuTNDJDN3Z7FVcOcJorrzEEH9z3w1
         Y8MQqwL9pY8m8SelOBJMuWW8y5hnYClcdvhAHT6F5MEIoQzaBU/ZI3iXbZa+00KIQLja
         bXMQ==
X-Gm-Message-State: APuU4Z+RwbNfuvEA9PrZ9J+959dcykRszfg1Ty1+Kwm/NpX1ZrnswwQj
	DbvfmSV3c0PsU0xAVkDc9NDD8dkDmoimXXfdlQ5mUunql1lIiZfzVvWG
X-Gm-Gg: AZFdTZeB2fScv0oLUG88X6D7hMV9dbFQfXw7nQB4cnM1Sx55Cy9iY3b37bAkK26XU55
	UlhX3f01sodFyTS8qPl2b/OX8V1pf+V+gdK+NYq5MwN2sWRnRon6RFJP6yMJwfKy1ozFY6fLfAu
	A4HdLhedmEAnyV/B+XK0cwflD5E3TEdLbV5GlP45OoqcNfYJAPq4pPx5rNnDh5z+byyMft4VzV8
	8aBihT7YLy3RxEj5bk7g2IxDyt7HXBkmbo61RxVGN6eFxP1rGZtbgfHCiIxJgSgT/aomgkVaJj2
	pRpN5tzBbj5Slk3magBMtWbF0x3oUMp18VgEusvQdfwbxAT6cLEcWsiErnRZ7S9071CjUk74+nW
	b2/Xjyqd0Sa2rMKQTP+oBtIZX04X2/wrEAnrCI6wznrQ68wWaV9HlYG9SrPhq4ZeE4AFKWLfa+d
	w9A5I7cm1mKq5DVT9XM1RByfzLsxOHMnKv0lmjqVmRtcsYrXRh5wyBHwwjLf00rM2BYKRkTNFsB
	w2mT7/YyMn5h87WiTeHWhdzhI0nPPvL0OW27PK1mECMGG6/DNzbsTGe4855kZh7ZJGAqL5bduEU
	LVtC5RkIx0KDTebmOz1Mk0meuaeaU7sWW3EIZvBlyMM/TQlS6WQOBD+MDGdmX1Xsfr2L4VS8zhK
	445QzPJ3OlLjzQcVfBsdv3r54lc4V/PThdDCIuPpumaPiloMNGlnkExeugxV5cOQ8yg==
X-Received: by 2002:a05:6300:404c:b0:3f8:63f6:c8cf with SMTP id adf61e73a8af0-4014c051a43mr38285838637.55.1796090878376;
        Mon, 30 Nov 2026 18:07:58 -0800 (PST)
Received: from sanjays-pc.govzhome.govindz.co.nz ([139.180.95.49])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea7c38sm19147806a12.2.2026.11.30.18.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:07:56 -0800 (PST)
From: Sanjay Govind <sanjay.govind9@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Rosalie Wanders <rosalie@mailbox.org>,
	Sanjay Govind <sanjay.govind9@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] HID: sony: handle RB4 PS5 guitars that do not report a battery level
Date: Tue,  1 Dec 2026 15:07:04 +1300
Message-ID: <20261201020704.3545243-3-sanjay.govind9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201020704.3545243-2-sanjay.govind9@gmail.com>
References: <20261201020704.3545243-2-sanjay.govind9@gmail.com>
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

Rock Band 4 PS5 guitars report their battery state in byte 30 of the
input report, with the charging status in the high nibble and the
battery level, from 0 to 10, in the low nibble. A level of 0x0c means
that the guitar does not report its battery level, which is what the
CRKD Gibson SG and the RedOctane Games Gibson Kramer always send when
connected over USB. SDL handles this level the same way for PS5
controllers.

This is currently decoded as a discharging battery at 100%, as the
capacity is clamped. Report an unknown status instead whenever the
level is 0x0c. Keep the capacity at 100% so that this does not cause
low battery warnings.

Fixes: e4bdeaef0351 ("HID: sony: add battery status support for Rock Band 4 PS5 guitars")
Cc: stable@vger.kernel.org
Signed-off-by: Sanjay Govind <sanjay.govind9@gmail.com>
---

Notes:
    Tested with a Gibson SG (3651:8600) and a Gibson Kramer (3958:5600),
    both in PS5 mode over USB, which always report 0x0c in byte 30. Before
    this patch their batteries were reported as discharging at 100%; with
    it, they are reported as unknown at 100%.
    
    Built hid-sony.ko with W=1 against the 7.3.6 headers, no warnings;
    checkpatch clean.
    
    The patch and changelog were written with the help of an AI coding
    assistant (Claude Opus 5.5).

 drivers/hid/hid-sony.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/hid/hid-sony.c b/drivers/hid/hid-sony.c
index 50f5ad6bbeb4..7a25f5acce88 100644
--- a/drivers/hid/hid-sony.c
+++ b/drivers/hid/hid-sony.c
@@ -1159,6 +1159,16 @@ static int rb4_ps5_guitar_raw_event(struct sony_sc *sc, u8 *rd, int size)
 	charging_status = (rd[30] >> 4) & 0x0F;
 	battery_data = rd[30] & 0x0F;
 
+	/*
+	 * A level of 0x0c means that the guitar does not report its battery
+	 * level. Keep the capacity at 100% to avoid low battery warnings.
+	 */
+	if (battery_data == 0x0c) {
+		battery_capacity = 100;
+		battery_status = POWER_SUPPLY_STATUS_UNKNOWN;
+		goto out;
+	}
+
 	switch (charging_status) {
 	case 0x0:
 		battery_capacity = min(battery_data * 10 + 5, 100);
@@ -1178,6 +1188,7 @@ static int rb4_ps5_guitar_raw_event(struct sony_sc *sc, u8 *rd, int size)
 		break;
 	}
 
+out:
 	scoped_guard(spinlock_irqsave, &sc->lock) {
 		sc->battery_capacity = battery_capacity;
 		sc->battery_status = battery_status;
-- 
2.56.1

