Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678460;
	b=UM356hQ0281SjxicI4Q3UAhvX2eb69dhN/yi7+JNOQHvc0zUmvgjcxnudHgnMQ4gfFwQ
	 chJLBRsbY2WUQa+XwSeBye7z3ZziwRp4c2DFkOaUpMfwIk8K7jH/vyFeUXLdsjtrsWsn2
	 +8hJL6vzBBEu5lxZJNsdg9LVgcIxBjBF2HvM+cRAkDFBBaHq14A8JKRgi/ve8u158n6AI
	 f+k7LFshMIcpUEPpuRH0liBeobmS88X9a047aAzjVRDln7+yy3+W5c/F1Pv2hj8UwjoGp
	 /6vbXg/OGxD8N9yLvqGFIDcYxZTkm29W9pu1mNdMYY1Y41JRYkWLYpgq5+K0JbDFUKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
	b=PYqSIVs8dV1LVhoquZeDq7e6QpDsrfsH4K0IapkU7Gl/b9ccMa8Uh9pX2OV5c8jSW8jZ
	 PDenZHx/VvmI2OeTZCmjlaWMnxedKaIMNXUfhWdC7XDgLT+QN+Ed989zCpvaGQpkfTVDN
	 S1bitZrvA9jedoNGGVejLypaV07bqtaDmWVyCL7awxozEDuepKiKHmwoxaYVAaVxiSlMN
	 MMfDd227omE/FXt0d9hSPkdN0mSPdcWMTy4RScaRPbiO3V5RxM6V8YnqjchMeV8Pdwz5S
	 qx5+EpJwdnL3pK6lTuN7ekBFQLNFcUvvcOc2nspboFtz6cHPJzR92cZE448nm4mUZlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZvie4ta;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FB660A2628
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FB660A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZvie4ta
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-582f41d47d0so4400767b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678459; x=1799283259; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
        b=wZvie4taUOw8taviH/0+vm8UXV/jK/0If4e42eEJBdAVXQdibZ6rFP8svqdQHHWWbh
         CAilXpBkOQL3srFG+Ebr7NUk6kDfHBrAceNR3PHg7kbEEaTsFrlN0YQlkM9W1sK+LMyx
         3NBKjRT/5QFgz5U5T67Y/i4Pyby+U2ggwp7cE+WZ2ubJOq342cxWHrptt7YTFDjvFlPg
         X7DbLZmEPrT+0NUxvqIFUQKzQrKUiCVlNAkLNDJFO+VW7xMHqJ97XQ5vz6dlPlS4gMfG
         DLOxT8eEjAIRoHtc8dYJOW2gf08ljizxhgl85DPwrOWHX70ydKZ1pLEXjrtWgMkZ7aGP
         qdQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678459; x=1799283259;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
        b=2KBVIwSHt/SkRTsZUZIgyxJYrECdQPn1Y3FYmu8SFiJBx6ZzyIalxdT9s5AW+H2UXh
         fFPMEBWxd9fTkaR8fx8R8O7dR7sbQmX7nJh5rAxTUvDhXoquLu4x12q0hlDwSM+v0wcR
         4ICFixFA8Vl22r7XLsRtorGc0sWfnjrJPvMYc73VBype/FMTHPbz8IJzfwARjhm2SFxQ
         QqYyn+jjno3uUSQecVK/lkKlLKkeEvWJboKysbhrcI5CFPxb5lgDx9uFSNZGer/1kjaY
         eA0WHQ+iqhUPPQMy0sg08z4/aUhYszYKrmzqyq1HI+7MYoJUBhXY9A6dN4NJ6WXTzk22
         1xtA==
X-Forwarded-Encrypted: i=1; AL+hErEa6at+bdSk6znfhRiJqygVj8k56Z465gEYWSAZ9AuryDNRgMUD61nx1yoKYXoICFzB6fFg4XcNRxQhESg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY+i7VoMiuUPVhhCb2gn/HfEjA5unyMcPc85hK0/i/PYUZLejn
	0FGz5lxceGvnHAwpFsZ2wM9zkbjO0ULE78cbtY47PzVGCfwJPD6YDUPM
