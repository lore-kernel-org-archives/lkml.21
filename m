Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019224;
	b=DnBm0C1V6tGkUtjqKMnlZUvWUIsTebNDcReMYOb637ShqKfGUybk+TQPn9ssp6e2vMb7
	 MrwzLKoV/pfJybkZlzEIBFShzZb1zBrSXTcX9aEhYBRr47XcxakQDtUd/pbuONE5UtHlM
	 XxNGtp3hdqGX6GexX6afu1Gn5eVySAZyB0UKvS6yHHpXDv+wgrSgTazYB55919TUvicdF
	 wjv4mAJM1c25yfoJ1907HWFAb84LumVKHxcWx14vTB7FjiatLr61IxUEp1Kep5zF9x6K7
	 ytz5EDkKGXOR8cps1KBO6e/tddE5Xqba3Ij9qDz1COc1M5iAawH/zya9rUlJr1GDzQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XmmhieGPTrT/433p8pqGnfyZXuMwRBm5g/pep1nb6ns=;
	b=BdKii4CZAAMZPq1xbaBhmeqqz5Z9gzpoATvSVo/FRRIWHIaPgrgN4jYW2PVzO/QAx5FX
	 NB6+CuYY44aLiCs3AoZPqjT8f9j2PaqNd8Y7JtCGS4fnlSWXji1csM4YMFe7WsyHO6gvX
	 XoxnPZT52RZmCRR9b9MJIj3HSJ9bMOA4zxI9vp+E+349HqSTSImQNBexjFY2q04PwtG1C
	 oE1Vc2ENbsKG9kjE1C/8MzbuBSnujOarhru0brnImGv71QVq1skDdacJNyjRw/KjRkMCy
	 q6TFHGMM4prBYaKn7B18kYh9E5s2tIy5NK66FTMR4WqLA7/nCHLuWxso/o7p9X9ECOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jTb37zMH;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD7E606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD7E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jTb37zMH
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso5202695a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019223; x=1796624023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmmhieGPTrT/433p8pqGnfyZXuMwRBm5g/pep1nb6ns=;
        b=jTb37zMHdwGowk1nQ5H62InvR2RRTT0TF35djrbtdHdtjijOhFIRE+2UTuq5A8dARU
         s1bATcMmlAcxSjkcXL8SfIOXrbxYbpnTjl6pfKxXzH5XC9bbRp7mVlizTKBrQfd8H0hV
         LZhL0qIjsJvc8AwsxvlQLMMFmSG4KTD+mS8+sYZu+5fCp3bGSnAmB//Bpq+f2ShmnbbD
         hxMFZDPxgxkecMdfDJDBeZAK8jUe5DZBR6ZR4T/wwzu99FoYcNPb8bvqCjEck+govdK1
         QPcZol94UAOQZlUDgLbnIzZieGg51RCcuG6Zu193mxvk9gIkvY1aDP7mg3rCGOHp34aP
         mbRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019223; x=1796624023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmmhieGPTrT/433p8pqGnfyZXuMwRBm5g/pep1nb6ns=;
        b=MzzWL7IapgTag4AO5jN/3CLk0jEVUKPx8qYw9OnidVs9znfeMp3v+GOYJTITxY6+dh
         5zIH98qyiIzjvN2Jbpw921b/IjSpnear7ZarDbUVNgBcUZk6+wtCklkDqRXoCJYoBiLi
         zrCHQ12CjxL0e5NVhNVn4CYGPt32CDBO7j2kQQ4/NI25kUIlEXw8kWqvjw8wH53hKNNV
         shIhGOcmuzuKWVuG9ddHPR6JcLzxFqyihVJKCQrm9xBIid15u8wleqQgJC6yGfziQaIH
         vZMGVzx38KS1qFqKFtV3EyiRBySZJIZKHWRYzi0X8KPMJ0vF6H626drcWkuphtVu5dYR
         zVcg==
X-Forwarded-Encrypted: i=1; AL+hErGQLqNrCdQOtFKllVTs7hETh8LasFm8qq8vYlqITVafdItnsmRMYPSmGfwOPwnHMhO4ypEqjCMJKQDkfQA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kJt5Bo4Y8ui6P+H8GRp5xjtgiE4EfifH0C9GnfQl9vqxijZyf
	b7zAphp0qxh6MPUfvGPzsM+RsAjqfHb16b45FAzkgLfpw7plGTerlFt9
