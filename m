Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640283;
	b=Ep2j8MzDQvwTJRSbjMD0rydBMTMMJ81QS1QGXQcbWimDn7I8EWB97lmf/GPgegkQXKhj
	 fraEvqxf/jtGdx9A2aVfaMbpDKLY+2ieOKSiwYDxALT3y/Uz3gr84KKHtm09C62V3QxyW
	 BeoS9ju3PVqBEt4tEnYgFvpDenO/7/huBHvAOgHjw1/jYmVJAZkrr31bWWBR0ZcB7gjft
	 HZyRbqYGTKdtjPMiViubftCgi8XbY75AAg5U9sR24YFRC2D85+uSgyhV+hrI8djLrUAv2
	 4aVGAUIFcjHG3MFYxgIZNLoElmqWG1MCF9FpMxjj5zJ7ZqL6XBPyAGp4dmTuzmT9CMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VvBjn8O58PuSPPxGqAJWdIgaLHYWPHJnTH/eV7zE8Bs=;
	b=X51oUN2DSpCYkH7SMpXXP4yqc4gUh9KdtO0Lj7h+min46v/hVjjxvcb/vKyE9pYLUKAk
	 SIMatdGSCHjmx9LVJ7vgVHMVcY3q4GlnljKt8uSjVU22tKTXnNK8jrqQlBipb0tz3Wj+x
	 10gnu9pYSLbdoGieL3f23/juYAfabgPvHUGwxRaXcAsqznjzQw6WHCdxZMijkOk9JjLf5
	 xSHkOTYQRUpKno7Vbp46Jum04UrIAFPWVd6DxNgC3WYCENE0tZ7vgzJhUH/4CiNe+iUD8
	 IHW9oLIR7OtHnLYADfJvUGidcO0kKl+oTjyCDJ23NqrRcXiBxEorHpA8uDt0AWDIJAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kra5LLar;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB3B606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB3B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kra5LLar
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so6185069eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797640282; x=1798245082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvBjn8O58PuSPPxGqAJWdIgaLHYWPHJnTH/eV7zE8Bs=;
        b=Kra5LLarTuy16wZ0x6aR5iERC97+C0fEDGUITcRz2fAUDwZRmBG15Pcu6wlVFf0KaW
         M/kapDzTJtCnLmzOyixZ4C9xPs5czdVIUdAWvgJILoBdoX/uEsTnYhiOicFBz5DuFDtP
         QeEwEdvJSqbp4jwCeRMkA4aFyQ9OGZKHXom2FzNozEWAft7cRDKc5XmOcvYDIHTMoiXe
         gz8iBip65MGAQDwjgyWcZW1SPboHXGgt/ugHb7a2TwRvn618FAb89Eh4d1cqqjT0hwZb
         WVFDK2/0Lp2PuW48PL8jexbnujzBUkYzQRYCKhV3rx8EO2laymxA8bxKvPxfHSi+XJhi
         FLng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797640282; x=1798245082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VvBjn8O58PuSPPxGqAJWdIgaLHYWPHJnTH/eV7zE8Bs=;
        b=op19pUT1pLWlvh2+g61/Xx1GLTbY1r1tBG27KiFruQuuTzxajaDg766M0A8mgBecg8
         BEwuo5lAxIPCtHKhQsF3OYbXmpM3ld9Sn8D52l+2NtbJfOs37CgDWiiRnGsJwYcCBUgR
         RYDewg2ZAsZU8+bsASKtnTOtBpOcdGaOS7Qdm7LwUVv/twt2NLX0xpFUo8Way/qnSqnJ
         czxFIuys7mxpBENoKgvWaw3b7y+DbqvEYyyELxLZXF/DGFaFj5UGvT0GNzP6zioI0AeQ
         gP4waPClZpcTkEA9yBkyAXS5IWwYNndq/zEbrWONEul3w0qCU+oGvbIGlbIV7zEPGuE7
         lOuw==
X-Gm-Message-State: AB4q+uHNr+fkBQAzHOEWo1ToFw8R0ZIxmR4CtrBL7weCzPM5sjqS0D7u
	otwG39DD2nCV6+zWJbLKFIohQwOQLW4ljf51IeNSV9DjgdkC49LXXhDT
X-Gm-Gg: AZFdTZfeEhhfsbQCZyt1oN1EpbegMJRJDmEqo0r5uDr6zKLpJvkFvdc8a7bwdEOsu5+
	8RvwrKUhv+Wtni0IS87mbCJtts77t1h188IV/OAbG728rogZRVICB1Xo3gBlu5SGdx/3aJ18GsW
	2dinJXuBV4teCQTvAJKvetWa0T4IGHdtMKP92XGM+MmIzwehrgrIQ2u2+hTZL8rhIkIacFwm9FJ
	29I49yCIJ1L4+pJ7agv4qenGdUTCxDgymN35uoh8So195yn717pUA/0WO0V9ZIYc2AXcTgQbvLg
	8dIQeEDHwsGVgC3n+MmCP7mxTmrneZd7l0YCMS/RbfbN3atJ1qWJeTioJutSqcDFsNEEdTRdwv2
	AUmU0baGcMx3NPDCpVwkZwzsSoVr0e/u6hzhHhQnGZ8XAVuThFAKWNLw1r2/jAV6740Mf2+dVgo
	LrIB2pNIPm+AN/Whe//sN5oAQzV1Kiw6gnILiq5dJG1Movy1gMOb3vKVidHg4YL7FuO0Ql0Ocjv
	uQqI5QI7hHPLqpQrMky1zCGaQg8vu/wAHNX7wyKcFAAd2XjJyZbtBHDOXCXk/rKEcEHgSo+F/Z1
	wMzMlT+ydiluv1Ul0A9AEv70nFVXqixMdnRRIKgr8+88r57sdNH9EfOK2/G0ZCaDW3PUA87SiA7
	FzLErio51O2znQ6aC8PqN
X-Received: by 2002:a05:7301:608:b0:386:cf0c:8482 with SMTP id 5a478bee46e88-38a9a3a7586mr259412eec.24.1797640281758;
        Fri, 18 Dec 2026 16:31:21 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:100c:59c0:6ebb:87f6:2351:42c9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm493529eec.18.2026.12.18.16.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:31:21 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v3 2/2] platform/x86: hp-wmi: fix power limit failure for Victus 15-fb0xxx (8A3D)
Date: Sat, 19 Dec 2026 05:59:04 +0530
Message-ID: <20261219002904.13466-3-nonameblank007@gmail.com>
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

Victus 15-fb0xxx (8A3D) does not support the 0x29 query, causing severe
CPU power limiting after disconnecting and reconnecting the charger.

When this happens, the driver logs the following error:

[ +14.861905] hp_wmi: query 0x29 returned error 0x29
[  +0.000036] hp_wmi: Failed to actualize power limits: 41

On further investigation the firmware is managing power according to the
platform profile state. Fix this by adding 'no_power_limit_reset' to
victus_s_ec_board_quirks.

Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 5fc6820c3cab..982cfae7f255 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -189,6 +189,7 @@ static const struct hp_wmi_fan_profile_params victus_s_fan_profile_params = {
 
 static const struct hp_wmi_board_quirk_params victus_s_ec_board_quirks = {
 	.fan_speed_auto_reapply	= true,
+	.no_power_limit_reset	= true,
 	.restore_on_resume	= true,
 };
 
-- 
2.56.1

