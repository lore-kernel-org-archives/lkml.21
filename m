Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057894;
	b=lo0PFhaHEuqDWbfn9DzpUq+C40uFjQMXJmCCJMIHVV828Hckxyj8zFesoX7b24l9ezZN
	 hhAp1uM3XFFiTS8pIhnGeXz46IfBrnLTvRZV3syrhGUGuFWYtyMsNkB0N1Jk9qgyl5jTV
	 rciLuZje9hVIxn13C1lhLGHL5U2Kz27geBByJ66cjn9JAKNnw7EGNb5gFN+O29yaKOAto
	 TF8RSq0y6u+sS/S4WKWV8HdkYliLDyDcoUVVZYENkSTW/jsdDab3hqcoyja5N9EQ2Wbay
	 dTZqXkaSRza70M/BHdPTjrKU+Mq/eAx+1jY/jdM6i0H0B1eqtluYK9Ib8jXJtwtlEpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2YgNWDmqw+4WTdt6Jr278F3YtrIjYvHsAcfC6XZrvXg=;
	b=XQuxrGaiczCNj3kPrm+0EiZXHzsDdtV8lMZ8Hnzxluq8ljbvc6xtSQdZdJ7BvsSp5BT/
	 0suUshei6b0eU/fx5AvyyLtuo9FGofQgQCUnX254mP+U4UUQYx8AiFsQ9QnvtpOkeWQ6T
	 9Cwb+zVpJovXaKNkYYlv9KKVqMuIeDAMf8hA0lJsEBaqMZeeci91v1+hNLJ2vDC3ROZtI
	 oBqm0+Ul3vqgE9G4U9yweRAkydTH9fza0kjhpJfoD9rL3t0p5L4uWKRRtJB1/XLD+k+LL
	 zcsUujtGE6ubMZodgCDAbmp++09dUkBT7ZtZ2BZgUCKj2zB/4apKoElO7MOOwVHesnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBXUaLc9;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7909606A685
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7909606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBXUaLc9
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1361276f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057891; x=1798662691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YgNWDmqw+4WTdt6Jr278F3YtrIjYvHsAcfC6XZrvXg=;
        b=SBXUaLc9+ofujNNsla9Ybe07O0CfQnLrSVvHNFxDcBt9OCStMF0/NZCbCSAzMaLoEO
         lZfk/5wdYdwEQZh8yuDDMnBhXFwM0kpzAJ6MbMmGdK6iu99Tyw6Defxe5l4iStXirD0Q
         9anI98NbWgFGdxbgtGpRAswLo93O3hMATisma0z1h191SmvSefd0BEwwA3bNk8SM6rfl
         wnOCXuEBJjP7ku24XJIn/b4vPV7ODmLinaXRjfpGx/d2k8UHLlcQntTXtD/bRUPrd9Dk
         RYsii6AgDVjiFfSfCMdPhFfjj09lxNvGsXnVyJYFmDzqE8unhYqCzCd8ME19gFexu7YV
         6A/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057891; x=1798662691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2YgNWDmqw+4WTdt6Jr278F3YtrIjYvHsAcfC6XZrvXg=;
        b=rrf+Z9qWOnzSpVbDxhiet3m+E12ISACfbp7dvcVjAaRYG7eOdLw5i00xjldWxv2EBM
         UMbE8Arop8ot7Bpm0hp1qcVm1XaU17diP67BmspdXG5rYa1KsLb7IGIJrvT7L/AG/Nxk
         NCnBtnJ2SbSzQ/iWGc+l3yhwaw4h7pKi8zDpe7JEm6j1Uh70t8rSuLT9plnLpMvQt2+T
         PiNdgG/74NAXP2Ka7PLq3QfEY0eHEBEebzurslIsEP4ideTwvhXw9X8SycbzJ0ZAGmLo
         Y7dEkRa3SLVmHQRHYb16NEvpAb06Ipkcotx+1fEeL2r7Pyj73CzHeWF9G5FQnv6yXSJ4
         Brug==
X-Forwarded-Encrypted: i=1; AL+hErGm8as7bdQy5hYrgTf8mbnq1Cuu5VGvWoWTjMN+8orEW4rGfIOFMxxuk3OBxQN66jVyVmNo18taxgaaWaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMaGqLOLJpK8+IAyoi0R0J9cTGmczrpPTNU4DwhEA7ToY2ddQf
	tBZZXI7w3A0vuN4YvR4xSEyhFPjkBXdSeZDoQuWa8FdQgWdJ9cF7bQk2
X-Gm-Gg: AZFdTZfkS+anwZYSUg1cNRwaMZfuAXrpPCHDM1t/CYKUQ22ElJhh+JwiS6Pz6NlsABv
	vRlGgl2LIHsbb7LaNlWrBFgjFTB4+ns5/IuPotWVod5WmwnMVcYNSdhcuxOyebU4dovfodLP4Rf
	y9xq9UbjchygvRqZ6jlenct7+4qBi5Cf3fBqh+/4k+p0dBaVXZ51J/JK/dM7CdEgMhGm+/7ferb
	EK1CwetQq1rBe/HFpUSFOG1V2i9Hr1pWMyVYHCkrw4O6Z8oSg+2ks3mZpyxBRXYogN/6JyQoALR
	EiHTgp11AUkIOgLAb3qpC/DzBWSeo3qE7iKfxvo2n0O6zYUZ8vlaz+4SRzYPjglNKPIa8ssI7Uc
	TaRywEHI8AiGcr2zwmpNFOeCmkeHmy0EBHTC8vCuuWqTWh1MtWO85TJPd6I21Tfhx4mMWmaBOq8
	mBJySHUBmGYmSw0KZZDuhzTyDGOLSZpCscLWaKvluLOqVFEtLbhooOWkPtXJ5vmNAW8FIK/Z042
	9RF5Yw7fvWC3fBJQPfmf71AKZC5UrZKtJ8ZtkrjbELRjUZWgkkgHMmbwjJCVSbSWfNZJPcdrc7A
	n0oNv80xcaKsF4q7JRzJLVpRdLa0UuelE9bzOPWm5xaM9I+1iiqqqx1X8RhNmAJ71K47ifBaG+i
	n5ihFA0QxOc24Y1Kc34DU/ZXznWT//kV3QBbOP6doH6DSUn0qM9CIy+WoPMxJBUJgNm09vNZdMH
	/TEsHk+v+DxTyNQrV1mYJgGF7+r+4mIBh6tLgUq03Ez+UamDGiuTe//+g4f4Tsnph7DbaIZiqFK
	fEw
X-Received: by 2002:a05:6000:3103:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4effe8b8d6bmr12816683f8f.37.1798057891013;
        Wed, 23 Dec 2026 12:31:31 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:30 -0800 (PST)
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
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v3 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Wed, 23 Dec 2026 21:29:54 +0100
Message-ID: <20261223203117.1652562-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

