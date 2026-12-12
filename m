Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097766;
	b=mhKr2SOeqPYRKj3VclFZBN/hBHgHMQk8SUihzhGmpGelslPvcq4v+c7QQxteHCoXh1jv
	 xJhVDML2m9B+I99Ha1SfWHbUD8eZGKVcdlhGVYPSYpoVxbFt7n/Z06bGVD8FIRuDa+iav
	 QOvnPjL0Arh3GDXJGYTUqMj3xSMZYR91khg1NacOYgmZ+N+0Iao6NUzd4Js/sRhM6HKTH
	 mPVFr7RU9c8RF96IMjzzNSpmJn0fxnQizB+gXvx8g/+XJaxsXsVyxiQWb65azSFi01oyy
	 Tioa8K9EAQMeP6dS3UVyltmSqzv6ZV9gN8Q1PoTrmpuy9qKg1P5MYnFNNzGA59O6LNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YhAzA8wgAJ7V5FfhnVtTgFqBYGi9ZoGKO4zFuadZAxM=;
	b=ljiWL20ruFXkWuCE78ewozDh2qFkNmpC+xKE5LKAEwD75iiK6Oq6jarB1d0eY7I+UdvC
	 6N+qntHEo3GRicJNcl2Ib87dq5nJnHDnoQibyW/vdyAbfjQuEEBFGx/UlNJa3ETM9gMsJ
	 dA/xuqxltPRUdcacNdjsNKfdmgC4XFF0wLyvYSXBCNMB6ggI8qxwMltV7tug+sKUMkmds
	 qjalp3eEG7JHjuJZWPbY/H7epwVt5qXlZbCylFwG+WjWXEhJOsdBIfZBXBuyDM5JyjOCn
	 wOGy8eiwQTajr5/zo8I1E0gCnW1o86Mb33vBpRzS/5VyQuAEF49Ljdnm7yB6ZUSfAxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ba2rulwr;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B3A606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B3A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ba2rulwr
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-389b2887035so2100154eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097766; x=1797702566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YhAzA8wgAJ7V5FfhnVtTgFqBYGi9ZoGKO4zFuadZAxM=;
        b=Ba2rulwrry1Yr+t3CghY69ag5aP+DtJ5YhWwwFyJwxsVLvXdlpkYB900UG7b+CUQnm
         ddocKVr2ReLLoDOEZmLBQ3Zne6GKUGOPbTgK2FPZwT6GqjXwavonrsgsR3rIpp1hdLzR
         t52rTgu7BbF+C4fz4dphMNVr2LlZN9J4zgkRfdmtVVPI2lcvZGdUAd/D7LS3ZGiYRCfl
         IJUmfSuuEHR4k9MgIz/G9IkYBW3vLwefql0BgJ0AAhjYjWvbKEVehPLbTc1ZU6LDFrp2
         2zctYIkixsh2j1kb+al2M5usXzJstfibeEbRt3cl94NAeoA81gm5GjYjJQw0TRZWNtVa
         LyMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097766; x=1797702566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YhAzA8wgAJ7V5FfhnVtTgFqBYGi9ZoGKO4zFuadZAxM=;
        b=npoFotdv6uFttK9FG8ICfGqitfjgC2HFwjn6n6w74cn4IuK5thhXhaatFb3jDVuLDl
         iLTyZteRqSIEab54Kjn5nLGJpOBB6vb/BvHEBSpnlAGd1+yO8oxQehgsmfKgf5LPF/pn
         R82xEyYC6oN5E+yNeTcqjbTQ/Pmvp24d7q6FbIGJrj+4tCZF4tBfXR/58bv5U+0LFMF3
         FJ38g5oLU6gsLGHtZHuxbDJTFVHPrH5QRmng7fOYNTcm6NUouZ21JT6nTu8eH9jaI5XP
         HBsx5m9HXaCzYhwJ8DgYY8ikmRACpk2C6+HBEAF3YfCUB9XCmMSZKXH1UU8IJBG6m0Es
         RdhQ==
X-Gm-Message-State: AB4q+uG29B8Ziec2qMLJTXBkvf55dv3w8KAUj4LwPXv96UtjxX65i7tY
	tI0wEydUHQTuo6xTR2LIeDk8pqd5hYrxfIh8+S2BRUZWRIy7uqzvasbr
X-Gm-Gg: AZFdTZdjzBfsOsuAXDc133cSMhhFBKORBil8L+ykezDA7BbEYg+YIyZXsqCO0NPk/5b
	DoKMU1ds1OZ/fDwKCyCtoGHv28/XKvbc9NowggxaEcks/wwoKHcgOnxiVEXnqT4hjrCuztIrNNN
	uYYSh7OgrYtJcOE58pSYOLPcJu6U3e34i7kekI8FTcMEcibQOCpY75dVV7WXSkhqAOFIyzRu/Fi
	ZhP3RYF/qJNjgv8hj0Z16KWGfw2vMUsrZdA2zSwDh/wQeoj5IkvaAwQ5h38gwHE/Lfx/EwUsaFe
	RvKW2yTxqwbkFTGsEWio9kA+t/d+8oB8MkXIPWV5jMqQQTbA9/Qa/NJZm61A1v0sw3PankX5DPs
	OYj6MGhVRHs6Slfw2x+7ZoVe8KozygaPB3kBLhD29/PJWyOPJu7st5tXUBOTatAanKBC+jF7rtV
	QC8pRUXJI+odnwNQNdkAJ0p45JTVpmjnZTl5qMhVFTfQ6QEsemjhSDJ5BWptK5gcGHNeMoOeJc/
	mCL3NpRB9C9nONQg0mHAPXgF80jEZJe1U4F13ElXkDSimSkWVeecmr3fTRUrtkGJ87KP39tv3W7
	irEWeO8lXzIBizOHrjUa3BHmlQEinLxJvsipuhpGKehj0Am/tzpF
