Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542204;
	b=ewr7EK9xTjVavMO0+AlIeG1V83i4Lkf7U+cgIiUZ4CAGeLpcX0h7tn69PsHcC0C4Ckbf
	 X52/eHjy10rNHP3WEvWzykdNDL95ZiWyoYtVVZfuN3toRh1IelfMuHGeebiNUluSpIk8Z
	 xKXXt8zwSYaJ0ojcdhTgTecIuxWtN+4y5SZUrk9Dvn1cFYAxgcR5cxLsbRezI3ZzY80hB
	 oDeRQqsBv4QMkMrsEi3g8NTee2Z3eaTtcFSKISdsNKG6h1AxrzNBBcrHpUKw6UHIvxTmu
	 EwRHecvY3sIoUPmysvH3zbWkkIvlz0l2xuelwLUy7M/iLmn/cmuCsAHzui9hN+nJn9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ry0Fp9wpNmGKe6gv+IdMoVPiTdVYR7DFvXEWaA55htA=;
	b=KWXH8WJjDIpxcAAS3jbbZF2zObIXVT9c2n24pREhoZ6YEi2PBYX/hvT7WxnIj5f6CN3X
	 rbYku9LJdzI0jPhvF7axR7LrbcHUwdMGxvjywBigm1vttVyr1iF6wHmAOaBvM8QqnobsR
	 QiUxvYUsyffN/3qWUWQqlWjLpsgchzXiRJrLNfJQDU6jVYv5XJW2xVosptdy9woHhIdoV
	 wlmyqXWe8FUN9cFU7dgSdEy8fI5f+0tZZzFRA/eDhcWSPsDP2bTJgJqUiwDvFyBxAe+Lh
	 sozKtxC69Ect+9jG1MXLR7XLmd19KOaAXh9wqcQ2hmafusHCHvomlRZ26xuxnZgiRNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QY8EYJoH;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60403606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60403606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QY8EYJoH
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so857911a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542204; x=1798147004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ry0Fp9wpNmGKe6gv+IdMoVPiTdVYR7DFvXEWaA55htA=;
        b=QY8EYJoHn7ud9PmJHtLvhNfSKJaDabsghDfn892R6s/JIDYAYDk5FNmTTNqG3PgSqj
         osaloqwpKE2dU4XF8lKPLzozVG8/plIe8hH9CTcs5fWEfOHoI2B3/qOBGYKoIjRHpJ92
         iL37ps4FfjDElqE8CJaL3qMIegg08Io3VhgdDDorJ/zlM1/Dcm7cyn7gOBbhMsSd7SwO
         J78mXByiiGNwelGCZqwE+lc1+E1VghPn3t0m1K/DJOPAEJsU3UfMKMyc91XJ1NwBYAHD
         8jdbxVFR+nYs/nhD1Pqoh99lliI+J/uU0O0vI3LN+CFtdCXQpq4wNDYVAdVuaan6hgIz
         7fiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542204; x=1798147004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ry0Fp9wpNmGKe6gv+IdMoVPiTdVYR7DFvXEWaA55htA=;
        b=jyq4ML06I3gtQ+atKcrGQK7zy/vpw76Ian3HQxdlbzUV3hCSHXK/tXAsCkWP8ZC6DV
         iQnbYnrZpAimGWk0naE6HVAOe4TLMvB/NfU4iUOK2ExnlXGZZnK5wL93NNuokWvK93g1
         LTVLiAd9QFEQYYaZ6+JCw4dB4aPtJByjPSqb6pTCmjwCx1P7lBE6ZQAc89hkA9cxfCv4
         JOFnfhTz/nj4W3EkeMO2RMpxpok4WtAxYkFnkwJggF5YmZCKM0zUCJMHezkUF0ODzvBk
         0rL+8HcQZojV5wvsGWZYK3V/D2p64aEC/ZM2l0m7X1oBhqgxgg7fRSvr7BSrq/CmCnwz
         CSaw==
X-Gm-Message-State: AB4q+uE5K1Vm0/0BjHkFyay7OMULG/sQA3nksnI7qYoz0OzVSVhAFLzT
	TDZt1/svniBwVb1iUV56KhQNRU3hF4rAI/PkefqgndAw+gpJQIj1C0aC
