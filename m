Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284912;
	b=uLVzrUIrnrOg6vybb+26iq61GBgDnfb00atssWa5sRq51t+8md6XhzHieF00KfdkDq4T
	 nGQ4p6RWVNLE0EDxukQt2Fn2DfMZ7RA6LyKqzYoVhhJPXJhJftd+bJLVST80pc1B10vSS
	 1yiLGv10Ywh9WYzs8FFDDfVq0rCVIuSnZkWLyi/FSkgL4rGzeEZxj6Yi66IjHuc1NPNbF
	 cgdgt/6RDoFj0FHXzC1dIxlPIWHOTA5bSd50OO2Atvf94XyXAqVy/vPsAABTs/DjXOhwi
	 T0cZxzhr2loXDLEgPNHQ3A8wcaJ2nqgDv/wztERlCsZgri7/whIhJuGMZtPvYj9HMIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yW2x9p1WpDW8Kbdnm8x8Afo2Y6HRjtQU3rPN45nqtAI=;
	b=OiBwg1smXGAFUN9eDE09AfTs0OxM0NIG26MnS/gw+37n9ympkkhdx9VaTsC/1Oth7gfk
	 Cs7ao0bCPo3wrhN9rFUzmpnT6p7A8E/lgcfrBhj7Nc5gmX6606hucd1auaKSTFs5/KUr3
	 m3ivWY++9G9GIvUzuBbOj61q/a4LvTUVFU6F+QrA8fD77iBHfHJvvmNvNtY+bzjsUoRb1
	 AXhu4/W5W7AEN6v89KknBxTsNSFvtVvIYSVTKvCTXZBmPI4g5Yw0tYRQ19EQtWpGmDAs/
	 oIP73aww87y0dyDYn9XsUV0zManb448TMr59p7vmMAVf3IHw7/ykLNfu993hfjhkOfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUtqyNIi;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43670606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43670606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUtqyNIi
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso611168f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284910; x=1798889710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yW2x9p1WpDW8Kbdnm8x8Afo2Y6HRjtQU3rPN45nqtAI=;
        b=CUtqyNIid2+LUwzb+R/MbPN/sInBemh4kt1o4xyUw5XmKfUPR88rwE4r0ekR+AVXPp
         896/yT877eK0r4I+ZOCypAujWm6RZuAZgfcXXC7dWGF+L/93GOwCA81KHmkNG+7sm15v
         F7oJsShBacT+9NOuwcdyh6Q7plxNfnWKNhv8JQcW69uogQ2xm73JdbjEjKZESwItzXjI
         +FNfPFh9kPFbIca3xBanfjtT/SWaBClgmnl8dOv31yyWtF6O8cujtYzTAKcZSZ1y6X+G
         08U5UtUOc85vPEPzw+AutsaIhQ2JCSxGCrO9aWmIxk8Mo/T60Zt2kgoSkZoU9EC/V/Xv
         SaTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284910; x=1798889710;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yW2x9p1WpDW8Kbdnm8x8Afo2Y6HRjtQU3rPN45nqtAI=;
        b=dPj52rzbsNPC/cCuYCbTGwBamY0U7nImLzH/FkX2Cyl6wBGZkYHayTDUAb0oWTxmbX
         PlSim539y8RKqxWdUhUTTwD5+AuV1xaX9IA2IF9JSUZmgUP/urVFW1jcBrrwD008GO3y
         xz/FHGrs7zEfCpNhGqSLpTRsJTszxKU7pWgMEEZKVbnWmnLOAgNfJahB6zJsO0JQdHAK
         UCqRFx/pvwKep8NYO64UjKU6nOOu4/kKJcrLXg0LKh1szaHYGqqFux65/8iR79pxuhoy
         OGrMCKp97nS5NOXHkra2fqKb8lxPmq+3ylmYkZYxZZmfZ6V2lTj0p47jQ0Z/jxezK5+6
         4dDQ==
