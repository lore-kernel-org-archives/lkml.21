Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998514;
	b=EUAgPyJ3rlWGTvjwj0x4feUi6kMe2B0QKgNjItmfLRlrc6qeGwT2C/vw2POa2LE/kIh0
	 nQFeAjBA7B3Fgpyv+CF3fDKLbLqL28AlJP2Nn26198kN8fmrhFDw3RV+w2j+/RfOhqGPa
	 VcdQ34Cy/ppURbHj8leF+ovHFSMLsTbyIk9pxNXn5xqYXNJN3gesGCnYW+oCTSijyDqX2
	 U9dl7F3F3VYg40pPz3OBH9heo6KJCHrnoxFeNcz4IxfYn3SPRQZdY8cGcvK4loLaX3fKS
	 v2YkSLFdw9GzAmZuaQAo+lvublBvE2GQCFDL66NqwdOC9Pn/vMBjULmEcFygi4W7jSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=90t8SD/CM0vHxkYheDBv1h3HZKT1TmlZtvlZbKUPuCo=;
	b=hlJsyW/0Cc6J18JeuqD2Stv1vbydl9jXWDkbZ5WpadT4cpuuuGT+cYbc6K1YPySlVH+y
	 IO10ofRVVvqh/21DBUH1mZEZhV3BsABz1YDjT6KxKGz0qIu/EIWxyQ89gPm0OS6gBdonf
	 yV4RxQ1aThQqbC6pz4lFIZJJGDSk+0ZsKlx3mZeZCeECkCfBrsNnXlAP16Gyg/Npb3UJp
	 tyocZq5sAA5nXOldqPaNnc0tcyshpePE5H/m79Qq1T2v4jIVez4wmQkzajrelgYNKHL25
	 PQDbcXTa0Q5ALzq6ziTG/tgz7LHTg1s9DvPrLXAutBbxMq3xIjMaqiblbnYUCG0w85A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9s+yQxl;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72495606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72495606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9s+yQxl
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso7050995e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998513; x=1797603313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=90t8SD/CM0vHxkYheDBv1h3HZKT1TmlZtvlZbKUPuCo=;
        b=I9s+yQxl3KlySzkx9yhRHys3ihRWIhE53Utri0E6NedZ8L8IMZssBGJ820Mfv9/S9y
         oH3Eq8t8GaRchWGnibnRGkzRCjUiSpWOElDJEQ7QNOy1i9G9wGtiFh5o8O/bJcLktsMh
         2GV6Ua0fLLR84v77HXhYOUpDbchlUQfrOhtRJCFlFbm7sHy3briF1Kym/dm8fKjRgTw3
         X0XUhSjPKSv+xg055jZ1vIzjutZ0GAOs8wuHbk9l4UlJUksXvgijUsOOzPX2m7woqtu+
         isBcifXJ6THmy8Ggd/p+Y3q52Z1lk4JbUli/UVZAeq3OPVsSJtz4TRjFQYJpHlB2ppxZ
         crpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998513; x=1797603313;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=90t8SD/CM0vHxkYheDBv1h3HZKT1TmlZtvlZbKUPuCo=;
        b=EdGm5BV8mkh/d0+Cu9VZAzP2BVR54kojerJV53mGWTV2XyQmvq6NhonJ3ltOFSc6F5
         ecmqnHWO9pZcfqaUOrSvWI777+jrPX9IHuhQvz+a7Z435WOBmTsF49oNr8NG2WrgZ3I+
         oXDCdZqz5fI86Wi96fmXNPGU58JHGTHVP9YdHQs9srEkpnhQawq3hLMD23E2zMH2esZe
         m0UamBx7+WZ7fXI5E1rRnNB1nSmoezxPnzfeK4uCEGIIK+JaHdfPnfuD0VAfPCdlaKEt
         1tdj6WwII4r7NY5ckA1pBl/vr+rIevkZfpT+wxQLYvuNTBMFu+JpkbQYPVZzjV0kBjYp
         pA3g==
X-Forwarded-Encrypted: i=1; AL+hErHYhNtxdl6AIJqVlmgrHYjCc3qPoo75vhwYx7tNfvhaWrGinllwjrOIqGYw2bDgYiQD4XRG0QwcR6NofsM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0O/3mUCvHUnhFtN4UsKQkTHlidoYqv64xabQR/52Kr62lNIIf
	ZZGeq3qu22XNyv/0G2sNh/DL8w1BwX91HBrwmf55dESnlCT27kjvyyAS
