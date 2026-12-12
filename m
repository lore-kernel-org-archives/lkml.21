Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090076;
	b=W5wGfjhCmoQRoeRms3fHm2qWU9g1v6Sf00v19UpBWn9n+fWDrwuYOziEvhyEZRkY8WpN
	 tJzLw0Km3+3mh/H3DOpdDzgQj3gUt080qW+4iwWO+vxsBjgEuoP+aEZfWycEh0z44Cyjr
	 Puiy74mw3Y3GsIDnwlST5/goknRP+aDKya+ltqJsEQVR2tRJnbtUEGvEaHsldsAh2zmAA
	 CAOXhbXBRChUCUTZy1k4VrvoFo7WJC8CT92+Dyvf2YEQwmJ4WwhlSkzRTTwu+C7qL84hm
	 XN0wOrXW3RTmEf5W39STDK6CS58FvxKPXsCntndCrk7Krpx6fyX6+2Upk9KREy0UtRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=yQZqeT32XiYIsT55jrBVxQn3HlpTirNOnUr+PawK5iw=;
	b=EUIB0p0k2kflEOhqEP+D0ulG3SPf7bUawMaRvVREkoO+XAfPaoOLfRkHMUM+z8CmgdE7
	 mTnqS1kvBcOwl0K6HrNt8oSYxnioMILK9G4f6HVEDHvm8CuQ8K+PvUnE+9xyxMQvpkFhb
	 fNdWZ0hyV8FaR/i4XRr+I8JZOf3UbwcnHdzql18QXTTtHh55AQHaduIvMKUlMFQn64quh
	 VK2XvEoYg31APH1fHsx8t9US0XiIdfQcpKgixF0zZtvTICgo9zhsrzrp2DqMMgZVL1Ilp
	 LSxPAOUTw3AZlBK5tpRkq8LCpG8NsuZW2EtYpMV0KxWeka+uCkaKjm3WOO0hbyO8ScA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6Y5nhd+;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B86606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6Y5nhd+
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so448695e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090073; x=1797694873; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yQZqeT32XiYIsT55jrBVxQn3HlpTirNOnUr+PawK5iw=;
        b=B6Y5nhd+kgZxMDqmsTJdnSovMyTMQDfQxBhHU8L5mRzrQT1fwK/MS6WyZDhvBV4Yze
         QmMODOc7w4Wfn7eGfewRSBx8qD7fKHpXipwge9kp+L4MoFe8Rz7jdlnc1WzPlwDcDVAM
         fFdZA68HJD5PAe8tjwibAolYtiHEV1/M87SyGHAVtQSfwQ8remn8YYcU8C4BNFetfCrf
         QYWgfUVNL4FLAqHgrVDaGeqSp8PB/0BBAEOG08QRVL6srz2Cxyi+nZghBnPw08c5CHvh
         x6ca5RHyaQ0J4pUi4XaAqGpTo1T1hhTKRWWdZBc8v/O9mI+TqY5z+KgIZ5CZ9bYZDMGm
         yM0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090073; x=1797694873;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yQZqeT32XiYIsT55jrBVxQn3HlpTirNOnUr+PawK5iw=;
        b=Wx3cipGWwQmbyn2k1ubOdsMHyKEzHP0zWvic3nQVJbTaj0S1KhA0ibO1ImlbynW8Ut
         1IcUed+HgOTKBoff8v3kqC/ktjR8U8PSPwLdsfFiz1VeSYp3WowiTzYFHsNT8EsQX1rR
         fpk8QlZY8vBxhxLQa/D9mkPvoQB92cCaRUqQBHulyrEDks/RfBgDW+2drectEHltyqES
         kKe4VzdszZd6d2bd54spOfe6foFLuO6OQyuGBwJnHeghYXVoqdNUAkvdY4EsxGmr//hZ
         qxff6aP3PMyI5ATJLFyUE1O98YLej5wtDPxQAXIJw8ppWwdSX+7ZyJee0YP8z5KNk/zz
         9Bfg==
