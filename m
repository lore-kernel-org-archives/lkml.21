Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880049;
	b=jdE+gLupNZXOCZN5+QNpxs9AchBiMruVMXEhXwlc3cEHtDLD3kde8cTIplYh/84mrMO9
	 /GD/0dJZBZaCJK1N/8RB9zYZWeq/3PoAEvk2Pczkxv/wm8WBtKtklilHjFCD5Eh1LFqUE
	 mNmfsJPlp/r6mGTfb8ODAiyEZ1c6cr8Gt0Fay2B1yuT5n/6pJR3+TjKnv8w5bLbiRo4Lj
	 pQBtRpHFyNz+T6sH+7wwb+vI9gmVb8cwXSpJUf2Zh5NvJu/3QVaq44EBvBIKB3KuXAwEh
	 /Qne6fz6KeTzyxtE+LfHtmsBMvb0HiTB7U9e5KnEwozXGAgkjcosWEy+bqqK629SBzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c03N57bQbzs052dhehpJE6jG/gtiRqJ0qyAjFBmf+aY=;
	b=a/+EzYuo5yuzK62RoL1a4bHaMXQKkXln6sw2JLzghE6bjMghvvmsZ6NAZgSODdZou3A2
	 wyC+SQAjOMhZ6lom7EbQup1BZticjn+sRYfYy4gLMIx0P0wZrVndbd6AciWjcsK6nDMF5
	 yVndwRgAkvJIxiaoP2w4d155qQYXRIKQoOdo4I4jY141w43RTZ6nYDwh8pxQi85twGsl/
	 24V/fxLmZDqhN4g3bptM1xpWVhO4nEWpxZucOdQo60kXM3VpZMtKzlXLm8ADMddA9AfjI
	 c78CN9ILFSC+PYx0lwBeV1AjYHaOsaqVg/69g9sbDIHJYV4mamDjamEBa4I/9UnUBTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qUx/Y5mp";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0173A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0173A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qUx/Y5mp
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386ab9ab619so2965042eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880048; x=1797484848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c03N57bQbzs052dhehpJE6jG/gtiRqJ0qyAjFBmf+aY=;
        b=qUx/Y5mpggkuvE8oozr5MDrzPSKOtFRggL2kc6e6N2FhIxsLOzBHaNUGHWGJTmjEv/
         LbxJuFAFpFXXxv3BXPtQaUCet1O0Lj1GIUymb8PhQ7xcIYnfCWBYXHgtmsSytaKArKnE
         8J+5JBHcBBFzpqt42cSJeVhwn3APUABTThx4Bru7REC2lwGFEbatZ/NGBs0RcewLoFk3
         tql5HXrJobMLja+Ze+OjQZ1vtM1YgAkBkhwsPJqruuRowSw0tPIPVX1oH0BqowCkeXss
         kLu9hjTM7USW5bV3BUgwSnZt5L0wEH9WOwZ4K0agZMl16kC7L7Rp6Y0i6NA41Tez/0Zr
         AQhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880048; x=1797484848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c03N57bQbzs052dhehpJE6jG/gtiRqJ0qyAjFBmf+aY=;
        b=iq08Ua03xVV9b/YOhjZGvXdjKxZtY7POdKcAWOASZWRkWmDIOqEUqBHo/fwVbwtdz+
         ao429FTlIzlAon/vSgwDT8lWTq9qM1QQ3ZB2sZqzXP4p1AueBDpNmjQX5NCUhdXIf5K3
         f5YAaRAAgRbYsxkE2/wJ5MQ8/t9LY7y8FmxvDUV8NH6LYjah20QuIET5/jM94v3ceoKa
         J7j8JAFrDvSwSAC4ZyUwHohTOyE/XJA5zfeMDlKnAUJvnzPTTHOyQ3kcO2OKYVpFMRFG
         iU/tvhUecKSLDII7NaCg4lDqgWLtjpmP5ZHc1tW93NZ/frSfNSqWyKD7br+lZqZGsXX6
         V5xQ==
