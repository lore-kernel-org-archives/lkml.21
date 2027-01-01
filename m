Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798775773;
	b=IUBAG4QEC1agSstJxbtbvVXlywJKEMvfO6XSXNH3HS89f1XT2KujoOVonN6rh3HxhCiM
	 m5Dlqm4ijoYqYQQoQ2Kstr3XLcoBThipeXYthFbpwzznlUdAV0QLw13U/7sRPZG6oii/l
	 CNW7mxI+lu11VAUL1s9VT/PHwvkeD/NkAQqBrc9m8DbmdQNM47woaiuyF4oCPL1NA/Ooj
	 p0/vjbx+NQR8isG/t+RZkLZAngHpngQTxqmfuVsWCjOwkXmxkDJatC8wZNLIyL9LSSA+Q
	 MvbfukLybKoolP15CIl9FCnQrqKsEKNUDnDhX+lmVB4KIrmN7eAgbmnFdTdK1OCJmxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798775773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pDdtDFyAY8aOyZDZfpdF5rYOIXsH7fnpRB/8UcVZHaw=;
	b=VDM9B9mGGvemtpsqxcWq4ibUXM8HvZ4UPEpll/gDUs3TNcI4ReRk3ncf8EJCQHr9wUes
	 cTiGesMaIwLCITA6lCidasfUcyOMsdeWLfGnvcgaNZEokbrrA6LSFLvnQ98qeN071eytK
	 MoMpsFBS4z2C6Au5dJMS0NkixI2MbxT5WhtIe6SLhr1lE460m1/gakLWGiVYhGbJadOk6
	 o7NqBv96FG/IR2p2mf+USK5D5pHoijpZRXNRC1+2xkS37OtpEAWYsdaUHgVcCo9m+A0JG
	 RSSnwYCGa1j7k3Wk6FyK5RJzoS63ZzxDJac778Yqd9fALYifqgW2HJm4ulCN5a0FXtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cR9pl3oN;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9223606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 03:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9223606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cR9pl3oN
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce3f051738eso4969268a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798775772; x=1799380572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pDdtDFyAY8aOyZDZfpdF5rYOIXsH7fnpRB/8UcVZHaw=;
        b=cR9pl3oNnjg+JKac+lcMDpKVTmGkdv2/TSPpvga3y/MmTb+gDYrLRl3pEJpd7P/cSf
         yJSNugVdII+s1jyRS2QuV78nuli71uZxFpKvwvxVxYSz4V9dz5VTBLJ/gSowH4ct8iZe
         bLasK/rNWVbfhknoxqfRsAOWbJPScENPEPmXT/deTDZamWQhweAOv4k3iWbfAwSD4U6g
         bIVJluwpCu240x94b+wpwRUp+WLOh1ClsoTVt06ty1PuEarztEN/8Ybv3NFbVWxg7Elu
         abQJT8sMVL3+pPWz6YBHDTulXOyFzbm/ysfgpxrqxQCzRcjPF3aXtxUgBllMqcIVH9Xf
         MRzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798775772; x=1799380572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pDdtDFyAY8aOyZDZfpdF5rYOIXsH7fnpRB/8UcVZHaw=;
        b=DmHk3QPHWr34gfqRkSlDSP03degpft+EuedgD0s47/92fhZ7rTwWhZcach+mUCidsT
         VBlAUCfUDOE41vRh2fwV7CGNZFToAcmqbrLf9lHWWw57zSjpD4R2llciN2lpUWcoedCu
         9V9llnhbYA7teJpGTpvYKHnL0caIxNpDbjAV0upLwiyIhMaGeHeoYq1M3rJ5Pcx2X4wG
         olV/nhdjyPi8pJjYT+7kH+jCClWltzdNfsojSah3kiuKVGWr3ErZWBd8To3eFze8kzmr
         OiTuvk0KMxEgkJ24RE65jNpr1kVHbv0VX0JDpyQlnp0N+aBhRWS0GinhjyVzttc/tQZJ
         o11Q==
