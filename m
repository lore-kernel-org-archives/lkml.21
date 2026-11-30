Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044604;
	b=by17Tfz1uVIau1b5jzGiJ6U/RCgA1JN2OqRSt9Vij7gmZuAqTu0hpaHTGDvzu4rcjI41
	 q22beEO/R/RbcrcNST3f4CntUv+MNj7jcJnCey/TyRHefaxKYX8WVXbgmptq15ILKm6Hd
	 zyFkJsT6LWuNa5r91bG9qNAC2/CltLSOq1M6IN5e338BngdvaVazAbkswEcaZuxVuYh36
	 JgsXltER8/2mBG+HGsfaHybI+HcA6gP913Kpub4oEUQLfP7Ub5Wo0WmTKz983h0QQJpk0
	 vPpZlUilLCc2Ff6Eg2l3gGgHd6sN2t5NeIC8W4hf0cnIWOrakdPoAqKyexSL8vaFveQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E0eBCHODkqOCRio+OVwBGVGLgvBZPsUjo9rPXbSnQvQ=;
	b=jayGJZkFpwz+RJrvSuc7r1282m0fkFqIlvARYlvKsr7F7UkRQ/pbeBQZX4XgegGgCDUs
	 1RQRm0XWI5qmHdh7MVvljfmSMmBZ7gcbvnkWeI3ZHZwacrgqhGQ6e1YQsez9J/sydUwN2
	 +x8V0PnILq0e1/I5R9/DMCfzTPqBi5+/nawCbxeRcfsnPrzbtpeAu0All/BIY7kE25f2P
	 jWBc3a2bAKWyeLxfgc8GywCZkr9m/an82OO+4ykfs2I2D7JqJQpGI0Di0yYDG/5VsCSAb
	 rstynJL8zt+H5tEaiO3TYuQ+IDbA/XAaTfKRqu4rAJiRkijkiIe1pYCggnFb5kYNQBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgXos1pD;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5D9606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA5D9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgXos1pD
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-3831d564bcfso3655484eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044603; x=1796649403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E0eBCHODkqOCRio+OVwBGVGLgvBZPsUjo9rPXbSnQvQ=;
        b=TgXos1pDrJDlVg55ZRLPg3G1G/z/VF3eQ1GJW2hCBR0CaZIFYWg/odRc5QHTafoi3P
         hAjdkcysy90QFWfwDcRgJK7FiDe93wJez1cOtJm5PyCUNAiTNh/SfjYUPegV7JM/ywcR
         J0NxA+4z8dzsK9UX88tKHvvRYim7kW8EMDHtjFjw71uZaEzKoc0tOR4loCg3IHFxTdWw
         AHYytyn9VyL79hON2BLLeuqpVwq7aKufXp59rxZqQyvc49GvzhCy4T3NNv3vd+aqm8nO
         o94OyBydUnXXYZJum/p/+M9kc3rGUPLNHxKpEtUNjmy/EjvMcdZaH3Z/iYFfjJTgvgn1
         Ytng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044603; x=1796649403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E0eBCHODkqOCRio+OVwBGVGLgvBZPsUjo9rPXbSnQvQ=;
        b=vp09cOv6vpvPRadGI6nxawedE5rrQMaeyhXfngHqpc4SLVt4m2/iq2eKKV1RSHjZ38
         8lSF+pyppr7nQScl/enYzcOLE7CvVNh/Q5FcPFRW8BBmueZt4/IsB+6bLJbcpJFatcbl
         /eMntDxqgWgojKRuF/eJIAVqwM1EXZSDNmmlMFl20wsgNGcYERt0cLmp8LjmBzbiv+Mz
         mKMRKyMzG9L9tRvTtFrqAqj3w2wlYUiixhSdCbx26NI9Y3iJlmijs601gdVR6qv1OpSU
         s2qYue1g2NJtH+27LCwjVMReNKUHRDJkAZo7NEkEnGB2Si28DldGbdUvMMTALObkYY+7
         XAWQ==
X-Forwarded-Encrypted: i=1; AL+hErE0NCZ6RneUV1L0qf6jAzEehsDdAgu5PK2b/fQf/c20G04u28+6XZBZD7jp4JeGvEwuPUCCvDaHlV6niLE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Id41n7Wwr4ScqS4Tqj/E94FGW6pQ13Wsgw16W2t9/Mdey9V7L
	E1MoRmpDjC5G17dVTOAZRLLksb0q88g+xLnv7BgwNXBjfDX3D4X7fe0U
