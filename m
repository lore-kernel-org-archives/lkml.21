Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334689;
	b=B8Eb++cwKyFbdQQrqtEohMeNv9xpRIf5EK7TtYcvhRix2ZM3Afurt+aV0hWghBkvhCyX
	 ojVsh6ue9cf2C+TeuN+ObhKedt7UsyoVt75ZM/CZouo6bHfDe1WEUDZMTMUfKQghU8Oqr
	 R7I81fP4xx5qiEjeVT2Hxxs1mEu9nrubTFkYGiE1TxLV4NKFiYiMrWTuyxn2sklR42O4J
	 IF6Cg9zqNbUdNqbjSuxbhun2IkWdp7QfDIArriQ5Ot4yGrZiLvnK+cptWekw3wXlzDSwF
	 jN362QhhLozpMNGs/1bmrisY5xkUebXsorwawnC6cgktKbAiKWKbMRabiAPIv2/IX9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334689;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GZ5JSvU37l4DH3AdUQj3RbwcKgxMdZTkLx1eajOPjOs=;
	b=B8MwlIAt5LUcDlTFZk7T3qpe4HAMDGFluw3g5uHdgQpFJl406aLP5xIKLkF5DRB8vpD2
	 Er6wFOeqpLxaOTSm2XkTlZDwFPwRbsTyw3bfLW6zRuXPe0fIb/oH8/rDC/Jw/nQnWRI2n
	 FpUog5aEA8IhgaMTNBE7VPsf7aT130wXZmjglBU2Gh+jqfFNfhkBSNGeW6DAgsuKxhWVT
	 iaTmziPwwqptquOD+nZ5qB2GPCOaZQbckBrrZL/eGFeoGKNsa4HR8pS6+GveUjl2293Zl
	 ZkMLkZ9DCh3grGCV5WmoDRvvUzHHY3qWSueIEEXpLEPQlU8PUlJavbK1bjdpK6W6bSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iRh758Qg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NaKnzMXK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D65606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iRh758Qg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NaKnzMXK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9ARhR3215753
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:38:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=GZ5JSvU37l4
	DH3AdUQj3RbwcKgxMdZTkLx1eajOPjOs=; b=iRh758Qgn9sY3ErzJTdt0PFxEkZ
	XHaYxSAKCq/UdS83q/srEIXUoSubeIb0c9pt0+kzm34kv2xZMd8aA+GjSKsgkgRl
	N1J/ndVN7v5Fq9U2sjK1Zzah/aKLGwcjikTeDons81n6H8f+ee53bxbQ0wwCiJ/v
	khzozS+VRUkz0chtjcNGyh+lXpUEGn85aLR1E+eOakGnnzAHY8vZA8zRihm3jUBM
	VXpWY4SjFdue/jgPFEfhcV1/ZNGD/jFqXdW0ACHxBZfzU9zZkYMp4bCC7aRAFxg0
	OzjP7M//0Em4HQQNiM1cjkLEA8J0g1eRSv9BxPw3BlU4TCa5g923bwW6V4Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gu348-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:38:08 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so1172602eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334687; x=1797939487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZ5JSvU37l4DH3AdUQj3RbwcKgxMdZTkLx1eajOPjOs=;
        b=NaKnzMXK9TlzlV6WDFeLGVnsxX/hXFJQZIyz8rpLirHWtpn8Ys8C/WvwEL0hBjsIFl
         Uej2vZxRgypzjIBXfylWbuzO9RxXtSTV35k8rUava+z9Oj2yObxca7n0wFfTIGfKM0X+
         2VNAOhecQAm0jiukRkmUCMZnFupgIetEVkjb1Ili6/XDookN3y5zNpm32drqmqbmVnmY
         EuEQ8/9CGkAxwLxHgM98ExDWTTNxqge3aTnfGCFp5dnAz8NRD/f3XrY9L1P1IKONJQ9D
         JSGA1ouQoecCsEzGX66JEgainuln6qtwMEitexqJOgCZULACucnsnQtp0j4fVFhBiWO9
         Mitg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334688; x=1797939488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GZ5JSvU37l4DH3AdUQj3RbwcKgxMdZTkLx1eajOPjOs=;
        b=wI27AZfVEl6ux1Z3YK6QeRa4ZB5XCtqc+jtOlpjPlblgIHcqpbjU9PxPS7evn0r9RB
         IUetyPYfTnUxudhSeT13nB5mDOcsQRn0kENMctwfZZnFaK5YD0VST1DlferZiBY13AHG
         8oBcSaO144zNY1ZDQWVE4OgYe9nxUFw2b44MJc8/Ms1miwbsLLPRPiN4khhDELpIv/6W
         cRUYaStraHKeiOZb/KIjlsENw7IXxCsIJZkOMgCjQKQObfYsev/5w9UJAYO/X8t83M7Q
         tqZ/XcSRcskBkm8HUf6JJKWz98I1KwZW9kybU4VydwVkf6KKRP50/INKbSe9DyCu0bv3
         GlkQ==
