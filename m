Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693024;
	b=ImDbFMPdIZvdxmXfVTYK+zGndSbt8CcYRoeRLP3FFTGwVLsFoM8QugDTQSP5V9Cwg/dT
	 ligsOHr1NJRsCuimqPws9P2GEH6zx7waf5SK/3L0/4TpXn49p+9UfuI0HT4bpsEcXpWGr
	 hMeiYa9xRfNVf0MmPGb9wF4DBBheP3Fek9isNrCugsl+PXzDybQgnAkiyevjE6hWPbVHu
	 7qlxcT6GytnbBF1myfzRrAQVytICG368dae5SyTSNNzZrIGBbZwZWkx8JNybsOzP95vFV
	 8A690whGq0hLbP5pcxsNH/SQdFSrhGTEEWOZpdCdsfo7rRRrHkNCEVHBqLMcbGLPTFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w9dM/xPOzY3uGwpDDQ8+ChAhdHnmaAxYPz2MHz6YufY=;
	b=WlLoGhqPJDMAqybdaZ/An34hVGMdVmzxpN1+j9S9cMdlgoRUxBEUI1czwdouIOFGnI00
	 dbPBQLYuSIXP6i1Gt+s3dGB7qe6Mn7AJOSKMOy7l5/Fd1I33kktLTQbAkvCquXxIKHX54
	 AVm04x85xm0hILe4u81gCVGNjkyB6+32ObnZsnQ5F/C1oOXorsUUGJrNei4eeEtiWvDTC
	 RZSV+w8C33ZDPjogwm99PQDyZzFlyGOovkXlSE94MHjzw6Igkp9KL0Pu8ZdoZVGUShQ1K
	 jK9MaMWG8XCEue//bjiKngas7GQysPmIIX35BcGKjhEUKanaFChrzCQ0RpDyBw8H43Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaFW099z;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD936606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD936606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaFW099z
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso12099505c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693023; x=1799297823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w9dM/xPOzY3uGwpDDQ8+ChAhdHnmaAxYPz2MHz6YufY=;
        b=qaFW099z9iTaUynY1+wjSXYo9G3LMsQ2QE5OhpDw61gpvpsl6Osc4lX8BX08pG4rH7
         JcbIWClAYGUPAsTzuXgSZNZTekFTx97NiYq7Uq4Orth31ybzNw/tJ7Cy0ZAHkDgP08Q+
         HRItPdps3sKDy0x736hQnaIhRaMOiN7EBN6g9mH3MYze0EnC0UjlhMN+uLw1PczGa6zE
         CMM8St/1RosIffLn6eqTW/J7HmSH0BLPQ9mKVhZFMYT5L3mtp4CEcaIgmRSlFpDQgTHN
         ppXawUh6vCYvOsBfRrCc8FxUbQcKLwVTMnu6Gg71BgBezwkyQmMiu+UkAoJSjYPQRcVN
         uoFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693023; x=1799297823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9dM/xPOzY3uGwpDDQ8+ChAhdHnmaAxYPz2MHz6YufY=;
        b=OuOd6MoVoXAtgq6xUKwokXh1PBGgTDiGza1BSpEXyi+hBRkHpP8HWM6Zs83hUMTLgo
         gpYh3hjFNy5S5WlznynSU8zGX+iADZYRF+vjYXSxkxLTscU6epWDrn5m4gRU+X6JQm4G
         WIRHHHYEIRWtDwos+G0mwkDSv2RyqjknvZx1AdKE13yS9g6EF4s0qK1s1Oafo4mVgW7p
         ybTCvPt8oX0lHBZ4667g9SEe5NGbhuWJ0CMNIQ4TD7pJBCze/uiR6OaG4e9P8k4ThPOg
         x84UQ4f2jRohhh81MRICPpygALn1pRGNOmG/VqDdSRbok+oC+vl72dW/1YxV0EU5J5EN
         WYJQ==
X-Forwarded-Encrypted: i=1; AL+hErGmuo8ru5VxZuf0JzS3OZ3tyWBbYw9z5j9P/cPbsM/zoZJ5oxwFh3NK06nXEv528w1HSmjxsJtTrhBO9g0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKGmB9buaZY5keaV8TI+1pMN8ngH+4QMD+CH6FsTZK5qriGKgg
	B+ppAgfVwzW9WyGUzDh8nT6lSGHiO7m7KQ534kPdFQaB/suz6aLhmZYp
