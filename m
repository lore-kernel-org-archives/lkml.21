Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826143;
	b=y1HmjPFF2oV0I6lcK6S8pEc2OnBa6CHPKrKpxrRJtIGfMLBzIaMs8PaGb2A8c5Hn3nbn
	 zwFganqHCTfHvZw2oofdlx/quOqcTx7ciRT2wA+XNVz7BV4sa11uqyp0DY31tCB+qOKm6
	 gPJHnl6Pk209mxaS6iamitVcKyHCZVdSjpGfT7N4KLT5AbzZPRwR4NcBFJz4VaHaQxY/J
	 eAgfX6OIHqFfOxXCwF5Cj+j8rIwYKD3tOR5S5gFRBGuW2PwkgaNhQED/9lax0NUyMTuF+
	 Q/ISludPtg1lsaZcf5VpEQ+EbRa5ccdxoRnZOwBGVE+i8aOaR6oGgHospZZ4fBExjDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:To:Cc:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3wET+f1s1YjS0ZpIvNPi/f68FTJzhtPa1TraMU8Q/38=;
	b=us14CfqsbbuUWNST/16Ml3KlR8Pp1GqDvLxqA1bxjCw8N7yFMl3tm2In+9whus63L8RS
	 S/567SPcOc0yUxbJq31mZeP7xiijKOW2PYEZ/QMpCz7Cba3QpSXA3poAhLEqz+2kz6NDB
	 0qYLKK5xPs/DuHqncxicoHX0DKToGE1X/tbBsItCY7iBhLbdCzFCHDM+3S/VdCEKVxyQE
	 ZaiX16ZSquVMq7OfWIl8UozMcwujFr37UarQfHNUSZHiY87/4WLrG3JVBJ7R9/YMUUmZ+
	 5vKbOOeUG4BfRPMStFUDZyFHbk0dzNAbpqIXrrsBWyihRqlwv4nJa9c6DGO47VaKsPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxYfhkPz;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087F0606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 087F0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxYfhkPz
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1536044a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797826142; x=1798430942; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:cc
         :to:subject:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3wET+f1s1YjS0ZpIvNPi/f68FTJzhtPa1TraMU8Q/38=;
        b=VxYfhkPzzcIXu74lNUFN+kFqSzyT0lIChW5yGY4JynjkuwKVifWtq6uB1+f/qTW3Ux
         kBOVxBE7dGBUCt8jSgw8Rjkem9A+9sm4FExvCWffs1LNAQXknHt4lhtteFExKrLxFJT8
         05yzHWTRk6a1/ybaqTaSMOzHycRuhVyvWC3IKIeHw1uIrLu0GjZHkusE++tkPv1r6CFW
         wYD322tFRsPF4GQtqhHJJSDWj3StxI2rjvJxbkmobZke6u/V7lvvt287mY51KCdnh3Y3
         CxrZvJvzR6pfO8YVk6HQ+5VcckN3IltAd59Ffox7zbeg7cuDjJ4T2Z7ZISyqALwSBmU3
         6Vpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826142; x=1798430942;
        h=mime-version:content-transfer-encoding:content-type:message-id:cc
         :to:subject:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3wET+f1s1YjS0ZpIvNPi/f68FTJzhtPa1TraMU8Q/38=;
        b=pdTxVFsdgeb8vNnJBK3nm9xrf/bE3x+JD4SLEL6YztJNxRFjZf63oME1pf0jgzR8Px
         C51gDRa2LrIZ7M0OW4hJEFE4hWJ0imk3lbaV3mtFNeYHuVRRbCJt5viPN7OLK612IFmg
         YoMduk0OkaKGfZg1Is88kRMI5H7Oju7AuE9Mf6cRwnYO6pvv+MX0srN874p7Y++lISdY
         5ZIshii49Yj09LI6e/TnnTg0ZrCuUUjW0dSM+eNURw0q0vzfxGwKZa57IEvHLS38Fznb
         Z+ypp4jjxq5h6Dgr6WEL1OfLVHydIaQCt+GBA2kch60STAy+tLiMhSrOkG7288f2xwdG
         lfrw==
X-Forwarded-Encrypted: i=1; AL+hErEPvoSeQVDFsmoeKgLJtPOGChqT7VZUdwbfz6cfHxnKFZlxOWJTbV4eGhymkluEYn4M6n4jYz/t0LelL68=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvWCYGTFOmCzH8sAuyBPoZb2MJM9CTGSKSBMDBI/wP24vchLYp
	jWS6uBLypRNxBVVBgOaHB/bBpIbSjL7ca0EBB1Fy+64ABvjIkCu+2ijk
