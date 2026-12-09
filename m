Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809611;
	b=S8N3utfSv4pRgIxUIHC62kb02lwHQs/NvpQ7sORNxXlxWuPmarzdIdCyGkQa9Vewye0i
	 3S+BoaqpLoOxDdl4D6mbZWY6/VTHKSZ1R96gdLuOrPnIjK/mIIqKr+WSo6ch0+heSKU/L
	 z41h0eGvKB6p0nTNyOz4Qhy54wQvrzjcceWib4SbRDianSq47IN3tN/HWUayLJOg5kVBe
	 gr0xtIVDlV/NPzmDys5ET9cv/f0UXCvD6A5cGI28hZ2HBT5Rfd6FPEspx3ItWSAtaJGlY
	 AJw79dtaXsLaN0LVOpQZl4QP7YGw0+dT6qgguvbtmf50EmeMjWkKCxYI7SBXIMnt/WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pbx0MqN347EESquTHq0le6/xcW0O+D03T9C/i0OHnos=;
	b=uycwju/DOQEBJWR28RQc9Z6aDs1Iu2fsmyaoJ8MhBvURJDXA7TbCJ1eq8usjxOKiiUzr
	 yoq4mVyEAvVrec3YPdijIJM0RznQ1aqD/RaWUFbtJzjpY/8pKn2W2khJUckUc76yBgR7b
	 BBBVgDNozccxS8HUM1m9P82iV2GFA8AnVkwFSPoI7eFq45pjTZSV20nJmQ/JQ/sIGb4Qq
	 V/0LAtncpzglPYbmit28wPXRFSqKMmtd5PDPq3y2BBwYQ2hlE7Z42QtKicKNbUtSXTWnv
	 YX0yMCOfdAj36iO2G6P3gyuOd+tMwqX/i+loAK7mboZ4/fNA/hne3od5C7qrZmuZHTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SCwFpXdC;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15039606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15039606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SCwFpXdC
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1345133c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809610; x=1797414410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbx0MqN347EESquTHq0le6/xcW0O+D03T9C/i0OHnos=;
        b=SCwFpXdC4Ld8IViRPDvkzGVn9PBd2ebiwuJBGigw9nMXHZD26zuZj3IlrBR6Y7joVH
         R3f57zs/gquU9fKgGF0IIPTM68EgwyazP08DVWspHEHBongV/HmD4+oRBTaKzJP3SMrP
         0YgCvTtUZx9MEzaESnNB5YpOmjUZz/hpf0Xbdr0P74uhSYrXYE88TmoOY0TcizybOXdm
         33n/X3KTgTioJOunD+3eD4f/jMDXk+NWDpJT/7mkNjfmSJ7bGVhXhCZQK7udXdOVHxBq
         BheOZmsG7lCus5wNNuE96L36yRyNoWZJ0tbmE7l3cJ543zY0bex4jd1XfhqXj4HG0FqU
         1qqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809610; x=1797414410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pbx0MqN347EESquTHq0le6/xcW0O+D03T9C/i0OHnos=;
        b=R+PUD6c4AYw6g0LzigujsFwId6y3QRqcTlADZzpRpol7b9/LiWzCyHbBRn27mxQylx
         sOtfATlRpNAa0tD2wgHXLO49BNFAi1XZm21w/eie0gXe+9PfHMpsqkaduP5NuM5Mv9sd
         tNSeSOvORVeFyDtmmeToc9KiwwQJtyw1qINy24noH2kCrXdXfufrEqNZQxcErokkfVOV
         Ac9jxZWEA9Dp/LvtuOjR3UnnoWh9eXzJ94j2rPyx7yIZQBh4srz85RN3OuTBK1D4tL66
         dRyvPpYXAYWVEbKJDblfm8Rw6x416FZEG3XUGI8Skn9a7QoUHyBzr2p5CWGeO3B6OXhQ
         BhmA==
X-Forwarded-Encrypted: i=1; AL+hErFXdz1gTJsLz9rvPdBVKTacJBTtKjqbBz4E/ruUgkvcoho/r9enE7kYpidk3x1jWZaaoX2V1PInnfSwUWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdkJjOZbSIlEnSTPjf90i4AzV81xOdJJlv4embpRwO2+teaWDw
	Vt5dw0biaIPOFh5xMxrT9trWM6Pc68RV+e0P6Kc7JEwT910NEDO/kJFB