X-Forwarded-Encrypted: i=1; AL+hErGr1BoOeEFFOJfoGVtTHBZz3lv3SyKe2W7Db4vnSNF+NHG0bKAVYceKJM/cM7seIqJ8oF4Z+ad7L76xYW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMFqG5l2pBm22Rqm0JwUPMHkq7Y89UkwhW7DfTC3sPdW2s+ZEn
	OctcIZ/NJcJSjHEr8dlp/bTdpvR+oOklSrWXCGRSXIPL/KI54gfuts7b
X-Gm-Gg: AZFdTZfY/De2tjrZBS2MZjg5O81VVEhGdhqcXo63TkYGQTnl+W2tDBUewbxbm32IhdR
	RGy/yekjSS5KWnYMSgjg1Nz5M0qQC75g1X3PaMOGOTuGF32QmmOmm958bmCwHZ8u7hLYgJL1r3u
	ZD82WLOg+MxpZOS7eZbDAJybbUIMCdPA8Emk2r99AOMPbKeRshG9/PsZPZxW3dJFEvbr9ZebEZO
	MbFk4Nk/u9f+8ECLt5WtiqE2FarLym/zxhNQL2uoBRBZIYb3wfwJ8D63DbqrDwpuZvrXcaVMOs5
	W+IwcrBbEjNDgi5Xonmm8hD+UBtHOB8QQxTVerEAkddBFaM2Z8VR3n5qTYEOt4XxMQT/p+zKsAg
	KWjusdGXFt6szIouHkN1rLRFaCfen4KcrObaiUOdTjYUMpmnFNm2Rw4mhp0salIvmWjv8XJUZUp
	XhuNx88o0V9t/UzxjOLc0+rj97hWyxxm+sr2vrFMKUoMRfCEASIs9ZQTY8RSm835ik7Bo6UGESb
	ZlHYwuyzgAFxKD4WgZGJCX3wN0jRBW8PUWhX1mFQ32WbsfZ7/X9jWlZ3sEJfgfegDwG2ILPjiPW
	e1NDHzSJq9Alk9WfyiGQuvnJBdb/Yo/GtFRn6s3QkdXNSgn9tTp8jjPgbh8S1pDo/mp8D5+rqk3
	NCABYpnLz685wL0oSDD0L1V1umJGAxkzTUEPMj2l6MrYaQ6k=
X-Received: by 2002:a05:6000:41d1:b0:4ec:3253:79c3 with SMTP id ffacd0b85a97d-4f00e1d868emr22850144f8f.52.1798284910308;
        Sat, 26 Dec 2026 03:35:10 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm46420765f8f.50.2026.12.26.03.35.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:35:09 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: "Lee, Chun-Yi" <jlee@suse.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] platform/x86: acer-wmi: Add hwmon support for Predator PA08-I51
Date: Sat, 26 Dec 2026 11:34:52 +0000
Message-ID: <20261226113453.120717-1-mezigore@gmail.com>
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

The Acer Predator Atlas 8 handheld (PA08-I51) implements the
GetGamingSysInfo() sensor interface, but its firmware reports its two
fan speeds with sensor IDs 0x04 and 0x08 instead of the CPU and GPU fan
IDs 0x02 and 0x06. The supported sensor bitmap is 0x8D (IDs 1, 3, 4 and
8), so the fans are currently not exposed.

Allow a quirk to override the fan sensor IDs and enable hwmon for this
model. The platform profile interface is not enabled because reading
the current profile fails on this firmware.

Tested on a PA08-I51 (BIOS V1.05, EC 1.3): fan1_input matches the CPU
fan speed read from the EC (about 2350 RPM), fan2_input reads 0 while
the second fan is stopped, and temp1_input/temp3_input match the EC CPU
and external temperatures. The platform profile and rfkill are
unaffected.

This patch was drafted with an LLM coding assistant (opencode with
Claude Opus 5.5) from my ACPI table dumps and EC readings; I reviewed
the code and tested it on the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
Changes in v2:
 - None. Sent again as 1/2 of a series, because the new 2/2 (fan
   control) builds on it.

v1: https://lore.kernel.org/r/20261212135500.55742-1-mezigore@gmail.com

 drivers/platform/x86/acer-wmi.c | 35 +++++++++++++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/acer-wmi.c b/drivers/platform/x86/acer-wmi.c
