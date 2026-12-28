Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459235;
	b=Gz6giOmOPV66IGxbTsWbIXO2LPFe2HMiNKWtzX7zbbEn4OVMr/Qm5mMiIJHhnNtRv0qM
	 2kY6Dsbz4dmFhJUkV+pP2yRmPH5AM+tHH2s5y0YaW3O8/7DApMrReOaUejI4QS5Rph/RW
	 jX9Mqd1lr6DwfgBUsyeG6DB+gZnIoG1Gx3zHRfXZjdrZJDnECeYecLKz9hrrbfWKF4Ihf
	 582IGZilXlEMNNLCENgKRueXtD7HVjdMI7Y87T5af1CcQXYhCVesgGozIy46NhaVZPM36
	 LDdsge9uCubRZmuaXCeTO6bsrvI7t+0nm6oaWE0cedL8TbZiveJ/TkUpFXet2saP11A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kAJEWW5xhlUqw7RA9XryMCCXBTEW90ez58tKCzl+uFM=;
	b=VGfVtCV+5XxQozmHgHC65iw2z0mWe1hjnz7E8gwjkdBK4hebm+ESnMsuAMEskAS9eYDX
	 zI8iw8h0+gKTIfQxdHg6P3IKVMwgWri47u63SR9+09kuMJ/aJracx18KxF3bN+UWywrbW
	 8HkSSrlg2xWfiAaNkzMZ87nrKYchNnr9GWY7cpx1E9uqrpThe+jR/VmrX9NVBcdTQFqK5
	 fRxvXyGx9/h27JcNm/KXHNro0MoeQxaTsUh1sHimJZrousYtzYiOU5a8nOeFu8ZpZjWJm
	 mO+FqBTxacuZwAwhmwAAXsedPNbXXtMtJm0ov+9pebR4zqwCNv49ChxLwhKaTdtAd9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EjFFOFkE;
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E77606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E77606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EjFFOFkE
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1afb6473195so553967c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459234; x=1799064034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kAJEWW5xhlUqw7RA9XryMCCXBTEW90ez58tKCzl+uFM=;
        b=EjFFOFkEqk6FKV8Z8cO8jcjO8CHfF/bz5Z3Mix/QZ7YKTQ1ItHjOzrP5GrJBe3Xfg4
         jptKRLjIt0Rsv/Ro6jayAHHRw7d3g2D4q0Aejd+VhsFDe8HNfjqlKOGCch0x3H5WwnDD
         cEj6u8yYwdaTdBMixiF059NlAHLf9MYMsa3FGS9beHeFMJXxU2BD1dIpy/STQCadnzCy
         jd74UDs1MAGeRwSjIjVxKtQQNHNRBAV51nfcet3i2E9px1asDIHYPufK+twFT8bMuCen
         xKAryspiAwufnFC0WAZKEAzD0G6zLoQeTJNmKVWETYf3IhetvFUwp439oxpjFQ9oDJx4
         H/vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459234; x=1799064034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kAJEWW5xhlUqw7RA9XryMCCXBTEW90ez58tKCzl+uFM=;
        b=GtNGMQZblFTn9WeeOX7sWdQZjQLUqf7B61SlrgIQ/0qM30oDeBHIOUvTVdjOJldLUF
         KPYeelXYSo54HvWs0oisxvKUgkzLnZrplGjg2Xdgt3D76y6iKzbueqkGNYkmeKoDGjNo
         2bziBQ/uHL6jvj6Cc414+btuskidaZBbB7cG16y4R4H0e993r0RgN8wCYc0eOu8a3Dw0
         ThY8cNwKWcDcguLIlAhyN29elWWfenVx7aO7Oy1p2EknSrOvF2HzlL44gqqTr1BPPrzK
         roj1Ojl4bKALx9IRgQCpMzIIgEP9lIoho42pR1ZAaWh39fkDBxtRJNtgw45qpa7mJrYw
         rTzA==
X-Gm-Message-State: AB4q+uFJyBEhcqo9Hrnu4Avs6GsvU0qQojWe29xOsQQuwvpbcSXqiLsk
	y/or7YLM6wFSK045T7a/3H0f0eHKceSV2Ihzgg9jGu0bhTvpNWvGnBxW
X-Gm-Gg: AZFdTZcQ5XhLAR6BWS4EnSR0Z5um9xI+1KDUf6TKU/TDrO2yss5t/Z9iorxmYQS7EaY
	ffyzdvy3bf3YJlTCn+ocmHA/ELkXvvZ9T83gES5lbqiIv1q8LPes0V2pRW2C4Ct6yMXa9rO0Axy
	0fgExhWxHhHv3uBIGqm9nYcWpXE2Y5CGABd0PwdftYRcqroRzdwi0g36n421btLkHVfgB1MM6AD
	ac1s9nRbHKMmfjdRtJKJEan1Y/wTZNZc1+wQm9p1WDKxd3ZMyfaPnZLIgA97rXoGmeOlrw0ONo9
	UlgPPEpRTbjVCdVaFjqSQxPJgQoAQviooxM/hb2Mxv+87MZD4UKeo1kRlRbFJMX5bpwoM74auj2
	xC9yfMGXGQsS9MGnKDvLyuhpm3y1MuYYnpnrfEhwPrzTfBTK3KV2BVfP+NeCpsve65Z42UIMj9I
	mZcV2QC/vhfjSy7ObMAgjfmxgatsuJ0dfxkZ8BQsSMGzzxWaccx0+N43tz3hFSMy5XqTPZCt3/N
	ctDhbDzoZsvpeYF8lmmyIiq/70tn2w7uh1F22LFu6NmlhOp7cK07XxPtLgCRdFykvvnbbDXU5Po
	PLQYR5MSh4XNQjzmSjxIPIFXRlUg/CCH/CLshKg0eECiStMB9IHw0yttKg==