X-Gm-Gg: AZFdTZc8FyTciqMZdOXheXaidi8OdSkaYDUeNzY+NfxhYt16KSXhQ9d77R5ELOQEcXo
	Gp2uTcOHQmvjW5wtPRAZvD4HdbFtQeiZ8hJZbrWk3x/ZBqHQgPy1HDkPuDCEOOr7deq4vK8Jjgs
	WjGybt7hKNXUFGIS8887taXAnTzWrGJchwDjzyBFmJZL6mZoWp0EoLbFewSsq5oHLKSmWdd3Ug/
	8jGZVUJ+0xAa2gFI8L5CafwBbQway3cd5QsE5qorC1zXj9ZMArY96A+/tVFcCtO7t1rt3TUHx/7
	QhbOx7dXMCWzgMhipwAnDp/J2bS1RceijhHxXrAbnWKab66QkpUAfdP2xkDeE+Z4Q6R8jV5iEpf
	VqiZ7Zyo+SHv48MOcdgH31yAkUXwQzQP0aS1CGe15gPUGYMvI8q6Eqz7pSBLt6+qGaRREaktSod
	Zn6ZUBWDO5kZ10ryouC1XyAqb4Qzbo5lUDUMepakPxHRk2vktU5dXKaRqowzXTrPhzJyaB4POn/
	4wdYsC/JT49IkQMp4vueS6ZVQpMCjU31TC63iC8yYBP7EE/9dbZwWTwh0jdSMcQT4tViwS7h0Cw
	xRE6f2hWAm2F8viiys7UfWtna47N1ZjVy6JPfByqjMg7NOhAw1vf/kp/GHUR+bFzbrxTw799pi/
	Uu/w2Rqo/BnnCw/eB+gHMPC62EwoKAtE48nbCUVr3/RSfLqTE/rv8bXVtHJwUiQ==
X-Received: by 2002:a05:600c:4f08:b0:4bc:2b18:79d with SMTP id 5b1f17b1804b1-4bc2b180c26mr35590385e9.12.1796998512590;
        Fri, 11 Dec 2026 06:15:12 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bac8sm6285311f8f.48.2026.12.11.06.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:15:12 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Kurt Borja <kuurtb@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86: lenovo-wmi-other: Don't hide zero-valued attributes
Date: Fri, 11 Dec 2026 15:14:48 +0100
Message-ID: <20261211141448.761440-1-karpenkovladyslav227@gmail.com>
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

lwmi_attr_01_is_supported() probes LWMI_FEATURE_VALUE_GET for CUSTOM
(0xff) and NONE (0x00) modes and rejects any mode whose returned value
is 0. Because attribute visibility is determined once at probe from a
runtime value, valid attributes whose current value happens to be 0
during probe (depending on the active thermal profile or state) are
hidden for the lifetime of the binding.

For example, on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW), runtime
LENOVO_CAPABILITY_DATA_01 advertises gpu_nv_cpu_boost (0x020bff00)
with supported = 0x0407 (includes VALID|GET|SET), default_value = 0
(20 in Quiet mode, 0 in other modes), min_value = 0, and max_value = 20.
WMI Other Mode implements both GetFeatureValue() (reading EC0.GCDB) and
SetFeatureValue() (writing EC0.GCDB and notifying \_SB.NPCF). At probe
time EC0.GCDB reads 0, so both mode probes return 0 and
gpu_nv_cpu_boost is hidden. The same issue affects other zero-minimum
attributes such as gpu_nv_ppab (0x0201ff00, range 0..25, reading
EC0.CGDB) whenever they read 0 at probe.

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
Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
---
Notes:
- Based on pdx86/review-ilpo-next (f5982feac39a), on top of Rong Zhang's
  lwmi-no-singleton v2 series (744ec3e964de) which introduces
  tunable_attr_01_ctx.
- Because earlier/stable trees (7.1-7.4) still use tunable_attr->cv_mode_id
  instead of ctx->cv_mode_id, stable backporting will require a trivial
  context adaptation; happy to send a rebase onto pdx86/fixes or a stable
  backport if preferred.
- Live-tested on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) with an equivalent
  v7.3.6 backport (gpu_nv_cpu_boost exposed with cur=0/def=0/min=0/max=20;
  write in Balanced returns -EBUSY); compile-tested with W=1 on
  review-ilpo-next.

 drivers/platform/x86/lenovo/wmi-other.c | 55 +++++++++++++++++++------
 1 file changed, 43 insertions(+), 12 deletions(-)

diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index 60c8a03f6..3c2860a4f 100644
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
@@ -1367,26 +1372,52 @@ static bool lwmi_attr_01_is_supported(struct lwmi_om_priv *priv,
 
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
+		 * while 0 is also a valid current value when min_value == 0.
+		 * Keep checking remaining modes for a non-zero response first,
+		 * and only fall back to a 0-returning mode (preferring
+		 * cd_mode_id) if none return non-zero.
+		 */
+		if (zero_allowed &&
+		    (!zero_mode_found || modes[i] == ctx->cd_mode_id)) {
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
 
-	dev_dbg(&priv->wdev->dev, "cv_mode_id: %#010x, attribute support level: %#010x\n",
-		args.arg0, capdata.supported);
+	dev_dbg(&priv->wdev->dev,
+		"cv_mode_id: %#010x, attribute support level: %#010x\n",
+		tunable_attr_01_id(tunable_attr, ctx->cv_mode_id),
+		capdata.supported);
 
 	ctx->initialized = true;
 	return true;

base-commit: f5982feac39a9181dfacf83bd3ee93b6ec79c14c
-- 
2.56.1

