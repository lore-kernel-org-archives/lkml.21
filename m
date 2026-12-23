Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060459;
	b=a8hu+4yTmstWyYIiDLTfftSk888q6yI+KWZwmHrvzGZ0u5QHVHUN5V6w3z9/0l6A5XTX
	 BZZ0NcBoNRcYP4v0hGxxCKqhnuRU5mag7yqnSAt0uvQNvhzSmp7N0+6eVgekkN3A0J0v2
	 DTGLQ6/ndgE2dx2SNUEBsc6zkn6EMSoezDrmvG1Jj9SdPdteWlaSccTdChWIfb/yJHezk
	 m9dkFyL+oYj3z+ce2RyD+1RF+9AHMqOfL8DoqWLwb2s4XVkq43KjjQIir6iKfXCSGhZ5f
	 iBE0IxsURhByugfuk8hByanPzZ6CXk8xfCh3mm5NfhxqNWlcedPH+AsxPxMUK5Sql7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NBBsaYsCnyZ4xrlpu8s3AhRRfphcmf/Pp0XCuwK25W0=;
	b=vtebkMZwUFfktacYoUxeJUX6IfTlRQKMbSqAfA61QloKjJkTm18gj0M2afAnq+zSbUVE
	 GMpX59X+GSpYdaLI2zFnahyy6fvrZFHa/X8kKxGWUGbnHvp5py1yA2mbmTblcWqPiP4cz
	 un2ea+mcwvChnLJozR7En/h6Aqf0u8nx2jyu9zuO6GnH9Acl619NA/qGh7mXE4iky9zQs
	 Zi2+6sGHzVpms8tD2GPJxKsQQSxbjQ0/rJvC0cnyWb1XWmChwHdk3aDWwGkr89az6Jp/9
	 P1QzNlCkOfE3IJYdRZwcE2bRS+V8ZRkKFQn4oVuF8KUrtpAvrVdN3sZDnhRUZ12sXxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTRKZNwa;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59259606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59259606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTRKZNwa
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f71330bc20so20691205ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060459; x=1798665259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NBBsaYsCnyZ4xrlpu8s3AhRRfphcmf/Pp0XCuwK25W0=;
        b=xTRKZNwaBrGXCDzOsB6TV/iVyIgthDSb6+PbxgpsIGvSiPZboE1SynAVVCGLZA+VOF
         955in+JCQQ+PGRx2kG917BP698059vMnX4kBMhJLNhBGZZlLl++jK71XLuEHXB9Lw8JA
         kWC5/2TKHCGmbC9TqoZNjeRPZ7rnTWzLPH6WKeMIrWnRCJc3o+X8nEGBly2VnKl2ULfy
         /IyElRzFZ58oEzvxPFXBAM/Hf8fRALicEAdWdRDwwSoM1B5wy6SZUgbFsEBmuPnHfVg6
         ziXQRvE1CYOiHpIisQKXLEKiF3BS7Zmfy6331HHaD+T9Axt94DIwMuJQVmGLZe3KB8iA
         tbug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060459; x=1798665259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NBBsaYsCnyZ4xrlpu8s3AhRRfphcmf/Pp0XCuwK25W0=;
        b=DcZIwNdV96Ls1sH4h4S69EbVoStfbMkAzFmbn6HSfdrmyQFWBMfMJvIvxtSDiFYJDt
         TCky6TGzNtQ9EWzbOSLRxvxWdlnuzK+qqvVtJPavHIbWtOIvKA0hDWi00S1wFMm+W4Oq
         P7VzcmY3IBMFQi8+hJyFT6Pm60rU1tr1Dzeb48vMjjN9VjmOmiCdGi6TxQhCfa0ObnsS
         u9Zc/R1rUq2cPCSgj44z6wGSL9h8wnp9TFxw/HgI7MCRSV6U5SRaD91ufHTRX+WYkC4b
         TIEdObsqBYgkJfZd9izK5d/O9M2i8/s4HGYJof/MKsosOuWhkq7HHf84RFQyY7rzeJk0
         Nulg==
X-Gm-Message-State: AB4q+uGTMP9pCZhguYLHLEbWgPp02VBXGux8h792yTfA2ioIarDOFziC
	spoVsFuwJNrah4Fnug72yGdbHGH8nYlpsBgnPEqLw8dgsol3SnEdiiE=
X-Gm-Gg: AZFdTZeEzdXSQ1frLwWp2LhDkCTrV+YZXTN4gsV/LrUAvvyri2PkU1HJ71lZHMH3rx8
	qPmp3r4R26ZjQ8MwGQM9EWm0W+AGKKoX7GDGeP0//T2+tUqWIQI7N3BQyd723htHndzWX3lBN3e
	PL6/3C/rKIW1sMsY8DjMqxi+9RmLkQRmN7Vpx3Z01zZLm++vGyqRygv7i2JtF+bndmQ+mQiMue+
	CaK/7UjI/k/WXtD3/29ZGocOZiDpkMD8wbp7KGFXDOpCDBvA2CbiHM/mISv02YbQb95iFZ4BXfN
	loH5H9Rcc04mw1gEIsNfpnbGCTDPqyLGSt4D4GiCUGbcJU++A8HdBiO/HCXOSgIeugFbHkPSIB4
	1J6SNxrbrEAAE18lgUKGI+gx2/ofBLi3Jqq0itDh/PGAxaSasTE1AVODrc3nCA/uOzOJGudZlEq
	ZrvWtyqcfOpd4LkFchmS19Lyj67tHfUXjsQbL3yqKBm6qkkfKYAg5mvnvw8ZTEXc3CL5npzIdvU
	Ke8ZqGQyYKrZQLXDVIbF2umy23EeaCv/CCt8P3Ni9pYJxauJKPF/S2MXJQov1BGtBbbiF1FEB8W
	+XaeLesNT627tzvYogHzNoK+7U441KCmosl5qr1lRWKJ8fOvFUV9QezxX1E=