X-Received: by 2002:a05:7023:c9e2:10b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1c9b6b6c44dmr16729301c88.16.1798459233873;
        Mon, 28 Dec 2026 04:00:33 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm80011596c88.15.2026.12.28.04.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:00:33 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH v2 2/2] auxdisplay: hd44780: reinitialize display on font and line changes
Date: Mon, 28 Dec 2026 17:30:08 +0530
Message-ID: <20261228120009.149131-3-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228120009.149131-1-ankitkhushwaha.linux@gmail.com>
References: <20261228120009.149131-1-ankitkhushwaha.linux@gmail.com>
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

according to HD44780 datasheet[1] the number of lines and the character
font cannot be changed by a function set instruction after
initialization, unless the interface data length is changed. Changing
them at runtime gave inconsistent results on the display.

run the initialization sequence again whenever the font size or number
of lines changes, and reset the cursor position to the start.

Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
 drivers/auxdisplay/hd44780_common.c | 33 +++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/drivers/auxdisplay/hd44780_common.c b/drivers/auxdisplay/hd44780_common.c
index a12721fd3983..097c66baf4a8 100644
--- a/drivers/auxdisplay/hd44780_common.c
+++ b/drivers/auxdisplay/hd44780_common.c
@@ -127,7 +127,7 @@ static void hd44780_common_set_function(struct hd44780_common *hdc)
 					0));
 }

-int hd44780_common_init_display(struct charlcd *lcd)
+static int __hd44780_common_init_display(struct charlcd *lcd, bool reinit)
 {
 	struct hd44780_common *hdc = lcd->drvdata;

@@ -137,8 +137,10 @@ int hd44780_common_init_display(struct charlcd *lcd)
 	if (hdc->ifwidth != 4 && hdc->ifwidth != 8)
 		return -EINVAL;

-	hdc->hd44780_common_flags = ((lcd->height > 1) ? LCD_FLAG_N : 0) |
-		LCD_FLAG_D | LCD_FLAG_C | LCD_FLAG_B;
+	if (!reinit)
+		hdc->hd44780_common_flags =
+			((lcd->height > 1) ? LCD_FLAG_N : 0) | LCD_FLAG_D |
+			LCD_FLAG_C | LCD_FLAG_B;

 	long_sleep(20);		/* wait 20 ms after power-up for the paranoid */

@@ -188,6 +190,11 @@ int hd44780_common_init_display(struct charlcd *lcd)
 	hd44780_common_clear_display(lcd);
 	return 0;
 }
+
+int hd44780_common_init_display(struct charlcd *lcd)
+{
+	return __hd44780_common_init_display(lcd, false);
+}
 EXPORT_SYMBOL_GPL(hd44780_common_init_display);

 int hd44780_common_shift_cursor(struct charlcd *lcd, enum charlcd_shift_dir dir)
@@ -266,6 +273,20 @@ int hd44780_common_blink(struct charlcd *lcd, enum charlcd_onoff on)
 }
 EXPORT_SYMBOL_GPL(hd44780_common_blink);

+static int hd44780_common_update_mode(struct charlcd *lcd)
+{
+	/* keep the software cursor position in step: back to the start */
+	lcd->addr.x = 0;
+	lcd->addr.y = 0;
+
+	/*
+	 * N and F cannot be changed by a plain function set once the
+	 * controller is initialised (unless the data length also changes),
+	 * so run the initialisation sequence again with the new flags.
+	 */
+	return __hd44780_common_init_display(lcd, true);
+}
+
 int hd44780_common_fontsize(struct charlcd *lcd, enum charlcd_fontsize size)
 {
 	struct hd44780_common *hdc = lcd->drvdata;
@@ -275,8 +296,7 @@ int hd44780_common_fontsize(struct charlcd *lcd, enum charlcd_fontsize size)
 	else
 		hdc->hd44780_common_flags &= ~LCD_FLAG_F;

-	hd44780_common_set_function(hdc);
-	return 0;
+	return hd44780_common_update_mode(lcd);
 }
 EXPORT_SYMBOL_GPL(hd44780_common_fontsize);

@@ -289,8 +309,7 @@ int hd44780_common_lines(struct charlcd *lcd, enum charlcd_lines lines)
 	else
 		hdc->hd44780_common_flags &= ~LCD_FLAG_N;

-	hd44780_common_set_function(hdc);
-	return 0;
+	return hd44780_common_update_mode(lcd);
 }
 EXPORT_SYMBOL_GPL(hd44780_common_lines);

--
2.56.1