X-Gm-Gg: AZFdTZfM3ytWsmZw6pFl5hMhaJEbIDv9I3U+fZqeCsesMUvf8PXxsd9Xq9BmwGmVkyx
	/xrJzNEFUuTGoov8Ly/hU+g4fAPANsY6NnqNK+G8tDLKFsNW8XVV6dNZH01ABf4joO021ojei4q
	SwzAan//gWJ4Agh5aJKMNax0R6E7d7Zh61J4jHVajNugVyFR5cRsB2Ej+dE3AN/sbT8Ge5MVcb5
	JBtfoZ8dzezbHlziP8JwDUZSfaMWceewmYlKfkF8b6Rq2eZf3/uWDO0juRYkP5R9AjGRgpzOV+6
	pUl3/78V90h72aTIxK8iAH1AxkzzwbiXuFRRM+WKHx1UQoDAe1x29vaOR/oHPwOh6jej7ysje+h
	IqxNy1hX8gfShq6ExeVvrozyGg3Fzfxw2w2ODrR+pgwAQa3Y4EpMg++GulTmUIG2OdWyJ0YzaPd
	NW01gl9hfM4qCLQTGQovEK6i/n2JVS9Bk3yjtR7WEOsLd9zRN7H5k65MZKjraaQA3EYCj1XZIog
	T2ausIU7y4BWRbU3ACZVhG5VXy1HjbKIhVTGnneOJzW5b+PGi/W0YSdPKac0SglrGhx0ql3pRBM
	EL9UWyWyPRfiHZaz3wmb1K8V8qvW6M1EgwLeO1901Gx+2h43acqSnkVdfZotgncJayrPy95i
X-Received: by 2002:a17:90b:3ec6:b0:3a0:d7f2:5a58 with SMTP id 98e67ed59e1d1-3b96fac3cb8mr1646339a91.3.1797542203600;
        Thu, 17 Dec 2026 13:16:43 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:13:cd9a:4afa:989b:9f70:8364])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b95c7c6955sm8729601a91.6.2026.12.17.13.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:16:43 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v2 1/2] platform/x86: hp-wmi: introduce board specific quirk params
Date: Fri, 18 Dec 2026 02:46:01 +0530
Message-ID: <20261217211602.24441-2-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217211602.24441-1-nonameblank007@gmail.com>
References: <20261025073406.10085-1-nonameblank007@gmail.com>
 <20261217211602.24441-1-nonameblank007@gmail.com>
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

Currently, board firmware flags are stored directly on issue
based hp_wmi_*{} structs. While this approach is fine adding
more flags overtime makes it messier.

So, move flags into a dedicated hp_wmi_board_quirk_params referenced
via hp_wmi_board_params.quirks, drop the redundant
victus_s_ec_fan_profile_params variant, and access the flags
through hp_wmi_board_quirks_*() helpers.

