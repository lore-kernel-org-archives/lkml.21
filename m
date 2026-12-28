Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491571;
	b=fQcKYqLpIE1IHhuPhHUFfYt3HP9NaGyNcUE0xRRzk+tvShr7Rnqiw3X0d77IZGcG9oLT
	 e94WFDCSgZX0HRHk0afzWjYdxAUlVO2HwSWxKhdlqF1g/DIbWcBkQIrD87ESKAGgKPalx
	 91yTdNH2IoHdAQFU14Q3X4+tXf24CsPdVsZRuVrGh/rCGHxVBWpKsUAwLQPRblZDglt+u
	 eWQODhys1pz9TfVCTyo0kU8LZCWux5LLqp9mSbXF3gpnVYHukKKm5qI+SbjZ1bnoZ+cEV
	 l+/UrJXcwKbs8DR1I7IWJbl9r2M33+JXPvPefxPnLlp9CjAyK47xSAfPGUAIIYSNzXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qm82tpr1Ou3ZU34+sRh/bWboKoFsY6ZiIf4HtWeBoqY=;
	b=CvdPSYvklBIZhtDwHjobjK3IO5AbFLd1wrs/gdISfXeb3x3oZGMfBNWKJgtecrGvpO70
	 Xr9O4i+tb6FrccDJFwmSFovICYxaLRu4A2Gn/TZoES5GdCI8ZJTKsTueZEmk+12KcyfXd
	 T3u7f9Da3gCsuPY5EfjLC9fnFh5kpJnsyUMdHqPZsoG/D5/vVewmuPbOhqWxWE5iGNOzg
	 icjmwAlCi00uTEmZC6gutQ52d1ViRzy7jYJAHE59/B3yR1c0LEx7svTUOgncWkgm169HO
	 wbeYbjNG0JeVl+14ED2QTZnaPwVi8yUsuoqVre5p+E2b4ufhPUnqtlhILP3QCegzG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+aLUUs8;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA60C606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA60C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+aLUUs8
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso3708836b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491570; x=1799096370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qm82tpr1Ou3ZU34+sRh/bWboKoFsY6ZiIf4HtWeBoqY=;
        b=j+aLUUs8ZQ7PwoYz6P6WSm2u9Bw4sW8yFhqxyBpy5hjI7Ebwm0YP9s0o+P9dAlFUG+
         nNDb9p8zYUPTgqQnzyCxacwJRD65idl0hJLEkW6E7+yvOZLQcgZtgSwQhdHENqYqwnJo
         jAM+5uNxxIzgpDfbdbYF4Coytbl/F0bAldAAmORAzhWwH4VojGRUjD5lw1wP3o8N3CPr
         YFh93jIPu0zxQ11ilPXP6Brw/1QgDN2Vaj8PjqFqKlrVSTws8aJJ3ezzK+AEi/6KwIPz
         CfAW9LGkcKh/8y8eAXve2TgdRe1A/k4E2SV5sBuMsfsalVk8dVsplEJ/GIhwKPlWAL/R
         6ryA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491570; x=1799096370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qm82tpr1Ou3ZU34+sRh/bWboKoFsY6ZiIf4HtWeBoqY=;
        b=GEzVwsMBvlAB69oiupeA3hQ3OIgsnn7rSGTcHESYH8/PVJp5fDVJYOB39/tA36WILy
         eseFs30shlNmXc1QXWSb+ELa+JLczpZ4cqSLpDDCPWzcgaMBTDIrWft8QEEa9IUTFP5I
         eNeGdR9a7oWavvENYLA039kxuSUbH9OpE314zk0AUZkszqegF57Q2yB0/x9fi8/jlLvE
         SpQC5i2aLmYvremEJ+UUFU99T//Nom9edMm2zW4DfGtaa7HMJjLZQxCOpgKyMzNKn7lj
         NomXzTfY6/u0doeEgcJZlLMuCTJYGkR/u51HRYpAckx4wck4eeEI1nV6P67uo2n6zpHg
         W03A==
X-Forwarded-Encrypted: i=1; AL+hErHrQtlQKbaHgLOkULPyHVY2L9vEcrqmDeUnvG3fnwD4WxpzxfQRH/s1cW6IAbpReBcD1fyDV8IvcFQHVrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwf/HJR1h761o7GXrBJ6LiPXS1qsIId/IgOIU0A22z3aPof74C
	AiPlA5kJai/K7aRWhceYryuT6Jgw3UxZOsP1SjzRRuP2JPeVLtO+uG7Y