X-Forwarded-Encrypted: i=1; AL+hErHCFJRTnBwvkzTHOZxwCAlxBiOyOVZVrG38+E4oyBYzMx5bT/rJ1RddkYWXypf2xQMi+18I8+APpVw++Ck=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlCm+CdKRuf5Z9xheN52PR2MQRufXVF9fV+q4B++rt1HHFxiAF
	7g/Wjc1PIxhOVz/1Owu7wROnV2LATktHeUbalp1ekl8sHclllgvyypUD
X-Gm-Gg: AZFdTZf4Vpl5gMoArNF1JvubknISj3lVHEeqkyUUFN043S5a1o53PT4HpKj3JGbRGOW
	DgAw25DccsaE9f3sxY8PTKDWIacJCK58Mx4nr5AO3P6h4qr/m8to99ijQ+24zlFYSkWiIPg5YHG
	4DrIdRF4Q/EGvTRIF9ThpRPGQAppz1Biy2iOuHQ490XE6oJWw1BWFL3ECeQ0mv1pOKA3dBotVQ0
	JH1Uc0iU3Fj8fSw6MoLiZ6g9hFzLpfsm6/PhyPNDW3XzPIGGRuvSONiyioUp3xPVT161QEWaEF2
	T/oIQrClLWHsZFs7mZFxW9Q351VLmX74R4hDVZnVb1u1NzPVMr6hUT9GTGN3p9SCgRt4Ap9GT5S
	iAzkOoHJbfAiILYJKmlggiPvoCVbGnJK7AJZgm4+eoO0LXiXS+jjAODMeOaaUQUP++kDqgj1iEA
	ycOFolG+yRIVB7rCqZA6Qw01zNnXwkzhXKrxjeRJtH12qAo7mjzWYpRpJUE02RsCPDS03wmK9Iu
	yLWlJZfqI96tv7AaeriPPCzQ6+csjDnUFZQnO1WbQocboYRmDi2oJYwCetY0GQiUcxeK27KKQpE
	Mj5J3McNBzakD885qlhPO94JLoW6MmtFf1hwrwm7wpUUxIK/S7Nc5nOAdKp9yy/s2TiB9+Rx3Gt
	xe7kGzdbmdNnsXEEr8R8eYEb8mEaWRtShXAH1N2u7/uI38WEugmvGB9YZ8fV1nHY=
X-Received: by 2002:a05:6a20:2588:b0:424:d0bf:e039 with SMTP id adf61e73a8af0-430dabf252amr30330272637.1.1798775771772;
        Thu, 31 Dec 2026 19:56:11 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8-d504-77eb-9968-ab9.ip6.aussiebb.net. [2403:580b:35b2:8:d504:77eb:9968:ab9])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4d735c5bcsm951355a12.29.2026.12.31.19.56.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:56:11 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Kevin Lu <kevin-lu@ti.com>,
	Baojun Xu <baojun.xu@ti.com>,
	Sen Wang <sen@ti.com>,
	Shan Rizvi <shan@rizvi.nu>,
	Michael Coppola <m18coppola@gmail.com>
Cc: Niranjan H Y <niranjan.hy@ti.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	jml <jml@carbonforge.ai>,
	Matthew Schwartz <matthew.schwartz@linux.dev>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] ASoC: tas2783-sdw: find the calibration data of HP laptops
Date: Fri,  1 Jan 2027 13:55:31 +1000
Message-ID: <20270101035532.82702-2-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101035532.82702-1-kelvmod@gmail.com>
References: <20270101035532.82702-1-kelvmod@gmail.com>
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

HP stores the factory calibration of the speakers in the
SmartAmpCalibrationData EFI variable, in the format the driver expects,
but under another GUID. The driver never finds it, says so in a debug
message only, and leaves the calibration registers alone.

On an HP OmniBook X Flip 14-kc0xxx (board 8EA1) the variable holds the
right magic, the unique IDs of both amps and a valid CRC. The OmniBook X
Flip 16 (board 8EA2) has it under the same GUID [1].

Try HP's GUID after the existing names.

jml sent a patch for this in August, which was not applied [2].

Found and written with Claude Code.