X-Gm-Gg: AZFdTZdZECX2JrVdm99T+teUb7GrcDVc7QG9Pqap7SlyamaCjDQUUWLVcnlnlvoBPq4
	y5/y0Hdbnkq7fd6gUHq451mZxpMmqOh0Mdbbh/WEE5zj8UARwacpiP5aZdUx4M7ddSmzDAf5FmT
	PFAymGpz11/PiKT1Nt9alEI5eGdLMYaXMf1oQLT3M1fT5430tmDCYLEIRyX6/bdv+DkpWRrz9dx
	723L+ZHe+GZnP2lixV6SxuSroXAs1m2zyNq6aHdgOPfsl3LXphOwIakzRPaU2BNwHWo15BChc0B
	ggUEtuZxrF04tFplO2NqZi+CoXF7RG7N2aOiA3guprdwUsZ4Qxlb1CNbeg3fT/hb0Ri6JM+hmM7
	b11o4C63ijl778rO5inuJV1bIxAdVjGayHzdbz/v5IjPvc3TPtfczcwLPOmos4YNpwsXyY1tKwg
	IrIvcNeEBY6/+WqWzYB/eCukicCSOQ9hxnDTExZsDGAfywjg7ia3HQ6zepPTiAM3WXlzWYLSiq6
	wbJZ4n3J+6yUF/wbTObreSL8ASEztIukYp9K+FNalhUmRqf3QXiEfOCTLP7wHO/2nCqir8foF+Y
	/0/6w97DikiAoB3UOAQHV2oqZ5yPtxihy9YYTa6glE62QlEHumBn2vg=
X-Received: by 2002:a17:90a:e7d0:b0:3b1:8396:ebf8 with SMTP id 98e67ed59e1d1-3b41c9325bcmr30003720a91.36.1796019223482;
        Sun, 29 Nov 2026 22:13:43 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b704cfesm19935389a91.1.2026.11.29.22.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:13:43 -0800 (PST)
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
Subject: [PATCH v2 2/2] perf: arm_spe: Validate the data source filter per-bit
Date: Mon, 30 Nov 2026 14:13:31 +0800
Message-Id: <20261130061331.90095-3-leeonion.muyu@gmail.com>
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

The data source filter (config4) is only checked for the presence of
the FDS feature and never validated per-bit, so a config asking to
filter on data sources the hardware does not support is accepted.

PMSDSFR_EL1 is an inclusion mask which the driver exposes inverted:
a set config4 bit requests that a data source is excluded, a cleared
bit requests that it is included. Unsupported filter bits are RAZ/WI
(Arm ARM DDI 0487 M.b, D24.7.10), so they are stuck at 0: exclusion
requests are always honoured, but requests to include an unsupported
data source are silently dropped while the filter is active.

Probe the supported filter bits of PMSDSFR_EL1 when FDS is
implemented and reject configs which ask to include an unsupported
data source. Group the check with the FDS presence check so that
config4 is only validated when the filter is in use. Keep a full
mask when the feature is not implemented so that the field cannot
be misread as 'all bits supported'.

Fixes: e6a27290d800 ("perf: arm_spe: Add support for filtering on data source")
Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/perf/arm_spe_pmu.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
index 0b1a088bb7c7..a0d0caf75145 100644
--- a/drivers/perf/arm_spe_pmu.c
+++ b/drivers/perf/arm_spe_pmu.c
@@ -93,6 +93,7 @@ struct arm_spe_pmu {
 
 	u64					pmsevfr_res0;
 	u64					pmsnevfr_res0;
+	u64					pmsdsfr_res0;
 	u16					max_record_sz;
 	u16					align;
 	struct perf_output_handle __percpu	*handle;
@@ -822,9 +823,19 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
 	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsnevfr_res0)
 		return -EOPNOTSUPP;
 
-	if (arm_spe_event_to_pmsdsfr(event) != U64_MAX &&
-	    !(spe_pmu->features & SPE_PMU_FEAT_FDS))
-		return -EOPNOTSUPP;
+	/*
+	 * The data source filter is exposed inverted, so validate the
+	 * value written to PMSDSFR_EL1 (~config4) rather than config4
+	 * itself.
+	 */
+	reg = arm_spe_event_to_pmsdsfr(event);
+	if (reg != U64_MAX) {
+		if (!(spe_pmu->features & SPE_PMU_FEAT_FDS))
+			return -EOPNOTSUPP;
+
+		if (reg & spe_pmu->pmsdsfr_res0)
+			return -EOPNOTSUPP;
+	}
 
 	if (attr->exclude_idle)
 		return -EOPNOTSUPP;
@@ -1236,6 +1247,13 @@ static void __arm_spe_pmu_dev_probe(void *info)
 		spe_pmu->pmsnevfr_res0 = U64_MAX;
 	}
 
+	if (spe_pmu->features & SPE_PMU_FEAT_FDS) {
+		write_sysreg_s(U64_MAX, SYS_PMSDSFR_EL1);
+		spe_pmu->pmsdsfr_res0 = ~read_sysreg_s(SYS_PMSDSFR_EL1);
+	} else {
+		spe_pmu->pmsdsfr_res0 = U64_MAX;
+	}
+
 	dev_info(dev,
 		 "probed SPEv1.%d for CPUs %*pbl [max_record_sz %u, align %u, features 0x%llx]\n",
 		 spe_pmu->pmsver - 1, cpumask_pr_args(&spe_pmu->supported_cpus),
-- 
2.34.1