X-Received: by 2002:a05:7300:72cf:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-389fc9450eamr1504168eec.19.1797097765545;
        Sat, 12 Dec 2026 09:49:25 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a0:f106:d368:4364:49b5:6015])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm10400264eec.26.2026.12.12.09.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:49:25 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v5 2/4] platform/x86: hp-wmi: fix fan freeze during load for Victus 15-fb0xxx (8A3D)
Date: Sat, 12 Dec 2026 23:18:01 +0530
Message-ID: <20261212174803.19785-3-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212174803.19785-1-nonameblank007@gmail.com>
References: <20261123152917.14260-3-nonameblank007@gmail.com>
 <20261212174803.19785-1-nonameblank007@gmail.com>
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

On Victus 15-fb0xxx (8A3D) model, Calling hp_wmi_fan_speed_max_reset()
causes fans to freeze during loads at 0RPM in auto mode,

So, fix this regression by a flag to struct hp_wmi_fan_profile_params
and enable it for 8A3D in victus_s_ec_fan_profile_params.

When fan_speed_auto_reapply() is called, It disables maximum fan speed
via hp_wmi_fan_speed_max_set(0), and passes to active platform profile
to reactive curves via platform_profile_victus_s_set_ec().

Also, active_platform_profile_lock prevents concurrent profile chanage
to be overwritten via hp_wmi_apply_fan_settings() with stale value.

Test data:

auto/max:
hp-isa-0000
Adapter: ISA adapter
fan1: 5400 RPM
fan2: 5200 RPM

mannual[255]:
hp-isa-0000
Adapter: ISA adapter
fan1: 5800 RPM
fan2: 5800 RPM

Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 4586129a898a..117ed0d33250 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -155,6 +155,7 @@ static const struct thermal_profile_params omen_v1_no_ec_thermal_params = {
 
 struct hp_wmi_fan_profile_params {
 	int (*get_fan_speed)(int fan);
+	bool fan_speed_auto_reapply;
 	bool fan_table;
 };
 
@@ -170,6 +171,12 @@ static const struct hp_wmi_fan_profile_params victus_s_fan_profile_params = {
 	.fan_table	= true,
 };
 
+static const struct hp_wmi_fan_profile_params victus_s_ec_fan_profile_params = {
+	.get_fan_speed	= hp_wmi_get_fan_speed_victus_s,
+	.fan_speed_auto_reapply = true,
+	.fan_table	= true,
+};
+
 static const struct hp_wmi_board_params victus_s_board_params = {
 	.thermal_profile	= &victus_s_thermal_params,
 	.fan_profile		= &victus_s_fan_profile_params,
@@ -177,7 +184,7 @@ static const struct hp_wmi_board_params victus_s_board_params = {
 
 static const struct hp_wmi_board_params victus_s_ec_board_params = {
 	.thermal_profile	= &victus_s_ec_thermal_params,
-	.fan_profile		= &victus_s_fan_profile_params,
+	.fan_profile		= &victus_s_ec_fan_profile_params,
 };
 
 static const struct hp_wmi_board_params omen_v1_board_params = {
@@ -2286,6 +2293,13 @@ static bool hp_wmi_fan_control_supported(void)
 	return params && params->get_fan_speed;
 }
 
+static bool hp_wmi_fan_speed_auto_reapply(void)
+{
+	const struct hp_wmi_fan_profile_params *params = hp_wmi_fan_profile();
+
+	return params && params->fan_speed_auto_reapply;
+}
+
 static bool hp_wmi_fan_table_supported(void)
 {
 	const struct hp_wmi_fan_profile_params *params = hp_wmi_fan_profile();
@@ -2959,7 +2973,20 @@ static int hp_wmi_apply_fan_settings(struct hp_wmi_hwmon_priv *priv)
 				 secs_to_jiffies(KEEP_ALIVE_DELAY_SECS));
 		return 0;
 	case PWM_MODE_AUTO:
-		if (hp_wmi_fan_control_supported()) {
+		/*
+		 * Victus models like 8A3D, calling
+		 * hp_wmi_fan_speed_max_reset() freezes fans at 0 RPM
+		 * under load. Instead, disable max fans and re-apply
+		 * the active platform profile, so the EC firmware
+		 * thermal curves regain control.
+		 */
+		if (hp_wmi_fan_speed_auto_reapply()) {
+			ret = hp_wmi_fan_speed_max_set(0);
+			if (ret < 0)
+				return ret;
+			guard(mutex)(&active_platform_profile_lock);
+			ret = platform_profile_victus_s_set_ec(active_platform_profile);
+		} else if (hp_wmi_fan_control_supported()) {
 			ret = hp_wmi_get_fan_count_userdefine_trigger();
 			if (ret < 0)
 				return ret;
-- 
2.56.1

