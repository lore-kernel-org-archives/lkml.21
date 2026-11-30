Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005841;
	b=o7X9fh9JcCHfXV9Q52h8BXMXxOETIhAZdE0OsPxCdmnnX3zk59KnnpoCYq1EEYu7SQwk
	 2vY6FxOnvGIzTVW2PS/qcoiKxFiKKBO7jIZTrqvwZMk5OohsE9QXEuzOa2/vV1iI0/LN1
	 VDvnfg6u2lQ7lBWZAStloJ8BUNcisJcscKWPrEOXySJG7f5Yy1r2zIf6vswd0oS5fpsNL
	 aBsjSVaerPA6AQe3SYEg2AJDFnmk9EGFFS0VUFhcLHzh+axDdwxIPQUa8g0pZ4B+p47QB
	 O8GVeomCUQg8M7/hSaDJrGIBoNIvJK6ojn1iY1gMQG7iL4nlRNPwGMLLpYM2tQjTR4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VpU3VLMLWNv6zNMkFqzgjaAQqglVT2LJ7RyGNlycw0g=;
	b=kYcXLn+ZDmjeGKw7j99ajb04dpxE7PjPJ4FozM8bIBIqfrNmdiC3TusFC8DCgMP4fgaD
	 vzsxT6xiP11/QfQTattXPeoygyOd6Vnh8ybT9mSc+8aOzd8HIm2uBkkhUXrIA5HxJ9vJ3
	 uK7saSKGDUz9TRxrC/fkwYai+l2nxaqAP6ZGf6wpkZvz8iJ9nr4hWDp61nmKp9ISBFhqs
	 +2lCHiifjeA+pyrpUWuMqTXKul549gv0xE2GIqkyXPQBoU7B20t/Oh6H6ylU0e9nDTHYG
	 il7IQDnlr9hF7bttAUC6sm5xZi86ha/Nb58BpbHSizGY1JG6dsfSbCrkpl/ZqCrFLYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="HH/lmm6N";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2B5606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2B5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HH/lmm6N
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f05b465cd1so13490235ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005840; x=1796610640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VpU3VLMLWNv6zNMkFqzgjaAQqglVT2LJ7RyGNlycw0g=;
        b=HH/lmm6NJGw22AB0fLJGMVgGBe81CvPbYrfk5UDqjGAXWYFeAGn35Be2V+xc2hz13U
         yXKDg70vMDikhYAwopeE3hSNoL7TSAK7jOApXXvNdQKhh9fI9D2RdN94GH7UeJTNFPFZ
         6iD3DRjsg0hZ+szHzi6wPAyHT5KW147M293Kb3z9RMQxZQFuMJ4c/FU2FiBlXLJYLCQt
         sDLM8z+hwY3XmLh6VkIaQ7kdXBKfkyXrnBVyV4kpRVnuTE3F6UGiBzM962sFYOlasczY
         KO2RR9qduZzON3Vj/B7UsclrNiEJ72uWsfco3nXqP8yEMP2pQKQYIPsS52hTtKhX04DZ
         LLeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005840; x=1796610640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VpU3VLMLWNv6zNMkFqzgjaAQqglVT2LJ7RyGNlycw0g=;
        b=EJQT1IGB/D4ir+QvEKFoyZv/7bxx9tA2c+DifTVCkmYIjHaRVEvE4vNeMBvKXldDKT
         GL0bWy8/oADkgmOjqT//aoLI4cD4pe2EbSH7CrD7rXDQHS8LYCoGdz/pZ8RjjsPSdwMe
         TLTmYwboAdrHQcwnH4/aJ+qHGR8K2EM4/ehBo4VC+VxCPKqho/eVu4s72cxLEjd06Jqd
         CiBud7wFxsxQ70Xv/BxNpyseOLlowKMBK4jIev1NRV5eWoQQZh/pWg4Bz6Wd31gHr1Yf
         ZKGnZ+PseflMWcqv2B8k1s1mqMYyhdV7tZBJxkT9Qo7x+XF5v2R6bjGXd70rBiKGmjV7
         VBjg==
X-Forwarded-Encrypted: i=1; AL+hErHYe/Ld/bs9GPVEHK0YUdlp5E9S4VFLJB73sxEOeQftH1MhjioE40dzmqkxPxSwd4spgDYP5YKhzHqBH18=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7/OLGAJqwo4oDwaJQLtjWhRh2mGAXYvwZH15l00HBg1nsR+oQ
	xfgsxWFcLjKJcDt0Sizi9CXERhdwDNIuPDQn6sg+W56sReIZDo8XShFQibgWJsFEt98=
