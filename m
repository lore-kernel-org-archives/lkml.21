Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459621;
	b=Ws3y44WLtiArta045AQ76HR0szMsuo+XYa0mespwauhKNzeK8xB8GeNpnaZvOPUFwuKn
	 iAERzWnO0Xne/bsN6q3V1In6+mz8LMfe7xnw8bwLiD8Kxn7QtTUgzvDdswqnUG3foEZVB
	 SDdXjbYVeOHRNMl+VRDpOHCmy1O8pn+zKTvkhLdp5mdPKn3VromfhjymV3fsaLhGgOMmh
	 7syIstGv/4LbkXdyLMpVkhPANLrqwNzNnlpicH5gRr5pbwIBP9FkJQmR/NcWHlNvizHPU
	 iilRoIFkQlIITQum0PnsDAGKhyEdHy/sa7PWk4mJeyHRBQFTR+mjpevd/o5KC+l8XMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VJZRdzoid5kXeZh2ohaMZEEKKjF08Ho11mj95/tySdA=;
	b=sTmDh/spKlmQbd7wlA4JqkkO+9IoFByR4j+ErF6bnUeLRI97xE6iVs32/7zlzlC+na8x
	 J1ZV8gLQGzzRYo6O/zAcQc2lTndiCSjy1n0OdPx/S7+4IB5MfVupw9yROftSf4gp0KGeT
	 VB0AO/ZMY6Ml0yv1KeRU8Cdh6kG7/z8lN07OyDhBAFriEysfogpjY4g9BdaOOh5VCq1ax
	 uYUYLLImvZYV5l7XEIP6GLF7oExpHirYARvZrj/p0coiQ801rNDHKDbhOUGmwqajbo5Wl
	 K6IhunDh9LmUIrENcvXBqXfyzSnOOZRa3xL/1fgZQbejKkLUcjTmLD8/jc5wk8J1Z0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLg6mp7I;
	arc=none smtp.remote-ip=74.125.231.192
Received: from mail-oi2-f0.google.com (mail-oi2-f0.google.com [74.125.231.192])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD956606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD956606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLg6mp7I
Received: by mail-oi2-f0.google.com with SMTP id 5614622812f47-57e49da0b8dso398199b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:07:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459620; x=1799064420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJZRdzoid5kXeZh2ohaMZEEKKjF08Ho11mj95/tySdA=;
        b=xLg6mp7I8I/3NBjJC1rcJ3GTxDoRgg02ypt9LC0xu8ZbnJh7yFNAeI05OXmcxWypbB
         WFY6ACRIdnKS/M6ecn5qcRWbCRekoDX275Ai/pQJe5FMa8WsV5Jy9B2VQq59VqDFnUCq
         BwR5LnqM2qRnvN4V5wcbKagMMeH3vixFDxfFo0Tl6UJ4SwYa06a5u9+7fpigkb7sOR+H
         UrFO8jze+J0zbjIfERhIIJ2iyeYfOQue+EjHc+WgGXevXLejOTpHbnAWIHlXoh84rom8
         U3LAK06NnihXAk+oWIsKmapKc9BSyMsCewCipWLF/zdX9MeRuPsg4Ju4qsl5H3kXX8zb
         1qJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459620; x=1799064420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJZRdzoid5kXeZh2ohaMZEEKKjF08Ho11mj95/tySdA=;
        b=hoY0wTHgfjakdVvhNZnG/CZpkqVXfB01yJdQAabCetZZVWI0I+nzGXmYAUNOyeoHp8
         wdAO5AhLHD6JXoyr5SfyLf4eDlvYf7O983ItJ/168mh6S35phstDCRNkh2GuwyUypSlA
         vSAz5bEaEPDISlHKId0D7VfOev+/WIh82LeQUyPQ5yyXERoZXIhu7uGX4/pAO84EfWB0
         zVh1v8ImVuWvunchz0+D4RiHlygtRCEp9RZuAwRoh6/F3oXycY8TAQgMeNzRJqbBvsOY
         XUw0rD0HhXrQIlC6YVr+dFv3efSj9aRRkfF9S6OlRtjcds4bgVFck3AckFM/OHvjCSWK
         y7WA==
