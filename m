Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400504;
	b=huRpx1xiWvG0AUIuhqHatvA7S04mJ6i1qvkKFCKgHPrWRgGnPIR4+lhCKDbMn9nmNaDP
	 StVCNzuKM0pWftHS6JKb4gI5wVtKj9Npa5Z7an5aHtT6/b+7EYcnSg7bEaIdaE8LNkVMO
	 KL+gKwY8Qsa5I0bOfLlAb8NwkGPmXFmAo1FJWHhclXkgq9HXdFg3IUy2bmgwUmpueMjxw
	 b8hPoNHIe4HO+dpImFP3/CwTjmQ9jKtFczLnr7jpsJA308/OzXX6ZUYALv0z6mJCo7XJV
	 FlhO3tqrpc2ei/DqEmYqyIAgdbss/YN50/yXBVri8dkzcBNHGLYcy3KBBSdK0FxIGbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400504;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=9JXAUCZfQcaNGQYzQOWoTFjkXhzWyeiAsRprPphrL+U=;
	b=mlI50ACyJQnmCSHI+8oa7MLf6rCALv6xu255RmG2DvllXfJ5Z09R9iNR1sFWEzMzcmUW
	 k5Cr5DYhr8rA+GQz9q5Rbscr//Emd9e0ulIa/TJdVjFtcUhB3yQbAy/o8C4uUkqWEdwt1
	 NfL+N3T98CnQcxHI9jK9BRrIiW04INQjGnzBQl27K0Z4pPtvxOa+nTxEA83gpdEmhEh3q
	 gbmDme3yMKT6d7hLuf806dy1Cij+e3sh8xSs65Mdsuc3dVv3nkcAjlqPNogsqbQHmL9dE
	 ingXuqcLmbFqNsZ6DD9HewVcJiJVqkrc+RQuNi0N+Pcw8LnF+DWHkQe+RtaOo5dDFEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LvzOQnLe;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB2D606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB2D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LvzOQnLe
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso642013a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:08:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400503; x=1797005303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JXAUCZfQcaNGQYzQOWoTFjkXhzWyeiAsRprPphrL+U=;
        b=eQSuEDpu1xBVIZQqKzS/Bakt9w8bohJqc7qS+7Bd+r5AN6Dp44bGT9jrWIjRTHkUdF
         IKW4Xvbaqff4Pu+W477JutVIBhRbz86kepMm06EnvRrR7Uimg6Jsic7dhnV54+AsRz14
         WaB41VXaTtV57cKK7hd/kBQzCsBULUaG7RNnC/z9+Ve6jQuOnMDLm84jRFuZV32hQx6V
         Edss7XHY5p4roGXpSB3vSgt1fJ6EphsIStye7hN8GR1MtjRnAZCcvNKjnXy9FEzQ6AgN
         4FOF3bNgdPx7MFG31nZZhMkEn5BVldslBgvb9tG/MQh56B3QHWrqwC8CzjmjRVHOfew5
         n2mw==
X-Forwarded-Encrypted: i=1; AL+hErGEJjUaad7S9+SmzfW94El36DNeWTCemcdW97KgAh0wL3Z8fJqIV0v1fHTsANfrFGnOqQAHTFj6A8kdYe0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5ru69g/8auFgnZvMaUuYmFW2dUHFOclsnd13uoKLe8NO1lFVX
	9yvtB1YnD79JqyxaKfkEzaZLnqVqLNQ+mCO0IM1tVk6g+DdigFaozwbf3UzXLJBgWrlC8a2cgi1
	QC0gbXXUZwoEM/fh+WF9JPY26yQsqUCbEmfgyOP6SqstDXqlCoTuRwK/YY4Jd6XGVKLPNJhfdNp
	FzQ8rcwtlJRZ4/f/MyGyVv3fqvPH53QcJf2yLmC9dOf0RE+R6BgGdTHE2GCSDncibHlVTaJ5DaN
	06rt+SYjN7LtNcRQYYF
X-Gm-Gg: AZFdTZd7LCMtHrKuviSKl2zvmX0T0uxtDVEWhYM/G2QDZlLdjVzGafKt2cAX2oHt0xr
	UOu7jPRX4afOsbVxzQMP4uaLf+JBvcrzPtuVKlfEbk0jXF6LmMNm/DeavoEws9+je6GRRZp6xWx
	JnvZkS2eu2pTeDRuf4Dp13KalmxDvaW/lva8zRbPI3X44936dn34gmrkYS42o8+6BlLUuQHOD9e
	VyrebwIhCikDONPu8alR5N8RUYnSfz72BY4Db4IDavx3R3Mp7AbPE9WYql5oranTEzG8yIenhsz
	HIO9gsJu8Og9WJTJA16aLic5r00Uf5SPOnSFVa732RvKifPRwY1kxNuUROXwlSbPUhI6X6elI2s
	D5YiKLbscizNoBw5YJtyWWuzSnHst5kyYwjjUkzsrJ/OwGQBny2J16A/oOksakl0Z9NdRHN0FF0
	tN3u4BjoZvYOmWlTjUBdxr+iko01p8KRXeYkDb
