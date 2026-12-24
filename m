Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130771;
	b=5INvb+ZCZZ9D1ru8p0M1F9Zdg9gSi9iNujnRi4AFL73kFRywRiaCjU2EbaiVIG0hfWnL
	 VxNT5WAsCTWJ2Z4iAFqzZnY0+jXkslkTVwldSRra0cRH5JePKP5ljb6MsMZodIDL3PueG
	 +OWH4bPa0PRIPYyHFgJqy0QerSysX5M+y4er2N0/htYMPuPiPD412eI69HacXJfdUUgTF
	 iVkbUPER6AMrVm1ydfBHjiABBaTT0S/Ukqgu6yZAnsViB7pr3toVC3kAUq+BicrsI759J
	 Ts9ZKCwoGIxj4+cuJUO/UTKciXPz7eVzueeib+F+7jhGj6cAFSed2JdEa8Rj9klXISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qhK0ysgpQvjhfB0Yygm8QuQg5R1OZhNokCJDLz7Ahog=;
	b=4oy0fFbZStG1OrY4jblMCxmu4gIAszkb7+N4t7C/Kln/lK7IUZje8ytp5qewf8hKy28y
	 FR46AAg2Rhg8PE/J8WVkj+t/vXr7BXi1KqXgQTZBfwTkNZZhjdkkuAIBxCi+zBEDHYt4A
	 QFpGEv87Fwf2lwvK7EWh0UxyYI454rhokdmbUxM+FwNKO1J282hP1ThiLOw7mbEaSA7NK
	 9rsnAe05nXPfmWCHWkZsjoF7NkW+OADnDLXMQJtOIhgSHA+7zytxu14OaddLmWnVwem9g
	 0PSYHIo9Lkots43n78pdl5q/T2yj14QIbpP9H/UHaZsX+StAjGuwg7B0Dp4TqGsYaoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fB1KT7j;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C381D606A33F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C381D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fB1KT7j
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso29088895e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130769; x=1798735569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhK0ysgpQvjhfB0Yygm8QuQg5R1OZhNokCJDLz7Ahog=;
        b=0fB1KT7jV12zNg2aIX/8ydV+s6EEPqicy/vKYoFiWGvcY6iP/GsFhoOymP0DuAp8jw
         BOxgktSC+T/ZPgFqDLPbsKl755Z3E+2dR3iNSUAxBsCeVBmqzeNODooX2pexHUdgUcep
         fI/Kz3Wr8HtK9aElFP7i79OxbaCkU+7IojT/bhGj6qAzDCPzijwLaINxOzUNVam2eO/V
         7BVu60rebWrTHclmy/PUdJXH1mLwuJP6WjwIGaEvuHZx1bWrJ4xebz6QoixS76BHcerj
         Svu09cuN9kwNh/QuoVVa4I2LfmFK+h0kfgB54Xj/aMJtdcDiZez8M2ld1GJqUB8Zq4BK
         NPFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130769; x=1798735569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qhK0ysgpQvjhfB0Yygm8QuQg5R1OZhNokCJDLz7Ahog=;
        b=sHzPY6g+OEkkbJOX9NzCtB38kPZ1dzfz1w6QPIc1pni1Fr3rciR2VwfODMfyUU+9YP
         CPfhP5u34qFQHNSU5igR0XhZzOn8eqHzJHcBFtakQ4eQj7Aw2zX9VG39YbhObC2i01ZA
         GKORxCrzz460kew75OXIvrhMvJU+qq4TTGIROIEh3sgHxKZIC3NTwZHF3Q2GzOUHVGit
         RYOEwT3ksAZJLz7k/tPR4PNsdxZ8kT4juCAVdb2g/hLB0/UXuhk7G+Rlhs60W38K+zPt
         9xGYXSBYHn7nSwHbOTYZrHpOV0EIBU6Yi3muwh/KRT2Els8eSdJLLMkDJASDmd5yUes/
         L9KA==
X-Forwarded-Encrypted: i=1; AL+hErEHd3xxENLc6CI/SQ/lWZQuh7hi17zjuUGUc+oA1ZZd965YIA/68Wvf+LhATYwbEiPWgDzJNRonTGFnqlw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu7XAWRNayiYstz+gAUjPfvD7WXSCdx2gSfTl6VU3sf+bEH/dD
	0BGCg+CeNMMnQWbLL5MUeiiuXecRpibhJ6V+CEjFNJg0dH2sTBJUCzqX
X-Gm-Gg: AZFdTZc1Htl4Tw2PgDplZa+eD77U1k6hpt7IG6SPyI9ZmyLGfzKNV8DkGHoEHCsfnvq
	20tBZs4GsyEMGL1tMplYfpciGnNqJpy3UD7ubtlxQJ0KyJfh9+Oc4UWg197mBAVPCz08bHtkyOx
	F60brtGplMnKWNtrdpJb9LAfWBPCm5HDM3pPYOlom7cKAgIutc9DhEpnYvNCOIbGv4td4+r/8Aq
	YVSZr/Dq8BfExMNMiuoJnMwIrR/us8GTV/lBtK3nMzSzzKZIuumNLa/X0EXlD2KeOHXwbaEQAyq
	aVLQauPVrJWZsQMkTyDBtzhhgBPxTIPtWBejwjQcSng07ILOImg0icZmTqNppVGDuMJwJ4Xulfk
	EdwIB8ebbDV1QziueKFZrTq0Gccj4+uM9QPZZESVYxnBoVnwGVsLPO3RemiP72K6SjgezSEB7P7
	GYtnUTO7IMefPj6areYbEuYpXveAoYyMwdi79d342E/JfNyPHS9jcVWW9/yZ8+v60CjTR2DyGOp
	wmpKpYfXaod4hAaU7kQ6EyiiN64f5ls3qkc5bolt+HZP2Y8ECT4n7VRrNNBrOVvWWaJZdLUVldK
	7OnC6SMoYABqhzxjdUeTJ+Y4i/6i0cPr6fnf6w9zMBSXpjIbqjZ4K2qsX4EiOFeLbp/BuW533EF
	khTvv6smt+ENRdbNb5VSRwX/yQQBgPEOA2dOItkvv3GZNIMUyUQJDVWA2p+XY4jCrwOTVpPKWUC
	bO2asvbZdgyBAxeHIJR8epLJ0vdZi4jVlpInc7OQ5t8dQD6bDv6kCSE4ubml3/Y/NiEYMXpmW9h
	dJt
X-Received: by 2002:a05:600c:1d83:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdcf8c0766mr165155055e9.13.1798130769164;
        Thu, 24 Dec 2026 08:46:09 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:08 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v4 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Thu, 24 Dec 2026 17:44:34 +0100
Message-ID: <20261224164554.970498-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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
Changes in v4
- No changes.

Changes in v3
- Pick up Viresh Kumar's Acked-by.

Changes in v2
- No changes.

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
2.56.1