X-Gm-Gg: AZFdTZfEBogkw+V89BvSMxl+eZ4PGtCSBygtLeHkeyGENVlW5ePsWrXZIL0hscXD72+
	xQprAmnD3JBvBT2NwJYSOVAa2CSe2RRMn3IcKOiwnCrCx9xVYGeUZRcmZgWUIlOATB0j/jn+T1f
	ipyAkZthyCllVu5htweLSfjXahw6hFVSB5YL5MgzrheaWO7DP9ztf3g6kjaaBDrhHju8PkEPn1z
	NckwYy8VqGG8DC0QVFp+CuOWOtu4OwGRAUImIdmZNPWhsLGAGaTyg5BJB8LHVY220+9wGv/AqY3
	+SHfsXW3rg4FW8CiMY1kOWzWaNMslPC5rKEVSPY1gceZ4gsnklgolgldEMjyb7bm4Ho+Mja76JG
	xHpoJ7CEkEXg/4IVljiKlRimzGiyb/15WR5x3Umgf8R6cQtHFq3vAu3Ta7f46H2c2GtppQmEorX
	tNKvu81YVj+3MNQQ2dW1xVnh7FjDXlrrk7ONUnQiftcVi5+pHLiMqS71bPQJFZGpgLryRILfAI6
	5v88DYncnGBoki+SztzkSs6zKCIrJZQc4WdT9P9D74VPXaglzIVqkDl7/vgmkr3eHW/zT/W3+Mb
	/yFIC8fkq0mqS0UGQJecgZVBRKQvOW66pic6nDhUQpsfb7rEN0/tS9nakdZ0SqB9Gmq0jPeePvP
	ET+xVj6mBLg9ArhHfAYwLrqOdF2zm9kFPWmEliTwCdFiH0iqGvKKfsBE1NlAiqtIv5bfPS0uXmb
	hL0DOCLlDOnZ1Zmsbh7+SqeNdEoVQRDIi1aIbkxS/t4afm/T7zT05DMBXkMwxy068=
X-Received: by 2002:a05:693c:8390:10b0:389:9b9e:15e2 with SMTP id 5a478bee46e88-389bc4fc54dmr2409848eec.13.1796809610110;
        Wed, 09 Dec 2026 01:46:50 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm7077226eec.2.2026.12.09.01.46.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:46:49 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH 1/2] iio: proximity: sx9310: use an int array for the sampling frequency table
Date: Wed,  9 Dec 2026 15:15:35 +0530
Message-ID: <20261209094636.7679-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209094636.7679-1-kapoorarnav43@gmail.com>
References: <20261209094636.7679-1-kapoorarnav43@gmail.com>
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

sx9310_samp_freq_table[] is an array of struct { int val; int val2; }
that read_avail() hands to the IIO core by casting it to int *. That
relies on the struct having no padding, and the cast drops const.
Declare it as an array of int[2], as commit ca86ac56df73 ("iio:
proximity: sx9360: use an int array for the sampling frequency range")
did for sx9360.

No functional change.
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9310.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/proximity/sx9310.c b/drivers/iio/proximity/sx9310.c
index 0f7e46ec40a5..4eb8daec801b 100644
--- a/drivers/iio/proximity/sx9310.c
+++ b/drivers/iio/proximity/sx9310.c
@@ -176,10 +176,7 @@ static const struct iio_chan_spec sx9310_channels[] = {
  * Each entry contains the integer part (val) and the fractional part, in micro
  * seconds. It conforms to the IIO output IIO_VAL_INT_PLUS_MICRO.
  */
-static const struct {
-	int val;
-	int val2;
-} sx9310_samp_freq_table[] = {
+static const int sx9310_samp_freq_table[][2] = {
 	{ 500, 0 }, /* 0000: Min (no idle time) */
 	{ 66, 666666 }, /* 0001: 15 ms */
 	{ 33, 333333 }, /* 0010: 30 ms (Typ.) */
@@ -325,8 +322,8 @@ static int sx9310_read_samp_freq(struct sx_common_data *data, int *val, int *val
 		return ret;
 
 	regval = FIELD_GET(SX9310_REG_PROX_CTRL0_SCANPERIOD_MASK, regval);
-	*val = sx9310_samp_freq_table[regval].val;
-	*val2 = sx9310_samp_freq_table[regval].val2;
+	*val = sx9310_samp_freq_table[regval][0];
+	*val2 = sx9310_samp_freq_table[regval][1];
 
 	return IIO_VAL_INT_PLUS_MICRO;
 }
@@ -382,7 +379,7 @@ static int sx9310_read_avail(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_SAMP_FREQ:
 		*type = IIO_VAL_INT_PLUS_MICRO;
 		*length = ARRAY_SIZE(sx9310_samp_freq_table) * 2;
-		*vals = (int *)sx9310_samp_freq_table;
+		*vals = (const int *)sx9310_samp_freq_table;
 		return IIO_AVAIL_LIST;
 	default:
 		return -EINVAL;
@@ -645,8 +642,8 @@ static int sx9310_set_samp_freq(struct sx_common_data *data, int val, int val2)
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(sx9310_samp_freq_table); i++)
-		if (val == sx9310_samp_freq_table[i].val &&
-		    val2 == sx9310_samp_freq_table[i].val2)
+		if (val == sx9310_samp_freq_table[i][0] &&
+		    val2 == sx9310_samp_freq_table[i][1])
 			break;
 
 	if (i == ARRAY_SIZE(sx9310_samp_freq_table))
-- 
2.53.0