X-Gm-Gg: AZFdTZfVekDeg2kROglZlhO+wFwa6FwIzjbl4FnchjDhOF2LchYQavHFKtSqXvdc8Nf
	BkGuJlltngLo4tYBSUAB6lsp6CCuE3YDDZqn0npMIT/3BULI3TrrIjx+khI4b/os0FTmT5vyP2c
	3g+wSlVvCYUJ2nWgA+0sdcuPOxmUiIA0TR0HO00AzURYeywWg8EgRPhqUr+QOR8FnJIxhfvLBOH
	aEiedwq1eZoCetv5u7n4wPYZsgrhzxw4+lr8tFqJQ1JWs8HjsOvH4CfyYlFGOJSa0WWXB204/ti
	y9GOYlrCt3pTL7z0n46XueL3X6KWHDwnDhI8MNfmcJk3pwzjwBNlS3kAb3giOwSThiuCdd/lmC6
	E/q4kNr774E1Qzf2ElpY5dts+3lMzE3Ptw6QQ432rilct5jeYPLjWkEZuupHCcw4quIKYSeZMIm
	9h5+MIiLH8DUlpurB5WCJA5ewHwaE/Uz9Y9JdS084EEknpIb+5Qj5tasUB5+Dj8eTnH9U1GVW8R
	aox5OahxGEs1TUDMyEqQiHQ/rOSubDwBMRarDbFFO0ZgOYI+n4cdE77/saout/UDR653TJx+CQM
	WlES5cKClBmAOJzTi2NDAZBbRJ5V8VrHcNBJyipOppT9jgtEroZHnHVDmzVBCY5fm9vI
X-Received: by 2002:a17:90b:2701:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b41c7b6809mr28557514a91.4.1796005840346;
        Sun, 29 Nov 2026 18:30:40 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:40 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 04/13] arm_mpam: Record PARTID narrowing capacity per MSC
Date: Mon, 30 Nov 2026 10:29:20 +0800
Message-Id: <20261130022929.71748-5-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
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

PARTID_NRW_IDR reports the number of internal PARTIDs provided by an MSC
and is not selected by RIS, so every RIS in an MSC sees the same
capacity. Record the internal PARTID count when the first usable
narrowing RIS is probed and use it for the existing request PARTID limit
instead of reading the same register for each RIS. No functional change
is intended.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 25 +++++++++++--------------
 drivers/resctrl/mpam_internal.h |  1 +
 2 files changed, 12 insertions(+), 14 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 27abf60f4d675..e2791d5368765 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1131,25 +1131,22 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 		}
 	}
 
-	/*
-	 * RIS with PARTID narrowing don't have enough storage for one
-	 * configuration per PARTID. If these are in a class we could use,
-	 * reduce the supported partid_max to match the number of intpartid.
-	 * If the class is unknown, just ignore it.
-	 */
+	/* Cache the MSC-wide limit without probing unused resource classes. */
 	if (FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr) &&
 	    class->type != MPAM_CLASS_UNKNOWN) {
-		u16 partid_max;
 		u32 nrwidr;
 
-		err = mpam_read_partsel_reg(msc, PARTID_NRW_IDR, &nrwidr);
-		if (err)
-			return err;
-
-		partid_max = FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX, nrwidr);
-
+		if (!msc->nr_intpartids) {
+			err = mpam_read_partsel_reg(msc, PARTID_NRW_IDR, &nrwidr);
+			if (err)
+				return err;
+			msc->nr_intpartids =
+				FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX,
+					  nrwidr) + 1;
+		}
 		mpam_set_feature(mpam_feat_partid_nrw, props);
-		msc->partid_max = min(msc->partid_max, partid_max);
+		msc->partid_max = min_t(u32, msc->partid_max,
+					msc->nr_intpartids - 1);
 	}
 
 	return 0;
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 1f86cc158100b..90430bd208ee8 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -94,6 +94,7 @@ struct mpam_msc {
 	struct mutex		probe_lock;
 	bool			probed;
 	u16			partid_max;
+	u32			nr_intpartids;
 	u8			pmg_max;
 	unsigned long		ris_idxs;
 	u32			ris_max;
-- 
2.39.2 (Apple Git-143)