X-Forwarded-Encrypted: i=1; AL+hErHYu+qq0BSQtT2hSDpD/VtbXIRCwidkwytB0+e5dWYftuoTJpt2qhpWHqywJoEh6kJ4Y0RDlGdFwBasJRk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M2QFXVV/b0vPmv6a3vBGDWbuoJUuYIIBdy11Qfa5YEopkPX2S
	chJr091TlJRXPJAoNcz3JsS/2l/H9YTkk0BXLw5ZJCHsVR9Zq/YQCc8coC/Ltz7WhHw=
X-Gm-Gg: AZFdTZfBtelT+rHDrsTlN61EJbgUtU/8qGY+4xokv2C85NBhcmARKDNbeuTYe3qd7Se
	jc4lgzTz4Me3fDAZCR0pvcWPbuKiC2yDeSg5sC4+AbjeCMmPSmX92fD4LjVObzwmQdNsCTMobR0
	uZ6YrpmZ+pO/TXBKFL+RBrmuQPx7pq2kQ8cusO/jZ9ofzlnXneae2SDJW8C3BrVXdeLb3wu4wGV
	hxw+4tJdcvsvT5kHtBL+8UJwPVrH6aaAGnzpuSkP3/c6lNiHe7vI2cefrupg2vV371reHgNfBKd
	JuUtI27ki9tcHZfuS1WFXcDOJy8nbhRkSq4/7Dh4UvgTfTpAEcVIvKdqGTaenqSPszl6CRPDG8Y
	Fw4FZZWaraW84g7y60xrRFTQTFFpTDM4kLjCdwIQxfg4KOYKKWiEXE1IGgbzN/sUQIbmSrapRyz
	y/LdaGDzL8YqfDoaokd4VgwNP8vrnXlzeDxNtcejODKx08x6Yfx0cImbWiEEV6YIaI74xuh8hiZ
	F2R53rW97xDXv4bE78UAlSawsZk4xVBZeQ22/0DfOpF7JOdiQr4mKBXNUg+dKxP6Y29UTH8AQhp
	oRy3+uIqt6wT1B1+y4dV8Oprq9RAIn5poSW3kypdavXoSR+d8EDSJ+JTgWN7Poh380itX+ghh/m
	mSrvHvAVxN0/dqGVBG5iQm8cXu8K9DnW9fqSVr2f59AlDGuCzNspvpA==
X-Received: by 2002:a05:600c:310f:b0:4bb:d58e:eaa8 with SMTP id 5b1f17b1804b1-4bc34cb7b7cmr36232635e9.1.1797090073448;
        Sat, 12 Dec 2026 07:41:13 -0800 (PST)
Received: from [192.168.31.84] ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70df31sm178926425e9.2.2026.12.12.07.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:41:13 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Date: Sat, 12 Dec 2026 16:41:13 +0100
Subject: [PATCH v2] platform/x86: lenovo-wmi-other: Don't hide zero-valued
 attributes
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-fix-lenovo-wmi-other-zero-valued-attr-v2-1-ff2ea7bdb8ab@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2O3Q6CIBiGb8Vx3OeAmbiOuo/mAcmXkigOkDLnv
 Ye2dfTu2d6/lXh0Gj25ZCtxGLXXdkzATxlpOjm2CFolJpzyknHG4KHfYHC00cJr0GBDhw4+6Cx
 EaWZUIENwcJYoqOKKikqR1DU5TMFj51b/2M/3JzZhL98dnfbBuuU4Etnu+2+yghVFlYsyCQUGv
 XQTjr2NRqrFGxk5F9d2kNrkjR1IvW3bFwaxLq7YAAAA
X-Change-ID: 20261211-fix-lenovo-wmi-other-zero-valued-attr-5ae70d2d078d
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Kurt Borja <kuurtb@gmail.com>, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797090072; l=6831;
 i=karpenkovladyslav227@gmail.com; h=from:subject:message-id;
 bh=FbEp+SJ8btycYpL8eONDXDUVZi6nxEHZJVbAAZD1Heg=;
 b=Q8nIhIif1wTY9VYVqBB275hgWRMGd5zSvem9Q+5AkWwAJIcTL/ihJOZxhtac7fNrMPHTIAGLt
 Y65FIacqGzYAbIQI29ZAttMEdUROcufkLyaOyAlU2XcMVYPbGaRT3J3
