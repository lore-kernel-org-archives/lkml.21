Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640280;
	b=IIwGXNjCmGloanBtyVsu6PDMUfeTjHBugzIPp8ks94dIpROEAsRm7dcI++2HO6cPRW8K
	 p1zBmkwd0VI3A6S8Rv/f/yyYEIDmUn3zbPSa0oIw6bKZStrbJa1tBE5hLtg+qqud7nqLx
	 oDV16hQGAzHZRo6JHPkDnDgE+65VAaDxK1stc+/6zb4Hx8sJB2P24yuY3W5LKGgpDY3Rr
	 Tetw9SrDSyBS/0N81jBjf1CZsNotvV5H7HD3vwyi1gqwXERMD4xNzlpquPGOxR9Iudw7V
	 kYzdx68NSxR7VJelH4oAEaJFoaZoCN1DOj9dqsPb3g/kPIpimrLRMMDaSWCrV0Ycytg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ry0Fp9wpNmGKe6gv+IdMoVPiTdVYR7DFvXEWaA55htA=;
	b=ETg1x6D9x5pfMq7wx2GPEvOG/Of/6HRZpsGP8Yk9yXUrczbSzRAXymVlpGG8b6bDm/ci
	 TqCYRAgiaG6PYs/fuNmSv9ZVSf69ZaUHVahiqY5hxCtu2NaXEGJQPCL+gzmAHTTP9M/Fi
	 xvNqDLihlTP/0qshg0V/fkTCGSrSbmVsFCqKTwETVKWhUeIdqwoZFKaaznxn2aL1+pozE
	 AKKotGRO7Nur3dhFuGdAPPZO4xFgVc2RdZD9svdPdzGAukqqGdxpC2vKR53bAqilqWk5I
	 4lCUc7mb6u0mb2agftoBCeTPgiD7vaBv6GyoS8Dz17f3D0olqbuHZXZx4mfNRxtR0zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4uLogJU;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A6F606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A6F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4uLogJU
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38699cf08dfso3709979eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:31:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797640279; x=1798245079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ry0Fp9wpNmGKe6gv+IdMoVPiTdVYR7DFvXEWaA55htA=;
        b=Z4uLogJUHbcao739H/1H0npAqwFL2IEeSY3SxZuKG+DeSjiJgB8jhWHOnCShESp6+P
         dKepV75TOT/dlbnGTHmGPHag8NQe88WRuNemNbkKsgG30v2ZZOykYxbBszq7xiWt+C4+
         OkYPriRePj+Aen5dT/lVyIgd/hSp3q88W7YtIg4Lm3+UkMvgwMUkiF7lSh1+0fVYKJ4K
         g0fymGMr/IJPK09yfIDUufFiG4oSwId1Xy3dGHUoxeYdpdyO3rLz2SlcWwgIaLY11g35
         g2qxvBfncmB+grEuIO3ZStI+euF1P66by3T7PZmkNDUpXHvyrEFggb2EQ0sLi5mAbCQ7
         yfjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797640279; x=1798245079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ry0Fp9wpNmGKe6gv+IdMoVPiTdVYR7DFvXEWaA55htA=;
        b=WFhHuU+ncxY2xkRohANxliRfGyor0QMLyHcpXKuYjXGOaIEz9XM7WIx/1lx0ydPGfa
         LIFiyv3MFdVf1jOxdDlpjcKJJNhE6o/Wk2JALmOp2TqTGD8Yyj6rA+A1PUR4zjjL2Txa
         UBvxYruMfQZFKeuVdFdSY2BA4mK6zATZqwPH2jZ6yi7rpOCb/NY+t+IIEcpZGvaGZlzA
         loSobDSHisA3SwEdeUY3L2DmDY/LQBLPodkfeGf5ZksKUpS/LmhpKVbP5EjTXAeQCepD
         i1cNK339CyY4uICNtdsHq7TdpGOg4EzwJj1j298tP8dl/qikqzOiaOMghTNrt+j5R2II
         wxoA==
X-Gm-Message-State: AB4q+uHfMADyRJ43Y09+crmXsU0JkMTF+nBGHf8rul7SCbEKlpOaKzHY
	JVH9q8c4v4Blriun19WdIw3v1kww6HnTCbJKUgKMMK8Tf9FFwk3fg8WQOp1weQ==
X-Gm-Gg: AZFdTZeS7NZ0Srujg/83zqzeyNJofO9lxHNB+kKioBLPAA2iJo603NepTzqok0XXhb1
	cl+X366N/beL9+Qb6F8mTyVLmD6xBG7W3Hz4iOVURU8R0QNSLWJIlZFcpzweKTsu4ysEyayJsIJ
	Ys5gUHD+YYxNRI8osjmItCR3ai3CtzdwQ3PYR8mBxks9iaNqPpEIJqlKlCdej270IcXYjiCPzmw
	rfd+oTrvHsq7EpoRLyBSUBjfS9RBkB13Kh0lQki1o6hQBa+pYh+sbNSWl+VKlli2JWpVPZbqaTj
	Oh2p7tMExXwpsoKVztseVKq44Y5r/4BqbF+Av9PH356LKm+IC7MHBmiBu1ux4v54dj+2f5IxNfx
	oyq1xWetBusePbVoZs0uiK5huCR8HOYnkhQQy+H+4f+YRx5bzPAyvqyd7Pc+Q1FjnWRKL/YkmHQ
	G6Td6iY+lsuYqwIH4rhIk7bUik9kOyQXK93+DTIt5wIjCWA/RarfX/JdZ1HjX6WoVGT+EMTcihS
	S37bwmtNSEJnp9ar7dsyv0f5RGMaugKB6O93aMkT+HkH8/aUKE6UO+rsSZaO4p2vRFnvVkPn1OX
	Qo/2FAHBkP1fvus7PEt8iX+b0aGh8KJnBdmHyo/UHdDPgCQztFe0oVMhkri18JvU6IF0asNhqs4
	=
X-Received: by 2002:a05:7300:3b08:b0:386:b26b:d67a with SMTP id 5a478bee46e88-38a9a10cf42mr296366eec.12.1797640278406;
        Fri, 18 Dec 2026 16:31:18 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:100c:59c0:6ebb:87f6:2351:42c9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm493529eec.18.2026.12.18.16.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:31:18 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v3 1/2] platform/x86: hp-wmi: introduce board specific quirk params
Date: Sat, 19 Dec 2026 05:59:03 +0530
Message-ID: <20261219002904.13466-2-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219002904.13466-1-nonameblank007@gmail.com>
References: <20261217211602.24441-1-nonameblank007@gmail.com>
 <20261219002904.13466-1-nonameblank007@gmail.com>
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