X-Gm-Gg: AZFdTZf9NeVJlw47RQAkSA91vDarM+EORcH20ICyH2nXTicIhws+0hdDFJcr9W4VXdz
	YZLbqRjqnN50ZwPjLslxQqJ9wVF+xgxm6O1LjeB+Kvye4KzrmEhrilOulOQCbKuYQXJreP+0LYZ
	itnu3zNkWOkxV8MonHOLCwJs8an4CkhwL4di1S6YyRPMzzfNiAfWcLljFYUbhuKCiujBi4vgotQ
	xfyUWG09hrpNjhX1e5wqmz8wKbprOIrETv7969FVRg6hv6P4GhtflZ7sOJgwOg1FNOC+8n+CMV1
	IbprJWNGHIU8hbiDIAQsqgGU5L7gJ+BdfTGUKBs426g4bj/gh1HLluolqSpKnFsV6gDR+1FulYB
	BsKRCRZODFlMDdyxppCpkXbClUYPo22/UAS3CrdGLRGvH2HHEtOXmGTvW9rmgRF1yFG68x8/o9p
	03x9P9QQybbTyLTl4otFBeLrONHkj8COzQ8+TcAT6cCDlvHQRqax0b3smqHRkZe2uqJTVQ8UL3s
	BlwSlWk2P6+ZejHYqIsurAR0QCPRjW+9djhPiu1HleLrvqYwQMyR9i43rldD3CtBaDRHBjymfKZ
	ZVnRYWmJMi5JB4jHwgzuLakuHTNU0Q==
X-Received: by 2002:a05:7300:f58f:b0:386:c6dd:261e with SMTP id 5a478bee46e88-386c6dd2a23mr18172811eec.19.1796044602847;
        Mon, 30 Nov 2026 05:16:42 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84150401eec.1.2026.11.30.05.16.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:16:42 -0800 (PST)
From: Qiling Zhu <kmatzkaczor244@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org,
	vishnuocv@gmail.com,
	vsankar@lenovo.com,
	Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: [PATCH v5 5/6] platform/x86: thinkpad_acpi: Detect auto-mode capability via MLCG
Date: Mon, 30 Nov 2026 21:12:51 +0800
Message-ID: <20261130131252.80436-6-kmatzkaczor244@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
References: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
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

MLCG bit 20 indicates whether the EC supports the auto mode of the
keyboard backlight (0 = manual levels only, 1 = auto mode available), as
defined by the firmware.

Record it in tp_features.kbdlight_auto, for use when registering the
auto-mode trigger in a subsequent change.

Link: https://lore.kernel.org/r/CABxCQKuEP5wMSstO0MK1MhaqXTKrPhUSN3V2mrE_42j4cXsXZQ@mail.gmail.com
Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 764b1efa6..c81f36775 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -363,6 +363,7 @@ static struct {
 		TP_HOTKEY_TABLET_USES_GMMS,
 	} hotkey_tablet;
 	u32 kbdlight:1;
+	u32 kbdlight_auto:1;
 	u32 light:1;
 	u32 light_status:1;
 	u32 bright_acpimode:1;
@@ -5105,6 +5106,9 @@ static struct ibm_struct video_driver_data = {
 /* EC level that selects the auto mode for the keyboard backlight */
 #define TPACPI_KBD_LIGHT_AUTO_LEVEL 3
 
+/* MLCG bit that indicates whether the EC supports the auto mode */
+#define TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT 20
+
 /*
  * Cached EC level, including TPACPI_KBD_LIGHT_AUTO_LEVEL.  All state
  * tracking compares EC levels; the auto mode is translated to a
@@ -5189,6 +5193,9 @@ static bool kbdlight_is_supported(void)
 	}
 
 	vdbg_printk(TPACPI_DBG_INIT, "kbdlight MLCG returned 0x%x\n", status);
+
+	tp_features.kbdlight_auto = !!(status & BIT(TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT));
+
 	/*
 	 * Guessed test for keyboard backlight:
 	 *
-- 
2.56.1