X-Forwarded-Encrypted: i=1; AL+hErGk3d0SWBRtw9Wn3NmXoUtF7IN/XtyLNwyuaveW4Ozl44ASPy4DTyrVEaKx1hRYNeuo/kRSrWO5aGy+qyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFElQ0tk2liiiYYT/GPZ7C90HytrHUBiLGBh2w8cwBIAU/73i8f
	wTq2dkLfx7WFtSgxlAUosRIpd3wObKLEDQpyecbX8JTJ1OhvjtO4nwQwoXbc89TDimoabprNaYf
	bWOC5+jCEoI9E2msD0793jNkT0ozwkxPKXYDmGufX9/QGlUcU80DAAsMjBwr0UQg55pA=
X-Gm-Gg: AZFdTZcY2RTDOrqbHyMqyC7HFQqytOkw485400nMOjk1HBT9gcXkbXKGOQFKrx4L1xg
	E7LArQjGuPLnjaRTEsV0nWzn6iw5GH6y0yiQlvcgm0qvLtkIBNKRKFv0zJeU8NKyZsKFhD7FHzb
	j+1F/Dx2gJ1Bo+sfK7qXOoE5sNdQwO9JdFWtO2KoALPoDuhCzgqm6xDArW/vG8U1mr+0/wad7lL
	mubyLrHYvdb2o7fHY0YTW28aOszaauF66QdHcn6PyzHHng+vsB6o5qkFJIbbBbBsjdUh4g5cmgV
	DrsSbwGFXzng7gnNUDzJSJx3uPx3FV49wPDulftzJ05Yg8trj6s8wCrNQ0nhaVMYeSUAp7M/5ri
	kl7VVr3CpErfpoZlRZtflVOpGNOroepsFjz2XHkLcVaAJWQ7OOyZJRFvwvMfCzDYkted4Gm0vBY
	dEzd+4E5fy7VJFAhGb8FYrayg7ltE/8g==
X-Received: by 2002:a05:7300:2d08:b0:386:b429:fe0 with SMTP id 5a478bee46e88-389fc9490e9mr11530556eec.16.1797334686467;
        Tue, 15 Dec 2026 03:38:06 -0800 (PST)
X-Received: by 2002:a05:7300:2d08:b0:386:b429:fe0 with SMTP id 5a478bee46e88-389fc9490e9mr11530306eec.16.1797334683987;
        Tue, 15 Dec 2026 03:38:03 -0800 (PST)
