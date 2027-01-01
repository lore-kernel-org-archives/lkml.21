Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798775783;
	b=uYk7sxlGli1J7pBOhqkNx45BLuJK0D23pr219QkF62V/show7jjN2Xm1Zc76hD5fsEDF
	 GLDAmgEhNcLtOQSpNqtzX+SZjW7DapydsSWdNi6fSFpgXby7Fj/shcvgtUkaJofCn7F20
	 P+zRpbDnhr6NIVrQr5hBEzQ69eZWdRgfkCxphWdeIPisJS822PxFKyV8Iov0F1OAKNLsn
	 sAws/yD1bIsb7wv5StW5Vw3ckUbJVzm+1NGx6parPJKMlQlyeeTrELYApMgY8BKI+IoYd
	 OW+CjI6qQ+sTTCCfrmII3WDAK2tpAwM07Igh9Xi4GWTVsB0WjqVSrhU0MkcGOVQdHdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798775783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EXaAVDF34+j/WQDKzcwPhEHbClFr1vusC3heS/1fqUg=;
	b=1pi9HCrLXIfFcWLJqHxeb1+EHYelWG7zjThdnzxXLy897AWa68mBLy597zequdZBbxFa
	 iXXQOFrgAng4cQ/psC7YFQ/i0j/busaAZfZC/6I1FBxgfEal6y+7dW9YCz4ybp+DD20G/
	 ChbbjRgAWn1FcgD8Zj3JmbhCTUSCB9GdsrAEptqUY4CruokXepZuBMV5axzTZetdcGChH
	 O2+EGseGxlSfGVgA65g4MAz/5DHGnHh9usCbKg0b/l3J09dd/lBTYXRT+OnwEX+DiDQ9V
	 3P8YoLSizF/M3RSeuzJqkl4P6A+E8UwFGFQ5wT0ZUYNuIigoTRHeb3jBiZOWW8nycBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xso+Yr2O;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9987F606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 03:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9987F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xso+Yr2O
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so4196551b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798775782; x=1799380582; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EXaAVDF34+j/WQDKzcwPhEHbClFr1vusC3heS/1fqUg=;
        b=Xso+Yr2OoHP051NMGDdqhRNloK0NpPsGxlTXuwGEnEKEISlp8gHseqKSHZ6G/XjhqP
         AayW7blKlVz/fCC+1WsriEGp/2EThWQJJEqnGGM20mnZSmsRuw9dPUEuO29so0E7JnQP
         1itCHJdrCO4CS1K+bO3/mpVM+6unV0q4yZiNi4nwLzw/ifLBs31WouTSPpddEscI5IHA
         0UEOIHW0v72cJq1tR+XlD6Sx/z6F6DrE5RTdJM6c66mkPxyd30BXmJq/kVLO6qUBhqt4
         FytUSJWg3TqotAaD8l5DWrTKbsrCvTrGPAD9J+jyoJ69QOlul/akscchL1+Ath+zJtLM
         gVHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798775782; x=1799380582;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EXaAVDF34+j/WQDKzcwPhEHbClFr1vusC3heS/1fqUg=;
        b=vqUYoTKxTsX2rfa3bGwqyK+XJaWCuwFAdG2ERZ/1rYIl5H5mYLfClZr4aJLU37nNB6
         KienxNW4oER8sjbvBUSEeAaD+sSAlppu+vqAwCQ1DZcWypKpjRmxyu7FgIZc/0fhl9vJ
         BV+nLa+T4zmgcKhmKY0E5RNaWlm7h3VKnJQ9nD+j+LMdrxO8KOJidEcEdIr3cvanY04x
         OISz9B9tdq0ukLuzzJ1xtUjo/s/OEy/p//xpXA4a8f/vLnD2pM3fGNBt2MO8sJPmauYD
         y9I7JJAlohZa/dyYspgxEjxPwt6mGAlhAEdEL9dPFKJpAYQ4hnET1aYwVyQdDhjwpjlu
         oblw==
X-Forwarded-Encrypted: i=1; AL+hErG2DJvrUdXuK4+25OqTPb27Ym4s9lGVu/Pdll1bW0kNLRCcVRn78dP0BuXaXeww6GT3EEruXNn0I0ZOiP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFjVcNTsr+1g8eO5oXlsmdJU2JgI3HF7XEx6wihdzoydS3rjIf
	F3eI+6+ejAXGicHEYaYqF0qAl9urA70ETXELK94Hs5uXCwhv2fq9ECOX
X-Gm-Gg: AZFdTZfhxMzR0n2X0xyZcuQLebx8hxkllOQQglw+ehwNZsnUdW+SKIf2EP18arPhQoI
	b4r5Z/kTKeWAfW4nMqsD27uECetcj8eNi3qGElz5Mlz3bj5X0CatUNw8YC4p0W62ZcE4u6UZ8pG
	pg1ikX3XwuSHvMz+2rjUpCVx6DChBOVHSb8GxYS+EuVzfnEAtolREZ08vdsdrET8hj1GeIdyljI
	SIUIxD6/gq99WWvHbyIblz6klA3yPH2Kx2nxAmuGqmOehgQwYpSF/Ob6unTVfZW/Ue7BthEVybW
	4dPT5XBxsKEY9nJxYfKEztnE5UytdD30CMwo0sMlf0CKDzGgYwYTxX5DrAIG4YimVjgviOQ8Zgr
	7GF9VWK1k4hYNMkjW5+ac1/I7UeXb+TgZE6E+MNutQXv7GY+3ulE50xxtTYw+az3jx8xbGBDkZv
	Eoljmowi8YvKW7dU9xBZz+OX3u8Av8zDgOfXwf7Pc7UDcaArU9J1no01lX/0X+V3w1oOQXnPi4+
	d3pVJQMPPvtS4lxm+LmHGLAe5AxNB3nFGQ9Pjs7mBwUr19fR8oZBmP1okJ9II1D6dHdQekh61LW
	e4HoZNxmGXOL8RsnWznR2IMegH7c6L5fnj3Mmrh1PFkjKXyzxQpD/yce4EwvhAoQv9+rFGQLdID
	EP+kGLn/WGXKYw9pnny+zXLz1/vN7IzKJ1Is3VbTe8cFdnNcCmbhVj3gF2T+koE0=
