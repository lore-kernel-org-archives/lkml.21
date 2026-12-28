Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462542;
	b=Rf99X7rewOC9PAroriwcNViSxBAPlvQC6srUTWkOcDNmF6zZyX3DcXDtA41c6xrCljBu
	 rshmh8LXTTb4MR1Eqjm84H63hZW/OQdvcZWwOq4juh5E92BTL0xbdUow+F0Q/Cybdahtq
	 AclM7AUftlMfTVZSdjXLDbqKjqEQeAZbDTjWjm+36gj5yDvkyjRieL3l2jwyXB7v1YKbD
	 22OnXYyANm/NHwwsc8HfU6m7jnlZ8mgDM+J1ASkdSldc9e7lt3AnvfdEl71PNyCTmayIJ
	 GPcc9GJWVZhD5Zux8VN2gCGToUQ5HZJ5+jMCNy5vCgjL6d9u3Ov7drhERey5+kWMshw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r1ToxW2zYA8GeKa71DVkaTwLBFK8XmdpKFYqm/ezd9g=;
	b=epZwWaQF1zR07nWxiyjFRNuFElxdjZWijw2me4iCXdGXUeG6xmLpE5HCaT2fmR6k0kHr
	 qkL20YW6mCW8bQNWYeMS/VpSOFQbj6DrtoBZQzRqBft4bzSysKcNe6jMX36D0WWj4bUqv
	 0CBW5jhhOkdV9+9Csl0e82cRrIRaoyFvfu1eVbVkao1WbqHYh6WLUmHwCE29Z4eRHn6s3
	 PwtfvH8duVuY4SPuX+OHOh/X0PMowWGGts8md/SmLchKzSGjlFnij6GeAcUS5I/DuQEek
	 LjRMYk/kNpRPHCEq4H6Jj+sSkjb+29ADMH5rVn6YDchEwLINtzF9iQSMvGYCNAMrRug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ek0ZIIUv;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7325A606A6AE
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7325A606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ek0ZIIUv
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so36870565e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462540; x=1799067340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1ToxW2zYA8GeKa71DVkaTwLBFK8XmdpKFYqm/ezd9g=;
        b=ek0ZIIUvmiA2qPNBQxWKoMk84uvBGLCtHeFXyPWoTHScLUiBFByGOBF4YkVacG1xeU
         Y+ACMW5FB7FzlKQXDYxylVK6mWoksitlmQXH7fcKevAEXB8c8EzO3opYbxlXHXR/O6Bb
         gHYIhG4U4FZyVq7NCqQjZe8QiMvZICL3BtAlw3oisXdH8Ih2gDy3SwnxQbpi1lmA4ZS4
         5+8+Tby78rnoLWtBp4SDgbcaO/aGHaB3gOQt4AuNK6Bmw8eOga0olJ6uiHIiEnRfVwhH
         8WSVp3B1FXg2ZcJRlXiYC/CNjnh7XSyjmoRPPtrqPl7MiKkiNBcZ9qQv5hHcMA9GHBHN
         38Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462540; x=1799067340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r1ToxW2zYA8GeKa71DVkaTwLBFK8XmdpKFYqm/ezd9g=;
        b=mX8Bf/YO9fI1zKFpuJPy0VA4aoHpRKsO4sVQ+YW9SpJZC+20r7HkiOwgpl9cTIqLeF
         elvXO7p9O5LMiX4aodVn45VS9OtFcW5lvl8EnfV/0DiunBlPqqW2NasqRad9i5yjhMXa
         n3xTt2KPft9ktgjzfGdf6oh/F9k4rekD+WgtesPwNuUPlz/0mZcGqfwfKPmCGjpZMode
         R9ZCHVnu45+KDKELdAANh77zP+gPFwvJFybJiaMzDv6PTYg/pj560JfRWOYVdikN6Dlz
         9mwzjxO7ffV4BfmqAXvGRPbW+ekrd+PAOo5NAvHqEZ1JYW+b3hQK5q8NqXvfzcWoM8vO
         RLtQ==
