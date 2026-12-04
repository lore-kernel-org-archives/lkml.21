Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364392;
	b=x6rczE8c+jPnV6x87Ipw2BT07n40TiufD9gNu8qqacj7aPzg7yvlct7wlqhbD7CvV5P0
	 l/xYMTR4sdWtIrO8na4+4Wnup3Lji50kuuh9Solx0p8Pw63pPvsHa6LJ6UeQxUjLfll6p
	 tL+qEHq5RYAoSibhwIrSgOjlVCII8TtFqwFBzLPR5FDT8qtA77tfXhEj2EamHCQuycgTg
	 VRybbolG21f43w+J494ReukdHAjJaMyA7NwEJlSIKhrjEd0iSBNTCWET6cRqGaumPTtrn
	 BXp9tXvDjhH3AUadGk1m7ClXhsGLfYviSBkuuxRB208FbcUR9Qd+uvbuB1tSqaztkkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lX4a0Ka8ixKkPEy+ySSNBY0xRQ2Dwb5GC2sClh81gUM=;
	b=LRpvjK8dI3XrJ4XB34w/QcfMGhWyAalXEFz2fZfBgh48Frc/nvt4WbOqvWWpfcMyMKWO
	 VeKoGuWmT/syLwI5S8h5PqfZ17WrEhNsAym3MBGzyQyQUh1X8s2sRHCUr57FLBYWWAYOM
	 lsT06olPM2uRrNCbZVIp+V48SWL7QgKyO5QH41n6wH0EUSND+Hg5ElrvuAJwAq2GbhSb9
	 7dmYeK6HoCj+M8QWaiPadfnn9U28YISoCO8JSh9X0QeJORmRrPvCJ9VuR0Veb8YbrGZEu
	 WHkghzmcpBfilGb3nuBqoWLM4/QXPqmm6l/JDzqmWYrLxo7C2qbAB6vba3t6druiNhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CmkpbggV;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068ED606A693
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 068ED606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CmkpbggV
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so489661e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364390; x=1796969190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lX4a0Ka8ixKkPEy+ySSNBY0xRQ2Dwb5GC2sClh81gUM=;
        b=CmkpbggVYGDDtTW6gaTCs2W7Sy+OsnCazU94uJHACa5lux9s5vLYPrzCAUNJWz/366
         nd8Te+tW7Dn/BoEI71zkX0exlm5jYdA7xLydKxc2+kbTNN0PYWygIxbi5zgHtD6Zjz/u
         S7AHRWLxyYemqG6XwgGH7kFsfF2Zxd2YOuiNrbhPd50+Rh7FdlZocHzgvEWp2xBCfV9g
         kWLWQ9XJ6P57Sy+us04L0p/TMptO5i5T9RnuDLs069O5cE85Ug4hVXPwr7CZoPD9LV74
         hGRa7/ZN9lRjHKMs/zqa0HQJufz+hDeFwjmH2Xjzi1zQ2P+GFrZPnCY095l1uSokTzgQ
         /RmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364390; x=1796969190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lX4a0Ka8ixKkPEy+ySSNBY0xRQ2Dwb5GC2sClh81gUM=;
        b=JOEY3pQRENzrKpc1ZfQ8fThu87tmy8Y6x/UrOrepBsKZb3hIrwZF0Jqu5OWuvZAOlE
         s7a6IpcEyKLZ1RQJyaNWzlRIWaWvdbvLZkqPrEju5fMkQrcDQG+hUwwJiRlqVdua5slf
         YdC+z5ne3cQly1gcTDlxIetgyfVfvrB3StG6ofT7/JehKam2ETmQIcOWc2AjOXbv1gw8
         gWDSMqkMWl9mdRaBYHYMCbrmGneKVu7GQ4lLu+zkSa69nKGDoHKPqY+swKPbKudXv8ME
         FrngA8ZH+uSZkDsGsMcWKJGkdqSo4admgs1EE8+4eEQ3QY6cVIOQTOAW5eGJpNRG6Ko0
         305w==
X-Forwarded-Encrypted: i=1; AL+hErEifPM/OKo8YOpNKtyWTD35nF0w9wjIzrfgWZMr0q/WJq8Pkc/CaiBwUm/1AqyndlfhmBh5OX0AKyNuIrw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tZTp58QKB0627scVhBQuNxQkEFBQ/ETARo0uD1HjHL8b2yRCV
	uO8Pr9ri2eYv+kcVBa6Rn2+/zgTYgWliMFptxE6JkmSPaPMNItuUEq2R
