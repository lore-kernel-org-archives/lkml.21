Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780918;
	b=IWHnQlFF0sLCiGg47FLv9hlUqDC4eZtTQD/EtwGvd1Hi0MJWZkxc97TjaZvAxXw2/ROz
	 USG/T0MWRj09Enr8l6vGR+vVX2a/+toXFKiAFmC6Xgoknks6731E+V4CBuOUHnbuD1AHh
	 GYo9CxMIM723QsQysWKgojjJwM6khmHF3FhPwHlkt2KNM3GWklRsG07tb76HmTZPAXHgo
	 kqqlk0Q1ZcXclRycJPYx1/BAJZszuCpgd1wZCSLzSOishGnb932B+GLS1xVGg2001ayAD
	 M3ZOv3Eln8NPj6MsB4Q8l6hCokGwFAff272oFRYmGEf5Xip5gLlKJVIbUwiLsllt/Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kht/KH1D7XQZWQb6KoB18Sz/IgrAELz4FM9dTV9fPoI=;
	b=Ff4AP4iVeOQTixab5Oxwu3LVbS+ewzTqT6Io1utjlc80Lfk2QTuxTEOSaCvx0yHhzpU2
	 nbDS/Cdn5am6w+l0km7FxUKE6o0+KJmAw2+p0O5Ndzxpz8iCkcqdD1aFvtWUqr4h57cQN
	 cBdSusbL2trhG+NP7IcesPQ1hq8e/9KVgISmarfXUTcwFa2fy/lT7MnCcgF/MDOluajvR
	 u2Uc+v1i60uqGDjKhylrJI4bGJJkf9S5nXUNCTm6+zQTjxTjiLd1f5UOOZvcI+dfnZzXS
	 y6AAUmVJl8+mk+f2gBWjRQpBfMevkHY5WQ9pCjb3VoljIjcUPGVkXHpTAvB16KRwXWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSHMeGhU;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DAB606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2DAB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSHMeGhU
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389ac2a1c91so150848eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780917; x=1797385717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kht/KH1D7XQZWQb6KoB18Sz/IgrAELz4FM9dTV9fPoI=;
        b=kSHMeGhUa9mvRh6Tm3xvI/VcTM/FNtjil6hitNhOVZywko3ExcuwWES80LGNX8HOlW
         azSbkELFRGA81LSBf7RlI7Y7XcLNG+PIfmR2l5aHT5QTcaJOfpbbGybkVQWTL5Xxw75X
         PmVgpD3XW2kUzQezXZ7nwzDSxZdx71RyrNHda5kbPiL6sCSwMnhoD+Po7aBtUCdeNf6M
         y75JUZB3uhMZNfUObP2R5WmkQwbRr6tkhlop5PCeE5+s/sOPgq5kxYkLx4xQz0j88LLy
         dJfXvMf1us471dqqxu1nrR8UrkH4/d/Yn/xtfA60NW/1B+RvoUqrew8mfekaXF6T32ls
         ZzeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780917; x=1797385717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kht/KH1D7XQZWQb6KoB18Sz/IgrAELz4FM9dTV9fPoI=;
        b=XclFM6Dq6Bf9GRUaFIDXYJDJqU6cVgpKwfuUm1emmgDvnV7Ru2Yzlo4Khq2tJovTUg
         41SUvqH8Zn7UQbTLL1d/ulIuqWHmG8LzNMnB/H247hrb8UzOcjvqOXd9X8o6NNhTBtEp
         x2XP4PdtKrmXPQq4RBFwn34HPBIJPa+XH40mo06967isT9I4EBE8Zz7CYiQSdqIlu5iU
         Bp49qKoBfdZQpBbIdcmjKLGpNONnlQp5trL/b3kyOyy+zOqJDiYG7u9TolnHm7P1lvsw
         JU2aV1Z6iYXcXdebFtMtJSlNUsVn+34ucH4GaB2kljG76hwQuF868Pp6mx7LHdVypOyG
         us+A==
X-Forwarded-Encrypted: i=1; AL+hErFVd+O+f8qu2aGvVrndgj7t5TnPMp1+th7Fmj8mK9L2daI9vVWAKgh1VcOlV/opAdX91sBGsUy6xFWIQS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyoPFhWPMNjUtq1DCo3j0kLrvrNvVEBx+ey/2NaPopUqT8Ctw+
	njO1E7L2LhLaqQ3Bta5QaQX+MwnEmWIYujx/IBOE/1prPtvDZDJax5NjoKyPOK34