X-Developer-Key: i=karpenkovladyslav227@gmail.com; a=ed25519;
 pk=w7IGqmD9QlFJxWxRLOSj23do9QEIuVMCQHSHtzenNJI=

lwmi_attr_01_is_supported() probes LWMI_FEATURE_VALUE_GET for CUSTOM
(0xff) and NONE (0x00) modes and rejects any mode whose returned value
is 0. Because attribute visibility is determined once at probe from a
runtime value, valid attributes whose current value happens to be 0
during probe (depending on the active thermal profile or state) are
hidden for the lifetime of the binding.

On Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW), LENOVO_CAPABILITY_DATA_01
advertises gpu_nv_cpu_boost (0x020bff00) with supported = 0x0407
(VALID|GET|SET), default_value = 0 (20 in Quiet mode, 0 in other modes),
min_value = 0, and max_value = 20. At probe time GetFeatureValue()
returns 0 for both modes, so gpu_nv_cpu_boost is hidden. The same
happens to other zero-minimum attributes such as gpu_nv_ppab
(0x0201ff00, range 0..25) whenever they read 0 at probe.

Keep preferring a mode that returns a non-zero value, so attributes
visible today keep their visibility and cv_mode_id; only currently
hidden attributes can become visible. When no mode returns a non-zero
value, fall back to a 0-returning mode (preferring cd_mode_id) only if
capdata01 reports full VALID|GET|SET support and a valid zero-based
range (min_value == 0 && max_value > 0).

Across all eight capability tables (CD01-CD08) in the 82XW BIOS, only
CPU tau, GPU ppab, and GPU cpu_boost satisfy this predicate and all
three read real EC registers, while every stubbed GET has supported == 0
or no capdata01 entry. Legion 7 16IAX10 (83KY) [1] is likewise
unaffected: its zero-minimum capdata01 entries also have max_value == 0,
and its stubbed CPU FPPT attribute has no capdata01 entry. Requiring
max_value > 0 is a conservative restriction that also excludes entries
advertising support with an empty 0..0 range.

[1] https://lore.kernel.org/r/DG60P3SHXR8H.3NSEHMZ6J7XRC@gmail.com/

Fixes: 03bb5147da08 ("platform/x86: lenovo-wmi-other: Limit adding attributes to supported devices")
Cc: stable@vger.kernel.org
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
---
Based on pdx86/review-ilpo-next (f5982feac39a), on top of Rong Zhang's
lwmi-no-singleton v2 series (744ec3e964de). Backports to 7.1-7.4 require
adapting ctx->cv_mode_id back to tunable_attr->cv_mode_id; happy to send
a rebase onto pdx86/fixes or a stable backport if preferred.

