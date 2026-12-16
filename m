Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383571;
	b=nglbdHb4TSo2EJtAkihzG8Rtpa5gmYkzCED5tgpjnwg79RoQIv7S00zUlZwUH+rS00Wy
	 jaOON0SKjRcqSvrokrgmNFxFWWwH1APQ6s2TAq+Dlke0UGvjb/S8g+8Gjp3Vzog/G7G+D
	 5wc/AzdVQP7X5U9HOST21SmhEWqHD8Mm+CkEF+ZcySVByqnEBDixeykl4UHCZgoxOsI7S
	 jRBWSGjbIZgn03CW+55FAJIfTZW/Vt/0smBv5aSmXMiBzLAlx4WYmR9K7KmDtZvYVqYE+
	 VtaK6sQfP7NgodOjG7B4kVDo3wugiA9yh0zDENmO9naycpvLF0qoNH7oww3xYVNoGjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
	b=psUeyjkxjYq6T3SMXBdIuERMMPpY8iN25NRw+ttzsh0W4riUaP4ebm4bIbY6ixkiLy4f
	 4zdyvPoIgqS/WKmzyz33SElxFcba4ZWkqWykRbEJYgUz/N8fI4k08gvriFrMNmOWYPqTi
	 7VnB+h4xqIDweUCBKR1Yt9B3NAC5JnAxz4vjUo29tbUyEUwVX01+1iwVSlOZXZrcHJfiM
	 tiI3i220ba8xMu/3oKrIrHBxOq+rMfLMyypz7jGiQX5IklTQjBOZIcIu/Hy+dmcy0XO9Y
	 Hyjxg+geo55UTsmoxldQz1WtmVf0clyvHFmWqWzSTGvn5kQeS7phfvh0Ec5/BoGEf5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tH2IeMAH;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827E3606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827E3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tH2IeMAH
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71b47eede22so1125254eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383569; x=1797988369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=tH2IeMAH3fGRlUH/nb1DeJI0SR7WNAjvve3N6Mi2nHhiMGtaokLZZvLSPGEx97cEDE
         s9mYmSlJUCfgRGMSX2ZwDBT8H/x5eG+QKbJSaH99hp+RVdTJLRUn4HkSbkCi1c2YMRsJ
         OYx9KLXi/+oQ1jSuiORlyi6ILabbeRMQmStrlRYOK7N5m4MdgN29qcvtKto+fKJnXkvn
         BwDh8ja70JnfXPk3w/+P0RKAg0jlcKXlSYED44SA1J7XMFi2QZbIBzRmYBpRZ51hKvav
         YheafQF0dPlD6SfIPhOBRfyVLdNiJw/USJVjiYCmPdB4eMEdKmGUW0rLQFw3GSi8cbgB
         Cxvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383569; x=1797988369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=A8eYFvCwJKCUz9onJqLzrw5CEiO6LhRDWTM+zKZ8KklNF2OJCxCgSIWNoMXvCwvtP8
         crJ7jobhV/2cx9xVs6CcyT9A7FWgHgeYe1AcUmAFK0DVfB3qM63QgDmlaNFR1C48VKQo
         iPOr8xgnkZ6rfRkqW53amdaOf32mRWJ69DJK0xSYSj5r/o+BqxHOKEJcU8UYVweFWSTR
         8zaMkQSV4mG+AqgXMNHI+LiTLRjPK8sIOrrzEdiOJSg939ke9tqXPmjPs3449et4ExS0
         FjfdpNEk4nCRfv5B8WFNkFRy823pjxDuQkknPYV3SF6OLdlUQTDTB5z3op7i9Nhgfn7d
         wAXA==
X-Forwarded-Encrypted: i=1; AL+hErFURZrwhSA/dFMtv0NPfn+fMPEuJEkPC5vFucEKUANAREvmcAHrAhr+7ShFhz/96kvdz9Bk0O0r1lHXP58=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAKUQbibQr74XeFUYq8jwBwiVYpiQOceMKo8Oxyg3iI6LNQgBf
	cRUTP6iZ/5LNIjGdVRLGt+cLqm99ZpN0cnPDXoICfMWcHNd0IFhb6nqO
X-Gm-Gg: AZFdTZfZNHrcuIcbT0fP5y+bkbCxTFX94NNEAw+jPPtRDbo4D5pBv98iUmzSBS7ahav
	VPl+KCp0EU4XA9il2FCnUYtML9OgT0C5kCX1dzsy/LSwXTu/Co4yu+Q7NGrxafsTitrMJg4z/HZ
	Z+WAkXyQbUxbvc2CVxiMD1QrWjiVFb5BWfJmXPQKTkCoGb4U71OaYGEA2UepKpUP7UmOJ9fWV4K
	Ai/mr3LzDziyxrkH3hqGcGabyDX3JRIsUe0aV9PkxVeOfTWJm19wvqBHKVAVuVhTs0xqQdBD9oT
	uXPXClN08MUOw5OA2kbPdiHPnNKhmO39EwaU+to3WtMG+UgkqQApdFHFt8hCauSayJpe/T8AGv+
	qbS+0fbxDZQ6jREXnjflwXWNWuClE/YVwWiOz0cNJw9c4wbCIa/4c/+B0SR5e28ACjRoQ0QUdEK
	H7qiH4/NVfMHSMneS4v8qd/VQyVOKm/c0G1Nz8HzsQOVtEjPnb4gooLdTQQeF7mD+ggsAgNBni2
	ZpW7FbRV70vmrSyneOjjUQOGLIsitcujV5bzMH0a7ViC4MMQPL5wwija+qgvctxKWxhAjkCIFsI
	Zuz5CbdG9EZdHXJA7vlnTRuZYEeZYPVCsAqZooDgrnGohmoVQQFYMkzJA8gdPk/BYL0Rmq5382o
	X+Rb0+H0McIgedZjfSVWm3+YVqY70MmabkksHkwDHJT1CHjpwWe+ZZNvdPpZ5sdFSOu4vWmZiBE
	1F+n6UldulXaPTiC7d6J90EDfnCkeZpazyQ38rv6lL/4wCBauctominxEY5Sq7J9bAw5Kloerjg
	LGV+Ahos6qqOw4BjaReB9K7
X-Received: by 2002:a05:6820:1693:b0:71a:17b:11e0 with SMTP id 006d021491bc7-71ff3e0fc1fmr544799eaf.42.1797383569348;
        Tue, 15 Dec 2026 17:12:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:23 -0700
Subject: [PATCH v4 12/20] memory: tegra: Restore Tegra20 EMC timings only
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-12-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Peter De Schrijver <pdeschrijver@nvidia.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

