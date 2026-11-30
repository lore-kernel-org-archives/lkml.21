Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055658;
	b=BJWG6yVuJQN8WkQFOHJmNniMMS/fj+lDEkzHswF6UB0KyP6HCvzX+p6BcoD9uvdUQ1pN
	 vniOUWu/q6dnxSKjyDdCLBXK7T02/f/zvsivhGjNYb8Uv5hDSZzgram+NdJOFdHRr10RZ
	 NYVgITzM/IvpFSeY2HexPjphzyJyfGr8Nzw+xReA5WhT8oNNwK2LRDvw2kgNpG1xDMyKf
	 PyOJECPNoAcFZqNx1eB6rvpTxWoIloJjrSHaMVw40uApznv5618AZI5P4bo+d78yGil7L
	 Yr3uHXhmWZxvUB8s3ojcRm4fWgorH9cqd9+K2+IMf30PQ6OSv6VpncgfsKa8vAF6c4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GZN4efoZNUKxrQbL64JMb9xXM64zj5BjTJS02W6IzIg=;
	b=3dhvSRUR00R+X3jYU8+fsANgH4dhFJvQ3CM2M5Gyh3+XVuRuCQdHDNlyq1yuagTO7ZuB
	 YCAgf3TmydDq2PzpLwXJXiwhG3NeK7Rb0WaKRqMaOE4GG4weEmn/UCpuuz1Cy3Cmtt0j4
	 eaZ3PFko/9uah2yfgLgAd/vVPqFWfxwVV1MjDY/6aK/dnX8TYVnsCWBWAxvVLhQw4UCKG
	 GQPDqWpOhWXHjjo8BRSDXCCKYapUW5FmU6dum938QOdxCXFTchuB4kyMTf6vq3kFFW+93
	 QNEbA+t6E5kF9Nf4lMGWJdugnBqRB9o2AHoWjhSrw3sPYgXBGKyD6525NsEb9XTE1/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T3HMBL44;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913A8606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913A8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T3HMBL44
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so7513099f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796055657; x=1796660457; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZN4efoZNUKxrQbL64JMb9xXM64zj5BjTJS02W6IzIg=;
        b=T3HMBL44jn5OeNR9gZXM+go3sNvsnT6VInAVxkCPivr2FEnh2qlhY5xSQzRxjwP+Vz
         /79E+2tq+LhJ4+c1m8JH77DfJpT7y/7kC10N+TdQDl3jllXQTz9+GdvVj/XfVcTu08JL
         Kmy9z501+3uKZu7HCtPfzL7eii9p4fXCb8YRuaYj9tFichaqsxxifk/Z3FHR1i058Guw
         RHhiKDKXQv9LnGiO+1oHKOIBpiALSKi9ijI0PlOOr00vBwq3072eeMrGXYlQymz7pz/p
         spLZvONsmNUqcu9oXyYICQMAydSt85BMsBoixTdlYQEliJYjdgcoS9gCICEe1SmrWFwY
         qhlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055657; x=1796660457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZN4efoZNUKxrQbL64JMb9xXM64zj5BjTJS02W6IzIg=;
        b=EqaZhV/aF0Rcl2Xjp+MLuOXEOTxf81GMbCsAzV/J8J1c08ADV4Cgj/Himz6KncA9mH
         oeQ3gWwsT9KRANa14Me1XZnfPwXPHc5R7C1NH8QhiGRixKIRa2GRhurzCoWZtjHHephJ
         Rvi27egHRBc/4QfHYVip8serC3GDrZyQerCWcM0dNzMVRA4znUN19rLyfs/c6cmBbtoT
         6URNvYvCenA0TIFBZasPpu0PwpcBk94iR6kYh4S3ZgpM0jzODD9YyZKEBFy3FqdR8lcN
         Yq22Ng6M0PzTkok7sk5L95P4U54wutG+4Hxq8+p+faDdb+4w48SGytKUa8f+8m5guaIJ
         hdCw==
X-Forwarded-Encrypted: i=1; AL+hErGJQGZD/x2nlatG+c8/qkVzvaPpdFmgmRefUFUg+qnzmnQfQuKQZAVrSf7HaVoSMWy9s8w+bklKUjCJvPY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/6glGbfa3ty840J9X8OKTQPPuSF6sHAr9/+QBONAQl/UHgXhg
	JYexz+nX3edt9AAGoFbTkyn/IT88AIYPnwnDf+O6X/ng6evF2VeHp0DYZM1sHa+LLkg=
X-Gm-Gg: AZFdTZfjbw5b/MjLSaLLt506yVn9BhlmlgwAOrF3uuDKT4fNNRcYpgREALOAKhdha5B
	ha2KKk4/5z2KRwknGPzTwpmag9MveMy791tznHvhTGDE9aaFIy5C78a9nmVZX2HVv+j4bdE/EZj
	XEWytC/1jx0b+2qjeEntnKKFI3WNPOu7V5fqkCKLqUTVd0F6iAFtPSOO1pyI1RxDRk2KUPPjjdf
	lV62QYVLxTeV0UnbsaM4z0XJekc3esmBSh/fcMiPiAViQWI/6yKaZLR47/oHtvRciK43AsS5Rr6
	izeR9C6Lfh4JDEf9NKGDzbDCbdBMYQ8j2ZP4fa937Wl7z6aDx9jPsPd+5iEOR0TBnkfGUWx7Aeo
	J9ZQDC43SYRVL2rIZRWkWyvpakCbdeUs1MTl3gPtfD9pWU5ybrYzqKyMOykDofGRGvgQdIQSI7a
	2JEC02UzYwe1ja4hujkNttpF6fuxO4ZLBTN7g5d/7v7r6VZtVxkZ6FCttReINDksR+QN7pULikB
	28jPWsovU6MV4LOwZQdvuRS4G0IYLa4KXER+A/yKKutNV4T5Cf9Cs32jL7+hZvZXVqSoRsxggnw
	blhfQqFgEk3xPYh2GsY1OiT8ZksCbXPLMQ==
