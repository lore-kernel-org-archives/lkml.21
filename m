Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.205.69.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169941;
	b=jb7GyxOWAjgMvlM0crDM7G91kBgTFdjhfBaJkylFC7+USrUl5C+VuWjiIxSk+ilq9QAc
	 FGwWM2qDK4NzkWKBDkoIO92yp+xWICxGs3tt1lH69hbBWSy8Ba8H/qT6GJrTbM/AIT6TF
	 qS7ub50cNpiJC2j5YIPXpqrfobFE1fNM/HnZMzrOI58ZdwuP9SJjzuQZXIC39hefG7eIc
	 Pp+B7acxwUzMUkjcSf/1t9W7Fh1/a5o8kmcHykXc0kesdzTGv3PLfkpW2/Y1ISbo51UZu
	 uyvxVtj3DW1yPb2WeePWdiShUw4pb+8d/HsKOh9PqfObh7w9KnCVx2I4V2dXTI4153g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169941;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Feedback-ID;
	bh=0dIpMdYbBYGDDgz8n27NYF7Z/aV9Uo5hv94Y+VH6AD8=;
	b=V9/P0fAugSP+hyOPF7FhlxLUgjoZYCJMndXe9wnN952NRFi2g/gcqGgvJpWmK9v2yPTf
	 jdQaJH7uTe+ZVQMmUiO4sJup2Ub1G7S/n8ysF8wOLV2xlSHku6Q8wyUBFZosxbpaHKtFL
	 tXtNJ2L0b+BKHMS2S1QthQ6j25IzyBpDgIeGjHX1Wuxz/5zI+I4LzLANytFggznPZIScf
	 70RINquWHIB+yLn4+e3xZGc5NXXGqA+IS7dryLpEnpH6bAcOwg2Tvi++2hmCXikfZ2X/r
	 lGTmBsvESurlCoIHE4r6xEO0VvxlE1D613BsGvt32UTV5rjv50fPw+u+AAXfFnfpOkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nekopon.pl;
	spf=pass smtp.mailfrom=nekopon.pl;
	dkim=pass header.d=nekopon.pl header.i=@nekopon.pl header.a=rsa-sha256 header.s=s1 header.b=x7rUNC3Q;
	arc=none smtp.remote-ip=185.205.69.214