Received: from hu-c-gdjako-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm4654608eec.8.2026.12.15.03.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:38:03 -0800 (PST)
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
To: sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca,
        jhubbard@nvidia.com, peterx@redhat.com, liam@infradead.org,
        vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
        tatashin@kernel.org, pratyush@kernel.org, linmiaohe@huawei.com,
        nao.horiguchi@gmail.com, osalvador@suse.de, gourry@gourry.net,
        ziy@nvidia.com, joshua.hahnjy@gmail.com, rakie.kim@sk.com,
        ying.huang@linux.alibaba.com, matthew.brost@intel.com,
        byungchul@sk.com, apopple@nvidia.com, hannes@cmpxchg.org,
        surenb@google.com, brendan.jackman@linux.dev, harry@kernel.org,
        kasong@tencent.com, baohua@kernel.org, qi.zheng@linux.dev,
        shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com,
        weixugc@google.com, baoquan.he@linux.dev,
        baolin.wang@linux.alibaba.com, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
        sudaraja@quicinc.com, sukadev@quicinc.com, pdaly@quicinc.com,
        obabatun@quicinc.com, georgi.djakov@oss.qualcomm.com,
        djakov@kernel.org
Subject: [RFC PATCH 2/2] mm/damon: support migrating to a specific zone with migrate_{hot,cold}
Date: Tue, 15 Dec 2026 03:37:57 -0800
Message-Id: <20261215113757.1239042-3-georgi.djakov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX3fvSs0fv+we1
 unr77wHkBLk9dDs/hSRFMkGvWYnW60Kw2Ab1iWJyMZk68SoBDw7BoZGuAdyJCkyPlIfDKRE346v
 9q47zrf2lrxZclOXhwXSGH2Eu01awHw=
X-Proofpoint-ORIG-GUID: HyrPhWxCEIccxOtHc1qZGbUQVzAfueia
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2126a0 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=D52ax0ugHhVoEP9dWsUA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: HyrPhWxCEIccxOtHc1qZGbUQVzAfueia
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX4FoTbh6wUrjA
 NSGaC9cbAuu+xEwq/9aMV77T5595R830Zp89ZQ93op6Fkt96vh+a8PIOf9GOKFN0tGbVZoq9Rus
 BcRnrU5pNpFymutmJOxWLO8l+KABGyC/vZpHjetUrJtw/VsMZV1Vt585ZU9upEMqfymboQwu9nN
 1XbssMSlraajGjhD8jGkaLUCIz8PqjMB3bUCeqFdcmtf7cxvhNh0KF/HASFj+FE3UfHqaZLVUHV
 JFHLR+QtjxgCVvW+1Ju3UnIOxs2RENmtEwthO+DmaNfcrRepSlmSUzth5684Wbzc6eOUP/bmQBq
 CmXptXkOKSJ6GiXoUmIg5HOla18s3e+yWtISYoWwlDD97a2+zkeoyAb07DBZswhcPLNdpaBmwwP
 rMv+LeSXRL4iLq31SbI7pfwuIvpkOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 spamscore=0
 adultscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150046

DAMOS migrate_hot/migrate_cold can steer folios to a target node, but not
to a specific zone within that node. On a single-node system with
ZONE_NORMAL and ZONE_MOVABLE this means the migrate actions cannot be used
to rebalance occupancy between the two zones: migration to the same node
is a no-op, and the destination zone is whatever the gfp mask prefers.

Add a per-scheme target_zone that, for the migrate actions, caps the
destination zone of the migrated folios. It is plumbed down to
migration_target_control::zone_idx, so the pageallocator places the
destination no higher than the requested zone and falls back to lower
zones if needed.

With target_zone set, the operations layer stops treating same-node
migration as a no-op: a folio is skipped only when it is already on the
target node and in the target zone, and migrated otherwise so that it
lands in that zone. This makes intra-node zone balancing expressible as
an ordinary DAMOS scheme (e.g. physical-address scheme over ZONE_NORMAL,
action migrate_cold, target_zone = ZONE_MOVABLE), which is the capability
needed.

The target_zone defaults to DAMOS_NO_TARGET_ZONE (-1), which preserves
the existing behaviour exactly for all current callers and schemes. The
value is passed straight through to migration_target_control::zone_idx,
so a static_assert keeps the two sentinels in sync. It is exposed via
the scheme sysfs directory as a sibling of target_nid.