X-Received: by 2002:a17:90b:2647:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b5e06ddcd8mr2004749a91.51.1796400503048;
        Fri, 04 Dec 2026 08:08:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5ddc55a3bsm1742048a91.8.2026.12.04.08.08.22
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:08:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ba5fccc4aso22825671cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796400502; x=1797005302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9JXAUCZfQcaNGQYzQOWoTFjkXhzWyeiAsRprPphrL+U=;
        b=LvzOQnLe0Kslod54Givokcz/MJtquKIOhHOoHe2NDmR2vu3B6Bh5P2DuL69+EtJzSH
         7HChVk0gBq4NBISy6B2QEZOi++FcSH8WLDY8HKOUwDEWpFyUcEMc6qe/6o8f1SWeAMXD
         zAav/UadeAzCEdrvnssfLBrYMQ0w84J/BH59s=
X-Forwarded-Encrypted: i=1; AL+hErGCo6YbzpVtP9MKI335Pum1RqMc0MMI4GE4Y9vQimrD39kdTKUY9KUUv4pE3vHGE4sNrkYb1ydzebn6WGY=@vger.kernel.org
X-Received: by 2002:a05:690e:bc1:b0:679:a42b:f0dd with SMTP id 956f58d0204a3-67f6a41b3a4mr1371137d50.14.1796400081126;
        Fri, 04 Dec 2026 08:01:21 -0800 (PST)
X-Received: by 2002:a05:690e:bc1:b0:679:a42b:f0dd with SMTP id 956f58d0204a3-67f6a41b3a4mr1371098d50.14.1796400080531;
        Fri, 04 Dec 2026 08:01:20 -0800 (PST)
Received: from mgmt5.dhcp.broadcom.net ([192.19.222.250])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05633dfsm25686976d6.11.2026.12.04.08.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:01:19 -0800 (PST)
From: Siva Reddy Kallam <siva.kallam@broadcom.com>
To: leonro@nvidia.com,
	jgg@nvidia.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	vikas.gupta@broadcom.com,
	ajit.khaparde@broadcom.com,
	dharmender.garg@broadcom.com,
	sachin.holla@broadcom.com,
	Siva Reddy Kallam <siva.kallam@broadcom.com>
Subject: [RDMA v2 01/13] bnge: Keep the RoCE MSI-X minimum for the MPC vector
Date: Fri,  4 Dec 2026 07:47:53 -0800
Message-ID: <20261204155249.1002019-2-siva.kallam@broadcom.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261204155249.1002019-1-siva.kallam@broadcom.com>
References: <20261204155249.1002019-1-siva.kallam@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The RoCE driver needs three MSI-X vectors at minimum: one for the AEQ
(CREQ), one for the MPC channel and at least one completion vector.
BNGE_MIN_ROCE_CP_RINGS still assumes two, and the default RoCE MSI-X
count is num_online_cpus() + 1 with no lower bound. A 1-CPU function
therefore gets two vectors and bng_re fails to probe.

Raise BNGE_MIN_ROCE_CP_RINGS to 3, and use it as the lower bound of
the default RoCE MSI-X count.

Signed-off-by: Siva Reddy Kallam <siva.kallam@broadcom.com>
Reviewed-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnge/bnge_auxr.h |  2 +-
 drivers/net/ethernet/broadcom/bnge/bnge_resc.c | 11 ++++++++++-
 drivers/net/ethernet/broadcom/bnge/bnge_resc.h |  2 +-
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
index 13cb9289f5b8..c05782c2c79a 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
@@ -6,7 +6,7 @@
 
 #include <linux/auxiliary_bus.h>
 
-#define BNGE_MIN_ROCE_CP_RINGS	2
+#define BNGE_MIN_ROCE_CP_RINGS	3
 #define BNGE_MIN_ROCE_STAT_CTXS	1
 
 #define BNGE_MAX_ROCE_MSIX	64
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
index 82895c236ff6..7efff2740012 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
@@ -54,8 +54,17 @@ static unsigned int bnge_get_max_func_cp_rings(struct bnge_dev *bd)
 static int bnge_aux_get_dflt_msix(struct bnge_dev *bd)
 {
 	int roce_msix = BNGE_MAX_ROCE_MSIX;
+	int roce_msix_min;
 
-	return min_t(int, roce_msix, num_online_cpus() + 1);
+	/*
+	 * One vector per CPU plus one for the CREQ, but never fewer than
+	 * the RoCE minimum, which also covers the MPC vector and one
+	 * completion vector.
+	 */
+	roce_msix_min = max_t(int, BNGE_MIN_ROCE_CP_RINGS,
+			      num_online_cpus() + 1);
+
+	return min_t(int, roce_msix, roce_msix_min);
 }
 
 u16 bnge_aux_get_msix(struct bnge_dev *bd)
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
index c0b6992d7f82..03caff0a8bc7 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
@@ -88,7 +88,7 @@ bnge_adjust_pow_two(u32 total_ent, u16 ent_per_blk)
 }
 
 #define BNGE_MAX_ROCE_MSIX		64
-#define BNGE_MIN_ROCE_CP_RINGS		2
+#define BNGE_MIN_ROCE_CP_RINGS		3
 #define BNGE_MIN_ROCE_STAT_CTXS		1
 
 #endif /* _BNGE_RESC_H_ */
-- 
2.43.5