X-Gm-Message-State: AB4q+uE0hy7YycYpPyI1W40S2Xalo+0w7xw2ovwknERsY2qHzxE3aYVE
	9sco7dsvsZB0zzPXBNSXAsaZlwMoKAZ68JDWnUwmSoGZJbIGJIKOXI1o+f0tGJt2
X-Gm-Gg: AZFdTZf8bhDA5oGE/gNwpzKALxTqMm6KjGeMIvgYcvR8ORivFF6W179LmHHP3WSKcBz
	cBU+zYx2lR/SgcC1D+sP7gfl8vR6Kwz9QIR7vXJL2cizQKpqy8SfmDc5EtQ5QvwG3abhqaPIEYS
	4d5bSitJgmjyQEqs3Zuhq4rJkarcRoSZqeT3+dqD1CeZOH+cNKzqKfyFr7T9fWKA5T3/MfedIKp
	QSSsAeHUbJqRcbJrV5XLwLm/zxWLUfsl9WJ/zmWRPUCEgVhYKW5dMoTiMJFKR3E11awn9Zk4ZZR
	dIqXW9Y1y+PsYpECdQd+nCY0mqCdv8f+lTuHCeJ1lBuue4KQ4H0XJzaH+5S+QDfTWRVKPTkonMA
	SePf1gQVjNe2fr4spTmxaGLxfnE3oajqyWvRtuGBzQX9UzWLsJoWuQG7deaw+k66VsGLYuAT95H
	iXNwyBueM6f0rDupjFcAI3lLj2q6C9/22sdmkcU05NNbwTkmpRt2WEcqsYfxjtLuZ09Rvcq5zd5
	iRLFqQs+qfBuTyRjDW2BZ2ubxZbmJL8YZWig4+RErCrW+DNiFANz9hr6ysbErO7bWrO2cbAwcQk
	OPgvaZtSC64xDvtCwaJdwvcoisXWKTE/10aJ9OfWFsworM+tRjSs7Izyyg==
X-Received: by 2002:a05:7023:c9e2:20b0:1c5:f60c:f87d with SMTP id a92af1059eb24-1c8b6996d15mr21488490c88.11.1798459230250;
        Mon, 28 Dec 2026 04:00:30 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm80011596c88.15.2026.12.28.04.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:00:29 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH v2 1/2] auxdisplay: hd44780: use helper function in hd44780_common_init_display()
Date: Mon, 28 Dec 2026 17:30:07 +0530
Message-ID: <20261228120009.149131-2-ankitkhushwaha.linux@gmail.com>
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

hd44780_common_init_display() open-codes the display mode set and
function set commands, although helpers for both already exist.

Use hd44780_common_set_{mode,function} instead to remove the duplication.

No functional change intended.

Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
 drivers/auxdisplay/hd44780_common.c | 73 ++++++++++++++---------------
 1 file changed, 35 insertions(+), 38 deletions(-)

diff --git a/drivers/auxdisplay/hd44780_common.c b/drivers/auxdisplay/hd44780_common.c
index b71db39f9249..a12721fd3983 100644
--- a/drivers/auxdisplay/hd44780_common.c
+++ b/drivers/auxdisplay/hd44780_common.c
@@ -95,6 +95,38 @@ int hd44780_common_clear_display(struct charlcd *lcd)
 }
 EXPORT_SYMBOL_GPL(hd44780_common_clear_display);

+static void hd44780_common_set_mode(struct hd44780_common *hdc)
+{
+	hdc->write_cmd(hdc, LCD_CMD_DISPLAY_CTRL |
+				    ((hdc->hd44780_common_flags & LCD_FLAG_D) ?
+					     LCD_CMD_DISPLAY_ON :
+					     0) |
+				    ((hdc->hd44780_common_flags & LCD_FLAG_C) ?
+					     LCD_CMD_CURSOR_ON :
+					     0) |
+				    ((hdc->hd44780_common_flags & LCD_FLAG_B) ?
+					     LCD_CMD_BLINK_ON :
+					     0));
+}
+
+static void hd44780_common_set_function(struct hd44780_common *hdc)
+{
+	/*
+	 * The controller ignores the F bit when N is set.
+	 * Thus, a 5x10 font request has no effect in two-line mode.
+	 */
+	hdc->write_cmd(hdc,
+		       LCD_CMD_FUNCTION_SET |
+			       ((hdc->ifwidth == 8) ? LCD_CMD_DATA_LEN_8BITS :
+						      0) |
+			       ((hdc->hd44780_common_flags & LCD_FLAG_F) ?
+					LCD_CMD_FONT_5X10_DOTS :
+					0) |
+			       ((hdc->hd44780_common_flags & LCD_FLAG_N) ?
+					LCD_CMD_TWO_LINES :
+					0));
+}
+
 int hd44780_common_init_display(struct charlcd *lcd)
 {
 	struct hd44780_common *hdc = lcd->drvdata;
@@ -135,27 +167,15 @@ int hd44780_common_init_display(struct charlcd *lcd)
 	}

 	/* set font height and lines number */
