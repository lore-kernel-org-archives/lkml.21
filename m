Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212762;
	b=x4M9RVY1IXd9zZG//iSJY5MzF4pPhmL4GERnohMdadU/gYjTahbUP27e8ocJ+GjlKxRg
	 +pFYchqmbgrCDKVwXibcAAtJ6SO3+d2x86Y/S7rz2DGAzy6w57MNiRCvpY96zdMc6S1G2
	 hTnzT324ce3ejdMGmWC/E/uXospdJF/rKxOT7wsM/hjAvIAmVvqLe2Hfg0IIInzTRaaTa
	 NOdHcrnZhRcGM1JIt3lp7PJaRLNgJriS/sYkaUnP412/HiFnMrN0OGlBCBq0OQSMuX09T
	 CYIx81gKxdzYN8cuBEF4caON7yE5ykES+Ps3ECm69w4k8/MnRrV819SZJbSNvgKzJJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4cRncnlYcsrmwZlsYFuytt92AfjapdUAP2suCpmT+UI=;
	b=n7+iyuSbvAo5h0zXNptWd1Mpx11ciKKouWOtQkVqE1IxYSZW3N0tR547amRNYkK7brxL
	 I5V5pGavZk9tnafvOXdG++SN2SXMWzWj+8lmnCr44+HmSI0bE9bdtK7ZOX3rlCbKOYcuR
	 GYUIWIOA4HLjtPeRQSS9uvvp0eKExBK3SRt/pf6unl8hz6iC1MGdJd6UfFnWOf3GKbkW4
	 nBqMv8BveRHZYiuWa1IidotjUVPKb0uPEKehoNVAEqbTtkWgHJFUjWQyizK2wHdNJYgTJ
	 J2/ozgB3qGTD6bRf1fuMhB53wPfBOaf08KF5osaJSTeidMV0hT00Opi50BouQeppefg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsuUUFsA;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5AA606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A5AA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsuUUFsA
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso7239737b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212761; x=1796817561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4cRncnlYcsrmwZlsYFuytt92AfjapdUAP2suCpmT+UI=;
        b=DsuUUFsA8pCJ74ANTkvsVC4a5oXMgfjkXMGMf3L2lrLoBVDswtEt5iQ/BqsBpl1Hwf
         spKuNjzuDR9kd9cEKMvWtuWO/dfFTOKt+zPixihkEzO2lljM+YAvzCutr2xY4TXlEYE7
         HeUVXf9IL+Z0v1PUSKSEafsoY8BgZxX7guIfjrBac51anzDQHqSJRxq6nq10fNL0P/Pt
         Qr0ks0bgULjr4M2CSzNsuqOtqo0Af7q/HO6rOdInxOcb1VjkQjw6aolyG1IH8EEpWcen
         y+3o1fipnUbsiGyXniE7fvRcUgvB29QqBfgYCCzwxNWQvL+rblJk+kCG3nh0xxJCTdzc
         l/Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212761; x=1796817561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4cRncnlYcsrmwZlsYFuytt92AfjapdUAP2suCpmT+UI=;
        b=mrQpjfB0vc1NMxxRx3zJJ6yDcwD2m4GO262kvFgbAs0iTwfoDysuxuep9jtiyU9EcC
         5UpTtBGS8qebyc1EhIn1r/hbMtzflnFIN1JXGQKXgs4ihLC2KyiKB+8JKdM4mqZec97R
         uwNDq3ggOkFOInf30ktiS0HmBrH/JSI2MG5si0HhWfRGErfW+8idZ7k8SCjD4nVIZL6p
         GsalbUFrfQbioEiCtDhO1E7mMb/FX3xMynvlXDZhqhjL6qu5mdKWMJbPv8DK78fAV3if
         GkxBmXqq6+DXJtYNLLMi9Z0JwiySEN9xJNaRU2L6HLT444w1W1RXKBhnjTCwmGw6JfnK
         78Iw==
X-Forwarded-Encrypted: i=1; AL+hErGVH4EVKhRypblE1jZ2utZaBOiXXezWH0wTz4hnWHikakU+SR2KJ8kfsrYsHslZUX3wi7TYTYoQybVx3/s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3wPguS76BghkPLesgHxC0FE+jOF85OLCn6cWwYRp4WAhq+0uV
	9RJVOi7kD2qu3MFRNpHO7Xe/MMj8Lu4ZPTBuiojmm9n5Uo4HLrf2WM2x
X-Gm-Gg: AZFdTZd6Vjn3qVmelAvrSwud75443PvHjuE2ucBXyEBasA3s+fHZ4g8prVsDZ3cG/nq
	lXwuHsynFo210vU1ShpipH4EVW84PGo232t6nlclkvdntrRJG1KN/Cc9QjbnJLartrMkstUwCov
	89dXCxTbUvfRg7WHhJKGqi7IJo8VKAD0yk/mbZ0R+cKS0CUx8ZW8khuMkXnCCuD5ynKhoaDPClB
	fKmxHHB8V1nbFDEHVZFR2vq7kFhB5GZHpidP66mex0ica9WiPdmCUpf6MvarG5jIQM3HeY9Yn5g
	qxAgvnow0QOrOFXJvWKrd3kziNOk19g6aHo1Ts4BZ5X03d9w+0LjdWVNQXhsIpE+ziSKmBZb/FF
	AzPfw7VWhqSx4VFrAc1q5AkiYoB0H+X22tQJ5IU5yHdWDJ07rAnb8LpjA9y3YH/NF8ICyBLhKaq
	isZsQk8Hxj7kLyndrerECIDWBjRDFw7KC17uPFLhH8VUW0guKyMWYCsrOf71I9Ix2s2iXCzZXrc
	rsyxrDsgSMzyP/sEObkWnr96SctR5VTCc2JYVREty2WXI6gSDxB9HrDM236H4kPW5PTNxoYoWtB
	VpyZ7Ve7FoRadiHibqrFA7klZJegcshtbAUIRkL6XaKImXyrQ23wiCBa
X-Received: by 2002:a05:6a21:62ca:b0:3e1:9071:acb2 with SMTP id adf61e73a8af0-4014e35c5a5mr31186547637.33.1796212761296;
        Wed, 02 Dec 2026 03:59:21 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d03adafsm22410362a12.23.2026.12.02.03.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:59:19 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org
Cc: mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JunYoung Lee <ljyoung04@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()
Date: Wed,  2 Dec 2026 20:59:02 +0900
Message-ID: <20261202115902.586760-3-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202115902.586760-1-ljyoung04@gmail.com>
References: <20261202115902.586760-1-ljyoung04@gmail.com>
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
Changes in v2:
- Split out of v1 into its own patch (Peter).

Tested on 693c2e04e3f1 (kernelCTF LTS config, KVM guest, AMD host) with
a root exclude_kernel=0 breakpoint event probing the 128 espfix slots:
- With 1/2 only: the probe of the populated slot never returns, the
  console fills with "bad pmd" messages and the guest stops answering.
- With 1/2 and 2/2: all probes return with code_page_size=0 and no
  "bad pmd" message appears.

 kernel/events/core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4c7f173d7..dbede0eab 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8710,6 +8710,14 @@ static u64 perf_get_pgtable_size(struct mm_struct *mm, unsigned long addr)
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