X-Received: by 2002:a17:902:db0a:b0:2f7:672d:bc91 with SMTP id d9443c01a7336-2f772300320mr54340315ad.20.1798060458537;
        Wed, 23 Dec 2026 13:14:18 -0800 (PST)
Received: from solaris ([2405:201:680c:4065:1dac:a0ed:c796:ef6d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm101904665ad.22.2026.12.23.13.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:14:18 -0800 (PST)
From: Siddhartha Shashwat <siddharthashashwat@gmail.com>
To: platform-driver-x86@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	hansg@kernel.org
Cc: linux-kernel@vger.kernel.org,
	technosfan14@gmail.com,
	Siddhartha Shashwat <siddharthashashwat@gmail.com>
Subject: [PATCH] platform/x86: hp-wmi: Fix automatic fan mode on Victus 15-fb3xxx (8DD0)
Date: Thu, 24 Dec 2026 02:42:33 +0530
Message-ID: <20261223211233.14444-1-siddharthashashwat@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The 8DD0 board is currently mapped to omen_v1_no_ec_board_params.
With that mapping, writing 2 (automatic) to the hwmon pwm1_enable
attribute while the fans are running stops both fans immediately.
They start again about 120 seconds later, when the firmware falls
back on its own. During this window the CPU reached 86 degrees C
under CPU and GPU load with the fans at 0 RPM.

The board uses the v0 thermal policy and not the Omen v1 one, and
it needs different fan handling: resetting the fan speed when
leaving max fan mode leaves its fans stopped, while disabling max fan
mode and re-applying the active platform profile returns control to
the firmware's fan curve.

Add Victus v0 thermal profile parameters (still without EC profile
readback) and legacy fan profile parameters with
fan_speed_auto_reapply set, and map 8DD0 to them.

Tested on an HP Victus 15-fb3012AX, board 8DD0, BIOS F.16, with
hp-wmi.c from for-next built out of tree against kernel
7.3.9-arch1-1:
 - writing 2 to pwm1_enable with the fans running keeps them running
 - fans ramp up under GPU load (FurMark) in automatic mode
 - after a reboot the fans follow the firmware curve immediately,
   also after waiting more than 120 s

Fixes: 955d32f51373 ("platform/x86: hp-wmi: Add Victus 15-fb3xxx support")
Signed-off-by: Siddhartha Shashwat <siddharthashashwat@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index d4b840bf87..a620863f42 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -131,6 +131,13 @@ static const struct thermal_profile_params victus_s_thermal_params = {
 	.ec_tp_offset	= HP_EC_OFFSET_UNKNOWN,
 };
 
+static const struct thermal_profile_params victus_v0_no_ec_thermal_params = {
+	.performance	= HP_VICTUS_THERMAL_PROFILE_PERFORMANCE,
+	.balanced	= HP_VICTUS_THERMAL_PROFILE_DEFAULT,
+	.low_power	= HP_VICTUS_THERMAL_PROFILE_QUIET,
+	.ec_tp_offset	= HP_NO_THERMAL_PROFILE_OFFSET,
+};
+
 static const struct thermal_profile_params victus_s_ec_thermal_params = {
 	.performance	= HP_VICTUS_THERMAL_PROFILE_PERFORMANCE,
 	.balanced	= HP_VICTUS_THERMAL_PROFILE_DEFAULT,
@@ -178,6 +185,13 @@ struct hp_wmi_board_params {
 };
 
 static int hp_wmi_get_fan_speed_victus_s(int fan);
+static int hp_wmi_get_fan_speed(int fan);
+
+static const struct hp_wmi_fan_profile_params legacy_fan_profile_params = {
+	.get_fan_speed	= hp_wmi_get_fan_speed,
+	.fan_table	= false,
+	.fan_speed_auto_reapply = true,
+};
 
 static const struct hp_wmi_fan_profile_params victus_s_fan_profile_params = {
 	.get_fan_speed	= hp_wmi_get_fan_speed_victus_s,
@@ -190,6 +204,11 @@ static const struct hp_wmi_fan_profile_params victus_s_ec_fan_profile_params = {
 	.fan_table	= true,
 };
 
+static const struct hp_wmi_board_params victus_v0_no_ec_board_params = {
+	.thermal_profile	= &victus_v0_no_ec_thermal_params,
+	.fan_profile		= &legacy_fan_profile_params,
+};
+
 static const struct hp_wmi_board_params victus_s_board_params = {
 	.thermal_profile	= &victus_s_thermal_params,
 	.fan_profile		= &victus_s_fan_profile_params,
@@ -420,7 +439,7 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8DD0") },
-		.driver_data = (void *)&omen_v1_no_ec_board_params,
+		.driver_data = (void *)&victus_v0_no_ec_board_params,
 	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8DD6") },
-- 
2.56.1