X-Forwarded-Encrypted: i=1; AL+hErHhmpgXPCwT3z/rqaqplZ0w73csal07XERUfy0X4dS1B03RqdmxAC+Zaq9uc0GYh4Q0WsYIK665EC4/KpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKg5BCFAy5h8frByEbmCVDn4pq/7Mdgal5kE4l7g2J4EpQC19u
	OyzjFsGd7TEujVgFKgv+EotxQlVB0N0sL8DrX36qshWxq0MT8S5KXgPq
X-Gm-Gg: AZFdTZf4exPYoBzj7uxaxLZkfeqlWs0X+rV5pz29tJhG4wwUX16FLZTJcJBZiodSVHS
	5geos83eZjIX0KUmxmNPgrjkUzRptlQnNInni260jTLsCq+vMGSvxgyYgn1efhiavg1Ozk6UN9f
	XUjocseoOuY+aTsDs+Ywn2U+qpiNkEcEFqeNKLcW+2V5BAkVI22StI8cl1C9ux8WAkgTr8Mv7ql
	zx9wHNgIe5VcTcs760gwBo/5QJalKEM+0Z+7DeBgKWpA01jvD8Fn3X/4rw4fNiQ+iaysqsgDJEh
	qNyXEIR89p4UI4UyM2Oy3RcVE9ioRD4dPZ6m/YzhjtnZPnCqRRZdOeBdiWf7rLHQjzPbYwZ9Hdq
	ZQsjhzDfaQJHJymyJP+1DkLV+qRvIC4BUccUdO2SBzsqrXgXmAbzJqkTSkJvd3ua5opSQexTcQl
	Olqm9Gtfdn9RlVNjtqzCFkcBDNwg+UQEle90qUAHvm4Op+kUytEi+82OqY5lMUadIHpOkF1l5rr
	N3vb+B/OYtkoGgM0WSlNh+nKKP2N1GlpdSqUVdNNe4z/vGuOQsvi1XbiqlSz0N9vSPdSvaowWcd
	pldxSy2gZNvM8VKGC1RW+JLD1EHEgHd402x3c46V8e3p3+9qgzGUekob5tpQdfeQ1Z9a65lOYqg
	HlQ==
X-Received: by 2002:a05:7300:8cac:b0:383:600a:4577 with SMTP id 5a478bee46e88-389bc3749b3mr6396902eec.23.1796880048031;
        Wed, 09 Dec 2026 21:20:48 -0800 (PST)
