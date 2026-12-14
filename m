Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261785;
	b=E2W0lkG9VgYyKlLaqH4ZUUpEHT1S2YJINdIIZMhFmILu+Nf+lP1C1r7imY+i6UVVU0PP
	 UHysoQrNrHZj0aRzVSp7y6RSHBsspQ45gbYXiOyDkPsYOH750Qa1t61RE+is0pPrP1+FL
	 3ayb/4KAFshYBSze6keXPL0p2rTMnzXntYwPQNdbNi+PP47jn08exnEK+7v3FrGWGj1By
	 OIERM5R2eIcB5DCHE9V4iM6GreC2IfAJqCDwgzVKZttQzaTY4qZkDTXXhmaCGdHsuRFQj
	 cHiaj2iTOflqFOT61CkJcfow82WvjHntJxtiR7mLpWYbItsP4SKNOAnNvs4XO/aYAQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K2jblJOdEAMmXsxZ6pWyWicCruj4B4TYYfC+a+vdhdM=;
	b=KHV7hw5gq3G0CcxDeKjG2I0afpArP7sg1ICyh5tG22Nw3sCJnT19zWEQH0n9MD675I37
	 ECgZmHzhBb8gxxBkFdtl2tcGutqhU0MxItJV8/GYbux3zmXwPl8bM8F5/ksUQgIRN5bP7
	 BoZSBDYfQRWxtcjRWunP6f3VS5n54mxj0d5kC7GQ84Ya2sXQ2DTRNo3d1kPLJ5SZaUumN
	 RuJK8iBV6Ubzytmac/u398RSmZSeTqSSwqg23V6ZhLkK23H+aJYqax9crHde+3DZD/daf
	 7mjmnp7CmLEp0uV/F90Dkyc4YTh/pyBOKBEkeo9CJAJZ7rQiofjx862CYWyifCrM6UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E29BUZbO;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80349606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80349606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E29BUZbO
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so5363138eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261784; x=1797866584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2jblJOdEAMmXsxZ6pWyWicCruj4B4TYYfC+a+vdhdM=;
        b=E29BUZbO3qFri/XhgiNZYNiiQ3LF4zjADmiqqJR+CANkf3W+VDj8rFl+B5NJfmQrWS
         ByNkB8Dk/jfSYert63MEDFt6vNkv+pD82kN9/geI30q3rVFFBPZJ6nhIekZsWxloQMAd
         uWhtibp+IdClX1ibVQXD1SHEuG1utcYe0eXnGTbq/SFgRQ+qBaP3FWy/0vC1dxdUzIa0
         Gp/Iqa+WCfHI61zQuI6gxI/nh98fSBwjtFJp2nW9P+7uWMFAau/kBUujKxCeLAsskQzg
         wxA56D5sClR7ZE77QFt/POAx3A/+2J4Y/4CAAW+XIZnFfENdQcheFCIbPUBnMi51dj48
         2IVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261784; x=1797866584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2jblJOdEAMmXsxZ6pWyWicCruj4B4TYYfC+a+vdhdM=;
        b=GkBSZ6M46yJmPK3Np7FS71LAVPTBslqCcOw3djdtk0lMf12+j61R7jpslcy5242QJM
         Kw4WJpwOTM/a2hnRGyKKl/dX2L1nNtpdSl3ojofXK6h7tBaWVfN+SVAitUoOy+DMfGza
         XZ+jSGNKv+sB8f7LZf/IZssTQjl494qiZFt3u5asLXDVV41H7IYMKBcHx1TIZlYu0sqB
         zOdlhzeY5oUkB0zEh5nLhmbXJTH6zOku3r9AuWP0UydeYbKACHqZa9vFoH3myx5WaoFj
         jDUv/T36fyAcs8XTT9F8UUGvlS2u05GtBsaddu4qoJFvMZAUhf3qp8IluTYJKK+e0CeW
         iTkw==
X-Gm-Message-State: AB4q+uESnHrzmwMeZp6WPZPYbUnOpHvw6L63wUKqypB8iFfiCWHMG9kN
	Ej8nQYaOpgMPSEr+9s5nm8OdJFtclpYRHo4JG+WzQY6TjdlY3K6GrI4k5pflYA==
X-Gm-Gg: AZFdTZe/ti9hqnEQREHfmY6msOz6neI8ggWpWbKPTFwqP34+SDChF5KM+KLEiA7/qko
	KqhaO7zhR14U31H+a/m+nmAHYwyHWxhelx1bq4xW1c2ZozQQp/XuEOtR39ie9TfI7BBeNs6pRtP
	RNc9zeg/Luij6XpHaCBJsKARp2cJadl8kryO/C0OicmsuNPBj6p2/dwGr1tBUglEqi8hLbub5ZW
	AzZje1h/FAxDXLRHCIT9l+7z1H4vxcu0NgL+viurmLkuQw8S48SJQjN34G5QQvNb2G6WnafS+pW
	qayyQECNBorqqQr6Qx3locBoVBaYOv9IRHwnvZAL2VwKcqoKZoYc7yEu78uU8ubXiZuMhKtPaaM
	EeGtoPQFhwk7ElJtoOfcJAAl5xVG8UPgHdj6xwiXA4BdLpA2JPp3yZOUV/i4Sf7Tr0bBwjvMbpA
	mSaosrgQ3qNTc9dbvBmQPRiERHJUtpCXfk4cRosu+UZB+Alt+aUeY8wPIG5VHag80952pVD7WKJ
	zL2CIGR5JINnLNUvmceZTY+oxnE3Eaa51XDUX+U+KNp4Fk47CgihvXQ+W09dWzzB3kPLIhmue1l
	OjzqhUsTVgbWRJXCZjcd0/LvWIoQm92gG0H+BRP1420RzPyzM8Gp
X-Received: by 2002:a05:7300:30cb:b0:386:c6dd:261e with SMTP id 5a478bee46e88-389fc93a7demr7590153eec.19.1797261783315;
        Mon, 14 Dec 2026 07:23:03 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a6:f1b7:68d4:9ba9:241e:fa09])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm29618931eec.25.2026.12.14.07.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:23:02 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v6 2/4] platform/x86: hp-wmi: fix fan freeze during load for Victus 15-fb0xxx (8A3D)
Date: Mon, 14 Dec 2026 20:50:48 +0530
Message-ID: <20261214152050.31388-3-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214152050.31388-1-nonameblank007@gmail.com>
References: <20261212174803.19785-1-nonameblank007@gmail.com>
 <20261214152050.31388-1-nonameblank007@gmail.com>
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
index 9917bae8a8b5..84d9f76139d8 100644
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

