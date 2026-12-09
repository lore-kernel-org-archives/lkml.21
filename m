Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820600;
	b=iY74px1JhhVnr8X/nBrxRePYztRmbGCPD8A1zmfZZtymg8ZtGbGu77AT8ObDcUXAL8ag
	 wwda9o2iknZlchSk7ob4TEoIXziDRUWNa9sQbIEjB4FMMg39v7E/KFzGycrt0hrBjD7QA
	 nPRhFpgyWVX/T6kdRaF/ecjYhHQCvqrKI0iHVTDaxOC/emt9Kq5CdoNiRAy+aWKLFQoPC
	 B+qo2j2UeRL3AyQBMlMwhEBQ+icS4Mr3FxwyaBXtBnamKgh3vVPuYe4hNmiaAGLdCF2PF
	 kaDgu7/lUJnSDvvYelooxS3Z3gMGm5CCO+VqDmSLaveFrvhtNd9KFfjN1a8EKX4BjLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yrLlzHI+ASVP17CLl6W3Pwr1k6EsX4DXMZTBYCXeLMc=;
	b=PRYPUIzZJQORVGk0SgILALhV2v284WlTZXrpAlAr4P+Dw69qO5dFNP75J0iH0OJHJt8s
	 JZyzHMxSNCyUVfziFURBeAGHXVRYAGMZxXWnQGMX367iHSqU+mvPDRLOlQL8i4ywyKh7S
	 ut1TTGA7hv2iYfSX4mo4Sv7BSmC2p7ND4cgL/PZ/tvTY9QhK1JUz01PJJKVQ/QOrcDw0Z
	 Ypd69Ynn4NbR0p7wJa0rqlqGD2ER4L4ecE915XiHdwOpIwyr4UcDl6cJw9WfI61MFTW8b
	 /hJoD2bR+6AbVywtDV5HWbpx9de3ZhAM+E6QVKAVNqbZ0LuEf0MQnOfC3bUfEmeWyuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmd6F1Ug;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2A1606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:49:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C2A1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmd6F1Ug
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so483652a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820588; x=1797425388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yrLlzHI+ASVP17CLl6W3Pwr1k6EsX4DXMZTBYCXeLMc=;
        b=pmd6F1Ug8eG4Q8Vd95icUN+LrVZTqB2w2M+ZWps78HpK+VIUAPStFgXEyqrqptWxcu
         Pd1/gYxTXPZevcdTPmBBsJ7o/CmEuJHxmWP/quwEDC9GXLzmgLRr/WxwDz5GkUKT8DUH
         glk1Gm3Vkqqh64pZQ9hQSiK+L22MA0uLmtz5sgr/io5YdukvenfbfBldGW37m9XQQ3PG
         V9VgG0ZLdfXf0llPpiiRn2mpeb8PZPDMv2ya/w0Ql6qbQS6YX0uT5RiELxpxgWg1FSCJ
         rl2PbzjWcPe/8CFSuIqtjN24YY+fTSvAr0ZR4z8ivTcthTHbjteLwrAgGCvWyVsc1rjz
         aPRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820588; x=1797425388;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yrLlzHI+ASVP17CLl6W3Pwr1k6EsX4DXMZTBYCXeLMc=;
        b=aulILoGdJarQ35660V4tJcfBG/+s2Udbd1E8upL0BSGZWx5BwjTR1fnRh2OeydCtzx
         OTEMdWUz+78GXi7YFfpvlSDj4/WbHYRNwjsbIQiD8f037DAxZMkToMIGaCQoLWImSaZC
         ZUkJYfgtjQDEbvPasIDdNykQJ4HLzAM4i5BvlibELh3xUWB/YHv0GWZNPUdnwPYZv4M6
         VZJc09Jag09pFR3fSUnFsuux+W3j+IzBwum94KX5SMDUQWTQ/j2DGcmJrnxN3IgCVgJD
         kQMaZGN9lcgtCNOaUcpkMQWCAQ3J89A9JLAMW1xd2Bcu6nTrSgcagyT2EhDFNIcFmlp1
         1Cyw==
