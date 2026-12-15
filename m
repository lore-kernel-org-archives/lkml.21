Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363309;
	b=LJS8JjiNwGvE6xP2fwWkDyD9pZKSD/b6hkRIuTtGYjCm7bKcBB4Yfg+0JlJ0YudAjcO8
	 2fo7/YZ1eDN3e7j9YlmMJmcC0OhKRrej0chxDcRMeD5mRonWIb25xI+TxskzJQUwLkwkb
	 0U27hVmQqRVDrGpd50pdSQwnndkeQQefD40mBgZhUmlF7JRShjieQCZ7Ir58kpa8joKkX
	 0SxOF5XQUMjAwc1CX0usUzCpexaUldMWR1I1FYGZdImVOE20dkH4rys2jCqJrUnN3aGC8
	 JjAS1TgxvPZkXOkEU8XGKfrblZDjm3nJdyPi+mvS11Yx3hmNOMXvutDjEyLFt8NW55w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YRHRk7GnGcMt0730NQ2xvWhy7mInfjvjHdxhUl75IEU=;
	b=ASgQRzBAPQpGlljm8dCusYzJ50iQLlNlMniZJ1NuII18iwj4xsvkgGfyJmbW4XrfX0sI
	 tlNthxAwEBNeEofp54QY3be8mvEgWHE+G4rr+0AU8O1BojcIQODhngWBi9cYmZ3kr0+/0
	 sOtxNCfuyyZ3ppkao7XuM0LiKeyGCUBJDNUyxZHNx9kMZifhxq+dI1n9Opl74wCJNqRap
	 1YMHHs5Deh8anyCg15IRhMVVEk1y/Fr00BGWfeYj70KmyyT0DaVdS4bHglTbzskmJ/nuT
	 0KxVAwNUxDsMAJglrp/g92c057vdwikv2wOZWQS0Zd9erQhWk4esLHhGKbIA2bQsItQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ebmrgb1z;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73402606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73402606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ebmrgb1z
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f07a960666so9206335ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797363308; x=1797968108; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YRHRk7GnGcMt0730NQ2xvWhy7mInfjvjHdxhUl75IEU=;
        b=Ebmrgb1zin3STRhL0J6ZXBwDaiSrtNS1PsPLYDzVggRg5RULMZIzfImOzhIK/MaoeO
         yFGAW10QEQMDr0ZiPNcqnSetDoaUPwr8I6m0fm0mGvtH6bvlPRKrh+EMK6z/k4+BW64b
         tIj2JKNScXjva8jCGG/ti4JCwW2cXeereJj2TOHF5OCbYqnmxHllegRsl9EUTWtYB1fA
         xxI30enQDiMET9etYb8huxFJBrSWAQDaMJlFMo41TOhYraCGFOs+nPYNvSaEBskljERI
         AAPvocM5OFn7t/pInj6x47WUrJMmxBLyENNXQw0qOXsKYOZO4Xx4h1+ok46cI0erqjc+
         MzMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363308; x=1797968108;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRHRk7GnGcMt0730NQ2xvWhy7mInfjvjHdxhUl75IEU=;
        b=2EG7im26PFcXMShIm47gsBcGfTMaDzDDoo4iZiFmsXHPj1hr691MjQ9tUK+J0uPlcH
         E5ODLCgA5AEdpn+9ueHXHRW0QSxVBL7OrJdITuhI4Hu/moONTasDEBWsgZbm3maQ0K6l
         SYc+oUcLeHgAReauOSWmqS9Fm4K/6rCI7Kfv3xbqfG3QHO81PYmFikcWBbu1u0JMk3zx
         Pp2RhKBWzIxBJmySG99One+pfHqc5QRu0mIBQ+/JOKwfueHoXOp95H/Dpl6ca01Z7QWR
         V/8J+MZ3TFplWvk4wGcFLOiqQElbtc9X5yDEH+ycTQUcQzEESUUMGrj8Ccb1D64jzImM
         CD/w==
X-Forwarded-Encrypted: i=1; AL+hErGIiHrvh3MVsdMapKT4RhPAZSCjEIYsjdPlLrTISI5uytMnafydUjH/YE7MY264M7Oe/LGgS52eIe5KqWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY48Vu6zLOTVtvnyIcKXHvg3mbeRsD/cWMYHr/Oa46dbMIBbIc
	Ra1uCsfGCWa7cPK1OZXhLfqmLbC8F0jpgO4qdwvAxErFasYBnBgBB4CyLHCx7wVcG+A=