Tested on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) with an equivalent
v7.3.6 backport (gpu_nv_cpu_boost exposed with cur=0/def=0/min=0/max=20;
write in Balanced returns -EBUSY) and compile-tested with W=1 on
review-ilpo-next.
---
Changes in v2:
- Drop internal ACPI object paths from the commit message (Rong Zhang)
- Trim redundant "current " from the inline comment (Rong Zhang)
- Join wrapped if-condition and dev_dbg() lines to use up to 100 columns (Rong Zhang)
- Pick up Reviewed-by from Rong Zhang
- Link to v1: https://patch.msgid.link/20261211141448.761440-1-karpenkovladyslav227@gmail.com
---
 drivers/platform/x86/lenovo/wmi-other.c | 50 +++++++++++++++++++++++++--------
 1 file changed, 39 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index 60c8a03f6..78ac16645 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -1327,9 +1327,11 @@ static ssize_t attr_current_value_show(struct kobject *kobj,
  *
  * If the attribute capdata shows it is supported, attempt to determine the mode
  * for the current value property get/set methods using a similar pattern to the
- * capdata table check. If the value returned by either mode is 0 or an error,
- * assume that mode is not supported. Otherwise, store the successful mode in the
- * cv_mode_id field of tunable_attr_01_ctx.
+ * capdata table check. Prefer a mode whose get method returns a non-zero value.
+ * If no mode returns a non-zero value, accept a mode returning 0 only when
+ * capdata indicates full VALID|GET|SET support and a valid zero-based range
+ * (min_value == 0 && max_value > 0), preferring cd_mode_id. Store the chosen
+ * mode in the cv_mode_id field of tunable_attr_01_ctx.
  *
  * If any of the above checks fail then the attribute is not fully supported.
  *
@@ -1341,10 +1343,13 @@ static bool lwmi_attr_01_is_supported(struct lwmi_om_priv *priv,
 	struct tunable_attr_01_ctx *ctx = tunable_to_ctx(priv, tunable_attr);
 	u8 modes[2] = { LWMI_GZ_THERMAL_MODE_CUSTOM, LWMI_GZ_THERMAL_MODE_NONE };
 	struct wmi_method_args_32 args = {};
+	bool zero_mode_found = false;
 	bool cd_mode_found = false;
 	bool cv_mode_found = false;
 	struct capdata01 capdata;
+	u8 zero_mode_id = 0;
 	int retval, ret, i;
+	bool zero_allowed;
 
 	if (ctx->initialized)
 		return true;
@@ -1367,26 +1372,49 @@ static bool lwmi_attr_01_is_supported(struct lwmi_om_priv *priv,
 
 	dev_dbg(&priv->wdev->dev, "cd_mode_id: %#010x\n", args.arg0);
 
-	/* Determine cv_mode_id, returns 1 if supported  */
+	zero_allowed = (capdata.supported & LWMI_SUPP_VALID) &&
+		       (capdata.supported & LWMI_SUPP_GET) &&
+		       (capdata.supported & LWMI_SUPP_SET) &&
+		       capdata.min_value == 0 && capdata.max_value > 0;
+
+	/* Determine cv_mode_id */
 	for (i = 0; i < ARRAY_SIZE(modes); i++) {
 		args.arg0 = tunable_attr_01_id(tunable_attr, modes[i]);
 
 		ret = lwmi_dev_evaluate_int(priv->wdev, 0x0, LWMI_FEATURE_VALUE_GET,
 					    (u8 *)&args, sizeof(args),
 					    &retval);
-		if (ret || !retval)
+		if (ret)
 			continue;
 
-		ctx->cv_mode_id = modes[i];
-		cv_mode_found = true;
-		break;
+		if (retval) {
+			ctx->cv_mode_id = modes[i];
+			cv_mode_found = true;
+			break;
+		}
+
+		/*
+		 * Some firmware returns 0 for unsupported modes/attributes,
+		 * while 0 is also a valid value when min_value == 0.
+		 * Keep checking remaining modes for a non-zero response first,
+		 * and only fall back to a 0-returning mode (preferring
+		 * cd_mode_id) if none return non-zero.
+		 */
+		if (zero_allowed && (!zero_mode_found || modes[i] == ctx->cd_mode_id)) {
+			zero_mode_id = modes[i];
+			zero_mode_found = true;
+		}
 	}
 
-	if (!cv_mode_found)
-		return cv_mode_found;
+	if (!cv_mode_found) {
+		if (!zero_mode_found)
+			return false;
+
+		ctx->cv_mode_id = zero_mode_id;
+	}
 
 	dev_dbg(&priv->wdev->dev, "cv_mode_id: %#010x, attribute support level: %#010x\n",
-		args.arg0, capdata.supported);
+		tunable_attr_01_id(tunable_attr, ctx->cv_mode_id), capdata.supported);
 
 	ctx->initialized = true;
 	return true;

---
base-commit: f5982feac39a9181dfacf83bd3ee93b6ec79c14c
change-id: 20261211-fix-lenovo-wmi-other-zero-valued-attr-5ae70d2d078d

Best regards,
--  
Vladyslav Karpenko <karpenkovladyslav227@gmail.com>