index 8b28f4610..d0460bb0a 100644
--- a/drivers/platform/x86/acer-wmi.c
+++ b/drivers/platform/x86/acer-wmi.c
@@ -137,7 +137,9 @@ enum acer_wmi_predator_v4_sensor_id {
 	ACER_WMID_SENSOR_CPU_TEMPERATURE	= 0x01,
 	ACER_WMID_SENSOR_CPU_FAN_SPEED		= 0x02,
 	ACER_WMID_SENSOR_EXTERNAL_TEMPERATURE_2 = 0x03,
+	ACER_WMID_SENSOR_CPU_FAN_SPEED_2	= 0x04,
 	ACER_WMID_SENSOR_GPU_FAN_SPEED		= 0x06,
+	ACER_WMID_SENSOR_GPU_FAN_SPEED_2	= 0x08,
 	ACER_WMID_SENSOR_GPU_TEMPERATURE	= 0x0A,
 };
 
@@ -407,6 +409,7 @@ struct quirk_entry {
 	bool platform_profile;
 	bool pwm;
 	bool commun_bluetooth;
+	const enum acer_wmi_predator_v4_sensor_id *fan_sensors;
 };
 
 static struct quirk_entry *quirks;
@@ -519,6 +522,17 @@ static struct quirk_entry quirk_acer_predator_pt14_51 = {
 	.pwm = true,
 };
 
+/* Fan sensor IDs used by the Predator Atlas 8 firmware instead of 0x02/0x06 */
+static const enum acer_wmi_predator_v4_sensor_id acer_wmi_fan_sensors_2[] = {
+	[0] = ACER_WMID_SENSOR_CPU_FAN_SPEED_2,
+	[1] = ACER_WMID_SENSOR_GPU_FAN_SPEED_2,
+};
+
+static struct quirk_entry quirk_acer_predator_pa08_i51 = {
+	.hwmon = true,
+	.fan_sensors = acer_wmi_fan_sensors_2,
+};
+
 static struct quirk_entry quirk_acer_predator_v4 = {
 	.hwmon = true,
 	.platform_profile = true,
@@ -754,6 +768,15 @@ static const struct dmi_system_id acer_quirks[] __initconst = {
 		},
 		.driver_data = &quirk_acer_nitro_anv16_71,
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "Acer Predator PA08-I51",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Predator PA08-I51"),
+		},
+		.driver_data = &quirk_acer_predator_pa08_i51,
+	},
 	{
 		.callback = dmi_matched,
 		.ident = "Acer Predator PH315-53",
@@ -3013,6 +3036,14 @@ static const enum acer_wmi_predator_v4_sensor_id acer_wmi_fan_channel_to_sensor_
 	[1] = ACER_WMID_SENSOR_GPU_FAN_SPEED,
 };
 
+static enum acer_wmi_predator_v4_sensor_id acer_wmi_fan_sensor_id(int channel)
+{
+	if (quirks->fan_sensors)
+		return quirks->fan_sensors[channel];
+
+	return acer_wmi_fan_channel_to_sensor_id[channel];
+}
+
 static const enum acer_wmi_gaming_fan_id acer_wmi_fan_channel_to_fan_id[] = {
 	[0] = ACER_WMID_CPU_FAN,
 	[1] = ACER_WMID_GPU_FAN,
@@ -3040,7 +3071,7 @@ static umode_t acer_wmi_hwmon_is_visible(const void *data,
 
 		fallthrough;
 	case hwmon_fan:
-		sensor_id = acer_wmi_fan_channel_to_sensor_id[channel];
+		sensor_id = acer_wmi_fan_sensor_id(channel);
 		break;
 	default:
 		return 0;
@@ -3080,7 +3111,7 @@ static int acer_wmi_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 		return 0;
 	case hwmon_fan:
 		command |= FIELD_PREP(ACER_PREDATOR_V4_SENSOR_INDEX_BIT_MASK,
-				      acer_wmi_fan_channel_to_sensor_id[channel]);
+				      acer_wmi_fan_sensor_id(channel));
 
 		ret = WMID_gaming_get_sys_info(command, &result);
 		if (ret < 0)
-- 
2.56.1

