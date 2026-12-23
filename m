Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997253;
	b=fxP5PMtHtZSbz+gmZFnVzuxQyLD7RgvPa4FK6ynCn4Ae87H++OBIYb9pdffuVa6iax33
	 yil33+07eeja91l3MopltXXW2R8w/S7b2cOxQSDGw22zodded8a/Ro9SjpP8SOAB9giLc
	 8ZdUKCR5KlZgA5e6bCO/W+2u3skfPhj5L+j2uMtWgxzkKjH82uRvpG/DLMlrXtoXwC7dO
	 5EFhY1OwCJSq+FTi6snt6HFdzadsxE4tq8yWIuE6n7+ald9BAZD0yLfQw8gKMSug9J+tY
	 5kCpSO4L2nXlh4abeDnAkQZSe4F/O0F8qllnv2pSKGUCp/LiLoWjKjanNuOVmdPTi/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xfmGM6dlWj6q8dN/MRiN8RV/v2hz1rhrVtK7qi2E2Ok=;
	b=tSIl2xDpqdRk66BJ3M0SBwaX/gets6niWTY1UZZKO0uclRq7Lb39/kYenj0tjmPLp56x
	 F+nHBdcmjbuT01VHFZLZf7o0+ik8wBHe2yd/kBSHkOVvm1LVlCdsdSWfSdTVtDspGQ9Nz
	 /YmWTDfvTNpYA0aOUlGKz0hWYAIyUzcqhD+u8lfPcL9bVTsD4N9QRkEnPviUDs6jystnF
	 0+cAcmfvHkLPCP0ZJsploLJcgBVIDEfXVODNAUllTa7m1/VdRPod7u4hyOUb+YXEidiks
	 +X0goM9WMHcXRcTCRFJGuPMkiK+Q7JkqaE6MmhU8rJ41uKIBUwY0Pf2H9nS27edhb1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=EBqQeVwY;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14748606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14748606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=EBqQeVwY
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so1091629a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997252; x=1798602052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xfmGM6dlWj6q8dN/MRiN8RV/v2hz1rhrVtK7qi2E2Ok=;
        b=EBqQeVwYVJKSC2z7AHmk6Alar+6knd+QDm602poZcAS1DhDGbkxLsEgiCzJI0tsI1S
         H5b0nggr7FsDOS4I0twFL+s2BSDgf7uVDeBEiGDD95rtTAV6/Ypa1mgMNB0sF2f3n85U
         b4ry9wbqKPlj7uu03hBYCumoyb6QIRzjrzIxPU6/T4OGQ1CWwBUjpkocqSwpFNPNHNLV
         E3pBaXWFlLqXajQQiMwdYdS2EbBoXJT6RU7m9MGcDGqste+eJ0KpAHj+rwbY2pcUiuEg
         KBclFxz6TvR+HE56J8zsPSzL648mBa7jnM3t4dDjEAYSSDpbskXOEZB5moNKGdLsH2qn
         1GRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997252; x=1798602052;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xfmGM6dlWj6q8dN/MRiN8RV/v2hz1rhrVtK7qi2E2Ok=;
        b=vVtBuOQSFNQmzKnUmTRyMQjz5tHv/gNmNpdpq/W20fbH/jcrTFXIj6BjalyiayG7LA
         WO3OzzZCAYr2RH3B0ZC6sTKxXfQWCmCEmC4QLSPgjygf3/K6PEdAJjd3567AKWJMRWbN
         x7H+bjamN6JvVSumJ1CiJ9v5cyFBNeKkAeYZnFxx/hubSX88lz9QPpkoj1WY4EuiyQm0
         A+pKgzg4f/8KhhonxOUhiUKsvBM64QS4T1j+OcJxhIXPG0cJWqZDvE3UQsF5Xg0cJ4EY
         vZAw3AsvfWtiiK7t12pAE1w2k8bz+tey9jtg/H5XFRUs2Gp8I+ooqAHelvJ+KiokvHID
         wZig==
X-Forwarded-Encrypted: i=1; AL+hErH8iq8H0b6zaqbcNlTDU/ZW2bfbCy626CEfMYgzng8Cvj9ed65UaNepN5dL70qqzIlXN/mj553Ok0aoH/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy2n/zbR4vDKOCdnpcrSowiEXER4Y42Z8VI4H3nB64K+rkwoTf
	IRBfm2QzjQb9DmjsyU6jwp6rD/QT6Z/EgyjGOZzucpspD/+VqhRJ5C+Drj2QBR7dtFY=
