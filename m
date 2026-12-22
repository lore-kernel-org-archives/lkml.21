Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967120;
	b=lptUSicCTF+C6QsdS1xLMCPlfTUQHIGuhukV61WOxD1CzgW7mDObigwQaSFnm1my1qAc
	 VQFX83gUsGj8zMXYDK+rlMDDlq6SFad7aVHN2sIueBnqzfzKI2SiYBuAQv8/A02gwvqeR
	 r3g8DIk2ery7z2Nswot901+/rS5BOdx4xK0XYqgSpbI/AHExYssaDxOB3VOPWqS2An5d2
	 WimDdgAH4PHfRt8tyUqsDymVH+37nZ37ie5qB037um74hwvVV6UZ4uTlMPVwJZh3zNJhp
	 C9J0yZvLHLaTrUJUuaB2Dx7fwIqQvUTQj939InK/+Ym1Y+PQn/IZDE39Igq31ANa2Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vVfqB+OqOOMrQOjc7ocIaMvtUKJoETLE+EG308hvkTc=;
	b=mkXJjAZ7jT1qQo9cmLubGbmeKSwa66eoCgkM+f3/+77ldwDsRBxWMX970IYsuUyU9zf3
	 kcKZ9R8uTnYZbgVKfeclom3VHr0XMyIXtR6WhkyZI4VaBdggwbJV3zGOFkrMVSa/zmeAO
	 pxp50iyCJDzBRQ5/HXaVB2UzEXnLdvYeUobj6s8H59Ev7FtZl+FVjSxAOwudI9+6CdVBQ
	 XcWlmYV65KstCOuukMOI/KKGY2RC0xadZZMEaPi3bRiNUdJgoTirzYt9CGn1yZcJRZyq+
	 +gfhd7XsP0RZbndeOjqhL6+hvU7Uq8BNSDhHVuxOVF7G40bJKiWfvW6jsT6Q2xTnUOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtaXsNgM;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6AB606A682
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6AB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtaXsNgM
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so8739015e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967118; x=1798571918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVfqB+OqOOMrQOjc7ocIaMvtUKJoETLE+EG308hvkTc=;
        b=qtaXsNgM5ZhtUE0T7k8PbU5cKwrIflfn3J2zUxQ1Jttmfw+XQZHhiK2y8CsaAdqcIY
         DOUBudinuK6hgjxhSpf3LPSXIFG0VAWH1p0FWR3nTKUCUrtZB4vjjljOFV+GzBDLSdCr
         l0DPgWJ9JVh8HFhXgJ2R8w+XrNeBOuXTaASiWXwDoPukpazenLrnsvU93/F0tXVJlmen
         TisNZD7Ei//jHRXF65ysgG6YHSrZ3bDEP/GPFUfZYwFZ7H9icxcuxkiNqM1W90xiAa/u
         xnPWnzVUEaj+MsUaU8jEsJDigxKbzfTpC9qn51cAG/GK2QIzlCN8n1b1jPKxzRSh7/Hk
         2BBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967118; x=1798571918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vVfqB+OqOOMrQOjc7ocIaMvtUKJoETLE+EG308hvkTc=;
        b=kDWaibQMZlgyvK84WWZm//X4tqkLpwypORGWrH1Fheruu555+yMyEi+yn2+MZhuduk
         la5yLQOUTJIj4lbMvpfEuVNqJsszpSKLwshGZ16LTYwWpXay7vbLM+ZxEwV478ZIJV5q
         fktcHzmZqttkqbkTvlH1ncvphMcQ8hhqkxsH1aEPjg+MtW3HUt6RLemBVox3OnghNcdl
         ZC+pWGoB6FOUF4C+FNR6kK4bHF/gaWPQFXcoEWe6UZwVxrUnLWsjEHXCPKV/vJnzRi9I
         opc4e09pRPwWXRHfTu/3JHiq1j8TG+xSNJBWWp9Rz1IT5vpeJcHsMJgPgbGeBprrxFre
         P/MA==
X-Forwarded-Encrypted: i=1; AL+hErGPPKWQWXcG1g22hTMi43jZhCeGooA9wsjty4XPt4ERMTJBgzBHXkpLuC9QtJomLUYPSiSdtBuJJrDodg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG37cUOh2b6N4uxN74aJAd5t+VdJhQJOz1jsG8poZRuoW1uybRO
	XmifA22czvw8nce0lEP39fBmYENB1Wiej4y4xjM7AuWDL5oqO8OonaLs
X-Gm-Gg: AZFdTZd52FwYEacw6g7NdhLecP3Ha8xBVqzYSjLF0Ofxw87xLF5QKbZR4whWPy5ht67
	IFiL7JYniaFmTbju0eRy1+Aml3W8d8cdi8UyLKFmAo3uSIG6zd64ucRwe9RbZPZ+zT/5wgL6s85
	Ovk9LJcvoSqIwqQeBjDOIvq2UStLEU40x4akHaglQIZAMYicVgBYC8mAF8ryjpbRy8Rcqcb4Jys
	mW44yTgaLJWkYFsFaIJihBg13d8lzdSVOw8+W44JNhTtimFR4RZWaW97H+dGlV5KILsKIaWCoaM
	lzNIXbRPELjLJdsyEdOwcZMSSVfyP0L0ljNWq7aR9czex6VTmAh65Wch/Q+dvO6y0Ukg+/SdenW
	FJStMvwHZbDGMxYVbf2x0NxuWBJ+qc0AqxhD3IoTHASjPHakr/ue2EtzC55ICovbC686vVivrK1
	7N5o6tGfM0/PrcGsUK3QTdfTZuACl+FE/QnyVXLujc8XBscW0otvzlJ3YQ7wAziO0+DL3x9Saic
	5eHGGDHfLtt7j236WDpZ8V7mCNY6Aeh6pLuvJ4p14/TVhsXtCdluXp0S2ezCMRyELsvQwES1RHQ
	4BxZADY58MkwhgeVQHqWs/0f34uvnTsiESkIJ93/DWr+bQe/XlKLF7BKG+irxXmt1gBPyKbUUGE
	/hEyfrdxQSrVzXx2Q3NJQO0kgBPtXjX5ZOdVPMWMHjyWWt6uYV1GdWuGJcxMzAOUANr0zLb2Zgf
	lLrahUYIOoXvP/MhaTBZjI3blo51Z26fYQE+EGdq3YHFesZ7DziHWT
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id 5b1f17b1804b1-4bdcf8bfb46mr59707905e9.14.1797967118334;
        Tue, 22 Dec 2026 11:18:38 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:38 -0800 (PST)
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
Subject: [PATCH v2 3/6] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Tue, 22 Dec 2026 20:17:06 +0100
Message-ID: <20261222191825.1086039-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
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

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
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
2.56.1

