Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300010;
	b=ELeJCbh7OQCpCubURsomtoh2Qz3iVZ0yCb9IWkYRwDPlnRtz6T9oSkdEfJ2vvBS6Qcnh
	 BcmJ9QErEX/DpZqizTL/TLv7mbuFDQ6flYohOZPRLAlH/9QIUeIlpyS1RvnihdkIBTfCl
	 1z8gMYcbOMSiZo+VFJyxW6/5Sc4ezeLnxlnpmA2j5U83G1py3XKvfUAh7vDLUz+xzJkFP
	 Orkp/V6U0c63EiXp9G7zCyMP2Y8M2O0HBlj01hT6p+K9mpPVoYOapHnaYK7xwVo/6Tw4l
	 JKOmy+9hpIkkKpeMAY5s4loRFowM0bH7FIrdfdt/rZv9wOp6wKOxej7rArEFBtFfjFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bQWIPYvcxwxXU/7bTQM0ugKYNaOAlQ8S4L1nqjB9hrM=;
	b=32csCca5dnyteuhrc3JkYujQNIW/jT7lduCli7vjwNFxLPZb1MoY5/I2R/l/ssh3NnOT
	 r/jAUK5s4cugWSVyU5Fl8gtd77AHNY0b1lNpJ4O+rJO0wvsAtNFxAK19Wr7TNB8xXtVs7
	 FnaMLGPNO8eEiMzR+FbWnM/YiFn3v39Wp7Rgt5pq1Be6JoApFEr3gVEAvVYtQ8s9H6d05
	 BDw6VhvbvF+HIPdm700+j9ranY1cqZJdGoe1eeUppP0coGCcLdnKTUsKyV/UE1wog7mOa
	 WQ1UYhTf1M743D/sWfjBNVLPOVCmOI6/l71qo6fxJ/dcHwZ4cyGLJf4kI8h1Ewc2S3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqQYVopx;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E0B606AC16
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E0B606AC16
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqQYVopx
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b573ae2265so1140304c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300009; x=1796904809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQWIPYvcxwxXU/7bTQM0ugKYNaOAlQ8S4L1nqjB9hrM=;
        b=KqQYVopxSd0SjBtbjXOD1B/ZlTYv9Uk5Vzq6IZggScsq9tkVbSiHsuFuAVaN/FcwxS
         mn+45bhYSHI0Yt3e1tSpXmUnvoXlaEW26JWMpUhhTdAKhES6/AOdTajoS/bgoad7YSf1
         GH4nWA5yAESCTYj9aZAK3saSc3cBUMYgHaWRScdQrFM2cGSOV98K3oI24o6jz1gQL+qz
         85Sz0riUaEMTzF8jX9GsCMA6w7cKBnupA/r/Nk+fcFf71S7UMaQl3ETktvn5BvW9OlU8
         lTJVQYIUPGqMJXsQL1HTAdyjCukDXCq4VJk/AxFlhog8CXytdQjfQq4cYmqdmYZ9NDxS
         /3fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300009; x=1796904809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bQWIPYvcxwxXU/7bTQM0ugKYNaOAlQ8S4L1nqjB9hrM=;
        b=gdBA8zB9f3YfXNfKvJ6LTLfFWw2cuMcvcxRx+RLDCXMRyIFlWdcarultfUv2ByAXPH
         XUs/qyLnjoyEytRf1Y3V9r8MZ6DMVeNb19FjjnZopVnfJsiiCdihdWD+f72V2vVi6ZYQ
         hTsA3SJZ/HKwSlSZzoMfpzCd69whKbtcgOksiJlFI3nL+npp48ZOCqmxuKdDolBAUv+f
         cG44tvd4q4H1VheGONkKNRMYPzEjC9S+2NOSaoD8mzTQZkVwIVcji89TF3qiqkBcPn1W
         HQiQtTb4DhJdPiRb6XJDo4kbvCw6K6KWfkBMggYRj2AOqc9yH8gwUt1zKQqj1Y9Kl6qB
         Qxag==
X-Forwarded-Encrypted: i=1; AL+hErH91DidB2UTDV5oPMtWjCVeoibKwWeNeRMMGxEWtEP2mB0u4V+0E6oQZN/Uk1wXnM8mHxFNmT5aFuaQlD8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/C5HVwlcUDk7BB5aWzv6cYFMtxVP1qiaEQsUClD3wYTAk7pA4O
	kuReeconVioBrCgiH3nlPv63XF6djmi5eJHukWnNsDtLFSeFQdouar2O
