Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017372;
	b=ZvHx/dr/ywVqZ0xH7c7cwvSFPbCqcEYC9Q922PdP9LJnbnG0MjbohmQp9+M5j4Gah2iA
	 D3F/BJDl2bEceVIHHzZ6nzHtcD3MlRnb9JU5cT7TaHUDYfUqVrfKpk48y2kHXDUWtP1ft
	 wxf98MItGkTP8nvGx6AcCFaNnPfM79KbVyUh0SwXE+jZzhinUgfBjtdTw3xQIvA6MvIf8
	 hy+xcZVh7MXr0kMs8Ui0LsYorfJIYG3kvFlJyOdi6bKGUFGE8kqcgawZXIVup3dKq53D4
	 DucPJ5ftq5k+rH7sWZEGjPpPLDUqR1nplJiyoFRwAlgMZmS0hngAbJw/XGSWSug9FRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RjSuaQtbCjYXvVI9VQub7/KjudjuXpXK4KPMMsOzAWw=;
	b=CCEy6SbiRROBd9ebkg4ewdtS/5RQ0AcYuaAhK5yT0Ek5o5Y8xMuYOv22UVCHZniLkd5W
	 08+AG8bLuU4IcIJLmWsRawrh6wgi3FJEx6pwWSdH7nSMSwfbF1LFw5tcDQPfBiLHFKEg/
	 Hl/R0jmiM88FWEiPpiOcAInXEgGAAuGFFhuh8y3fgo2D/UiBWMCHCmR8q6jdL1sodkKdq
	 p4vviDwTbzNuULRb+OatgK2+zpL9eKE1DK06HFiAbyccC4U8SS0nGs6lbssDdeDPKG8Bq
	 UyLr1MeVYWXRi8/JpBxeQvKqz85Z2G4jbgEE62heDDtJ8EmSFKqJiR8/8kyjZK9yY2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMUEruvP;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF46C606A331
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF46C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMUEruvP
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so3194887a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017371; x=1796622171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RjSuaQtbCjYXvVI9VQub7/KjudjuXpXK4KPMMsOzAWw=;
        b=vMUEruvPL+I5a4QYQZCpEZoVwNGLloEwnEiMhL8D8rdKy9kR4G1N9CXJ7Ce2nhEMxN
         TFR3uh1/cApXUW35yDB9rhUIfgzpr1jRnlEYxfg4th/VrwSan2ehLmkp25rduUq53lkW
         /lq7qN1d0u1InchAKe/X45NUGQtZfU9H6T2V4KtxbQli0P+LxWAh4bZ/IX/DNoEmHbff
         U5Uj+aHbFSVafcFZ3jXQHjPXJLc2bOywGJxI2ghFM/ATD3iGgWiAQ/RpdHaJoJ/DfGxK
         Pub+tpdF4ommQUXfez1Aa+aGB5W5BNaN0hv9oBnyUzlqWkzdrF4orQ9wZkCBTmXwCKQO
         bs7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017371; x=1796622171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RjSuaQtbCjYXvVI9VQub7/KjudjuXpXK4KPMMsOzAWw=;
        b=n09QmB57eK6b69kvBconZcC0yIMK6G69OI+9/mZK1C7bQocIiQBjVk6zH2dA1/LiFa
         dT6ROSP/fKolX69+BvAzryPU3FhsTqAXMJH1qN/uWxHPddOcOKcbD2sf4gsCVG6x2caL
         cOXx2t1ftrV/riQhY7rUJaYpAdrBfjSUWE609jS/nGLj1eJChWW8G/ZjPiuGnIoPXM/N
         xssKqUvhKuX659FJTMV7TV3ZxynYOVAuq72RYicvVLo8C5Coa1o2GFN7rqxv4G4ToVXM
         kRObnAKBhQofLOl3RzGWLMkb83GnCLSG5zNzeo+DNuU0hRMNO3+lA+4uXF7H2T2h2pWy
         55AA==