-	hdc->write_cmd(hdc,
-		LCD_CMD_FUNCTION_SET |
-		((hdc->ifwidth == 8) ? LCD_CMD_DATA_LEN_8BITS : 0) |
-		((hdc->hd44780_common_flags & LCD_FLAG_F) ?
-			LCD_CMD_FONT_5X10_DOTS : 0) |
-		((hdc->hd44780_common_flags & LCD_FLAG_N) ?
-			LCD_CMD_TWO_LINES : 0));
+	hd44780_common_set_function(hdc);
 	long_sleep(10);

 	/* display off, cursor off, blink off */
 	hdc->write_cmd(hdc, LCD_CMD_DISPLAY_CTRL);
 	long_sleep(10);

-	hdc->write_cmd(hdc,
-		LCD_CMD_DISPLAY_CTRL |	/* set display mode */
-		((hdc->hd44780_common_flags & LCD_FLAG_D) ?
-			LCD_CMD_DISPLAY_ON : 0) |
-		((hdc->hd44780_common_flags & LCD_FLAG_C) ?
-			LCD_CMD_CURSOR_ON : 0) |
-		((hdc->hd44780_common_flags & LCD_FLAG_B) ?
-			LCD_CMD_BLINK_ON : 0));
+	/* set display mode */
+	hd44780_common_set_mode(hdc);

 	charlcd_backlight(lcd,
 			(hdc->hd44780_common_flags & LCD_FLAG_L) ? 1 : 0);
@@ -204,18 +224,6 @@ int hd44780_common_shift_display(struct charlcd *lcd,
 }
 EXPORT_SYMBOL_GPL(hd44780_common_shift_display);

-static void hd44780_common_set_mode(struct hd44780_common *hdc)
-{
-	hdc->write_cmd(hdc,
-		LCD_CMD_DISPLAY_CTRL |
-		((hdc->hd44780_common_flags & LCD_FLAG_D) ?
-			LCD_CMD_DISPLAY_ON : 0) |
-		((hdc->hd44780_common_flags & LCD_FLAG_C) ?
-			LCD_CMD_CURSOR_ON : 0) |
-		((hdc->hd44780_common_flags & LCD_FLAG_B) ?
-			LCD_CMD_BLINK_ON : 0));
-}
-
 int hd44780_common_display(struct charlcd *lcd, enum charlcd_onoff on)
 {
 	struct hd44780_common *hdc = lcd->drvdata;
@@ -258,17 +266,6 @@ int hd44780_common_blink(struct charlcd *lcd, enum charlcd_onoff on)
 }
 EXPORT_SYMBOL_GPL(hd44780_common_blink);

-static void hd44780_common_set_function(struct hd44780_common *hdc)
-{
-	hdc->write_cmd(hdc,
-		LCD_CMD_FUNCTION_SET |
-		((hdc->ifwidth == 8) ? LCD_CMD_DATA_LEN_8BITS : 0) |
-		((hdc->hd44780_common_flags & LCD_FLAG_F) ?
-			LCD_CMD_FONT_5X10_DOTS : 0) |
-		((hdc->hd44780_common_flags & LCD_FLAG_N) ?
-			LCD_CMD_TWO_LINES : 0));
-}
-
 int hd44780_common_fontsize(struct charlcd *lcd, enum charlcd_fontsize size)
 {
 	struct hd44780_common *hdc = lcd->drvdata;
--
2.56.1