X-Forwarded-Encrypted: i=1; AL+hErGf4m4FiRp2hMkPTE1ddK3JlLGT300To2LDHcLwfxClfp/K012Eti5XAbUQCrOnP8HJX1KAy/Z0+PWwx4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdkjBMKvUhKKiBzWs007hADF3ndk75d0ZdW0JWDPU7DEGV7Oou
	71rvoE1BdjbqZWXQjDsIXFmCaVJbSf32Hpvai+ka/zg6JpGcwm6KQnsJ
X-Gm-Gg: AZFdTZdaPVGtm22kXksaCN0i6Zr0HCrtOdBu25zf+gDk41mPmPWihLMGLoSzNzEsu++
	EQfFSo0m20oU1LH8qqykdW9olBjYXaE5M82U9Ne6ubk/PYuTI0RjT13ZMh19WTBB65sSnZSGYLX
	k3BYcZTbBPbxIwOwTI9ukqn16SM7klQUj+BfdLBdxyqQXO5mSY0MQGuAgTBhVlIQLjUJaXvdjBO
	FfSFAB2KZrvVfP/m1+Wi7JtelCyVAEeqcwN0YR69b1Y1zX343cRA5gbmuT1WvaybOheteVgpUTX
	4M2Rqx607EpTtJZ4ckKLPIxXBUvtzF0dpm0IOYhyKkx5IqAgtdlhJsvwsaSqJ8tqht3iQqrHE4b
	3tVmYnKyGkU5cV6xEYVEhTBSMEqBuq89drpS8dFUAT198OutEvFxoupCfLsHCLdKJx179kXtJk0
	WgShWeL3eCbHZuK6fp2q8SyZ7mVmPe9fb1mIkt/nIwZEtNviH91fCMGhVZOskczPsis9siupgsk
	prm2+6zXRYFNGEpwU0uTy2+akxPSfwJ9NVCzzKXcpIdQsnMlFpSjvJgJSqt0A/jFfd+qtQG25cJ
	49ORTp/Nm0R+ZWDWM34rBpOPlhB6LEUMmMiQCGJ0nfdn4M06MllEnxnmFUvPZbSZIvqvWE7KBKf
	siBL7TYTGgDfSemLYk0cyqLrNNOP/EYoYbCUyCr0E9iFKdkpLrglBIO0rDvvOOTKhWd1uXG43cH
	1JJcOazcxb8GxzhqBaqZb0vSFL9RB0304eEUhDtbC5NcZLMGYp3/BcRudYOVazIB7czGAE4ox/T
	IOZ
X-Received: by 2002:a05:600d:f:b0:4bd:d5cd:bebc with SMTP id 5b1f17b1804b1-4bdd5cdbed0mr209117355e9.14.1798462539865;
        Mon, 28 Dec 2026 04:55:39 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:39 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v5 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Mon, 28 Dec 2026 13:53:54 +0100
Message-ID: <20261228125528.482525-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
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

Attach the CPR power domain while setting up the IPQ8074 CPU OPP
configuration. The existing SoC ID filter keeps AC and HK frequencies
separate while both speed grades receive CPR voltage control.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v5
- No changes.

Changes in v4
- No changes.

Changes in v3
- Pick up Viresh Kumar's Acked-by.

Changes in v2
- No changes.

v4 https://lore.kernel.org/r/20261224164554.970498-4-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-4-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-4-robimarko@gmail.com

 drivers/cpufreq/qcom-cpufreq-nvmem.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 3f933a434526..74abb3f47081 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -471,6 +471,8 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
 
 static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
 	.get_version = qcom_cpufreq_ipq8074_name_version,
+	.pd_names = (const char *[]) { "cpr" },
+	.num_pd_names = 1,
 };
 
 static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned int cpu)
-- 
2.98.0

