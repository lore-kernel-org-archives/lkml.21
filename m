Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573158;
	b=aqr+SnPPGigPrtwLgX1/bsgxnYq4yJOOpXFlnAIqXa68iMpKF9jWU1FDRSc8zog8bAeV
	 JMgDJ0qtZ5VhLdg2UFZWixx0UmLV1quDQ7uHjnH6PDZHhMWPzpOqP5BRXBiiQt5oGzhEB
	 c67H1IQVyE0h7sJCADLSIg0OrKg+HstRIS5Zw2JhVkMLIjBDqtBF+MTc1ZzTeGztyBoOw
	 Aq0S/IunIFdwfUTjcBmGa1Z4eqpI0hM6X3/1/fmP458ea7SElUx+bi/qnU80C2Jb/YzPS
	 ItjDcMTKJ2VrfUEh+X5LtqzPInYDrdjSQwz4mtgcokRPqrzyOqaH2Wq7R4plJ75NSYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KdixTgQfE469eufLVcjgDMk1MO2RoPzA3BuLu5sG00M=;
	b=Ko/plPzkN/ZVfPfaPa2hZA6fhknmc/tDJ0GJpT2mh7xXgEMbNWfvr6Ul7KvUAXl0Awoz
	 HXsYKmRRN/D2eCfdPNLM+qFgq6f4BXNsPhwUHDPkDPhW20slck7l1qRQ7fbP9F0+/fAA8
	 AZ0LOMgMrCg8leLam2XBKXireR4gUuPriylR2ovYTa81XbNGN5kUy+7kuB0i8UGi9YUQ6
	 3xOxvRf7hAq1YTrvTCVV8JGCn9NUG8wzaz43Uu2+HJPsnzwFaC2Kcr7vvpdacXlpGObBn
	 DIF1XDsKs7gkgeK+t6o5i1fDyduxre6DTQMfq6F/iax9/y3RfHiF1H5gFv8JfLo+fmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghvSKstt;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CB2606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0CB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghvSKstt
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so929555a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797573157; x=1798177957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KdixTgQfE469eufLVcjgDMk1MO2RoPzA3BuLu5sG00M=;
        b=ghvSKsttU2PZRFp0dK8EyBXUtOvpRBgZIvUJ1BIEp4xffUE8a9wKMETZlIfRoDOlCT
         WTJMZSnicq6lvjFNgWaf9JnQwbMaqaQaV0/+5xR0NyCkp9jxvio6bczgxopYwxoZm+xg
         BeKxdfJq4YYY3EWx4MVF4FvDlrcRSGTjHubt7YnnbBd6Re+dB/iAFsJKXTvOkUlZOQyZ
         YQhObOsUhrOWdgP9ZIFY4dpbtfZFsEJSh6vpc7Rdf4dlQrzH40dwRMwFxEyglZL0x2AN
         dOF96fsty8X0mOYSbnKDvmMaRbGa9jgRquviZRhCCdc5Dt2EQK4jDpICTGr3EWouL3CV
         aL4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573157; x=1798177957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KdixTgQfE469eufLVcjgDMk1MO2RoPzA3BuLu5sG00M=;
        b=SRXnRn29hPP40o+H5nAJp+keoX4tfNTt3GDTbhFImhMtcYsflaKXrtiL3K+wauUJsm
         i5vat8XDySDclTdR0/BjZK1EatLZqJPZYND67WCdQR2nStHm0+H3wo1FLynd7j53kqiG
         DojHEPoN8zjWlGs/Tp5hirrM4pVdPFhrptJBzffDSCeZwSt0L+s1FMvsIzne1HUCrSOg
         KcResyeGSrwPLPO0Qo6sNsYAghoGe1mafjv8GdIfYQJ4j5+VNbabl5O+PgT080g+Ivux
         8dBmbMq+c9AzEUg0qUNi7kCBU0b7ypSLLtYi6tnArUaMSQeDo2dWwfV/HKsbalAimTls
         Nleg==
