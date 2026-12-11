Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007139;
	b=mFTYDL48n6AVDO/Xifoe/7SEow0pHlKhYigNNRYv64LpPvspx1ykVFhN4RWmvJfarbtg
	 KZXQ6TRAAQP72DBPnwGtoZ/us7xhh6ot57SMBAFZq6xJ6qtycf+Rddmleu/aP4lTEepY3
	 K7pJ84XsK2AtrDQsZ0naGIaGDjLF2t5ckV+xM8neTChCmtAOQT9/hps8S9W72HRQ9QyU9
	 AkfstqixJ0jGy8SGDfyX2e12kSuT5nChO2x8N+6M4lq0kq7Tgs4VYcXHq5RtkzRLnxgs/
	 B6+mQ+ROzE8e4148WYRy0eafxWblGfg5Schc2Wq2GOF9v5UZIIAUtUI6S5NNQPJyWbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QO/pw/IBjZ+7nTLyHr0S1xFR+UV3FcxAtEKiGlgsNYA=;
	b=ajDDbZza8XIIg/V30XbTrz4BYqKKASseP572u8g80RvH21ZYvNWdvjdlU5/6hST/llCX
	 5mwMbZibO/EgANVr3ErOHX4liHINzbC+B/i+qV7eeG/A1uMNqcQtckkdk8X3Dnd2vy3XX
	 qPN1Tqz4x0J4Md8fn9r0QzxfldvH9qaseNd7+izz2tfpyJnKQ2VYRG7/fSEUnnTKUiku3
	 sdpXdIQl2AgbIpZNMN7nxRaj/qPdwysnTU8k3cR4j0VrocHOfFJ/GfGpNxPk6X2GZTOBu
	 QAz2Ae52eZvousUIXQtsYv/Dv2Hu9PEQaJ+UtXltcfcpZjSM+Tq7upReSz1zOrW53mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=noJdSuCb;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F19606A681
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8F19606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=noJdSuCb
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921ddd1c983so11551176d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007138; x=1797611938; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QO/pw/IBjZ+7nTLyHr0S1xFR+UV3FcxAtEKiGlgsNYA=;
        b=noJdSuCbdwObdvNKD5i+y3rP2gYPmPFyn2B/R3ab2cyXN/ndwEcR9d3b+QXC6NKuvx
         5OTSoKOKkXxZP3nCtxxjyvDrhXhWLKAG4BZuDMxZjzsD+8m6HQyAT/f47WhFoB63/1gT
         3z7H62daOXDI6wDE6a3dnTOMfXSQQeIh4jETHrl92XZP+k5bkVXBuZ1eJG0M98NCBCj2
         xv9ZJ2nQaRTbwZYBNUa8vSQ4YYEgZlxRwaJJwFd3BBdh1rI5/2meU77SyplBmHKYohYG
         7SEmHzZ6Oixm3ovhmE5iQe93QW9eei79zI0jZ/vfb6LaRWQtJ7BXnDw1xsvfiL+0xF1w
         IKpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007138; x=1797611938;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QO/pw/IBjZ+7nTLyHr0S1xFR+UV3FcxAtEKiGlgsNYA=;
        b=hQKQdWROfJwdZg+prqtmhko52kXI/OMoPaPMahAkugWkZi00nBK30bY4qcy4qTqx6f
         BeQl+LQJ0a9pBHRPLsPb9W86Pv1ahWcwCu67aNBdfJx03nBF3GCg/BIePsARg9YM8VV0
         i7eWyKHVF1+okFWKulY5olX1KnTCTNiCRTACfXloDj9tHO6VPe9oG6+auzXxPPCXUg0U
         cHfez5m4kRSyAXv5CR4W9u2dsQiAxwiSucGV1dkV9vcnu6j3Y6VJvw/pMsVu/1aHoxaP
         USYuik5qCSCfHYDopdjb2dbsirbIOvdEuMk+X1aBAed+aDMbakYd61ztiubUwf9/dcdS
         5uiA==