X-Gm-Gg: AZFdTZcnQbes9PoxxBDUuVv/vE/zQS7VnLqOd8aU3DxOeGODCCYKK/UQ+fEqn9q1Gnr
	uYH7HrIrDtSryTn8YQKJgqmd9iloGatLVMS98aluJu2zBFJYF+7D2hSigat5p30BrkGO1XTemYa
	sogj3pbuDB8rY79AuH5piWe+g52P0rlb5U2uI6Tt0BQEtmgjZ3Trr1whN5hjsG+1UliiyhiEwL8
	mfdJdMHulJSNnBl39gr+dRF6VdwbE9XKgrqkC8WR9SWtwEwuKMK/QZUVrLJjdzviWpHvKvP7Zo0
	SvIy36URvpl0c1mbnGB5Djif6cDeonp75kzo/XOCGnBlk4aC84vAsx0K1RBCZZ953bJJ8ssXgE3
	yaJnT2r88VOH8qvq//AKEn/D5VTq5Vaup2vZ5qJQFtnpNlVVW75vXTOOwKxszAkN1vv4AB8fYfX
	7qVzsAe4/FrQ1Mbuc/PwNXVMXgTSsY8qigSUd4Q59Gt0ohJsxnKxlNbNLLL52erKJ7bMwDGtE2u
	wufSwhvwTV2UUEbLobS5EVVwP0UM+PoGYto3/4k5jwK4NBRg5kF0AlzQMay8DERXQzeFVdFewz4
	nIS4Gqy6GvbNDle1HQ2toevY4AZdabk7RS6VEfssp7W7of15xVVdctxJRdv3nvo3CvJkppQWD8m
	0
X-Received: by 2002:a05:6a00:2307:b0:8e2:bb9c:e932 with SMTP id d2e1a72fcca58-8f274e234c0mr17395389b3a.49.1798491569697;
        Mon, 28 Dec 2026 12:59:29 -0800 (PST)
Received: from fedora ([2409:40e3:4e:ea22:8249:a55f:bfb0:d4cf])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm21346986b3a.35.2026.12.28.12.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:59:29 -0800 (PST)
From: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
To: Mario Limonciello <mario.limonciello@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Perry Yuan <perry.yuan@amd.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>
Subject: [PATCH v2 1/2] cpufreq/amd-pstate: Drop refresh_frequency_limits() from set_boost
Date: Tue, 29 Dec 2026 02:29:04 +0530
Message-ID: <20261228205905.23305-2-farrukh13hasan31@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228205905.23305-1-farrukh13hasan31@gmail.com>
References: <20261203130758.38506-1-farrukh13hasan31@gmail.com>
 <20261228205905.23305-1-farrukh13hasan31@gmail.com>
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

Commit 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request") moved
the boost QoS update into policy_set_boost() after calling ->set_boost().

Because amd_pstate_set_boost() still calls refresh_frequency_limits(),
it evaluates policy limits before policy->boost_freq_req is updated.
Drop the redundant call, matching cppc_cpufreq_set_boost().

Fixes: 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
Signed-off-by: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Link: https://lore.kernel.org/r/20261203130758.38506-2-farrukh13hasan31@gmail.com
---
 drivers/cpufreq/amd-pstate.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index aafafdd..d2d7c11 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -903,17 +903,13 @@ static int amd_pstate_cpu_boost_update(struct cpufreq_policy *policy, bool on)
 static int amd_pstate_set_boost(struct cpufreq_policy *policy, int state)
 {
 	struct amd_cpudata *cpudata = policy->driver_data;
-	int ret;
 
 	if (!cpudata->boost_supported) {
 		pr_err("Boost mode is not supported by this processor or SBIOS\n");
 		return -EOPNOTSUPP;
 	}
 
-	ret = amd_pstate_cpu_boost_update(policy, state);
-	refresh_frequency_limits(policy);
-
-	return ret;
+	return amd_pstate_cpu_boost_update(policy, state);
 }
 
 static int amd_pstate_init_boost_support(struct amd_cpudata *cpudata)
-- 
2.98.0

