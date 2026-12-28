Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443969;
	b=RpNTvitaVYnZGQo0AYJWgnwc4+FJ55y/OavmZahgIvlpUkRJWynRTV7jT1j3/LkebegB
	 qlQtJJFKCXI/LMfR2se5rrwf+2m9jSeyeyT9jSDe6tKfogztjUv7+i/Tm8mJWg5rGmgb6
	 6Fka7VYsYXGic3OOzxj9K7x31CKqQ2ZkvBs52aTKn7v7f1Nhu0vWlbR3igT/X8O4Gev9F
	 W2P35tpZNt0iR0GcwrrHBmLlp1/HrNwAG0iu2vvc9pfzrP6q1zpAJPfyMb3Ikcuqg1vx3
	 bytwASKzPXH2+pSfxRtbL1GxmH5pExuwyMDTwR+G1tNa9BZZYlfsWECXozvO4UF7Shw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VJZRdzoid5kXeZh2ohaMZEEKKjF08Ho11mj95/tySdA=;
	b=lRWAPd+u81AcqGvOCH/+lQRExp64FAnqJurkZZhg8REyxyRZxNvbcj4YZH8MnsE+GdtE
	 /4/UZ7ew6ZYV2XLloxk1nZBhMNvEk3TbblLtImOzg7N9AWjhh/ZVNz5teqYzsGYm0S4Sb
	 4J7Sj/DvDbXXRx+ZaMWlupKK1ElpyWl3kudvqj7MpC9MYI1JjA+PINYS06jSkeHY81rCt
	 uKZG3mI3hADHcOl7//t2sJIfcpKs4LalrgkpK9jNFMrzZNj3tPhLXKWBDJl4ZB7/8+PwG
	 yPTxo0tUbJbG2zk2AlKnmSQdy+yy5i+BnsTBC81txOA3NAJokSSdKYN+fCqc5XUX+9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwaBjcFY;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9833606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9833606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwaBjcFY
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bc1dd7bf43so483775a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443968; x=1799048768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJZRdzoid5kXeZh2ohaMZEEKKjF08Ho11mj95/tySdA=;
        b=SwaBjcFYQZkXU6ezG7N4W/2tNAOkrArdGuQ/OB8UMw7f+ne+WDyQS6tBtSQp20Uwx6
         ohUciEeBC0OpFb52JOjrD+btIMHGOp5U4f1QQg6UedS3BTwWyZolFWToIxd9j4AlzT1T
         Fjr6NUCns6JybytM2dlszhkrW6Ktk0C/1nCJNCEeXJSkDBvC1O5C50rMy1vBDNUD8e+5
         8jcWnjr4EKf+B/uy6lu5gwz9kiNmdP3x+EHkAwGWZfBJZUpF3hfSbtGD+Tc3znKMoMnT
         AUSyTfBA4iMBIpFSwf3X/byfVIwvTOFW3xSnVC8cNsmxju6fTEPE3utcQfMQiRf+DrY7
         v79g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443968; x=1799048768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJZRdzoid5kXeZh2ohaMZEEKKjF08Ho11mj95/tySdA=;
        b=t7vRVDjHHpclJokOspb+MMgbGSIZeKe1nrBnh18bBWSppvRZmfd9GGm2dlROzRA5Mg
         wI1BrEnn5X0VJ0h7Mb1RDbU6w6HxbgD5DkPKFu5gIJtQrg9aZZh7E3prc8mzUAfeyijL
         EZKMvxeU2Dq9qNRJjj2ktTmxTjGA91fGbX9zl1LFuj9NjUIda5ikgiwEE1r0oPLGjoYz
         BGb962PbP+z0ExapvYR8q0ikcyP1pCqiuNynACQNmqbrMVEp3sHoatva3feU3IocPlaA
         GyS3Q79GGVPBsPxApdtjzUdue7tL2vv02B/b83WtW6J1i9gz577+BT004WtrqSat96fY
         a4tA==
X-Gm-Message-State: AB4q+uGW/W9soTGVmM/aGq12fh2ZBc5ffdGWFYmR0alrnj/H2QUiW71N
	alB6tlYl3ijQiIy8dTqZunqbRYX7UHRVQ/oa75oC0UqItze5ONb+nchPgGEwyrEc
X-Gm-Gg: AZFdTZdWEljDp8l3yOlDn1mtM9SmZT3I1jM0O/oQZvD1JkKF7ObvEfXEdn/eTvBztQr
	vKaXsOtdyasu+1BLUlU+nUlGzoPauFLK3auuzZtb1f2MglhKNWe8h+ubSHUOo2pYUWCjzFZaY86
	u3kpmV08g4r3Plv/Ko6bGtotaHzNAsJDxvLIoocvZCFDebWNINV9zS9oxVxGJxpuy2NkFZGEtAL
	LPqqwf4YUUt4aH4CUCdZguDr9QuwG2KkvegJlp7BBIKClrm09vwqA21DzwcHl149fL4533qWFzC
	D1RkOOVCG/oes27Vcf8D84i51uAkJrfjBwJt6l9M5OkaWvdtqKtgsBYe/IPfeBhtpPLifyURB3A
	tiCpxGreF1ltPXuLy2lZShYJlW0IpcVkuj6VzzbSmmUcLbDGeFypQwTF/7ebK8nTwHF2SD9vlOe
	svuFgxFXJqK64NJeVT/V5wL/lX8sPOUyLnNjJvTvfBs4KPHr5GfO5GILw+hTZFwCt8Pv7GdgVGN
	X7/tHIPGE7Maufxgv+TQ78P8yq3428FBvdAczKRBxX7+8sGHEWeBtaINDKgyjMF+hEt43FaQrxA
	QqR3xPkBKK+Yak6quAFVKybKOKH05XmK497ZeMMjJi2/1nUrsHZ5/IcrzA==
X-Received: by 2002:a17:90b:268a:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3bbbb7c6913mr14903419a91.62.1798443967953;
        Sun, 27 Dec 2026 23:46:07 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm43311161a91.10.2026.12.27.23.46.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:46:07 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH v1 1/3] auxdisplay: hd44780: use helper function in hd44780_common_init_display()
Date: Mon, 28 Dec 2026 13:15:44 +0530
Message-ID: <20261228074547.81959-2-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228074547.81959-1-ankitkhushwaha.linux@gmail.com>
References: <20261228074547.81959-1-ankitkhushwaha.linux@gmail.com>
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

