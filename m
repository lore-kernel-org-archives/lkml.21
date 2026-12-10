Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880041;
	b=pwGX3bmT5VfRezcxwOVBNhky2g2gsiCyx2CA92eeiVMfrVe2CPZoJF6XdC/sPW4L/Lkk
	 2sb2JEavtUvy3YvChw4IpDhb/cbigonTqpI0Va2YHzNw2GuNHbprqsMwUWDWq0nSZsEBA
	 oP82zA3YsXRdJT+GlnyioiMWP8pZfaieR23UEzrq9vEM73QVmil91IfpRLgaDFSNGqDiv
	 Fch8lOIs208SpbU4MRlFsW/5f8DfGqsooQCH8hzzZwVcMDnJ1tc06kBYG0Xwwgfq1gd55
	 5GT9bQsOkGF/58rrSJ0r3MEZpljXkpozgDaOhAVShJ/B+4cY+ftHiUiF3d8NokN4OYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TRrqikKMVFQn8SC6fck3WP3MQne+FuFPoC5OAxntNPU=;
	b=SFsFYc1CKCt7vSBs+eNf6HoNSDc8+WdLIBA2r2OdPo+bMT4ZGLhkoN8hv4xBhuJoFuNR
	 mLGziP+BXQVNJLRC+RwNJdhDkfIovOPmHdrCszC/B1lhC/EcY6v/b9yaZglqpfusm52gw
	 CSUr+9+7ugmHOupbC5tl6fmqyQjUosPq7mXH0qBGa6wov9sNSXUvHoMp4eNBg858NJMhP
	 qhqCgfk/I/3TBaSRy3atCHrB19n61+1Ecci1qnuaEpW7+sF61zmy7vNyeFwdJH3W8p3zv
	 tKEXEvVOKkXz+fw4ZtKxq0SSIdOHElJKRTHpw6WKonK2LGIu+c0UqdxwfyMqsIXa5qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZORhR93L;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9D6606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F9D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZORhR93L
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so3435127eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880041; x=1797484841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TRrqikKMVFQn8SC6fck3WP3MQne+FuFPoC5OAxntNPU=;
        b=ZORhR93LGCwY/5b/pFjEuA4KaHDsR0PxlCMTqu2Sa+UxeXx4OgOxDoQpuoVwVhxOlk
         Vw7OexUuqRSZMJ6rTL/tVy3sD41V54a6pD/6nLQXGYMT2aHExGJ5kT6xonSv44tKxIiK
         PMnYqA2gv+fKb00xcuQ0MXFE2QPete3l0vKk3QLyNjW0fE44TbkpsXtzSoGEeFDJujoL
         1Y9K3A+RtIj5UPafFtAkY7RdeBq1lwsNqPrsGh5D6xC5SlPVs7zUnVoblwpcfQlJ/1Iq
         dIIbauTtwlA9JX3wjLhRdr6q1FwLxcC7xJlpco6KwshQyf4i/aVo08AhAcAgB4eeiSW6
         m7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880041; x=1797484841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TRrqikKMVFQn8SC6fck3WP3MQne+FuFPoC5OAxntNPU=;
        b=PYNJzFx2pMq6uRUhwqNrhaWxKAnLzqUONYVo0YuQSz8gcAGdoxnewKiWdqXl+ZBLC3
         x5g67/bgczMSLMfEcxiidZgEds3CmRksskTai+FSTfyXP+aN7y9BmIfb2FblY8D/6b1I
         M9dJH4BpYTaX/CbrFYPZa9aGaGdx56FA2R001tOgnOnuGTFAUfZJCIIi1jcnKZJOHiFZ
         zLLM/Elp8uk5fahLIJHQx4vQE/KSctLhDLaQBGAew+W5Mp79Z6IzzZIye3fXxut6NvLl
         1qwK4GEQSeDMsXI/5MOM+bJ0XCuPWD5371yb07TPx6Fi0KXcV9DA8+2px89YisKNQ8g+
         kPdg==
X-Forwarded-Encrypted: i=1; AL+hErEgiOW93malH6OKxuE8BaLk9LRLOWQ+0+uyMbSPiljWz/QWDWHUk2Nc/KFe+KNW7NUIULGQxHzIfCckq1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsEXs0371T0hEptg6lGnvizmX0uXKjrJmh21WYfV+SBbx3eKVY
	rttXSfcJd/qC/Fosebz/ZTXuMTQxr+PuYJe8UdEXTlud3bXb7eZ67lNI
