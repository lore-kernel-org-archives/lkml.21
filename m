Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223055;
	b=JY7Fi8aoMmttCrVtSXsUMFzNTpwWejVu9WxogXo8YKLNdu3PggTsStLPKt3ww5pa4S5S
	 qeTWFMa4zB8+i9NcoYbwytC0MZTDXpYQC7GqnuhcRo+VbAL5FbeZyhavWsCQdNhfD3kdY
	 T8g49TIfB6PBP7fNxyFNZq0qbCfhfsNtAXudCeQRLFKjiqwZPeviR4C+NaNT+FfRrrVfq
	 Rdhm1Fzcwium0v0ImfyCxpS1JZLjSJ8ePbXZSe9fKRvAUn/6ftjNcNYJoj2YVeuQCr22L
	 6ClAua/IIb7uHYjVVqZUkw2m5+0xP2E8LXtELd/FUHhrRcqoVEAPwJMS+rA8fNQmO4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3ieATOhQR6jw5ySAaIC/PSMjRjDCJJPKEW11IhsBen8=;
	b=yjRcCQ9zLW9Qi1Ibc6BSBKaEhoeVcqfKQUs9aZ/BsnmTlGYrYaJfP/HF89B/rBiMg+1j
	 FHHzvX2qXCN51ZFmVt0ci1l6rkDb1LEVIfwcBQ23omHREfW1WNVaC//d07ualEtVi9T+7
	 /aD73Pbm7BP6gB7VcNlX4LLhln7rsk45/OSxSBhh/0bGDZ/XM+sQAMJYcozqqGBPIvxDk
	 c1B3l5adyl91aFSB5+YVmAx18oQ65gwDQ9ZLZIU+OS0JpK2pg6o5168UmBLfgkOxJ16pX
	 TLGJgggdpHNyzrXpsqyGZQ0b2/VR30ckmWQeNUIUb24sQRj08Vl0oGIEZIRPqzhd3GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvPrPcfE;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA586606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA586606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvPrPcfE
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1859270b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797223054; x=1797827854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ieATOhQR6jw5ySAaIC/PSMjRjDCJJPKEW11IhsBen8=;
        b=KvPrPcfEviCNh5lF48teYT6eYcr06yDcV9i91BJ5GKaMRgcYsyTQdD6UzluClkyfTx
         4cKaUm1gkRx0OmC/PH47P8hdYHbHF+Mt+eY7JFdlqh+6BUFw90vcZr0tmj7a5tFo+aSv
         y5LH1KvRFBkgr0R4lnoD7SRQCxbs1DPcCDJltk/cexLFP/sfXBLLjyq3K/HfOUUrdm1p
         7mEbg5fPuBqrfSuWq+kLJ75xRicVwnNFvgSwGGnlIHeWBePh8IWJpPqxISqSkb7OqG7E
         kV4/pxMIr+Rr4/KgQEt4JiEkji/eBtwjb0Hm813OEgsDIGxmm8auWdnqwIpQQCz+fJux
         URdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797223054; x=1797827854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ieATOhQR6jw5ySAaIC/PSMjRjDCJJPKEW11IhsBen8=;
        b=AKaqGmeqGSx0UlCgw61dUtO2bRsjm56JHYfgMzyctsrO2YjZ7u7cvlmExKx1/gK7Gz
         4t8WUiDcPMpwRKvyswZmbpbKHagMONhopaw94RSx8rHDuT0oKgOEznug+IV8h/5ubTwM
         so/ZNo5ZYiN9hP1q3nTINIuF8QTclCTg1issSH7CjVG6NhswkiJlcZzI3NHM3etI6YGg
         LXP8V0G8Grnh7TNvnwMJe3ssXt5/oQkk0GzUXWnqOJhVF3YYnf3AybvcM7OoRAEsRi+3
         ofwNMakfvN7/PjH4GuJ5MwPbqrWe6IKKtkeNeb+g/gKu6q6FdiJ+Jf9YO4VBSMBty1Pu
         vf+A==
X-Forwarded-Encrypted: i=1; AL+hErF4kFkJCHoGdcw8GzhpNTQA2/T5tvpq7cmS/j/F9aAOI0ImpmL0DtE13cZm60ayjKXFhhIT5zoLcQr5IVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEptp6W4cCPqOZBUHA7ZO46jYTKymTBHOGnC4EcP3qFlHCUeu2g
	Ogp73LuqYzJgDUs4V0HCLrfxbD8ZHXS9OzeTSVf+gCUXwgJI2ezy3Qv6
