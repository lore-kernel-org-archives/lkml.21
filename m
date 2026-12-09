Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839940;
	b=x1Km/D5tskK62wqO3uUEXmBfFw9Pda/xgKdcYZX/TyxOaaeHddqZocOq0oTm4dlfKmBp
	 fi49IWXDfBis8wsO8Q/xDAOjvTpE+VMLVdJ1tbf10UQhiDEcfqeLw30PkI5L1g4z4YmtD
	 XpyoTz2X63me+J1VNtgHFWX+KCk7aserCBVM1lEbLKQEBFVUao/6+WG+WDw8HuCx1jf54
	 lAcapQ7Qb3kShK+gkP2F2F4IDZbowsuVU8KNNYuqZsZHnnd+PufMSFAKVu70/WZOKVHdf
	 fF7mIYUddXeG1Jb9QkcfIZGkz995osiTlPLEp0nsdi87iUFopToB92iKrVsOSA/4VlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
	b=ym6NvenEjfZDrCbMFNHqi8jZSqXJX4lvZ7Hl2FGIkR6ewDSWBaZuFMkuQvr1J5KieDn1
	 0K7SGE/v030efiJeK1bq5JmC7Jb6XhMBR0HqJk15iQdMsDe9IZQIWgKySwYknI115wTV8
	 4+d2asrpc5VlX2e2VE9QxOwghjg9NwLtzNmIrkecS9IJLPHzilpbPidm4r3PhfTS68vXU
	 8rN0Gy29WApzqp+XEtxP85X0R80CbYJKGFjAj8eyZ2/X15UpvUmdN3wk6abJdgv8gC5cs
	 5mowfUc7d0srtn1ruxSod9bqBdMq6VxH6ybcnGEZaKUYbkZXS3UbV1xI232Wl6B5Enw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z23QmQK/";
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D155B606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D155B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z23QmQK/
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso8703185ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839939; x=1797444739; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
        b=z23QmQK/NF1kI1+kYkDIy7N9pGlWNR+DKL6iistXDfHhUdVuPt7DfYr96spJSoU8Sy
         94mihQxO04vDTSRsQNhsDiJvT9iC6l/1lmr5na5jFllZNEATCp5RreHSnCLpd8Btu7kv
         1a4hIie35wHCIq/nBwEYGOqGeebPSzPoHW9gaJMOOGvnJFEmTWscjKNrV0M27uoU9rik
         wCSLO+osx6rmCfcEDabyp1X6B87EVcGWqqaLEsbWXIJ1/u7J76c4yfwAVU8a38KyJxCZ
         kxcssgujulnyz6p/861ZQYJCVd7zXQ25ATq8GK2YT3EAw2BxKfoKU5ob0UBsidvOFquQ
         +cRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839939; x=1797444739;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
        b=C6Piar/Q9S2sfeCU3Mg/OXsykjWGfIPlxjXdWBeznW0pP+ODZSaKM4wp+ssiaJa1Tn
         eU2/AyZPgIVP3jbN6z4UTFju+yN+W8Vh07I4GbT++/P42VwJRx0NjimKAsB59e8glYhQ
         KFrRbCnsbmKQkmeK6iYUnBdptZDfvhrQCkSHn8KBXoTOXoL8k5TqQyXNUhtxzukidZ9+
         Q50pozX/gopf8Lij7dTtV8ge/Ma7jH5Dp2WOG1qzd7n3PkVSW6zWwqjnKaMRBR/m5Q1W
         gun+cu9qsTsb72VbxJzOXXQKEoKeql95QuLX5BMqcpBvSEzwec0LFLs3U+oshg5oGWHH
         xErA==
X-Forwarded-Encrypted: i=1; AL+hErHH/FSs58cIDVXDPoMTxM3xsyC4I7m8SYHLGwJ0ngJvp+SPGrvzf39+RBqCgRHe/8x1dzaYtiYXJlvDEIw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAqTgCtIWNsYDSsuXmzm3DLelHKER6ekJSoCANB6bvzffKWR+c
	Z8rFRJjfoEMqFWjxI+vJ16Ol6xhguxCPfHQFBvS7PlNw828pkTFrorIH
