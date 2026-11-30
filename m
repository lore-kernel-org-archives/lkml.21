Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019221;
	b=jitc/zMByQckWubC80I5JivcWdF8tniRnboEyQRnYZRjzdcUskLYe97B3eddvnBvVWJ5
	 GT/YK8ei7KHiGtcppc2bqpzUiN+dXSbNvzdoRRtkLbfP+skEM3/KS6yDqKIQgZjuVbdFW
	 yAuFu/qt8sF+DuOc/b524ruvWcMbyUjE4f9uDO+hMt0q0fkEPSRAnTmcXC/JxIyMlJbMc
	 jtsv/fgAyhf2/fwpPHzSyR26jegZMBbhmgHSYmKPl4DzwTBybKrBxfj/LiQyNJMvZMCBR
	 nvYU1vtlt+A6ysmP9mlhm7TgGd+xa8lrLiu28JeYUAuzWgH3FQJh1wlI1mWypVGtNgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bsm/Jiu0mJAjcsxImOCE1OUUGzn/bJctn4Yvzo9Pzs0=;
	b=etjZzrVrPMDCVW/XZGGouD1zZTQQWH/EfXu5FXFqzC33OI7hAuQxoSxXLPSIBDsatPaW
	 3jOCn3YZW0RKeW6CXLVkEtbkfnrfZUJg19oXUDY2iwnDfOob8kNOPM87jHUznnPVsk1uK
	 fcy11AzPlMM+GWfSoGIpp+HLTcE43h5G8kGeD48mHTATpFxszwpdDi+Q8TAn3/dfLAgeO
	 8ikNwFrEjceNvpQHCWyTm5DfxnNN2QvI931mRbAaK5PEI9uO8EhS2Gded6ZnDbA2pB9TK
	 DIkGFH89tVKHEf8TKjO4/BlcU0a4wIB1lCKDLG2AwfPMpDyWVHDFVAxGE15nGyCC5qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asrkqIee;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3BE606A335
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB3BE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asrkqIee
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so875423a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019220; x=1796624020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bsm/Jiu0mJAjcsxImOCE1OUUGzn/bJctn4Yvzo9Pzs0=;
        b=asrkqIeecZ2t95insIg4qgpB9gBOPakM7WwnGYgWrHcG4XmjQnjzrXwNQuqIfJ5g3S
         oUCtr1HSQ3Y3Z5ZPdkfzzAiMsOYWfQ2iLYBXW/80rsG0bCtUiBH/VbB5p2qMjkIZc7wp
         qMlv/nWk8mfg0DPxlvQZswSXts3eVyQloijST/zic0u5vjOFYO7uAUvr18ccyUbVG4MI
         ZTrJmaDLno889FYJx6nqRgqeRMDB7SM0uCcRsyh0B+doG4bgd2gAw7dcUazZXhoP9qAG
         tt6S1tUTXtV7Udt7IFEtRO0HDEZcHn1J81+1BBzzzzj92ZPTALA+OyCUXs/vZpylSryN
         scNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019220; x=1796624020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bsm/Jiu0mJAjcsxImOCE1OUUGzn/bJctn4Yvzo9Pzs0=;
        b=O3+ZwZCjXeIuvY+XrNMsn1opsNMuJBq+2i5VDgjLOVAWVHZAvBzO5YkDlYLI8Kmhyj
         SMHhYtl3GeB6PTo8qbsHs23X1+HG0+1uN27oCtOPwUgIXlK3VVu2pIddOKpcDw7Yr8+3
         kvfD9/ul4bCpHOC1DveBMKtkV8ZknSW8Chfh1HnnElTwGKczbWaID6Ci6QrfV6K7En2Q
         lHdal4NItvguwHMXzLqhQLbR0OXVr6DwB4YOsSeGjU6XtBPfpN3BdJX6VITpau7IrjGZ
         gcXcRfiooA3dKnYEu8mvNOT0DT2Q1waDyMw/kdYwX1B8r/wWMNlyfPIMwBQklra/LT7Y
         pzeg==
X-Forwarded-Encrypted: i=1; AL+hErFO/fniGkd+UEVb4oLEcY7QNmRqWZDWuTnC2AUxEGqiui3H6fBbafzntZxgwGtSMOKWr5rdjXIW9RiA1NM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HVmgr+jutg7wKA5simZtChiBHlMRPK8hvGMYJVB6Ph9wTcdVK
	vlNYZePq3pm59LcHzInYOH1u6MTIfP8lbtWWpryapZkQHATpdndAwWiw