Fixes: 4cc9bd8d7b32 ("ASoc: tas2783A: Add soundwire based codec driver")
Link: https://bugzilla.kernel.org/show_bug.cgi?id=222079 [1]
Link: https://lore.kernel.org/r/20260824034153.50193-3-jml@carbonforge.ai [2]
Signed-off-by: Kel Modderman <kelvmod@gmail.com>
---
 sound/soc/codecs/tas2783-sdw.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/tas2783-sdw.c b/sound/soc/codecs/tas2783-sdw.c
index 938ee69..1769e06 100644
--- a/sound/soc/codecs/tas2783-sdw.c
+++ b/sound/soc/codecs/tas2783-sdw.c
@@ -46,6 +46,8 @@
 #define TAS2783_PROBE_TIMEOUT 5000
 #define TAS2783_CALI_GUID EFI_GUID(0x1f52d2a1, 0xbb3a, 0x457d, 0xbc, \
 				   0x09, 0x43, 0xa3, 0xf4, 0x31, 0x0a, 0x92)
+#define TAS2783_HP_CALI_GUID EFI_GUID(0x53559579, 0x8753, 0x4f5c, 0x91, \
+				      0x30, 0xe8, 0x2a, 0xcf, 0xb8, 0xd8, 0x93)
 #define TAS2783_SPKID_GUID EFI_GUID(0xaa61eaaf, 0x6e83, 0x7523, 0xb0, \
 				    0xd0, 0x7d, 0xf7, 0x4b, 0xb2, 0x4a, 0x81)
 
@@ -672,13 +674,18 @@ static void tas2783_set_calib_params_to_device(struct tas2783_prv *tas_dev, u32
 
 static s32 tas2783_update_calibdata(struct tas2783_prv *tas_dev)
 {
-	efi_guid_t efi_guid = TAS2783_CALI_GUID;
 	u32 attr, i, *tmp_val;
 	unsigned long size;
 	s32 ret;
 	efi_status_t status;
-	static efi_char16_t efi_names[][32] = {
-		L"SmartAmpCalibrationData", L"CALI_DATA"};
+	static struct {
+		efi_char16_t name[32];
+		efi_guid_t guid;
+	} efi_vars[] = {
+		{ L"SmartAmpCalibrationData", TAS2783_CALI_GUID },
+		{ L"CALI_DATA", TAS2783_CALI_GUID },
+		{ L"SmartAmpCalibrationData", TAS2783_HP_CALI_GUID },
+	};
 
 	tmp_val = (u32 *)tas_dev->cali_data.data;
 	attr = 0;
@@ -687,10 +694,10 @@ static s32 tas2783_update_calibdata(struct tas2783_prv *tas_dev)
 	 * In some cases, the calibration is performed in Windows,
 	 * and data was saved in UEFI. Linux can access it.
 	 */
-	for (i = 0; i < ARRAY_SIZE(efi_names); i++) {
+	for (i = 0; i < ARRAY_SIZE(efi_vars); i++) {
 		size = 0;
-		status = efi.get_variable(efi_names[i], &efi_guid, &attr,
-					  &size, NULL);
+		status = efi.get_variable(efi_vars[i].name, &efi_vars[i].guid,
+					  &attr, &size, NULL);
 		if (size > TAS2783_CALIB_DATA_SZ) {
 			dev_err(tas_dev->dev, "cali data too large\n");
 			break;
@@ -698,9 +705,10 @@ static s32 tas2783_update_calibdata(struct tas2783_prv *tas_dev)
 
 		tas_dev->cali_data.read_sz = size;
 		if (status == EFI_BUFFER_TOO_SMALL) {
-			status = efi.get_variable(efi_names[i], &efi_guid, &attr,
-							&tas_dev->cali_data.read_sz,
-							tas_dev->cali_data.data);
+			status = efi.get_variable(efi_vars[i].name,
+						  &efi_vars[i].guid, &attr,
+						  &tas_dev->cali_data.read_sz,
+						  tas_dev->cali_data.data);
 			dev_dbg(tas_dev->dev, "cali get %lu bytes result:%ld\n",
 				tas_dev->cali_data.read_sz, status);
 		}
-- 
2.55.0