X-Forwarded-Encrypted: i=1; AL+hErGVcNCxNXJxMX7FqRaP4fQQie7Z7T52QMhQN91tanF8J0S+k5NwGO3FmQhXQGu6Vz1idE00Iu4RUDq+MtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/HjDWyjbh4k7s5wuaKO/532uifNnyUuuaApvAslY+nHiF8EW1
	bYlmSGbyTkCGBByfDyTiz/jhaFMyYQZ7kLOMJ4Qd3WRxendsh6MHB7t/
X-Gm-Gg: AZFdTZcwgAm7TSFVJSJ8UFcG7rPft5b3Co39ZM03yx2krEiKHsEFyfgLVqqduq1z0Ln
	CQ4NxaOd4OTzafChqtL+OW7hVPf6SIlqFToreqLqtaBOf+QbEZwPMqWx/l1sATwz0E04bwuIDqn
	5iXa8X8mpC46xaa8Xa/2Pu18v435Wq7y8yLuXvNa/HoxAKNx2ovKexEf5ueldQ/uOfMNhjSEe7q
	zVemkqk8bob9ORNGZvd7pxYMJY4slODb583OGLLyFVDdSrh4FgYB965d04Fxjqd8DDO66zL5rfC
	FYlEMJ5e3ioc2gNQQm16vA4d6gxuzBcGdSpJ6m7jdlReZ1JIfARn/hVPVpRASG1Of93A5VmvzFS
	1l4InIKPKnVcpIzE8jzhCPG+9/baJwj/7l549htPeDl9CzTigAFgkhSoFiEKKN82jbxgCK+HvvM
	U19Lm5x55Hnu6tt21yZJkTpbY5iIGkVbqTMONDva/hN2Soi52Q6Zms1ABsglAdRgURWqB6Jys92
	KB4q7rd3odwqgbBza2vIjZPtkjXl+DDU+Q/pZH1ZWsvDtuLiiPJWfCWDM3yRbc+vgw8slTdoQKC
	z0FSc2Sp0vy9keHYFicySKFaZKpTc7/WAJA4gFZN2qXBs966BqjXyQeby1s=
X-Received: by 2002:a17:90b:4490:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b9701cd593mr3187467a91.8.1797573156689;
        Thu, 17 Dec 2026 21:52:36 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm23032889a91.9.2026.12.17.21.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:52:36 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] ASoC: codecs: wcd-mbhc-v2: cancel mbhc_plug_detect_work outside mbhc->lock
Date: Fri, 18 Dec 2026 13:52:28 +0800
Message-Id: <20261218055228.47195-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

wcd_mbhc_deinit() holds mbhc->lock across
cancel_work_sync(&mbhc->mbhc_plug_detect_work), while the work callback
mbhc_plug_detect_fn() unconditionally acquires mbhc->lock, causing a
deadlock whenever plug-detection work is running during teardown.

All MBHC interrupts have already been freed via free_irq() prior to this
point, so the interrupt handler can no longer schedule
mbhc_plug_detect_work. Cancel mbhc_plug_detect_work before acquiring
mbhc->lock (and before cancelling correct_plug_swch, which
mbhc_plug_detect_fn() can schedule).

Fixes: 0c105997eefd ("ASoC: codec: wcd-mbhc-v2: add support when connected behind an USB-C audio mux")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 sound/soc/codecs/wcd-mbhc-v2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wcd-mbhc-v2.c b/sound/soc/codecs/wcd-mbhc-v2.c
index 111111111111..222222222222 100644
--- a/sound/soc/codecs/wcd-mbhc-v2.c
+++ b/sound/soc/codecs/wcd-mbhc-v2.c
@@ -1622,9 +1622,10 @@ void wcd_mbhc_deinit(struct wcd_mbhc *mbhc)
 	free_irq(mbhc->intr_ids->mbhc_btn_press_intr, mbhc);
 	free_irq(mbhc->intr_ids->mbhc_sw_intr, mbhc);
 
+	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
+
 	mutex_lock(&mbhc->lock);
 	wcd_cancel_hs_detect_plug(mbhc,	&mbhc->correct_plug_swch);
-	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
 	mutex_unlock(&mbhc->lock);
 
 	kfree(mbhc);
-- 
2.34.1