X-Gm-Gg: AZFdTZcHca5UdJTAJFh7XLE2/vGBDMR9VR+LEeQzoXZkH3/DaEsPfznEmZ0Qb5Rm5Wv
	KdBm+T9OTd33yGVz7cENSC8Hl0sw8EwE6YagEiG0F6PXIosAhislXy/WqgyBgMOs+jsWr3N+8Sf
	No0frriOO5WRwoiYF47KOyt7pmnfhwGBkIm0NfJ0AfmANK03UZ20lEUNTV8+ZjtimV15h7Vx3Go
	J1nmVGFCYA7R+7qRItbzBaNga24gM0aT4xJeYRguK5WpWC6dLQ4/XGvJTTwxJgOrk6yIZsy+bF0
	XxR9yJ5bh+qeRD2il+s1QAiqnaazVXorK/tvdTePNMypuPsaR6rClxEB9TfUiMxk60WD9C3Y1Yb
	+rYOQzUg/3Grsbq3M23VOB5x42paKBSSkXL2en6TMAOICosnRPMFFKzuTKqjiD/R/6RaCDlrhKp
	e25qqHNtctsgAbJBDEfHgWiQ6LccnyYSuaSegmbiUfjEcmGF+AFWObnMqboPRYsSu8grRRvoNxF
	Xki5dpf8OEau/WYjlH4MGwdPkMFLzzd2xOyS9fKBp69PGE4+BtbLRNBb1i5dBDxh7HtTsbZhjbf
	7P2xjRPg1QAw+AAvpCIC811poY/R8+TJwuYJfa96cBEFxYjFMWdsaCdDaBF4KN9po03SdzB4mj3
	doLGfCGjzA6hlGZ66b39r3grBNb5BOQ==
X-Received: by 2002:a05:6a21:8b0a:b0:3f9:da1e:970b with SMTP id adf61e73a8af0-42cb778741dmr5103087637.52.1797826141703;
        Sun, 20 Dec 2026 20:09:01 -0800 (PST)
Received: from espodesktop-pop.fin-pleco.ts.net ([103.187.6.94])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34aec5sm4402220a12.22.2026.12.20.20.08.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:09:01 -0800 (PST)
From: Jed Esposito <jed.espo@gmail.com>
Date: Mon, 21 Dec 2026 17:04:03 +1300
Subject: [PATCH] platform/x86: hp-wmi: Set the EC thermal profile offset for
 8C99
To: Hans de Goede <hansg@kernel.org>,
    Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
    linux-kernel@vger.kernel.org
Message-ID: <179782613696.775071.13370808290913032013@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Board 8C99 (Victus 16-r1xxx) uses victus_s_board_params, whose EC thermal
profile offset is unknown. So the driver warns "Unknown EC layout" at boot,
cannot read the profile back from hardware, and forces balanced at load.

On this board the firmware's thermal-profile WMI method writes EC 0x59
(OGHM), and EC 0x59 reads 0x01 in performance and 0x00 in balanced and
low-power. Those are the bytes victus_s already sends. Add params that
keep them and set the offset to 0x59, and use them for 8C99.

Tested with the same change on v7.2, on a Victus 16-r1xxx (8C99) with
BIOS F.20: no boot warning; EC 0x59 follows every profile change; after
reloading the module, performance, balanced and low-power each read back
correctly. Compile-tested on for-next.

Signed-off-by: Jed Esposito <jed.espo@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index d4b840bf8..6c6e69ff1 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -139,6 +139,13 @@ static const struct thermal_profile_params victus_s_ec_thermal_params = {
 	.restore_on_resume = true,
 };
 
+static const struct thermal_profile_params victus_s_ec59_thermal_params = {
+	.performance	= HP_VICTUS_S_THERMAL_PROFILE_PERFORMANCE,
+	.balanced	= HP_VICTUS_S_THERMAL_PROFILE_DEFAULT,
+	.low_power	= HP_VICTUS_S_THERMAL_PROFILE_DEFAULT,
+	.ec_tp_offset	= HP_VICTUS_S_EC_THERMAL_PROFILE_OFFSET,
+};
+
 static const struct thermal_profile_params omen_v1_thermal_params = {
 	.performance	= HP_OMEN_V1_THERMAL_PROFILE_PERFORMANCE,
 	.balanced	= HP_OMEN_V1_THERMAL_PROFILE_DEFAULT,
@@ -200,6 +207,11 @@ static const struct hp_wmi_board_params victus_s_ec_board_params = {
 	.fan_profile		= &victus_s_ec_fan_profile_params,
 };
 
+static const struct hp_wmi_board_params victus_s_ec59_board_params = {
+	.thermal_profile	= &victus_s_ec59_thermal_params,
+	.fan_profile		= &victus_s_fan_profile_params,
+};
+
 static const struct hp_wmi_board_params omen_v1_board_params = {
 	.thermal_profile	= &omen_v1_thermal_params,
 	.fan_profile		= &victus_s_fan_profile_params,
@@ -372,7 +384,7 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8C99") },
-		.driver_data = (void *)&victus_s_board_params,
+		.driver_data = (void *)&victus_s_ec59_board_params,
 	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8C9A") },

base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
-- 
2.43.0