X-Gm-Gg: AZFdTZcfm60OxyU8whwiXd1+Lmp3fbZO5FGBYUskPaTBwFTIoyfLCRku72WyO+8DEoX
	aC4Sop4UH9sn3iGkL/jx7jeZzMqvlfRtSmTWvmTSUhdJpZK3YmsgiIx9a6plJhsGPbm2pRkSwJi
	HB4tWnKGAF30N2SIbUNqYf24WeWHbT0zcpLfGgYVjAawKw7epPafkmQVtHvpG9h9WM9ge17TK2N
	QytPesf011/Y91BvLwAiHiHe5+HgsukRRit0ntn7zMQmjwg8P4+vEP8kbE71OQmt/LjW61UDyhX
	bSOmpzakt7fXk0qEzl+eltElo1jZ5pZnVdF6pn93Q0W7ljeU2gbk/ZiFD+NEATNwhuYYn7AeaBA
	x4C2vKHgxeqppe5+eDEEpDop++2wz3nPFjylbFtl2lxQlJ+qzB8h28MV5P0WlVctfX2EtzGGkn7
	CFviI0SyCmjyBkWf3/LRSyPE+LaMDbOkB6AID1D9mZZYxFIBF6u1LGredNUO3il1nAdAhHmjBHa
	2+1KcnDLXXacERMQNcbTx4b6QXV5xiE0AEdAbieHOf/YDDPG9TUms1iOghyNAkfYiYrJc7T0XFn
	IOT7fd3H8QTvIFoSU+3/VGkHJswxIsYh1WK2GpZ8zAL9wY8zzwRv+X0vCsmdx/dgsdawucqIDQZ
	H9Ky+IskOOJRY
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr3775238a91.67.1797997252236;
        Tue, 22 Dec 2026 19:40:52 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:51 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 08/25] arm_mpam: Record MSC request PARTID limits and RIS entry counts
Date: Wed, 23 Dec 2026 11:39:03 +0800
Message-Id: <20261223033920.69380-9-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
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

An MSC can accept more request PARTIDs than a narrowing RIS has entries.
Record the limits separately so policy groups can use the larger request
range and identity mappings fit the internal range.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 23 ++++++++++++++---------
 drivers/resctrl/mpam_internal.h |  5 +++++
 2 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 02ae535be..6daf19914 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1140,24 +1140,20 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 	}
 
 	/*
-	 * RIS with PARTID narrowing don't have enough storage for one
-	 * configuration per PARTID. If these are in a class we could use,
-	 * reduce the supported partid_max to match the number of intpartid.
-	 * If the class is unknown, just ignore it.
+	 * Record internal PARTID (physical) capacity for usable narrowing
+	 * RIS. The MSC retains its separate request PARTID (logical) limit.
 	 */
 	if (FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr) &&
 	    class->type != MPAM_CLASS_UNKNOWN) {
-		u16 partid_max;
 		u32 nrwidr;
 
 		err = mpam_read_partsel_reg(msc, PARTID_NRW_IDR, &nrwidr);
 		if (err)
 			return err;
 
-		partid_max = FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX, nrwidr);
-
+		ris->nr_intpartids =
+			FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX, nrwidr) + 1;
 		mpam_set_feature(mpam_feat_partid_nrw, props);
-		msc->partid_max = min(msc->partid_max, partid_max);
 	}
 
 	return 0;
@@ -1165,6 +1161,7 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 
 static int mpam_msc_hw_probe(struct mpam_msc *msc)
 {
+	u16 intpartid_max = U16_MAX;
 	int ret;
 	u64 idr;
 	u16 partid_max;
@@ -1231,6 +1228,10 @@ static int mpam_msc_hw_probe(struct mpam_msc *msc)
 			if (ret)
 				return ret;
 		}
+
+		if (ris->nr_intpartids)
+			intpartid_max = min_t(u16, intpartid_max,
+					      ris->nr_intpartids - 1);
 	}
 
 	/* Clear any stale errors */
@@ -1239,7 +1240,11 @@ static int mpam_msc_hw_probe(struct mpam_msc *msc)
 		return ret;
 
 	spin_lock(&partid_max_lock);
-	mpam_partid_max = min(mpam_partid_max, msc->partid_max);
+	/*
+	 * Legacy controls use the same number for the request PARTID
+	 * (logical) and the internal PARTID (physical).
+	 */
+	mpam_partid_max = min3(mpam_partid_max, msc->partid_max, intpartid_max);
 	mpam_pmg_max = min(mpam_pmg_max, msc->pmg_max);
 	spin_unlock(&partid_max_lock);
 
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 774df774a..c0f5f849a 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -93,6 +93,9 @@ struct mpam_msc {
 	 */
 	struct mutex		probe_lock;
 	bool			probed;
+	/*
+	 * Maximum request PARTID (logical) accepted by the MSC and its RIS.
+	 */
 	u16			partid_max;
 	u8			pmg_max;
 	unsigned long		ris_idxs;
@@ -412,6 +415,8 @@ struct mpam_vmsc {
 struct mpam_msc_ris {
 	u8			ris_idx;
 	u64			idr;
+	/* Number of internal PARTIDs (physical) provided by narrowing. */
+	u32			nr_intpartids;
 	struct mpam_props	props;
 	bool			in_reset_state;
 
-- 
2.39.2 (Apple Git-143)