X-Gm-Gg: AZFdTZf/MOhfd/BMr0OUXru18S6D8WBMYi+DhtcmtoGvWQfuAbF0jKKfhwLuFcwSKSb
	0k6uWS6VsdJ8MwtBm2fcMtLKgOxYBpcnZFHja0/AbUUdvcDCTmeIuioSKQ36RqVorlLHIdzV4Tg
	+I6LYJrz/PzExjwnfXWz+OB9dSe64QqslfLgSJLhvSmSC2rNgh/bN5glYrd8UYLqAB7teluR23k
	C20geft6kOxigQH3DFwJmT4bfSfDHTbOXd6fVmv0lDmnItv9GJ0/JOPg+FXIlNVeb7wIqas3g3L
	80SQ/8wKzdmDWFEvLNh4P2f+exmpU8A+aqpu6qq4O/4OBvZV2n8oSJ5H5v8r8tCKGcUgmwa4eXT
	EazgIwMFYBu6APIcXzP/20ni/qF7W68wfXOy0WntjeXHlGuuKw1vTOP2ktqH71aeLOMDIpM7bE1
	O77Pgw94rTE64uiuhk+pfEK+OOFWrRRu5uE2sP0plAbv30rQEChpoW5M7ZiwriHKTo/i4O1LhKL
	XfydDzuuKwk4tBbzmaNI4NnwATZiR8gmH/UvObqJjmr2WZy/EYicHxW/H9ptMrsjColZmIT4p2j
	OG0sMRDJhaN6J/76jycfKImuUFADlX1olNfO7pxSBMBoFkpsSa3882P675oF7P5WiNGnqBXE9TG
	MUXIbcx5COw==
X-Received: by 2002:a05:6512:3f05:b0:5c1:49fa:a741 with SMTP id 2adb3069b0e04-5c3861f4118mr167260e87.51.1796364390158;
        Thu, 03 Dec 2026 22:06:30 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:28 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v8 2/4] backlight: aat2870: Derive brightness steps from max current
Date: Fri,  4 Dec 2026 08:06:03 +0200
Message-ID: <20261204060605.20688-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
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

The AAT2870 allows only 32 steps of brightness, with this amount defined
by the maximum supported current. Remove the need for max_brightness by
calculating the allowed number of steps from the maximum current.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org>
Reviewed-by: Griffin Kroah-Hartman <griffin@kroah.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/video/backlight/aat2870_bl.c | 35 +++++++++-------------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/drivers/video/backlight/aat2870_bl.c b/drivers/video/backlight/aat2870_bl.c
index 5af36d3784f11..ea955b55bca18 100644
--- a/drivers/video/backlight/aat2870_bl.c
+++ b/drivers/video/backlight/aat2870_bl.c
@@ -20,22 +20,9 @@ struct aat2870_bl_driver_data {
 	struct backlight_device *bd;
 
 	int channels;
-	int max_current;
 	int brightness; /* current brightness */
 };
 
-static inline int aat2870_brightness(struct aat2870_bl_driver_data *aat2870_bl,
-				     int brightness)
-{
-	struct backlight_device *bd = aat2870_bl->bd;
-	int val;
-
-	val = brightness * (aat2870_bl->max_current - 1);
-	val /= bd->props.max_brightness;
-
-	return val;
-}
-
 static inline int aat2870_bl_enable(struct aat2870_bl_driver_data *aat2870_bl)
 {
 	struct aat2870_data *aat2870
@@ -69,10 +56,11 @@ static int aat2870_bl_update_status(struct backlight_device *bd)
 	dev_dbg(&bd->dev, "brightness=%d, power=%d, state=%d\n",
 		 bd->props.brightness, bd->props.power, bd->props.state);
 
-	ret = aat2870->write(aat2870, AAT2870_BLM,
-			     (u8)aat2870_brightness(aat2870_bl, brightness));
-	if (ret < 0)
-		return ret;
+	if (brightness) {
+		ret = aat2870->write(aat2870, AAT2870_BLM, (u8)brightness - 1);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (brightness == 0) {
 		ret = aat2870_bl_disable(aat2870_bl);
@@ -143,15 +131,14 @@ static int aat2870_bl_probe(struct platform_device *pdev)
 	else
 		aat2870_bl->channels = AAT2870_BL_CH_ALL;
 
+	/*
+	 * The maximum number of brightness steps is determined by the max current.
+	 * The aat2870_current enum maps directly to the allowed brightness steps.
+	 */
 	if (pdata->max_current > 0)
-		aat2870_bl->max_current = pdata->max_current;
-	else
-		aat2870_bl->max_current = AAT2870_CURRENT_27_9;
-
-	if (pdata->max_brightness > 0)
-		bd->props.max_brightness = pdata->max_brightness;
+		bd->props.max_brightness = pdata->max_current;
 	else
-		bd->props.max_brightness = 255;
+		bd->props.max_brightness = AAT2870_CURRENT_27_9;
 
 	aat2870_bl->brightness = 0;
 	bd->props.power = BACKLIGHT_POWER_ON;
-- 
2.53.0