X-Forwarded-Encrypted: i=1; AL+hErEMZJgpec6miB+JC8fK94Rr2Dz6JSNTIerZhBtC+7Q7S2P5jYn+u0e4DKQwWABakt8Mu7ktpo3FgHpKoPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVWpX0rgHvvfwjwd0YifWoHxsooFEpmq3DM8LMZSwEAqVC1i8L
	UBJsupP7OIfraYuw4Be4Sgz9b2fQdRp4gR1MtsyTW1OFEGanOJCQ8Bjd
X-Gm-Gg: AZFdTZc+7Ji96oy9Lj6qPOVpdSpD9noqFG28xxE8X/182i11uQ9RsYmwpeBsb3tYqEK
	88wNmipBp33pSrR64zca/0FX8NALiLu2JsakbXJstacXVy5WS2uX8ynQJbafl+C1skHIQeUK/92
	TEhHQqxGHBbReoRQdBQe3XcFPd2QgM4MQ45ygl2UWlNtCXAoxPe97e9XN9nZMQhEFKCTNk3UKsV
	4YO5eFtSQ18kgopOeVeWFbhP01nP6g5uCgd8MLJ84YF+rj1xvDkBS4/3aR1g4kHeonmRugAHCnp
	nsNHtYg73i1T6Akq/AFKzdtSBWubiZ/YDJSYrOW4eEuUWB9WpcXW2YR/RWCt4V9wGSNyQM2fxFq
	N6Hvx6oXRsO4gK/wCH6WXJhnSGeppCZD86pftOf4sqNJRbFI/VXxntEsCheIW5WneVqlV6PDWNn
	otmo/I8Udr/VeqxwrMNRNSEdO8F6JtmStgI93LlA0DKrjgIyAcELJKQv/Mdq7ooW/z4dqpnalAW
	x6PnEjsmo7lWhHJMWeiZ8Ir3JJYAoNnHLIoE0FQkx9UGB4bPr1ixlqiAl+UeCa6Dhke27zajKgD
	10YKKRLj5HdMaHNRciFsh7WuREFCC0Wuog==
X-Received: by 2002:a17:90b:57eb:b0:3b4:f23:43f8 with SMTP id 98e67ed59e1d1-3b86f39b84bmr2961160a91.20.1796820587854;
        Wed, 09 Dec 2026 04:49:47 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87314b0adsm1380954a91.2.2026.12.09.04.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:49:47 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: james.morse@arm.com,
	ben.horgan@arm.com
Cc: reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v2] arm_mpam: make the mon_sel_lock guard return -EIO
Date: Wed,  9 Dec 2026 20:49:43 +0800
Message-Id: <20261209124943.2539948-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The mon_sel_lock guard class reports -EBUSY when the lock cannot be taken,
but every other failure path of mpam_mon_sel_lock() returns -EIO.

Encode the error with ERR_PTR(-EIO) in the guard class, so that
ACQUIRE_ERR() reports -EIO as well. The cleanup must not unlock an error
pointer, so it now uses IS_ERR_OR_NULL().

Suggested-by: Ben Horgan <ben.horgan@arm.com>
Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---

Changes in v2:
- Use !IS_ERR_OR_NULL() in the cleanup condition (suggested by Reinette
  Chatre).
- Drop the Fixes tag and the resctrl user-visible effect from the commit
  message: the ACQUIRE() sites do not return to resctrl, so this is an
  internal consistency change.
 drivers/resctrl/mpam_internal.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 1f86cc158100..b31a5b26e483 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -204,8 +204,8 @@ static inline int mpam_mon_sel_lock_init(struct device *dev,
 }
 
 DEFINE_CLASS(mon_sel_lock, struct mpam_msc *,
-	     if (_T) mpam_mon_sel_unlock(_T),
-	     mpam_mon_sel_lock(msc) ? msc : NULL, struct mpam_msc *msc);
+	     if (!IS_ERR_OR_NULL(_T)) mpam_mon_sel_unlock(_T),
+	     mpam_mon_sel_lock(msc) ? msc : ERR_PTR(-EIO), struct mpam_msc *msc);
 DEFINE_CLASS_IS_COND_GUARD(mon_sel_lock);
 
 /* Bits for mpam features bitmaps */

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1