Received: from omen ([2402:a00:152:504f:2f3b:f6ca:4963:58d6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm15735279eec.18.2026.12.09.21.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:47 -0800 (PST)
From: Megh Rana <meghrana2007@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krishna Chomal <krishna.chomal108@gmail.com>,
	David William Richmond Davies-Jones <david@exultantmonkey.co.uk>,
	Megh Rana <meghrana2007@gmail.com>
Subject: [PATCH 3/4] platform/x86: hp-wmi: Add periodic thermal profile keepalive
Date: Thu, 10 Dec 2026 10:49:42 +0530
Message-ID: <20261210051943.20472-4-meghrana2007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210051943.20472-1-meghrana2007@gmail.com>
References: <20261210051943.20472-1-meghrana2007@gmail.com>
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

Some HP Victus S / OMEN v1 boards, such as board 8D2F (BIOS F.13, EC
75.54), arm a 120-second EC countdown timer (EC 0x63) whenever
HPWMI_FAN_COUNT_GET_QUERY (0x10) is invoked by
platform_profile_victus_s_set_ec(). Once the timer expires, the EC
silently resets EC0.HPCM (0x95) from 0x31 to 0x00 and clears EC 0x62
to 0x00 while sysfs still reports performance, causing subsequent
platform_profile_victus_s_get_ec() calls on power-source events or
driver reload to fail with -EINVAL because GPU thermal flags remain in
performance state.

Add a generic profile_keepalive flag to struct hp_wmi_board_params and
schedule a 90-second delayed work item using KEEP_ALIVE_DELAY_SECS to
re-apply non-balanced profiles via platform_profile_victus_s_set_ec()
and on resume.

The firmware analysis and this change were prepared with assistance from
an AI coding assistant, and tested on affected hardware by the author.

Signed-off-by: Megh Rana <meghrana2007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 53 ++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index be5d13169..ad972556d 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -165,6 +165,11 @@ struct hp_wmi_board_params {
 	 * limits must not be refreshed on AC/battery transitions.
 	 */
 	bool no_power_limit_reset;
+	/*
+	 * Set when EC firmware reverts non-balanced thermal profiles after its
+	 * countdown expires, requiring periodic profile re-application.
+	 */
+	bool profile_keepalive;
 };
 
 static int hp_wmi_get_fan_speed_victus_s(int fan);
@@ -2517,6 +2522,39 @@ static int platform_profile_victus_s_set_ec(enum platform_profile_option profile
 	return 0;
 }
 
+static struct delayed_work profile_keep_alive_dwork;
+
+static void hp_wmi_profile_keep_alive_handler(struct work_struct *work)
+{
+	int err;
+
+	guard(mutex)(&active_platform_profile_lock);
+
+	if (!active_board_params || !active_board_params->profile_keepalive ||
+	    active_platform_profile == PLATFORM_PROFILE_BALANCED)
+		return;
+
+	err = platform_profile_victus_s_set_ec(active_platform_profile);
+	if (err < 0)
+		pr_warn_ratelimited("Failed to refresh platform profile: %d\n",
+				    err);
+
+	mod_delayed_work(system_dfl_wq, &profile_keep_alive_dwork,
+			 secs_to_jiffies(KEEP_ALIVE_DELAY_SECS));
+}
+
+static void hp_wmi_update_profile_keep_alive(enum platform_profile_option profile)
+{
+	if (!active_board_params || !active_board_params->profile_keepalive)
+		return;
+
+	if (profile != PLATFORM_PROFILE_BALANCED)
+		mod_delayed_work(system_dfl_wq, &profile_keep_alive_dwork,
+				 secs_to_jiffies(KEEP_ALIVE_DELAY_SECS));
+	else
+		cancel_delayed_work(&profile_keep_alive_dwork);
+}
+
 static int platform_profile_victus_s_set(struct device *dev,
 					 enum platform_profile_option profile)
 {
@@ -2529,6 +2567,7 @@ static int platform_profile_victus_s_set(struct device *dev,
 		return err;
 
 	active_platform_profile = profile;
+	hp_wmi_update_profile_keep_alive(profile);
 
 	return 0;
 }
@@ -2796,6 +2835,14 @@ static int thermal_profile_setup(struct platform_device *device)
 		if (err < 0)
 			return err;
 
+		if (active_board_params && active_board_params->profile_keepalive) {
+			err = devm_delayed_work_autocancel(&device->dev,
+							   &profile_keep_alive_dwork,
+							   hp_wmi_profile_keep_alive_handler);
+			if (err)
+				return err;
+		}
+
 		ops = &platform_profile_victus_s_ops;
 	} else {
 		tp = thermal_profile_get();
@@ -2819,6 +2866,8 @@ static int thermal_profile_setup(struct platform_device *device)
 	if (IS_ERR(platform_profile_device))
 		return PTR_ERR(platform_profile_device);
 
+	hp_wmi_update_profile_keep_alive(active_platform_profile);
+
 	pr_info("Registered as platform profile handler\n");
 
 	return 0;
@@ -2917,6 +2966,10 @@ static int hp_wmi_resume_handler(struct device *device)
 				  hp_wmi_get_sw_state(HPWMI_WWAN),
 				  hp_wmi_get_hw_state(HPWMI_WWAN));
 
+	if (!IS_ERR_OR_NULL(platform_profile_device) && active_board_params &&
+	    active_board_params->profile_keepalive)
+		mod_delayed_work(system_dfl_wq, &profile_keep_alive_dwork, 0);
+
 	return 0;
 }
 
-- 
2.56.1