X-Gm-Gg: AZFdTZcQnFgnNEpqMqICwxoiZ/adBivnynAbqbeZRbf3KzBqx0QPYjMSvjbX30GHpK5
	Xw7Fyg7+/YQvdRYk7mgVSXtn/pfdKFeVr35pmft11+IrF2wxLTzWTPTVi3t27wYFiu2qq4s6GXd
	HmyUe6ApAnhVKoXg9/GR01qHloatZTTbki5ypRodY2WnEXA5+aaGzjSNuqIf7QA7/iQy8yeK408
	KX9qAZLD55VFAT3JlVIAisFH2plhYwNF8pZLKi5G5splZXQqOv+jUAiqAqAJBP93s2VXEasZxCk
	93qka3tNA/0PNMlPJBcBKjwre7ATJzbprBBSev8+KV9y9BRwDoaGQkq0+fIyOmMz7Zcq6yhGP9y
	e/hIljeVSJvJqxhIJtJn59+p3Ystf9+spvtzFh8LrFeHBH8embWkoEDvxV/vdP/HMSU8dS0MspE
	WDLxxgsP7QclDZvl+XhCIK3Pkwm+HCYqa6g+3ycoFuNQRYdtIsxtHwQwWUoroOEgBQgjVvd+hj6
	pMJa4ewUUJzMCBc/EYr8iPnEwO6N+cebXWor7LNena713EkfS0mN9MrWJAm71umkskHhwiJ7GkE
	s+qiQ0QmQHORAeZUfjNucpcE9z+IXn4vmsN1aivClyhqftTqSR1OGRJe95zgReYhoZll
X-Received: by 2002:a17:903:3d10:b0:2ed:379:159f with SMTP id d9443c01a7336-2f52122e684mr135555ad.20.1797363307796;
        Tue, 15 Dec 2026 11:35:07 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509b998d3sm27177435ad.41.2026.12.15.11.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:35:07 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Tue, 15 Dec 2026 11:34:54 -0800
Subject: [PATCH 2/3] firmware: psci: Make psci_power_state_loses_context()
 available
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-topic-lpm-genpd-retention-v1-2-733b7cdacbd2@baylibre.com>
References: <20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com>
In-Reply-To: <20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 linux-pm@vger.kernel.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Christian Loehle <christian.loehle@arm.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1236; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=FvRCM22Ooc7xjKX7CcGcz+C1zoPNH1UR8B3Bt+nNZpo=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrIZZpZrt9iJqi3eeuPUrc6zO3c09MKNxmWq/C0
 F4E0jtY4gGJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayGWaQAKCRBZNxia0/vG
 ZYuUEACPfdEZc/W2QlaIdwm+PTuZ76fdW7qeQVmOEKvbP0wJxPIrgE+Qt5bUvI5mVkMuanoQua6
 nTlpTd2GQVR6K9svorKNfP4dHE+OsG1/NBVVstbI36+XtODPSmivOYOmg4/YjhPGqWrcun3Yh1+
 dEMqoCUYnZ772PP5KbjPydHakcgJmCxLwResggbUlJjhIkmncLXgeuyfq4ZaAF3VWmoeZaWfwpE
 AtWKQLj5oEx2MyP7bUUWUNrckkl8hFP5cOSrmSEcnoWJ2hbZAXAoLb5kCC04YQxXNa6m/UnWGHn
 yY6DXNVW3757rW2XPSh+94KDu+FchtW4BtSL+6CfUgzit8lIf9wbdMs+U2VVzMCX28GULGwcwzz
 A1HzUGlI/6dJYX90FOFvI8TGbw48Wcqqck8gI6tDm31RJL4x8gcZqwFq4H+XO81sJ4mmW6eIbqB
 JXpesl5QEzr+PCU8RVqV+xtTJxoBZboELkItAcmSMWGNhQsS87vvAumcJ6urIlj03C76tAM7jo4
 JuI6HcRsgJxAa4N/y6D+GA19QZqqK2JjK39+7cGNhtDccp4TShP43bfDneNHxczwf17EixzW53i
 rOF6klSzjR/qKmTDMyuGflyXW5yW663kYGqmKy9Z4lcJzVHKpcMroLfPQ5DPTcDVCj3Vlfg+Ytu
 3ZPPkGk531yCKYg==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

Let cpuidle-psci use it to tell genpd which CPU and domain idle states
keep their power.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 drivers/firmware/psci/psci.c | 2 +-
 include/linux/psci.h         | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/psci/psci.c b/drivers/firmware/psci/psci.c
index e73bae6cb23a..8dd6e328d1c2 100644
--- a/drivers/firmware/psci/psci.c
+++ b/drivers/firmware/psci/psci.c
@@ -91,7 +91,7 @@ bool psci_has_osi_support(void)
 	return psci_cpu_suspend_feature & PSCI_1_0_OS_INITIATED;
 }
 
-static inline bool psci_power_state_loses_context(u32 state)
+bool psci_power_state_loses_context(u32 state)
 {
 	const u32 mask = psci_has_ext_power_state() ?
 					PSCI_1_0_EXT_POWER_STATE_TYPE_MASK :
diff --git a/include/linux/psci.h b/include/linux/psci.h
index 4ca0060a3fc4..26779e016548 100644
--- a/include/linux/psci.h
+++ b/include/linux/psci.h
@@ -18,6 +18,7 @@ bool psci_tos_resident_on(int cpu);
 
 int psci_cpu_suspend_enter(u32 state);
 bool psci_power_state_is_valid(u32 state);
+bool psci_power_state_loses_context(u32 state);
 int psci_set_osi_mode(bool enable);
 bool psci_has_osi_support(void);
 

-- 
2.47.3