X-Gm-Gg: AZFdTZel9s41TMmS8MjUAPTLcPlTY8bBInJzdKR654FT9/9Kmpqv8vq/pGVL4RDXMDd
	OUXFMpfxiXM8TJpY8KYV3rBHIaS2JEuitdp0AdNSrXfUqUTAHCTf8733wksHHU9lwBsfb8Opir9
	rjmfn+/OqUdDqhqxqkWlIzgt6gnNrFlRAoAmQ1VfHZ03+UahQ+JCV/X/ZMTie0d28nuCC4ziyRK
	p+1McXgBmE4xXC9zydG65UbwuqKPU7oC1R12Klioe94SijCRPfwTpOn6jXJvhdcHH1u8MfafwQP
	Ud9MrK9gYOrEykWnA/2IncaTUwGo+TZqx55MeTffoSZYpeid1BFMOxKGRMfvRiHBJ+ZvkoKZ0Vr
	Sw+bTU7gVZSde91oLK/RIDAUEHxRa1VTR9BUYfIhKbpuNSTwuyjWViXUPbDUhXB+pVj3VePLlsS
	NiNsnFRThcd3ZFpt3ebGrZVc/H2mbTqpLQdWhd++a1UIGNfhznDgTh9AoaVl2H/59cUJllhlQfK
	2+nleS+5mzBVb1syC+AwcQsBGkS9NTMQe40owcb83UNrnKSh6eOGqOQh6OQHauTG1g1uQ3RQYB3
	dLXH/58dLX4I4eOYLxnUdK6QV/JDmn2H3LLb4rLgzDmfQPmGIdCfQL08N2eta0375xFOn/Vx9vX
	eGTsqpq14bNVbEYov/f/upnq4mGoRDqNOC9OxteDKLkHxuweejqxmE3wUjEbl3lqIPFwMDx2jFn
	1x3e6Drt/l99Vl/g2mDd4TB1+NqXKG+7cDu9JCEafUq+iDp9fKXTq22osOxbbnc3sAxmpwD2VIh
	0c=
X-Received: by 2002:a05:6808:c122:b0:580:3236:674c with SMTP id 5614622812f47-589a2d380f0mr22211080b6e.25.1798678459409;
        Wed, 30 Dec 2026 16:54:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:41 -0700
Subject: [PATCH v7 14/25] memory: tegra: Restore Tegra20 EMC timings only
 after preparation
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-14-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If an earlier clock notifier vetoes a rate change, or if the EMC has
no timing for the proposed rate, the Tegra20 EMC can rewrite its shadow
registers and force a timing update even though it staged nothing.

ABORT starts at the head of the notifier chain. Reserve the guard
before programming the shadow registers and release it on a failed
lookup. Restore the old timings only for a matching preparation.

Keep waiting for the EMC handshake on POST. The timing helpers already
log failures, so let other notifiers finish even on a lookup error
during rollback or a handshake timeout.

Fixes: 96e5da7c8424 ("memory: tegra: Introduce Tegra20 EMC driver")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-tegra@vger.kernel.org
---
 drivers/memory/tegra/tegra20-emc.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/memory/tegra/tegra20-emc.c b/drivers/memory/tegra/tegra20-emc.c
index 5a6af74d5384..39e395150e43 100644
--- a/drivers/memory/tegra/tegra20-emc.c
+++ b/drivers/memory/tegra/tegra20-emc.c
@@ -188,6 +188,7 @@ struct tegra_emc {
 	struct tegra_mc *mc;
 	struct icc_provider provider;
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
 	struct clk *clk;
 	void __iomem *regs;
 	unsigned int dram_bus_width;
@@ -312,26 +313,32 @@ static int tegra20_emc_clk_change_notify(struct notifier_block *nb,
 
 	switch (msg) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&emc->clk_guard, cnd))
+			return NOTIFY_BAD;
+
 		err = emc_prepare_timing_change(emc, cnd->new_rate);
-		break;
+		if (err)
+			clk_notifier_complete(&emc->clk_guard, cnd);
+		return notifier_from_errno(err);
 
 	case ABORT_RATE_CHANGE:
-		err = emc_prepare_timing_change(emc, cnd->old_rate);
-		if (err)
-			break;
+		if (!clk_notifier_complete(&emc->clk_guard, cnd))
+			return NOTIFY_DONE;
 
-		err = emc_complete_timing_change(emc, true);
+		if (!emc_prepare_timing_change(emc, cnd->old_rate))
+			emc_complete_timing_change(emc, true);
 		break;
 
 	case POST_RATE_CHANGE:
-		err = emc_complete_timing_change(emc, false);
+		clk_notifier_complete(&emc->clk_guard, cnd);
+		emc_complete_timing_change(emc, false);
 		break;
 
 	default:
 		return NOTIFY_DONE;
 	}
 
-	return notifier_from_errno(err);
+	return NOTIFY_OK;
 }
 
 static int load_one_timing_from_dt(struct tegra_emc *emc,

-- 
2.53.0