No functional changes intended.

Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 70 +++++++++++++++++++++-----------
 1 file changed, 46 insertions(+), 24 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 7f203d761c80..5fc6820c3cab 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -121,7 +121,6 @@ struct thermal_profile_params {
 	u8 balanced;
 	u8 low_power;
 	u8 ec_tp_offset;
-	bool restore_on_resume;
 };
 
 static const struct thermal_profile_params victus_s_thermal_params = {
@@ -136,7 +135,6 @@ static const struct thermal_profile_params victus_s_ec_thermal_params = {
 	.balanced	= HP_VICTUS_THERMAL_PROFILE_DEFAULT,
 	.low_power	= HP_VICTUS_THERMAL_PROFILE_QUIET,
 	.ec_tp_offset	= HP_OMEN_EC_THERMAL_PROFILE_OFFSET,
-	.restore_on_resume = true,
 };
 
 static const struct thermal_profile_params omen_v1_thermal_params = {
@@ -162,19 +160,24 @@ static const struct thermal_profile_params omen_v1_no_ec_thermal_params = {
 
 struct hp_wmi_fan_profile_params {
 	int (*get_fan_speed)(int fan);
-	bool fan_speed_auto_reapply;
 	bool fan_table;
 };
 
-struct hp_wmi_board_params {
-	const struct thermal_profile_params *thermal_profile;
-	const struct hp_wmi_fan_profile_params *fan_profile;
+struct hp_wmi_board_quirk_params {
+	bool fan_speed_auto_reapply;
 	/*
 	 * Set when SET_POWER_LIMITS applies HP_POWER_LIMIT_DEFAULT as a literal
 	 * 0 W CPU limit instead of restoring the defaults, so the power limits
 	 * must not be refreshed on power source changes.
 	 */
 	bool no_power_limit_reset;
+	bool restore_on_resume;
+};
+
+struct hp_wmi_board_params {
+	const struct thermal_profile_params *thermal_profile;
+	const struct hp_wmi_fan_profile_params *fan_profile;
+	const struct hp_wmi_board_quirk_params *quirks;
 };
 
 static int hp_wmi_get_fan_speed_victus_s(int fan);
@@ -184,10 +187,13 @@ static const struct hp_wmi_fan_profile_params victus_s_fan_profile_params = {
 	.fan_table	= true,
 };
 
-static const struct hp_wmi_fan_profile_params victus_s_ec_fan_profile_params = {
-	.get_fan_speed	= hp_wmi_get_fan_speed_victus_s,
-	.fan_speed_auto_reapply = true,
-	.fan_table	= true,
+static const struct hp_wmi_board_quirk_params victus_s_ec_board_quirks = {
+	.fan_speed_auto_reapply	= true,
+	.restore_on_resume	= true,
+};
+
+static const struct hp_wmi_board_quirk_params omen_v1_legacy_no_pl_reset_quirks = {
+	.no_power_limit_reset	= true,
 };
 
 static const struct hp_wmi_board_params victus_s_board_params = {
@@ -197,7 +203,8 @@ static const struct hp_wmi_board_params victus_s_board_params = {
 
 static const struct hp_wmi_board_params victus_s_ec_board_params = {
 	.thermal_profile	= &victus_s_ec_thermal_params,
-	.fan_profile		= &victus_s_ec_fan_profile_params,
+	.fan_profile		= &victus_s_fan_profile_params,
+	.quirks				= &victus_s_ec_board_quirks,
 };
 
 static const struct hp_wmi_board_params omen_v1_board_params = {
@@ -213,7 +220,7 @@ static const struct hp_wmi_board_params omen_v1_legacy_board_params = {
 static const struct hp_wmi_board_params omen_v1_legacy_no_pl_reset_board_params = {
 	.thermal_profile	= &omen_v1_legacy_thermal_params,
 	.fan_profile		= &victus_s_fan_profile_params,
-	.no_power_limit_reset	= true,
+	.quirks				= &omen_v1_legacy_no_pl_reset_quirks,
 };
 
 static const struct hp_wmi_board_params omen_v1_no_ec_board_params = {
@@ -231,9 +238,31 @@ static const struct thermal_profile_params *hp_wmi_thermal_profile(void)
 	return active_board_params->thermal_profile;
 }
 
-static bool hp_wmi_thermal_profile_restore_on_resume(void)
+static const struct hp_wmi_board_quirk_params *hp_wmi_board_quirks(void)
+{
+	if (!active_board_params)
+		return NULL;
+
+	return active_board_params->quirks;
+}
+
+static bool hp_wmi_board_quirks_fan_speed_auto_reapply(void)
+{
+	const struct hp_wmi_board_quirk_params *params = hp_wmi_board_quirks();
+
+	return params && params->fan_speed_auto_reapply;
+}
+
+static bool hp_wmi_board_quirks_no_power_limit_reset(void)
 {
-	const struct thermal_profile_params *params = hp_wmi_thermal_profile();
+	const struct hp_wmi_board_quirk_params *params = hp_wmi_board_quirks();
+
+	return params && params->no_power_limit_reset;
+}
+
+static bool hp_wmi_board_quirks_restore_on_resume(void)
+{
+	const struct hp_wmi_board_quirk_params *params = hp_wmi_board_quirks();
 
 	return params && params->restore_on_resume;
 }
@@ -2351,13 +2380,6 @@ static bool hp_wmi_fan_control_supported(void)
 	return params && params->get_fan_speed;
 }
 
-static bool hp_wmi_fan_speed_auto_reapply(void)
-{
-	const struct hp_wmi_fan_profile_params *params = hp_wmi_fan_profile();
-
-	return params && params->fan_speed_auto_reapply;
-}
-
 static bool hp_wmi_fan_table_supported(void)
 {
 	const struct hp_wmi_fan_profile_params *params = hp_wmi_fan_profile();
@@ -2724,7 +2746,7 @@ static int victus_s_powersource_event(struct notifier_block *nb,
 	 */
 
 	if (actual_profile == PLATFORM_PROFILE_PERFORMANCE &&
-	    !active_board_params->no_power_limit_reset) {
+	    !hp_wmi_board_quirks_no_power_limit_reset()) {
 		pr_debug("Triggering CPU PL1/PL2 actualization\n");
 		err = victus_s_set_cpu_pl1_pl2(HP_POWER_LIMIT_DEFAULT,
 					       HP_POWER_LIMIT_DEFAULT);
@@ -2983,7 +3005,7 @@ static int hp_wmi_resume_handler(struct device *device)
 				  hp_wmi_get_hw_state(HPWMI_WWAN));
 
 	if (!IS_ERR_OR_NULL(platform_profile_device) &&
-	    hp_wmi_thermal_profile_restore_on_resume()) {
+	    hp_wmi_board_quirks_restore_on_resume()) {
 		int err;
 
 		guard(mutex)(&active_platform_profile_lock);
@@ -3049,7 +3071,7 @@ static int hp_wmi_apply_fan_settings(struct hp_wmi_hwmon_priv *priv)
 		 * the active platform profile, so the EC firmware
 		 * thermal curves regain control.
 		 */
-		if (hp_wmi_fan_speed_auto_reapply()) {
+		if (hp_wmi_board_quirks_fan_speed_auto_reapply()) {
 			ret = hp_wmi_fan_speed_max_set(0);
 			if (ret < 0)
 				return ret;
-- 
2.56.1