X-Gm-Gg: AZFdTZele7WwX/WhCMA5yl3qpxBbmI3VZi5drpTyaEwoDsK38O+QtRELc26NtJAo0/4
	Lzk6w4XIXTCuMpdnPmEhNMHht9ZVVFy/aJRGBV8V3B9LPOKPKUTQ6u61WScBzyhTkc2XNsYCJ/k
	Me7Yz9P+/YMN/gxETbXaHbqC7BqStd61OD2E9JxWoT5ozGB5wmEfjApwEtH6AnJkWxGMKXB0xVZ
	lMpqWy6Sf1uBfqev42iNNwLwCBJVfDCZCCmobZQr6cZcz4ExRoZccURSwED/qJ95Gzw2kLbKE06
	DcWVMeB7b5XyeAzNsc8Lx5HGTGMwBdaUC2Itg1UCJ0FfAGptmGYRvkPDe5xOaWqx9ufQk6i8Kmn
	ZwyKu2DbjgBFPnqm+FuwHOV/qGYGUIjGLAOVzirXi0+R6D78xXrQyhCufQknDYkc7c7Ly4ZlQOS
	fC1Iqzy4plMidJZVJ049MQw0o04BIA+MIykI5LVWyU1LfVcrSn7prujMwHFKFm2GYNqCfNMTAA/
	JMDmpDLGaW3mVR3OQ+hon5ZIVJnCa72a7e0SH5kVpqaynBXYqx/7LW7F9e9ZckSuUIot3ibFOFO
	kmqJ7TpcLdTii3fW/njh/tbqvE69H+LZXWqWNAPWm0vq5MRAI3HIcLIvDfa5D3yl0oS0vImYOys
	tgPGdXElEvio16IxXgl/OyFhwcBL/6fq8sq7CY2WKc4qmzzNTGKYjMzM0PUBedyc=
X-Received: by 2002:a17:903:15c7:b0:2ef:e25e:e13c with SMTP id d9443c01a7336-2f42c34a4ccmr38929285ad.5.1796839938939;
        Wed, 09 Dec 2026 10:12:18 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58fdsm22260785ad.27.2026.12.09.10.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:12:18 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 05:05:44 +1100
Subject: [PATCH] mm/damon/ops-common: make active filters follow MGLRU
 accounting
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
Message-Id: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6DIBCF4Vcxs+6kXlJa+ypNF4ADTiNoQEkT4
 7sX6vI/Ofl2iBSYIjyrHQIljjz7HM2lAj1Kbwl5yA1t3YqmbWp0DgfpZo9Sr5wIDU8rBXR2Chv
 2qhN1d+u1uD8gE0sgw98//3qfHTf1Ib0WszyUjIQqSK/HMjl3PSVjMfVwHD9ZmztqoQAAAA==
X-Change-ID: 20261210-mm-damon-active-filter-mglru-9b360359c678
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Enze Li <lienze@kylinos.cn>, sashiko-reviews@lists.linux.dev, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Kairui Song <kasong@tencent.com>, sashiko-bot@kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, Yu Zhao <yuzhao@google.com>, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org
X-Mailer: b4 0.16.0

Both the active probe filter and the DAMOS active filter test PG_active.
MGLRU clears that bit when it adds a folio to a generation, so both
filters miss folios that MGLRU counts as active.

Use the same reference count test as MGLRU's active page accounting for
folios on a generation list and use PG_active for folios on the classic
LRU. Test list membership, generation and references in one flags
snapshot so a runtime LRU switch cannot mix the two representations.
Skip isolated folios, which can retain PG_active for putback.

Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Reported for the active probe series:
Link: https://lore.kernel.org/r/179649087812.104716.470941636811035781.b4-reply@b4

Depends on MGLRU-FG v9 in mm-unstable.
---
 mm/damon/ops-common.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index adbdba6dc6da..da63f23ad1e1 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -5,6 +5,7 @@
 
 #include <linux/hugetlb.h>
 #include <linux/migrate.h>
+#include <linux/mm_inline.h>
 #include <linux/mmu_notifier.h>
 #include <linux/page_idle.h>
 #include <linux/pagemap.h>
@@ -373,6 +374,20 @@ bool damon_folio_young(struct folio *folio)
 	return accessed;
 }
 
+static bool damon_folio_active(const struct folio *folio)
+{
+	unsigned long flags = READ_ONCE(*const_folio_flags(folio, 0));
+
+	/* An isolated folio can retain PG_active for putback. */
+	if (!(flags & BIT(PG_lru)))
+		return false;
+#ifdef CONFIG_LRU_GEN
+	if (lru_get_gen_flags(flags) >= 0)
+		return lru_refs_is_active(lru_get_refs_flags(flags));
+#endif
+	return flags & BIT(PG_active);
+}
+
 bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio)
 {
 	bool matched = false;
@@ -384,7 +399,7 @@ bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio)
 		matched = folio_test_anon(folio);
 		break;
 	case DAMOS_FILTER_TYPE_ACTIVE:
-		matched = folio_test_active(folio);
+		matched = damon_folio_active(folio);
 		break;
 	case DAMOS_FILTER_TYPE_MEMCG:
 		rcu_read_lock();
@@ -596,7 +611,7 @@ bool damon_ops_filter_match(struct damon_filter *filter, struct folio *folio)
 			matched = false;
 			break;
 		}
-		matched = folio_test_active(folio);
+		matched = damon_folio_active(folio);
 		break;
 	default:
 		break;

---
base-commit: adde64498788d76116b75a020aa7c0f8a58327f6
change-id: 20261210-mm-damon-active-filter-mglru-9b360359c678

-- 
Aveline Noir <jm5905938@gmail.com>