X-Forwarded-Encrypted: i=1; AL+hErHmUxIO07f3PQ2JTGlG4K9nd5UJDA20N8ECIub3SJA8C791eEwagVe+0TZzcfTG9Va6lnH2JhzY8N2pMrg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+38X/3ageDByXw4EiEgYIqVpr1ISC7HRoNVM6cLim8DnGyOovh
	up3XXgPvt0vo0HKQES1R1T3fmkK1CArv0avoe1+NdsDtwKjvS7j1hvBv
X-Gm-Gg: AZFdTZeWgl0uQtqX4bfGSBqMiCr2lZHe63yT5Qk/aGXSHYbt/INxGr6tfKf8gpnqo7u
	xDhsPdFWi8d8hSPNivtgtH25qWeCAaYE1Bxhkyf6bVV9o0Www2WLN/O35d9NAh1EnbPzb/MqL0d
	Tll6/hr0EAP/Ay3Ox/M5M4yOYYnIoOMfT1coerMRlz5o/oYcSw0Y/aL+3OVCrIEk0C6T0jNx1K8
	236LCY46dUYLaazdI+sFhLOlYWKKFGu3Ma2NCtDJBUuMJ5lSENadULCw09UEFyTnZfsRpZNCkiW
	A+II/6PO0K5M9Q2Koc1cwpnH+NkpE6XFmrK4Vlo+DtaL2DNsxNDYticM54B9FfFl3oOMRb7B+iG
	7WtxeRNepVOThdbm8kBU+7INh8K3lsPGWZrBIAjqnVu6mu4LnLd8YQakwYYtw5RF+6IuhW/Jo6L
	4PFXyJWqPPhK50E18soQEBKzw5KJRmKBodr/LwZonMTaSxNL4dzby/W9VO+4SDxTanDT7eKGOji
	w0vFuStnBgXY/PFQizkTaCeZZgt+iZNnAo5qiKokUpwJE95GXSo+/Lq/x+teWKw+PzX1iJFq5GF
	OcdqZ8yMiEjcyN2VOFmYpsgT2rREfPQQGsM5RQHIDDZLKtddEnU3Q0NCw8VVkKcLXwpIN4Svvst
	00eSaBo26oiVgfM72
X-Received: by 2002:a17:90b:5109:b0:3ac:97bc:4c98 with SMTP id 98e67ed59e1d1-3b41c9bc501mr30397110a91.64.1796017371029;
        Sun, 29 Nov 2026 21:42:51 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm57059306a91.8.2026.11.29.21.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:50 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: [PATCH 1/8] Input: adi - fix out-of-bounds write in adi_read_packet()
Date: Sun, 29 Nov 2026 21:42:38 -0800
Message-ID: <20261130054245.2215181-2-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
References: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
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

adi_read_packet() initializes the per-stream packet counter to -1 and
pre-increments it before storing each sample into the fixed-size data
buffer, while checking the upper bound against the full buffer length.
When the buffer already holds 256 samples, another strobe passes the
check and writes one byte past the end of the buffer into adjacent
fields of struct adi_port, and leaves the counter out of bounds for
subsequent packet reads.

Bound the packet counter to one less than the buffer size so writes stay
within the data buffer.

Reported-by: sashiko-bot@kernel.org
Closes: https://sashiko.dev/#/bug/linux-951334ec-a996-4dc4-a03b-d7e6f716e5de
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/joystick/adi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/joystick/adi.c b/drivers/input/joystick/adi.c
index 0b60c8067faf..43c2e60fcb1c 100644
--- a/drivers/input/joystick/adi.c
+++ b/drivers/input/joystick/adi.c
@@ -141,7 +141,8 @@ static void adi_read_packet(struct adi_port *port)
 		for (i = 0; i < 2; i++, w >>= 2, x >>= 2) {
 			t[i]--;
 			if ((w & 0x30) && s[i]) {
-				if ((w & 0x30) < 0x30 && adi[i].ret < ADI_MAX_LENGTH && t[i] > 0) {
+				if ((w & 0x30) < 0x30 &&
+				    adi[i].ret < ADI_MAX_LENGTH - 1 && t[i] > 0) {
 					adi[i].data[++adi[i].ret] = w;
 					t[i] = gameport_time(gameport, ADI_MAX_STROBE);
 				} else t[i] = 0;
-- 
2.56.1.839.g22a8290db9-goog