X-Gm-Gg: AZFdTZfCRHcu5jR0LwGEAr9/Ql1YmHcuwROl4fyqMaL6OCxoIc3yCWgoxn16li8f95h
	mwcmH/TLwNUFWGqwLUVUZlPAdzXeOGcKCDS3/8w2D3KIBm3UiPnkIRwej7nn4+wk9yUowXFAmZb
	UxHCX2Hwxz4ujaB0Obz6GhahNi+wKpYPcHKFCrRLxSCCWA3pWxlfvXCr07LRDJNhIDEZl4N0FdE
	GXUStnfoBUv4XV92UBt/FpiGoisE++RkEgQxeC68odZ7zaCY/okjHjSIaI60qB3WraRJTCWRer3
	cIwl2iJpjXkrxPLDSgz90KQmB6PoVq3/NB48RRijUVysvnC//TElx2XS0O2w6oAFZOkeTXT16E7
	69wtx7rMoF26xeOmcHIWlz12gBBnlGieXFesmnpcEHK91QXgctF0bZ9rjzlyyuVzDGab3P66TgS
	0y1/ohRer/xyZEMEIIEbXKlVSd/UWNTo2yf9OizKUWBOy5jP4D0WZdZBAsy38ZifMlWQWdPyKbj
	ykBu5981BoZDPYJXfot96J+9UzEbOdl9vjzl3wCIje9jndpEHyQ4KWxjC1WGVOuxKsG6iQycYId
	c1WQJcxPBYHJtpz6mHVbBuCJdOjN1NEw41xJDdtjNsWCGxF75GQHUUWUN0MVLjYvLXz+DDwYZ7M
	aOw==
X-Received: by 2002:a05:6a00:4f85:b0:8e0:cbfa:350d with SMTP id d2e1a72fcca58-8e9e962304bmr3732984b3a.26.1797223054280;
        Sun, 13 Dec 2026 20:37:34 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea45a3cadesm2369044b3a.57.2026.12.13.20.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:37:33 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JunYoung Lee <ljyoung04@gmail.com>
Subject: [PATCH v3 2/2] perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()
Date: Mon, 14 Dec 2026 13:37:22 +0900
Message-ID: <20261214043722.109440-3-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214043722.109440-1-ljyoung04@gmail.com>
References: <20261214043722.109440-1-ljyoung04@gmail.com>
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

perf_get_pgtable_size() hands pte_offset_map() a copy of the pmd. For a
bad pmd, such as an x86-64 espfix entry, pte_offset_map() fails and only
clears the copy, so the walk reads the same entry again and retries
forever with interrupts disabled. A PERF_SAMPLE_CODE_PAGE_SIZE sample
with an IP in the espfix area hangs the CPU this way.

Return 0 for a bad pmd instead.

Fixes: a92cbb82c8d3 ("perf/core: allow pte_offset_map() to fail")
Cc: stable@vger.kernel.org
Signed-off-by: JunYoung Lee <ljyoung04@gmail.com>
---
Changes in v3:
- None.

Changes in v2:
- Split out of v1 into its own patch (Peter).

Tested on 693c2e04e3f1 (kernelCTF LTS config, KVM guest, AMD host) with
a root exclude_kernel=0 breakpoint event probing the 128 espfix slots:
- Without this patch (patch 1 only): the probe of the populated slot
  never returns, the console fills with "bad pmd" messages and the
  guest stops answering.
- With both patches: all probes return with code_page_size=0 and no
  "bad pmd" message appears.

 kernel/events/core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index b8f6f81e7..2ba548dc3 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8709,6 +8709,14 @@ static u64 perf_get_pgtable_size(struct mm_struct *mm, unsigned long addr)
 	if (pmd_leaf(pmd))
 		return pmd_leaf_size(pmd);
 
+	/*
+	 * pte_offset_map() fails on a bad pmd and only clears our local
+	 * copy, so retrying would read the same entry again and loop
+	 * forever with interrupts disabled.
+	 */
+	if (pmd_bad(pmd))
+		return 0;
+
 	ptep = pte_offset_map(&pmd, addr);
 	if (!ptep)
 		goto again;

-- 
2.56.1