X-Gm-Gg: AZFdTZfXbsi9xPzteYOgI98dkFcUACZlWwi+WYsvzTJrNx/4CJJZ3ye6OBTdOotU7m+
	yxMwlEhxWr/8nYasXrfdKENkn5J3Oo/wgyaVYowj7PXQaU01ZINWyrszB9tEcI9daPb1QxCVKeq
	M097x4pNkQdaexTe/Ns7kmNdTc+ULcZn7mUsShqLBkdE+G6Mu4kJxaNvZSwsGHul2tAHSZD/hf5
	FlRsmvyKJlu6Ddt3HdUAJj4pq8rnJPNSOlupLVqw3kWDtfk3ghJhphsxgAb6rE/5h4Ust9vqbUY
	cKg23j/da4bCUdEsXggbi1YZANhH9fko2zdEcEEcZUovIELCZDi1L9ju2QyN/pe0Sd20v3Z2ZRJ
	Pu08CKQ6F+rpDKo1dHrMi8BTMOWhOfaeYFPP6DJByp2HFsCxIr/ngq4kK7qB4bevBcOW3NGG5+y
	UbGjFJjzyAnxnnxN/XpEM46t7hpFsJpn+mYHUUDiE3NUKu46JlPn7ETdcE634p/8km8Qm0n/DiD
	NRZE/Fl383KgfguSzKA/OTZPPuWsYXwWrxie9nLyOyG+TX7ky41NGQe+SRPyNwlXOSAWOPS+F9t
	HfTHGl1HT7zD4V7XO2yt5KGXIi4P70bKIJRB8X9RbOHkPl6bgGHSh98lM6dWuMmCVh1GytZqS2l
	0KAzvFvLNWX8e
X-Received: by 2002:a05:7301:1602:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-389bc5fcb22mr1214216eec.23.1796780916790;
        Tue, 08 Dec 2026 17:48:36 -0800 (PST)
Received: from Stonking ([2401:4900:ca93:75cb:d7fa:f02a:4c73:f9b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm1999131eec.23.2026.12.08.17.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:48:36 -0800 (PST)
From: Rohinthan P <rokinthanp03@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: zd1301_demod: validate lower bounds of I2C message lengths
Date: Wed,  9 Dec 2026 07:18:29 +0530
Message-ID: <20261209014829.14068-1-rokinthanp03@gmail.com>
X-Mailer: git-send-email 2.55.0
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

zd1301_demod_i2c_master_xfer() checks upper bounds on msg[].len before
transferring data, but does not ensure that zero-length messages are
rejected.

A zero-length msg[0] in either the combined write-read path or the write
path causes an out-of-bounds read at msg[0].buf[0] when writing the
register byte, and additionally underflows (u8)(msg[0].len - 1) to 0xff
in the write path. Similarly, reject msg[1].len == 0 in write-read.

Validate lower bounds for msg[0].len and msg[1].len and return
-EOPNOTSUPP when out of range.

Signed-off-by: Rohinthan P <rokinthanp03@gmail.com>
---
 drivers/media/dvb-frontends/zd1301_demod.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/dvb-frontends/zd1301_demod.c b/drivers/media/dvb-frontends/zd1301_demod.c
index 13936a3..71b16dd 100644
--- a/drivers/media/dvb-frontends/zd1301_demod.c
+++ b/drivers/media/dvb-frontends/zd1301_demod.c
@@ -325,7 +325,7 @@ static int zd1301_demod_i2c_master_xfer(struct i2c_adapter *adapter,
 	if (ZD1301_IS_I2C_XFER_WRITE_READ(msg, num)) {
 		dev_dbg(&pdev->dev, "write&read msg[0].len=%u msg[1].len=%u\n",
 			msg[0].len, msg[1].len);
-		if (msg[0].len > 1 || msg[1].len > 8) {
+		if (msg[0].len != 1 || !msg[1].len || msg[1].len > 8) {
 			ret = -EOPNOTSUPP;
 			goto err;
 		}
@@ -372,7 +372,7 @@ static int zd1301_demod_i2c_master_xfer(struct i2c_adapter *adapter,
 		}
 	} else if (ZD1301_IS_I2C_XFER_WRITE(msg, num)) {
 		dev_dbg(&pdev->dev, "write msg[0].len=%u\n", msg[0].len);
-		if (msg[0].len > 1 + 8) {
+		if (!msg[0].len || msg[0].len > 1 + 8) {
 			ret = -EOPNOTSUPP;
 			goto err;
 		}
-- 
2.55.0