X-Forwarded-Encrypted: i=1; AL+hErHAgXs8M7XvDNrmk9d4yxWAVOrrONnq5UBuivw5V3UFsUOIcohkNEspamecTB7wi4w04a3zK4vZhLJWjfU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXwIKzh0uV4LTY6jrfbkXn8a27cPUI5R3fB+Zbt6eVK+S3qwhW
	Za+EHJImmTho9eJk5Y74V6B9rN/CeGhxTzlelbzFiyToDguLZnF3r7RH0Ls6D72y5Eg=
X-Gm-Gg: AZFdTZfL/UnnJK4JcJqhPmYKPLQsWcPs8aE81WILgFOdNvQwvKFVn7XvR3QAAasUltr
	W81N/JrrpbjOT1behpMLVoA8YjCC50dmrbCHCPxdZE2ZeAjI0Ai+LO+9s3AtY41KUdVQ9X4+6FW
	SK9SJJwtrZT489saLFzJ0/3rJS1ts9w+q42goT73wgXAnYK9B1VHh1lAITxy4w7A3b8PBnpiVWa
	GulOwgaXl1EPoLK38B1acff7ZJzHo40yoz75E45WKPcUqfnAO0zyUo8PSWbPIx1yWJjDAZPITNR
	/4NFwTnl6CWxnE4XbxHWIhpDJ3iYNkyEbEVXkGliId/Pah8DIDlR1NMrHu79sq+OstBMR2mXDv7
	BRl5XSAMLoQrYQZLQWTDjFaqoAHLA6GBdjhtUIIfekSmqwo005gABExjPR1ShvHFjpesmbz7/WN
	LrzZwbu2Z41Ko9+HTxvEZ5Pn5F+269zrH6YF8NJ/SwkjM2E9ut1q1gxcvZTQPXcTa6f3O0nK+S0
	pFiA+J2EifA1EwCo+OlbCcAacYqFgtSHxDD2rBXGqRK/6vuOCY89gBtv5QnoRuE1m+GzH8KlBL6
	DlA1YWtZYXiNJrd+kfc23RYiCAv3OxIzRFvB0xZ4f/g3MS0Axiy80fcUOVTThCJri/gWGohQztD
	sEG6QGcdPknyaUKeWLAiPppqrtWfA
X-Received: by 2002:ad4:4ee6:0:b0:923:c3d8:1862 with SMTP id 6a1803df08f44-923e58b4313mr43950156d6.40.1797007137894;
        Fri, 11 Dec 2026 08:38:57 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:57 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:38 -0500
Subject: [PATCH 2/6] mm/mempolicy: preserve the user mask when rebinding
 preferred policies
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
Message-Id: <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
In-Reply-To: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1262;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=6cc7NZrauLTUHQdt1xIx517jz+w0DSY+HIfr06BPMk8=;
 b=+m9qPgNE5CPN7K0thHRuwI2F/jMGObtIqLwNztnnjUtkEdSv2uy85r2WZ4Z2ghWMoD49VRR6Y
 2nWWWybIQG1Cz9McnR3RjIo9VrEa0I2+TpPrfhVfzU7yjfrFTo8VMdJ
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

After cpuset.mems changes, get_mempolicy() returns the cpuset mask
instead of the application's saved mask for MPOL_PREFERRED and
MPOL_PREFERRED_MANY with MPOL_F_STATIC_NODES or MPOL_F_RELATIVE_NODES.
Rebinding overwrites the union containing that saved mask.

Update the cpuset snapshot only for policies that store one, preserving
the user mask and the existing preferred-placement hints.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-d2dfc928-c826-4137-bdde-085c94c24f79
Fixes: 7858d7bca7fb ("mm/mempolicy: don't handle MPOL_LOCAL like a fake MPOL_PREFERRED policy")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 3e751ebe1337..a126c3292727 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -549,7 +549,8 @@ static void mpol_rebind_nodemask(struct mempolicy *pol, const nodemask_t *nodes)
 static void mpol_rebind_preferred(struct mempolicy *pol,
 						const nodemask_t *nodes)
 {
-	pol->w.cpuset_mems_allowed = *nodes;
+	if (!mpol_store_user_nodemask(pol))
+		pol->w.cpuset_mems_allowed = *nodes;
 }
 
 /*

-- 
2.56.1