X-Gm-Gg: AZFdTZdZZqq8sCwTl7bXapysTu/KT8wnKhxyckLRVNn568r5fFvbbSzgY3LZz6hOKbi
	jkdftTLRCDg2sEq0QnTLlIAetqBj3PinH/OQCA5WlNFzJIFu0ibLxFUFdXx+54OkQnrLV+Nm9mf
	m894IbeTu9a0Xa28axAqkrQELkxwevg6HPn1lY9tysq6FSaWn8AjHJq8ykMmFYjhcic7+yR2w4r
	oCzDi8mb/XCfsSSKnkAwu/0PabJbvfW9FI5Tprt6ETf181AyPcUsH+hwqXAev5KkpbDPg6+Wo8n
	bN5PgG7hRH7i8y0VBLSw6+84PKw8qPRDvUlzEOsHO2UKybXfM8F0KAujHZ7/AwnoJ2Y7nvKjhhy
	IAIOjVvUfV72UKxpAj1p6lWuRgHoRWOLT8w38AOE4fYC0Ny5Y60jCNRYGck9v/q+YMPrz8oFUUb
	tgF3dXppU9wuKckfFHSJ2840XR16Hdk3M9EVw2LA8pc+jfQcm36FJnh2HDTFhgPyn0vzmNtmz7X
	2hP4olj0X9jrBhvaM8RXQvpt24/uh6O50vkw82s44lZiYYezeOCOza4EV19GErs1YMcMpvtCY2y
	JOqHAWE+S9IJ9IzCi83haTHpiIbX2yqjKmsgKbZLnS/QcA==
X-Received: by 2002:a05:7300:d505:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38b279671a5mr39309409eec.19.1798693022804;
        Wed, 30 Dec 2026 20:57:02 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm59452823eec.26.2026.12.30.20.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:57:02 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] can: slcan: handle negative return from tty->ops->write()
Date: Thu, 31 Dec 2026 11:56:57 +0700
Message-Id: <20261231045657.534878-1-congnt264@gmail.com>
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

slcan_encaps(), slcan_transmit(), and slcan_transmit_cmd() use the
return value of sl->tty->ops->write() directly in arithmetic on
sl->xleft and sl->xhead without checking for negative error codes.

If the underlying TTY driver returns a negative errno, sl->xleft grows
beyond the buffer length and sl->xhead moves before sl->xbuff, causing
out-of-bounds reads on subsequent transmit attempts.

Check for actual < 0 in all three sites:
- In slcan_encaps() and slcan_transmit(), clear TTY_DO_WRITE_WAKEUP and
  reset sl->xleft to 0; for normal CAN frames also increment tx_errors
  and wake the netdev TX queue (for SLF_XCMD in slcan_transmit(), leave
  SLF_XCMD set so slcan_transmit_cmd() times out instead of returning 0).
- In slcan_transmit_cmd(), clear TTY_DO_WRITE_WAKEUP, reset sl->xleft to
  0, release sl->lock, and return the error code.

Found by code inspection; compile-tested with W=1
(not triggered at runtime).

Fixes: a1044e36e457 ("can: add slcan driver for serial/USB-serial CAN adapters")
Fixes: 52f9ac85b876 ("can: slcan: allow to send commands to the adapter")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/net/can/slcan/slcan-core.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/net/can/slcan/slcan-core.c b/drivers/net/can/slcan/slcan-core.c
index c9414faafe66..a0bbb7203886 100644
--- a/drivers/net/can/slcan/slcan-core.c
+++ b/drivers/net/can/slcan/slcan-core.c
@@ -547,6 +547,13 @@ static void slcan_encaps(struct slcan *sl, struct can_frame *cf)
 	 */
 	set_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
 	actual = sl->tty->ops->write(sl->tty, sl->xbuff, pos - sl->xbuff);
+	if (actual < 0) {
+		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
+		sl->xleft = 0;
+		sl->dev->stats.tx_errors++;
+		netif_wake_queue(sl->dev);
+		return;
+	}
 	sl->xleft = (pos - sl->xbuff) - actual;
 	sl->xhead = sl->xbuff + actual;
 }
@@ -585,6 +592,18 @@ static void slcan_transmit(struct work_struct *work)
 	}
 
 	actual = sl->tty->ops->write(sl->tty, sl->xhead, sl->xleft);
+	if (actual < 0) {
+		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
+		sl->xleft = 0;
+		if (unlikely(test_bit(SLF_XCMD, &sl->flags))) {
+			spin_unlock_bh(&sl->lock);
+			return;
+		}
+		sl->dev->stats.tx_errors++;
+		spin_unlock_bh(&sl->lock);
+		netif_wake_queue(sl->dev);
+		return;
+	}
 	sl->xleft -= actual;
 	sl->xhead += actual;
 	spin_unlock_bh(&sl->lock);
@@ -648,6 +667,12 @@ static int slcan_transmit_cmd(struct slcan *sl, const unsigned char *cmd)
 	n = scnprintf(sl->xbuff, sizeof(sl->xbuff), "%s", cmd);
 	set_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
 	actual = sl->tty->ops->write(sl->tty, sl->xbuff, n);
+	if (actual < 0) {
+		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
+		sl->xleft = 0;
+		spin_unlock(&sl->lock);
+		return actual;
+	}
 	sl->xleft = n - actual;
 	sl->xhead = sl->xbuff + actual;
 	set_bit(SLF_XCMD, &sl->flags);
-- 
2.25.1

