Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506112;
	b=3Xm8t3Gi/8xq3aoIxELfdpyJh0JfyUGL1cB0BdFmsLBuCJwyCGum4zBiCp7TW5wDZ1jO
	 83ogQ2uFgRSNTI+bvQ0RFDC4cu/keimX2TqoHzy8l36RY+0lYr3z/dB6oZdJnQ/Eh5QwM
	 +rbRu9dtCEw5xcQIgLGMSIGUtFDTq8XTlngP7T7nt56tEe7H7ZtkwN1iuhi25ZQtGQi0o
	 2yWtPNQGjvbymL1En2b+T2fXdAsIwOWOTJGykuhZ+N0uFU5+f9VVIUkOMVbVV+TEyLY2M
	 nytK0gMaiA4FO8c8B4SLg6mN4JwHc7ZY6cs5JBKCl9azYTQzZzdgmeN2X2zFGCOg/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
	b=zV6uz4gl4ssQUcYjOOpYmUe0m1KRndLxNz2YD1FMxQqLi2IJWNiEPfF7h4dUF9obB5mL
	 4EySZkXpLMAxdWCsyFOVDKylyp/mLt/17TqHM0vkM8HvaZyIflWQKB2BntdSfXw7IJ5kn
	 MSHl9AcPcu3JgVjY+z6krU2+S6wCh/tF+3zm0/Xbp+0FXOaOKLD4k/K2gJ2ULp2DEW/iG
	 WxnXcdlpunoX8oVgR/79br9kF7CEJXwEcFjSjsTke6uQEXeQQlPb9pbyYhPgt4IfBYBVG
	 hNC4+/HnGKlNVJETxHQFSltNls8jYj+//lSmkbVusHOhnHpFajJ7JYNPINFZc3ZPihg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLylAvTq;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C2F60A2638
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C2F60A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLylAvTq
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-73d0b393271so3263763eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506111; x=1799110911; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
        b=FLylAvTqbly81NiQLrXb77F2g344hoJQW1fBuMazUm049oA6+7hiHQa33LZ+tAgWSB
         5MhWaOVTpk+tmbThgyTMICgDa3eWnJhtPfUYJpIZYjRuWx/dT1s2jbbN0e0Myq+Chrs7
         dNuvZdlDIqM01zX88GtqpXCTE8NMa6zuFmuEeisee2oo6XHF8avPHoKvz/kPsHFJk6LB
         jS0oKxu3eYEvZC3A/D3Xc56zYe/jvgitIyffufOgYv042NINhKdIyeSCvEmpRwUHwx5f
         D3SjuqHSMButOWUvzAygT/b7Lo9rqBMl0C0MIsd5bSSaq28l09x8dMr259NcrsUAsgRd
         ZypQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506111; x=1799110911;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kxFk8sQMWcyZdRapplCCIOcCTzrbp6PDgtW/KtUJXOA=;
        b=VCKX/z/e2/wV6pCNR5eWwlwamYPf1xyZFr/PoYRQOcrB7rSk9ljOzRi7JEj+OtQnUB
         HLyI/NtchQw62ONwgifJjRiDbTRS1f6WsJiyXWf3zHbhO8vJpbtaetljtN8yOmtrsyLQ
         i5bH87+OSGkIdH2rPfbRyAd+LHosYmsbVmCiqY3Kdpw+bQPNEf+brhcFVuGUrJzgU+Td
         HbTX3SJSYfx2bkLHfJ67aDIvCe4fae+DYU7qhaVx/TCXJmB4GfihrqqnmO0kWDAWVsmA
         Xg2afAY9Pv3ZN6kNkimQ9+/ROFz/fvjyzOisWG3uVsuPmDqzqPPKa49+k+vFWycRBAs1
         NeeQ==
X-Forwarded-Encrypted: i=1; AL+hErGCYfMODI1ADZ4Ox2RLdlZKBxkU/q1osIGQOwH4S3gGHQTzb9UCKBJnL8WF9ePtCAAAWMtabHrA7zRbQaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG9QfA5pdSVHqAr3RrhZu22/SGfvDWJnUk81rN/b/gJFF/tJsM
	9rbrulfMtGonEC/QUENfJToQxv8Csjj/SH1ZC9KFjKJd6IwHqaiB6yoy
X-Gm-Gg: AZFdTZf44cxbgGC9omvx3zwoOuaNkYXcQwMo2ofi21zw/0jaDdkezeQbIx32h6brqMO
	LXAH9SeCQVUlJaoByyVJBvnwPls5kqrVw2VsEjSaghLjAEVqY/5qpJM0tvQFqVRqqhR1GhOQ9+E
	P8mIpNwHeX0mRCUF2DkLpMu83O3qUU6C3BiOHEyWxZ43klfL8Rpmad0vnNmyw8em/2KT+xjhWHb
	9kl2E1QNrw0YZ+hXEZVZYeF6oOyy/PfaFUyC75h4OjQt+kDpIS5qI2O/NGOrez++zj7do6uTRtU
	c/53To91os/lkllaNeOgLVtHInXzJWV6FGJNLCe8b4oopUE5WtPIRTzUX7cZ3FUmgWRqLEKh6X+
	EtLL6O/Pt3B13sl/KZBaztz+LoFMYGwGSDaDamDbl8WJemy/AY8qAvcHAYnWsQFBxIz34nZ8MFI
	WAlaIiYAGpUF5t4YReFeI5tjXbfeJ/8w+actdsr5kC4qnitji1Wba03k/WHPm67a9bClov20fTn
	onE+i3HY3vTS/6Omgd9dIwFMRm/zgEPc2uhqVtHmDjKigTgdMQf58wjZaQ6Fu0LtZ6AXL41nb1C
	9hGQmz+Ncxm+/PR7TiLP09QioriurUFMcc5oy3qX1G7fcy38zE/U1ERysn4UfH/LluYSEOdkQ+y
	64n+9/do7ZY7mx/cvhxfj/F2pkpU9fRRi9Aa2xvqtXXMP53tX8fT3/OmqjSwDHM2Vtnhm4jNjZp
	MYZmzQ0TXjDoC6cBdHRw5jW1d2sm4BJDAT48BH2rSIThz2vPJJw4MlFkCLvOW2SF4JxRsv40NoK
	SJi
X-Received: by 2002:a05:6820:708c:10b0:71c:58fc:2aa9 with SMTP id 006d021491bc7-73ac75e3c6cmr11491851eaf.73.1798506111032;
        Mon, 28 Dec 2026 17:01:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:21 -0700
Subject: [PATCH v6 14/25] memory: tegra: Restore Tegra20 EMC timings only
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-14-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