Received: from mail.w14.tutanota.de (mail.w14.tutanota.de [185.205.69.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B86C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B86C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nekopon.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nekopon.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nekopon.pl header.i=@nekopon.pl header.a=rsa-sha256 header.s=s1 header.b=x7rUNC3Q
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
	by mail.w14.tutanota.de (Postfix) with ESMTP id BCC9A1C4BC98C
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:38:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1798169938;
	s=s1; d=nekopon.pl;
	h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Cc:Date:Date:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:Sender:Feedback-ID;
	bh=0dIpMdYbBYGDDgz8n27NYF7Z/aV9Uo5hv94Y+VH6AD8=;
	b=x7rUNC3QLF0JI+Sq66Y5r1CtFEP24hSfmSHk0D1sHCmrgfFZd6cxh0L8Evn5PSWj
	EW5qyXF+1aWeh0xfw57XA1tknNcuA6m1LZ1t7Fwq/8jeTGGSdxa6f7udGV95S8+3ABH
	bXO+ISWuM2WiVDdk6qCtXrzzGBBoy5M11z+arO8BHwE5FcELd0H0NknZDXjfxCsz1Hd
	UstMUEylvbS2NmQYtohmF5lsEvXk+gUTsV9tTI3oP4vOPJj3s5d4Rl52FlBhb2LCepV
	lUMpzQ50cgO1/ZsmSbpVrpAgB8zlpxY6zHUBRg/eb0S5ulmQDOz/SQJq5U7UzrH/9/8
	sqyYbZUY4g==
Date: Fri, 25 Dec 2026 04:38:58 +0100 (CET)
From: Natalia Laskowska <nat@nekopon.pl>
To: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>
Cc: Nikolas Koesling <nikolas@koesling.info>, Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Message-ID: <P9fGwXQ--F-9@nekopon.pl>
Subject: [PATCH v2] HID: pulsar: add ATK A9 Mini+ and Compx 8K dongle
 support
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Feedback-ID: 01132552ba4ad6eef97e3999a4071ddbf87f7bbde2dd5925a6b10ad749dd1f619c18d90bafc86f56123395ac2addfb95aa:018c36acb2cf269ff1fa89517846328c7295cc775c61f42897802065297e4e35aa1d02f5faeab1e59892f530a9d111cc87:tutamail

Add the ATK A9 Mini+ (373b:128e) and the Compx 8K wireless dongle
(373b:1278) to the device table. hid-ids.h already defines the shared
0x3554 VID once per brand. Do the same for 0x373b and add
USB_VENDOR_ID_COMPX for the dongle. Add TYPE_COMPX so that the dongle
uses its USB product name instead of going through model_atk().

Both devices match what pulsar_probe() looks for: report id 0x08 on
interface 1 as a 17-byte input and a 17-byte output report (16 data
bytes plus the report id) on usage page 0xff02. The command framing
matches as well: a 17-byte request with report id 0x08 and the 0x04
battery query, checksummed so that all 17 bytes including the report id
sum to 0x55 (CHECKSUM_MAGIC), and a reply carrying the level in byte 6,
the charging flag in byte 7 and the voltage in big-endian bytes 8-9.

The wired ATK A9 Mini+ reports device info 01 34 03 00 (model ID
0x0134, wired connection type 0x03). Add CON_WIRED_ALT for 0x03 and
handle model ID 0x0134 in model_atk().

Tested with an A9 Mini+ over both its wired connection and the 8K
dongle: battery, charging state and voltage are reported correctly, and
the charging flag follows the cable.

Assisted-by: agy:gemini-neon
Signed-off-by: Natalia Laskowska <nat@nekopon.pl>
---
Changes in v2:
- Rebase onto hid/hid.git for-next (2bab49aaaa)
- Rename USB_DEVICE_ID_ATK_A9_MINI_WIRED to USB_DEVICE_ID_ATK_A9_MINI_PLUS_WIRED
- Add TYPE_COMPX for the Compx 8K dongle
- Add CON_WIRED_ALT (0x03) and ATK A9 Mini+ model ID (0x0134) to model_atk()
- Clarify USB_VENDOR_ID_COMPX wording and use 0x55 checksum form in commit message
- Link to v1: https://lore.kernel.org/r/P7lzaZL--F-9@nekopon.pl

 drivers/hid/Kconfig      |  2 +-
 drivers/hid/hid-ids.h    |  4 ++++
 drivers/hid/hid-pulsar.c | 14 ++++++++++++++
 3 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 51d3136812..9af8b554ad 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -1407,7 +1407,7 @@ config HID_PULSAR
 	  monitoring via the power supply framework.
 
 	  Additional supported devices: Kysona M600, ATK VXE R1 SE+,
-	  Akko Gaming Mouse.
+	  Akko Gaming Mouse, ATK A9 Mini+, Compx 8K wireless dongle.
 
 config HID_WACOM
 	tristate "Wacom Intuos/Graphire tablet support (USB)"
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9134e3ef73..5209d7251f 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -270,6 +270,7 @@
 
 #define USB_VENDOR_ID_ATK_ALT		0x373B
 #define USB_DEVICE_ID_ATK_VXE_R1_SE_DONGLE	0x1085
+#define USB_DEVICE_ID_ATK_A9_MINI_PLUS_WIRED	0x128e
 
 #define USB_VENDOR_ID_AUREAL		0x0755
 #define USB_DEVICE_ID_AUREAL_W01RN	0x2626
@@ -378,6 +379,9 @@
 #define USB_DEVICE_ID_CODEMERCS_IOW_FIRST	0x1500
 #define USB_DEVICE_ID_CODEMERCS_IOW_LAST	0x15ff
 
+#define USB_VENDOR_ID_COMPX		0x373b
+#define USB_DEVICE_ID_COMPX_8K_DONGLE	0x1278
+
 #define USB_VENDOR_ID_COOLER_MASTER	0x2516
 #define USB_DEVICE_ID_COOLER_MASTER_MICE_DONGLE	0x01b7
 
diff --git a/drivers/hid/hid-pulsar.c b/drivers/hid/hid-pulsar.c
index aaacc0550f..7b4b52e255 100644
--- a/drivers/hid/hid-pulsar.c
+++ b/drivers/hid/hid-pulsar.c
@@ -12,10 +12,13 @@
  *		-M600
  *	- ATK
  *		- VXE R1 SE+
+ *		- A9 Mini+
  *	- VXE
  *		- Dragonfly R1 Pro
  *	- Akko
  *		- Gaming Mouse
+ *	- Compx
+ *		- 8K wireless dongle
  *
  * Copyright (c) 2026 Nikolas Koesling
  */
@@ -41,6 +44,7 @@
 #define CON_1K 0x00
 #define CON_4K 0x01
 #define CON_WIRED 0x02
+#define CON_WIRED_ALT 0x03
 
 /* ----- device commands ----- */
 enum pulsar_cmd {
@@ -62,6 +66,7 @@ enum dev_type {
 	TYPE_ATK,
 	TYPE_VXE,
 	TYPE_AKKO,
+	TYPE_COMPX,
 };
 
 /* ----- structs ----- */
@@ -556,6 +561,7 @@ static void model_atk(u8 *device_id, struct pulsar_data *drvdata)
 		con_type = "4kHz";
 		break;
 	case CON_WIRED:
+	case CON_WIRED_ALT:
 		con_type = "wired";
 		break;
 	}
@@ -565,6 +571,10 @@ static void model_atk(u8 *device_id, struct pulsar_data *drvdata)
 		snprintf(drvdata->battery.model, sizeof(drvdata->battery.model),
 			 "ATK VXE R1 SE+ (%s)", con_type);
 		break;
+	case 0x0134:
+		snprintf(drvdata->battery.model, sizeof(drvdata->battery.model),
+			 "ATK A9 Mini+ (%s)", con_type);
+		break;
 	default:
 		snprintf(drvdata->battery.model, sizeof(drvdata->battery.model),
 			 "Unknown ATK (%s)", con_type);
@@ -758,6 +768,8 @@ static const struct hid_device_id pulsar_table[] = {
 	  .driver_data = TYPE_ATK },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ATK_ALT, USB_DEVICE_ID_ATK_VXE_R1_SE_DONGLE),
 	  .driver_data = TYPE_ATK },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_ATK_ALT, USB_DEVICE_ID_ATK_A9_MINI_PLUS_WIRED),
+	  .driver_data = TYPE_ATK },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_VXE, USB_DEVICE_ID_VXE_DRAGONFLY_R1_PRO_DONGLE),
 	  .driver_data = TYPE_VXE },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_VXE, USB_DEVICE_ID_VXE_DRAGONFLY_R1_PRO_WIRED),
@@ -766,6 +778,8 @@ static const struct hid_device_id pulsar_table[] = {
 	  .driver_data = TYPE_AKKO },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AKKO, USB_DEVICE_ID_AKKO_8K_DONGLE),
 	  .driver_data = TYPE_AKKO },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_COMPX, USB_DEVICE_ID_COMPX_8K_DONGLE),
+	  .driver_data = TYPE_COMPX },
 	{ }
 };
 

base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
-- 
2.56.1