X-Received: by 2002:a05:6a21:8201:b0:3fa:6965:fbd7 with SMTP id adf61e73a8af0-430dd41af8amr28874837637.43.1798775781756;
        Thu, 31 Dec 2026 19:56:21 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8-d504-77eb-9968-ab9.ip6.aussiebb.net. [2403:580b:35b2:8:d504:77eb:9968:ab9])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4d735c5bcsm951355a12.29.2026.12.31.19.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:56:21 -0800 (PST)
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
Subject: [PATCH 2/2] ASoC: tas2783-sdw: read the speaker ID of HP laptops
Date: Fri,  1 Jan 2027 13:55:32 +1000
Message-ID: <20270101035532.82702-3-kelvmod@gmail.com>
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

linux-firmware names the TAS2783 files of eleven HP boards
SSID-SPKID-LINK-0xUID.bin. The driver builds such a name when the BIOS
has a SPEAKER_ID EFI variable, but HP calls it HPSpeakerID, under
another GUID, and stores one ASCII digit. cs-amp-lib already reads it
for Cirrus amps.

Without the ID the driver asks for SSID-LINK-0xUID.bin, which
linux-firmware does not have for these boards. Michael Coppola reported
this for the 8EA4 and asked whether to read HPSpeakerID. Shan Rizvi saw
the same on the 8EA2 and proposed to read it next to SPEAKER_ID.

Do that when there is no SPEAKER_ID. An HP OmniBook X Flip 14-kc0xxx
(board 8EA1) has '1' there, which selects 8EA1-1-0-0x9.bin and
8EA1-1-0-0xC.bin. The calibrated R0 of its two speakers is 7.64 and 7.68
ohm. Those files preset 7.25 ohm, the 8EA1-0-* ones 6.62 ohm.

Found and written with Claude Code.

Fixes: 9d28c97118d8 ("ASoC: tas2783-sdw: use the BIOS speaker ID in the firmware name")
Reported-by: Michael Coppola <m18coppola@gmail.com>
Closes: https://lore.kernel.org/r/CANWVVqiK1i8aduXKxEihCUNhNgw=OsPEP1MNAzpRpKhvgqa7og@mail.gmail.com
Link: https://bugzilla.kernel.org/show_bug.cgi?id=222079
Suggested-by: Shan Rizvi <shan@rizvi.nu>
Signed-off-by: Kel Modderman <kelvmod@gmail.com>
---
 sound/soc/codecs/tas2783-sdw.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/tas2783-sdw.c b/sound/soc/codecs/tas2783-sdw.c
index 1769e06..5bd04fa 100644
--- a/sound/soc/codecs/tas2783-sdw.c
+++ b/sound/soc/codecs/tas2783-sdw.c
@@ -15,6 +15,7 @@
 #include <linux/cleanup.h>
 #include <linux/unaligned.h>
 #include <linux/crc32.h>
+#include <linux/ctype.h>
 #include <linux/efi.h>
 #include <linux/err.h>
 #include <linux/firmware.h>
@@ -50,6 +51,8 @@
 				      0x30, 0xe8, 0x2a, 0xcf, 0xb8, 0xd8, 0x93)
 #define TAS2783_SPKID_GUID EFI_GUID(0xaa61eaaf, 0x6e83, 0x7523, 0xb0, \
 				    0xd0, 0x7d, 0xf7, 0x4b, 0xb2, 0x4a, 0x81)
+#define TAS2783_HP_SPKID_GUID EFI_GUID(0xc49593a4, 0xd099, 0x419b, 0xa2, \
+				       0xc3, 0x67, 0xe9, 0x80, 0xe6, 0x1d, 0x1e)
 
 static const u32 tas2783_cali_reg[] = {
 	TAS2783_CAL_R0,
@@ -1195,16 +1198,26 @@ static const struct dev_pm_ops tas2783_sdca_pm = {
 static int tas2783_get_spk_id(u32 *spk_id)
 {
 	efi_guid_t guid = TAS2783_SPKID_GUID;
+	efi_guid_t hp_guid = TAS2783_HP_SPKID_GUID;
 	unsigned long size = sizeof(*spk_id);
 	efi_status_t status;
+	u8 hp_id;
 
 	if (!efi_rt_services_supported(EFI_RT_SUPPORTED_GET_VARIABLE))
 		return -ENOENT;
 
 	status = efi.get_variable(L"SPEAKER_ID", &guid, NULL, &size, spk_id);
-	if (status != EFI_SUCCESS || size != sizeof(*spk_id))
+	if (status == EFI_SUCCESS && size == sizeof(*spk_id))
+		return 0;
+
+	/* HP stores a single ASCII digit */
+	size = sizeof(hp_id);
+	status = efi.get_variable(L"HPSpeakerID", &hp_guid, NULL, &size, &hp_id);
+	if (status != EFI_SUCCESS || size != sizeof(hp_id) || !isdigit(hp_id))
 		return -ENOENT;
 
+	*spk_id = hp_id - '0';
+
 	return 0;
 }
 #endif
-- 
2.55.0