X-Received: by 2002:a05:6000:2082:b0:4aa:ba0f:c24 with SMTP id ffacd0b85a97d-4abb3956754mr66990935f8f.40.1796055656880;
        Mon, 30 Nov 2026 08:20:56 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66295253f8f.48.2026.11.30.08.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:20:56 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 16:18:25 +0000
Subject: [PATCH v2 2/3] perf: arm_spe: Factor HW discard mode out of
 arm_spe_perf_aux_output_begin()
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
Message-Id: <20261130-james-spe-software-discard-v2-2-0d30ead79c6d@linaro.org>
References: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
In-Reply-To: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, 
 Al Grant <Al.Grant@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Discard mode doesn't call perf_aux_output_begin() or emit aux records,
and enabling it never fails. We'll add a second discard mode in the
next commit so it will be cleaner if there is a separate begin function
just for discard mode.

No functional changes intended.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 drivers/perf/arm_spe_pmu.c | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
index 159cd02bc69f..0f2ef6308b94 100644
--- a/drivers/perf/arm_spe_pmu.c
+++ b/drivers/perf/arm_spe_pmu.c
@@ -363,6 +363,11 @@ static const struct attribute_group *arm_spe_pmu_attr_groups[] = {
 	NULL,
 };
 
+static bool arm_spe_discard_mode(struct perf_event *event)
+{
+	return ATTR_CFG_GET_FLD(&event->attr, discard);
+}
+
 /* Convert between user ABI and register values */
 static u64 arm_spe_event_to_pmscr(struct perf_event *event)
 {
@@ -609,17 +614,25 @@ static u64 arm_spe_pmu_next_off(struct perf_output_handle *handle)
 	return limit;
 }
 
+static void arm_spe_pmu_begin_discard(struct perf_output_handle *handle,
+				      struct perf_event *event)
+{
+	u64 limit;
+
+	WARN(!arm_spe_discard_mode(event), "Expected discard mode");
+	limit = FIELD_PREP(PMBLIMITR_EL1_FM, PMBLIMITR_EL1_FM_DISCARD);
+	limit |= PMBLIMITR_EL1_E;
+
+	write_sysreg_s(limit, SYS_PMBLIMITR_EL1);
+}
+
 static int arm_spe_perf_aux_output_begin(struct perf_output_handle *handle,
 					 struct perf_event *event)
 {
 	u64 base, limit;
 	struct arm_spe_pmu_buf *buf;
 
-	if (ATTR_CFG_GET_FLD(&event->attr, discard)) {
-		limit = FIELD_PREP(PMBLIMITR_EL1_FM, PMBLIMITR_EL1_FM_DISCARD);
-		limit |= PMBLIMITR_EL1_E;
-		goto out_write_limit;
-	}
+	WARN(arm_spe_discard_mode(event), "Unexpected discard mode");
 
 	/* Start a new aux session */
 	buf = perf_aux_output_begin(handle, event);
@@ -782,7 +795,9 @@ static irqreturn_t arm_spe_pmu_irq_handler(int irq, void *dev)
 		 * when we get to it.
 		 */
 		if (!(handle->aux_flags & PERF_AUX_FLAG_TRUNCATED)) {
-			if (arm_spe_perf_aux_output_begin(handle, event)) {
+			if (arm_spe_discard_mode(event)) {
+				arm_spe_pmu_begin_discard(handle, event);
+			} else if (arm_spe_perf_aux_output_begin(handle, event)) {
 				arm_spe_pmu_stop(event, PERF_EF_UPDATE);
 				break;
 			}
@@ -864,7 +879,7 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
 	    !(spe_pmu->features & SPE_PMU_FEAT_EFT))
 		return -EOPNOTSUPP;
 
-	if (ATTR_CFG_GET_FLD(&event->attr, discard) &&
+	if (arm_spe_discard_mode(event) &&
 	    !(spe_pmu->features & SPE_PMU_FEAT_DISCARD))
 		return -EOPNOTSUPP;
 
@@ -884,7 +899,9 @@ static void arm_spe_pmu_start(struct perf_event *event, int flags)
 	struct perf_output_handle *handle = this_cpu_ptr(spe_pmu->handle);
 
 	hwc->state = 0;
-	if (arm_spe_perf_aux_output_begin(handle, event)) {
+	if (arm_spe_discard_mode(event)) {
+		arm_spe_pmu_begin_discard(handle, event);
+	} else if (arm_spe_perf_aux_output_begin(handle, event)) {
 		arm_spe_pmu_stop(event, 0);
 		return;
 	}

-- 
2.43.0