X-Gm-Gg: AZFdTZe+Te3Th+O/hpi/6O1ZH9duaO57ruisViEN1m9bh/mPEEdXgowU6AB6HLqq9FD
	yGHMjk2o9ncB1QqeBFtqYpakVk9//FTkDiJUvf1nudbxgiuao+tzcHQ1p9FRdWVwL9wBcgnhxnG
	jN+AnoqVZlO1l0eXvfmeq36Cd2nAGJdAUqbFtG4KGOFV3Gzzr4BNIF4a7mlLCkcjbt5rJjFiWLt
	D0wnbLOkMEcEG8zzjGyEUngL3TDOAdCU6RUFVi41dbXf3UlaOKC9jlxMk/SpKXYEk4Kxw2qvANW
	NdOHLwTpOKlYBYGy52wr6foktAxY34fFOjW8nY+IbJLHi1dH+oVkvpXs4Ukkt7od4wXp7f9QOvK
	yU9S4F13Njm9KjXXFW7qVhro2YnWWZKY6focDVox2xTTsopK7hZwoPHpbVht6V4BrQH3IL52qlR
	ywc+sU3gvQdHDZqLT4eU2DSm1X+3rNZ0NntUM5lFxbSMdqqNV4TaOG8lhgIS9PwpP/2nKC4iKyk
	9ZlawvK7X798eZgnfWkKZET5eC0M6NGJVcSYIGbW62naWAJK8FkLvWArlIopE7RDFJzOvSAWbY/
	YeREicz8LYQX8ifsvdkiwzuVZ/QB
X-Received: by 2002:a05:701b:4306:20b0:1b2:4c54:d976 with SMTP id a92af1059eb24-1b55ff0e104mr38126345c88.31.1796300008584;
        Thu, 03 Dec 2026 04:13:28 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm101600588c88.12.2026.12.03.04.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:13:28 -0800 (PST)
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
Subject: [PATCH v6 4/6] platform/x86: thinkpad_acpi: Restore keyboard backlight level ourselves
Date: Thu,  3 Dec 2026 20:07:02 +0800
Message-ID: <20261203120704.41431-5-kmatzkaczor244@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
References: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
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

kbdlight_suspend() and kbdlight_resume() leave the keyboard backlight to
the LED core across sleep: the LED core caches the current brightness
and turns the backlight off on suspend, and writes that brightness back
on resume.

On a ThinkPad X1 Carbon Gen 14 with thinkpad_acpi unloaded, the firmware
turned the backlight off when entering both s2idle and hibernation.
After waking from s2idle the EC was back at its previous level, for each
of the four levels tested; after waking from hibernation it was at 0.

Drop kbdlight_suspend() and leave turning the backlight off to the
firmware.  On resume, write the cached level back to the EC on all
models, instead of relying on the LED core: this brings the backlight
back where the firmware came up with it off, and changes nothing
where the EC already has that level.  For this to hold for every
mode, have kbdlight_brightness track the EC level itself, 0 to 3,
rather than the brightness reported to the LED core, in which the auto
mode (level 3) shows up as 0.  kbdlight_init() accordingly reads the
level from the EC instead of the brightness; the notify helpers already
work in terms of EC levels.

Only s2idle and S4 were available on the test machine; S3-capable
models were not tested.

Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 28 +++++++++------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 80601ed2c..764b1efa6 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -5105,7 +5105,12 @@ static struct ibm_struct video_driver_data = {
 /* EC level that selects the auto mode for the keyboard backlight */
 #define TPACPI_KBD_LIGHT_AUTO_LEVEL 3
 
-static enum led_brightness kbdlight_brightness;
+/*
+ * Cached EC level, including TPACPI_KBD_LIGHT_AUTO_LEVEL.  All state
+ * tracking compares EC levels; the auto mode is translated to a
+ * brightness value only when reporting to the LED core.
+ */
+static int kbdlight_brightness;
 static DEFINE_MUTEX(kbdlight_mutex);
 
 static int kbdlight_set_level(int level)
@@ -5247,7 +5252,10 @@ static int __init kbdlight_init(struct ibm_init_struct *iibm)
 		return -ENODEV;
 	}
 
-	kbdlight_brightness = kbdlight_sysfs_get(NULL);
+	kbdlight_brightness = kbdlight_get_level();
+	if (kbdlight_brightness < 0)
+		kbdlight_brightness = 0;
+
 	tp_features.kbdlight = 1;
 
 	rc = led_classdev_register(&tpacpi_pdev->dev,
@@ -5343,31 +5351,19 @@ static int kbdlight_write(char *buf)
 	return 0;
 }
 
-static void kbdlight_suspend(void)
-{
-	struct led_classdev *led_cdev;
-
-	if (!tp_features.kbdlight)
-		return;
-
-	led_cdev = &tpacpi_led_kbdlight.led_classdev;
-	led_update_brightness(led_cdev);
-	led_classdev_suspend(led_cdev);
-}
-
 static void kbdlight_resume(void)
 {
 	if (!tp_features.kbdlight)
 		return;
 
-	led_classdev_resume(&tpacpi_led_kbdlight.led_classdev);
+	guard(mutex)(&kbdlight_mutex);
+	kbdlight_set_level(kbdlight_brightness);
 }
 
 static struct ibm_struct kbdlight_driver_data = {
 	.name = "kbdlight",
 	.read = kbdlight_read,
 	.write = kbdlight_write,
-	.suspend = kbdlight_suspend,
 	.resume = kbdlight_resume,
 	.exit = kbdlight_exit,
 };
-- 
2.56.1