X-Gm-Gg: AZFdTZcN9H45RDqH/UzWqVZo3wR3y42prazpgVieDg7oQ1PuFXdMZaECE7naWekn3Pe
	DZsvl5zGB1jP2rAkiy8jUJ4dIQH86wyLv5sE1VLlUlTqD6XbT4Mg3EVv11RzsaNkX4yYkWsfCGb
	dHpHr+asvq47lTl9a/0qKohv6ubQNTkolgI+DsG6WPF9wA1sS/3kUuJZuXnM8xEENujqsTci342
	VSL2muxgvyvucjBH/kOu2NhMsopI9E2An7ltw6iaScXaYL4bEQPnoIOzVPpsHsaDEIa/zoEMt9H
	M6WwdBvgW48ZzK4GCt+DrCSGBsIfHFUC9u61873iQyxblOMjJv4a2bka7QLEML0Z7Fd6vFPxjnc
	WvAv+f5d3RS6m+bWWT3MfSu2KYneK4VP8KBgUPSt8RAcZAmMDSt+NCbon99LcnP0F+zXbIiFnnr
	7HWHgR7Q/U4qdYnl8N8K56J7veSz9ovIwrQ8GgtWVjhc9Q/KT5GAjbNMbvFP404gx0unYTvkgP4
	LvBQs4+TIFuAUDpZ4lbXogMlwlvP6AfKXYt9ERIX5dD+IbMibT7aw94HdQk1Xsz361tuvTMHA4Z
	Xmdd9p7YKwFnAXojFisihfStyKxZAR1qug==
X-Received: by 2002:a17:90b:50:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b41c7b6044mr32993716a91.2.1796019220271;
        Sun, 29 Nov 2026 22:13:40 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b704cfesm19935389a91.1.2026.11.29.22.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:13:39 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: robh@kernel.org,
	leo.yan@arm.com,
	james.clark@linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v2 1/2] perf: arm_spe: Validate the inverse event filter against PMSNEVFR_EL1
Date: Mon, 30 Nov 2026 14:13:30 +0800
Message-Id: <20261130061331.90095-2-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130061331.90095-1-leeonion.muyu@gmail.com>
References: <20261130061331.90095-1-leeonion.muyu@gmail.com>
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

config3 is validated against the mask probed from PMSEVFR_EL1, even
though it is written verbatim to PMSNEVFR_EL1. Implementations are
expected to use the same bit positions for the two registers, but the
borrowed mask also lets an invalid config pass the early check when
FEAT_INV_FILT_EVT is absent, deferring the error to the later
PMSFCR_EL1.FnE feature check.

Probe the supported filter bits of PMSNEVFR_EL1 separately and
validate config3 against its own mask. Keep a full mask when the
feature is not implemented so that any attempt to use the inverse
event filter is rejected at the earliest opportunity.

Fixes: 8d9190f00a975 ("perf: arm_spe: Add support for SPEv1.2 inverted event filtering")
Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/perf/arm_spe_pmu.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
index 707778c67dab..0b1a088bb7c7 100644
--- a/drivers/perf/arm_spe_pmu.c
+++ b/drivers/perf/arm_spe_pmu.c
@@ -92,6 +92,7 @@ struct arm_spe_pmu {
 	u64					features;
 
 	u64					pmsevfr_res0;
+	u64					pmsnevfr_res0;
 	u16					max_record_sz;
 	u16					align;
 	struct perf_output_handle __percpu	*handle;
@@ -818,7 +819,7 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
 	if (arm_spe_event_to_pmsevfr(event) & spe_pmu->pmsevfr_res0)
 		return -EOPNOTSUPP;
 
-	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsevfr_res0)
+	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsnevfr_res0)
 		return -EOPNOTSUPP;
 
 	if (arm_spe_event_to_pmsdsfr(event) != U64_MAX &&
@@ -1228,6 +1229,13 @@ static void __arm_spe_pmu_dev_probe(void *info)
 	write_sysreg_s(U64_MAX, SYS_PMSEVFR_EL1);
 	spe_pmu->pmsevfr_res0 = ~read_sysreg_s(SYS_PMSEVFR_EL1);
 
+	if (spe_pmu->features & SPE_PMU_FEAT_INV_FILT_EVT) {
+		write_sysreg_s(U64_MAX, SYS_PMSNEVFR_EL1);
+		spe_pmu->pmsnevfr_res0 = ~read_sysreg_s(SYS_PMSNEVFR_EL1);
+	} else {
+		spe_pmu->pmsnevfr_res0 = U64_MAX;
+	}
+
 	dev_info(dev,
 		 "probed SPEv1.%d for CPUs %*pbl [max_record_sz %u, align %u, features 0x%llx]\n",
 		 spe_pmu->pmsver - 1, cpumask_pr_args(&spe_pmu->supported_cpus),
-- 
2.34.1