X-Gm-Gg: AZFdTZcEhFgkPrt6Vu0lm6Q2TpykfMy+6Q4YAD+Zjz/UykXj9qjzP9btPMUXW59GyTW
	aN7rAl+i87i46kDzAKOUkIpXz5rqCpbBhwTgLmXHuU5sWt23GrEksvSFX6T/2R79iDSWV8p9do/
	koIHoEp+5tUgvoRCaczHzDyDHpP2alsArmC08OLUZPxRVzF9ZQRUpsw2DzK0KKLugrgbievZXk7
	9+uML97MhYiqtMWHcK+Cy0FNos8NiZC8WGV1lsMiVfwudxxX3QsMzD78j7olOqL+arOzzSHcnxb
	pDkO23QOPpYhB0266ws4kcvkBm2JYwVwriEfV5yWbfr7F05/k4EcKXVX+XrICowDPU5u2jAiR5R
	yy1aG+k3sLRq3ZDbmZJD92D196vQJv7+106+G5HII5jkU3MRgO/Mo5BKDcbg2JlJpoJG+w99ZXW
	Z/SdaPqTewUHzq4mfn8cu6ZKRQfUwgstL6IVrwYwDWPafNCfdcaBE+CyMbAcW+woWFU34bCyKeq
	aeWPXZ2Zp+ebur8NWRp0hk0UBEvNdliiywO2COk1rO4KzwztCY4Z0cjuqzNG7Tm+99C6WBm4lZe
	z8JzqBUDILfGxVDsrP/p5zEFXoOFe6Dp3YPMZA1ABPpj1ZiY4c43sT5I
X-Received: by 2002:a05:693c:65cf:b0:376:6530:248f with SMTP id 5a478bee46e88-389bc59bd73mr4961937eec.24.1796880040656;
        Wed, 09 Dec 2026 21:20:40 -0800 (PST)
Received: from omen ([2402:a00:152:504f:2f3b:f6ca:4963:58d6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm15735279eec.18.2026.12.09.21.20.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:40 -0800 (PST)
From: Megh Rana <meghrana2007@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krishna Chomal <krishna.chomal108@gmail.com>,
	David William Richmond Davies-Jones <david@exultantmonkey.co.uk>,
	Megh Rana <meghrana2007@gmail.com>
Subject: [PATCH 1/4] platform/x86: hp-wmi: Allow boards to skip the power limit refresh
Date: Thu, 10 Dec 2026 10:49:40 +0530
Message-ID: <20261210051943.20472-2-meghrana2007@gmail.com>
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

When the power source changes while the performance profile is active,
victus_s_powersource_event() refreshes CPU power limits by calling
victus_s_set_cpu_pl1_pl2() with HP_POWER_LIMIT_DEFAULT (0x00). Some
Victus S boards treat zero as a request to restore firmware defaults.

On newer HP OMEN boards such as 8D2F (BIOS F.13), firmware handles
HPWMI_SET_POWER_LIMITS_QUERY (0x29) in performance mode (HPCM == 0x31)
literally as a 0 W limit, setting MSR PKG_POWER_LIMIT PL1 and PL2 to 0
and locking all CPU cores to 400 MHz even after reconnecting AC power.

Add a no_power_limit_reset flag to struct hp_wmi_board_params and skip
victus_s_set_cpu_pl1_pl2() in victus_s_powersource_event() when set.

The firmware analysis and this change were prepared with assistance from
an AI coding assistant, and tested on affected hardware by the author.

Signed-off-by: Megh Rana <meghrana2007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index a1ebd75a5..784395c97 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -154,6 +154,12 @@ struct hp_wmi_fan_profile_params {
 struct hp_wmi_board_params {
 	const struct thermal_profile_params *thermal_profile;
 	const struct hp_wmi_fan_profile_params *fan_profile;
+	/*
+	 * Set when SET_POWER_LIMITS interprets HP_POWER_LIMIT_DEFAULT as a
+	 * literal 0 W CPU limit instead of restoring firmware defaults, so power
+	 * limits must not be refreshed on AC/battery transitions.
+	 */
+	bool no_power_limit_reset;
 };
 
 static int hp_wmi_get_fan_speed_victus_s(int fan);
@@ -2632,7 +2638,8 @@ static int victus_s_powersource_event(struct notifier_block *nb,
 	 * Seen on HP 16-s1034nf (board 8C9C) with F.11 and F.13 BIOS versions.
 	 */
 
-	if (actual_profile == PLATFORM_PROFILE_PERFORMANCE) {
+	if (actual_profile == PLATFORM_PROFILE_PERFORMANCE &&
+	    !active_board_params->no_power_limit_reset) {
 		pr_debug("Triggering CPU PL1/PL2 actualization\n");
 		err = victus_s_set_cpu_pl1_pl2(HP_POWER_LIMIT_DEFAULT,
 					       HP_POWER_LIMIT_DEFAULT);
-- 
2.56.1