Signed-off-by: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
---
 include/linux/damon.h    | 11 +++++++++++
 mm/damon/core.c          |  2 ++
 mm/damon/ops-common.c    | 24 ++++++++++++++++--------
 mm/damon/ops-common.h    |  3 ++-
 mm/damon/paddr.c         | 14 +++++++++++---
 mm/damon/sysfs-schemes.c | 28 ++++++++++++++++++++++++++++
 mm/damon/vaddr.c         |  3 ++-
 7 files changed, 72 insertions(+), 13 deletions(-)

diff --git a/include/linux/damon.h b/include/linux/damon.h
index 99f57add0106..9136d496ad6d 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -532,6 +532,7 @@ struct damos_migrate_dests {
  * @wmarks:		Watermarks for automated (in)activation of this scheme.
  * @migrate_dests:	Destination nodes if @action is "migrate_{hot,cold}".
  * @target_nid:		Destination node if @action is "migrate_{hot,cold}".
+ * @target_zone:	Destination zone ceiling if @action is "migrate_{hot,cold}".
  * @stat:		Statistics of this scheme.
  * @max_nr_snapshots:	Upper limit of nr_snapshots stat.
  *
@@ -553,6 +554,12 @@ struct damos_migrate_dests {
  * @target_nid is used to set the migration target node for migrate_hot or
  * migrate_cold actions, and @migrate_dests is unset.
  *
+ * @target_zone optionally caps the destination zone for migrate_hot or
+ * migrate_cold actions: the destination folio is allocated no higher than
+ * this zone of the target node, which allows migrating pages into a specific
+ * sibling zone of the same node. Set to DAMOS_NO_TARGET_ZONE to leave the
+ * destination zone unconstrained (the default).
+ *
  * Before applying the &action to a memory region, &struct damon_operations
  * implementation could check pages of the region and skip &action to respect
  * &struct damos_filter.
@@ -562,6 +569,9 @@ struct damos_migrate_dests {
  * If &max_nr_snapshots is set as non-zero and &stat.nr_snapshots equals or is
  * greater than it, the scheme is deactivated.
  */
+/* @target_zone value meaning "do not constrain the destination zone". */
+#define DAMOS_NO_TARGET_ZONE (-1)
+
 struct damos {
 	struct damos_access_pattern pattern;
 	enum damos_action action;
@@ -571,6 +581,7 @@ struct damos {
 	union {
 		struct {
 			int target_nid;
+			int target_zone;
 			struct damos_migrate_dests migrate_dests;
 		};
 	};
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 47295ac44408..0ac88a5f434b 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -789,6 +789,7 @@ struct damos *damon_new_scheme(struct damos_access_pattern *pattern,
 
 	scheme->migrate_dests = (struct damos_migrate_dests){};
 	scheme->target_nid = target_nid;
+	scheme->target_zone = DAMOS_NO_TARGET_ZONE;
 
 	return scheme;
 }
@@ -1581,6 +1582,7 @@ static int damos_commit(struct damos *dst, struct damos *src)
 	if (dst->wmarks.metric != DAMOS_WMARK_NONE)
 		dst->wmarks.activated = activated;
 	dst->target_nid = src->target_nid;
+	dst->target_zone = src->target_zone;
 
 	err = damos_commit_dests(&dst->migrate_dests, &src->migrate_dests);
 	if (err)
diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index 2b5026ae38e8..2330f641de42 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -15,6 +15,12 @@
 #include "../internal.h"
 #include "ops-common.h"
 
+/*
+ * DAMON's "no destination zone" sentinel is passed straight through to
+ * migration_target_control::zone_idx, so the two must agree.
+ */
+static_assert(DAMOS_NO_TARGET_ZONE == MTC_NO_ZONE_CONSTRAINT);
+
 static bool damon_folio_acceptable(struct folio *folio, bool monitor)
 {
 	return folio_test_lru(folio) ||
@@ -417,7 +423,7 @@ bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio)
 
 static unsigned int __damon_migrate_folio_list(
 		struct list_head *migrate_folios, struct pglist_data *pgdat,
-		int target_nid)
+		int target_nid, int zone_idx)
 {
 	unsigned int nr_succeeded = 0;
 	struct migration_target_control mtc = {
@@ -429,10 +435,11 @@ static unsigned int __damon_migrate_folio_list(
 		.gfp_mask = (GFP_HIGHUSER_MOVABLE & ~__GFP_RECLAIM) |
 			__GFP_NOMEMALLOC | GFP_NOWAIT | __GFP_THISNODE,
 		.nid = target_nid,
-		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
+		.zone_idx = zone_idx,
 	};
 
-	if (pgdat->node_id == target_nid || target_nid == NUMA_NO_NODE)
+	if (zone_idx == MTC_NO_ZONE_CONSTRAINT &&
+	    (pgdat->node_id == target_nid || target_nid == NUMA_NO_NODE))
 		return 0;
 
 	if (list_empty(migrate_folios))
@@ -461,7 +468,7 @@ static void damon_putback_folio_list(struct list_head *folio_list)
 
 static unsigned int damon_migrate_folio_list(struct list_head *folio_list,
 						struct pglist_data *pgdat,
-						int target_nid)
+						int target_nid, int zone_idx)
 {
 	unsigned int nr_migrated = 0;
 	struct folio *folio;
@@ -488,7 +495,7 @@ static unsigned int damon_migrate_folio_list(struct list_head *folio_list,
 
 	/* Migrate folios selected for migration */
 	nr_migrated += __damon_migrate_folio_list(
-			&migrate_folios, pgdat, target_nid);
+			&migrate_folios, pgdat, target_nid, zone_idx);
 	/*
 	 * Folios that could not be migrated are still in @migrate_folios.  Add
 	 * those back on @folio_list
@@ -505,7 +512,8 @@ static unsigned int damon_migrate_folio_list(struct list_head *folio_list,
 	return nr_migrated;
 }
 
-unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid)
+unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid,
+				  int zone_idx)
 {
 	int nid;
 	unsigned long nr_migrated = 0;
@@ -534,13 +542,13 @@ unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid)
 
 		nr_migrated += damon_migrate_folio_list(&node_folio_list,
 							   NODE_DATA(nid),
-							   target_nid);
+							   target_nid, zone_idx);
 		nid = folio_nid(lru_to_folio(folio_list));
 	} while (!list_empty(folio_list));
 
 	nr_migrated += damon_migrate_folio_list(&node_folio_list,
 						   NODE_DATA(nid),
-						   target_nid);
+						   target_nid, zone_idx);
 
 	memalloc_noreclaim_restore(noreclaim_flag);
 
diff --git a/mm/damon/ops-common.h b/mm/damon/ops-common.h
index aabcf09ff501..6e203f4f6961 100644
--- a/mm/damon/ops-common.h
+++ b/mm/damon/ops-common.h
@@ -28,7 +28,8 @@ int damon_hot_score(struct damon_ctx *c, struct damon_region *r,
 			struct damos *s);
 
 bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio);
-unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid);
+unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid,
+				  int zone_idx);
 
 bool damos_ops_has_filter(struct damos *s);
 
diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 4104b8eb76f6..335ef24c9655 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -379,8 +379,15 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 		else
 			*sz_filter_passed += folio_size(folio) / addr_unit;
 
-		if (folio_nid(folio) == s->target_nid)
-			goto put_folio;
+		if (s->target_zone == DAMOS_NO_TARGET_ZONE) {
+			if (folio_nid(folio) == s->target_nid)
+				goto put_folio;
+		} else {
+			if ((s->target_nid == NUMA_NO_NODE ||
+			     folio_nid(folio) == s->target_nid) &&
+			    folio_zonenum(folio) == s->target_zone)
+				goto put_folio;
+		}
 		if (!folio_isolate_lru(folio))
 			goto put_folio;
 		node_stat_add_folio(folio, NR_ISOLATED_ANON +
@@ -390,7 +397,8 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
 		folio_put(folio);
 	}
-	applied = damon_migrate_pages(&folio_list, s->target_nid);
+	applied = damon_migrate_pages(&folio_list, s->target_nid,
+				      s->target_zone);
 	cond_resched();
 	s->last_applied = folio;
 	return damon_pa_core_addr(applied * PAGE_SIZE, addr_unit);
diff --git a/mm/damon/sysfs-schemes.c b/mm/damon/sysfs-schemes.c
index b0d07994f6c0..053a53079199 100644
--- a/mm/damon/sysfs-schemes.c
+++ b/mm/damon/sysfs-schemes.c
@@ -2319,6 +2319,7 @@ struct damon_sysfs_scheme {
 	struct damon_sysfs_stats *stats;
 	struct damon_sysfs_scheme_regions *tried_regions;
 	int target_nid;
+	int target_zone;
 	struct damos_sysfs_dests *dests;
 };
 
@@ -2385,6 +2386,7 @@ static struct damon_sysfs_scheme *damon_sysfs_scheme_alloc(
 	scheme->action = action;
 	scheme->apply_interval_us = apply_interval_us;
 	scheme->target_nid = NUMA_NO_NODE;
+	scheme->target_zone = DAMOS_NO_TARGET_ZONE;
 	return scheme;
 }
 
@@ -2704,6 +2706,27 @@ static ssize_t target_nid_store(struct kobject *kobj,
 	return err ? err : count;
 }
 
+static ssize_t target_zone_show(struct kobject *kobj,
+		struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_scheme *scheme = container_of(kobj,
+			struct damon_sysfs_scheme, kobj);
+
+	return sysfs_emit(buf, "%d\n", scheme->target_zone);
+}
+
+static ssize_t target_zone_store(struct kobject *kobj,
+		struct kobj_attribute *attr, const char *buf, size_t count)
+{
+	struct damon_sysfs_scheme *scheme = container_of(kobj,
+			struct damon_sysfs_scheme, kobj);
+	int err = 0;
+
+	err = kstrtoint(buf, 0, &scheme->target_zone);
+
+	return err ? err : count;
+}
+
 static void damon_sysfs_scheme_release(struct kobject *kobj)
 {
 	kfree(container_of(kobj, struct damon_sysfs_scheme, kobj));
@@ -2718,10 +2741,14 @@ static struct kobj_attribute damon_sysfs_scheme_apply_interval_us_attr =
 static struct kobj_attribute damon_sysfs_scheme_target_nid_attr =
 		__ATTR_RW_MODE(target_nid, 0600);
 
+static struct kobj_attribute damon_sysfs_scheme_target_zone_attr =
+		__ATTR_RW_MODE(target_zone, 0600);
+
 static struct attribute *damon_sysfs_scheme_attrs[] = {
 	&damon_sysfs_scheme_action_attr.attr,
 	&damon_sysfs_scheme_apply_interval_us_attr.attr,
 	&damon_sysfs_scheme_target_nid_attr.attr,
+	&damon_sysfs_scheme_target_zone_attr.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(damon_sysfs_scheme);
@@ -3070,6 +3097,7 @@ static struct damos *damon_sysfs_mk_scheme(
 			sysfs_scheme->target_nid);
 	if (!scheme)
 		return NULL;
+	scheme->target_zone = sysfs_scheme->target_zone;
 
 	err = damos_sysfs_add_quota_score(sysfs_quotas->goals, &scheme->quota);
 	if (err) {
diff --git a/mm/damon/vaddr.c b/mm/damon/vaddr.c
index 170f77f74e84..0d2aee993bac 100644
--- a/mm/damon/vaddr.c
+++ b/mm/damon/vaddr.c
@@ -994,7 +994,8 @@ static unsigned long damos_va_migrate(struct damon_target *target,
 
 	for (int i = 0; i < nr_dests; i++) {
 		nid = use_target_nid ? s->target_nid : dests->node_id_arr[i];
-		applied += damon_migrate_pages(&priv.migration_lists[i], nid);
+		applied += damon_migrate_pages(&priv.migration_lists[i], nid,
+					       DAMOS_NO_TARGET_ZONE);
 		cond_resched();
 	}
 
