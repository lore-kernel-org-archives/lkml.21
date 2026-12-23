Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997205;
	b=0TcSgqqP7GFu+t9+KQ0XjSlEaXHyWPZBq+gy+HqHaJctYuTmqeEcxEbAjozWHaqBKNMU
	 L/UADvW/w4oUfexyTvNSaclKHa0/NZlk6IGk3kaMkA6KHdC5j3gmAXu5Pq4H4QlrkXp1Y
	 RrHBiO+mvSEOZy1ucXf3J1rwqjKzhH/EFN0IG73f9RcWBqtapZL4uxjefDqcurUjDDM6V
	 iEMb4nrQam7/U36mpEAkoZYf2XG7joJ+4qjTCRHAxobjpUWdBrpePRVTSu8zQqGEv4kw2
	 1Jv2DijONHlY4yfkaLbLSHWFfQtLTplH72P5yUOxxNmJqJvdZhlu6h3joKdtsh+5p0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=;
	b=G2n4fii1KJ6+uIfPkcotL9ljWTPy8lUWc4Gd0bghS/M+T2/yhA10RPW/QOKRGmq4zEfC
	 oUpdsMtW5qIpSXU2UB7qvvDBVxCM6x8HsMRUfxop6CcxRVs8/kZQmZVPBC/9mNaxwFBfX
	 WIyHrc1sv8Rane+3X7ZYIbs5LQ9TZiL9/+54JPqlcNyu+CCXRpHqVmAKzMpT6psWTB7y5
	 OBvnaAW/BHfaVTJWncP+D5WwMhNzgztX9J8Tg2b0kho0wFhK929PrrH0QNKFCk88qDciD
	 quDPYDoW1gUXv+KswXyj96d2G64n7Py05To3s13FsYqsvGIF+peb4+BFuCy/T1H5h2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="jHa95/YU";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1376606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1376606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jHa95/YU
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso993579b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997204; x=1798602004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=;
        b=jHa95/YUtyE439SImDXhVc/gAzZcpWf23RfRaj93iBoNdtZNSjPRn7PGa6vbr7/Pwy
         yLpifcCsbmBjf31238B8WF4aAhM2N6/V0sQrfRIm9/NZXXLZD+dpKA3Xw1x+NXM/3t2o
         vsYeF+y+7WFI+OVmG9ZxQcGMCIjrvGkBRi4rZednQGqdIYdQj2BRd6WMVMHK1vlniX/L
         Soq6n6wiS3eXemzReabBJY93/+QU6xe10Wh6mlIhnhRHSIjpHTeOzveZYqEgMpoNxuq7
         rylMSMp4TkcEIrEdd3Uq1uagbcbt+WP/PKMFJyjDds65VI8Upuk6Rc4HxJoSVhYAidvg
         j1vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997204; x=1798602004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=;
        b=kC8tmcPgwxUUom4qp1MyIhleNf9PfpLrP6VSPHX3DM7T/F3pHPzTiVm3evhALYD7ns
         P6lzOymcrTxoIqQi0qAPShXtYra5ckVkSvpHjksCaiMyHPeSbLFuQKrjtLdwhzt0glrz
         LM2JnslhA3tgcIruR+/Zkpo6Jh47j+nDWFHc4JJeBv2Jv4rYsz+WJobbJwacvU9V8YF9
         QaTwq0UxtzNdcnwQgNDUbwBKzdZGjlcMsPtjC7J2CWWBgw7qE+SVSj4bMocK3iymY+/u
         OZmUmHE4mbQU6NsbBvAiPOw1tAI7L78cPCmsOVKB6Hjd+D+2Qp6+rwWNhO1T9Z1hivE+
         8t9A==
X-Forwarded-Encrypted: i=1; AL+hErFj51TjyBO0jT526DpyEmHvUSLGbayCpsJ+7bakZEkY04Bh2M57pOpH8glk4mHaDMaCXkxJSQL1KBE4Pyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZRXBpAEJ8bK7O2Oz+Lsu2nFmDUUo+m6vJNSYYPrH3D+hlztHM
	qLjYc16/SSNZEcc/nXBU8px2PxREb38xUNS6wRiBLV40c8Oo5aNgngIUqiZHLaH4Qhg=
X-Gm-Gg: AZFdTZdAtkVpWAP4wFVZIclNA2cZYyZd9b5bH/kgHNulCsnlh5hzTLvz3HC4WRO4M+g
	Jyhl6a5p38KNnEENd0efZm6uQ0Nf/HdMTjly/bNrGHAB3aFMRqfY2Upd2ZY2onLnykkYdW9eA52
	eSZTsS1GVhnQM8kmVug0XzpQTqgpz6bmSpKqZziByl//+7501CYNT5+rfCvubVlx+ZHSNkRTV0k
	Cm44Ie4DYOXk8bOQmDdcxc54FfLzUZh7MFcM+IAZNnwfLjjIgztYn3HtpKSNEveUyZKxcAMRbca
	EUHlOYbDzmJDq64yPmqKoSVfX89LhjpLcx3cE/eAdRPMxIZkQAqfbVgK4Lvh/7lAdkzcU6aggfN
	9INI+nAjKoXYT7riN3/p4+8OHZsKOR2Bk3zuNnCtx52BNCYWraPQd4Vo0G20uc8TCxexra+Y6W5
	GDEIJRCHn5jM/AMViWv0XeYWtgga3eZ5eAjeoCbpBdfx7s+pSKDOGgbsny3NWibhTbFbw/a9O4p
	R/lK4p+DyahkdUrAEAQ9GSRIk2qeib1fROWO79hnYDvILXFpxn0yGEk2DndBPLP7PqIG0SD4C3d
	6IXRu3Dal0IIE9X8GITUhodvoFyCTQ5tRogHSBBbxpCBu7q0vS+zJlNWuFf9O89FunehSyY42uc
	O49E3uiBHrgEVkWXVgSnQDdEDx4j+d7NJjIY=
X-Received: by 2002:a05:6a00:844:b0:8f2:3d03:83e5 with SMTP id d2e1a72fcca58-8f274df6e7dmr3790759b3a.58.1797997204072;
        Tue, 22 Dec 2026 19:40:04 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:03 -0800 (PST)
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
Subject: [RFC PATCH v2 03/25] resctrl: Extend the CLOSID range for policy groups
Date: Wed, 23 Dec 2026 11:38:58 +0800
Message-Id: <20261223033920.69380-4-cuiyunhui@bytedance.com>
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

Hardware with ID mapping can distinguish more requests than it has
allocation entries. Let policy groups prefer those extra IDs so ordinary
groups have more room in the range they can use.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/rdtgroup.c | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index d7653e70e..7d515443e 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -146,16 +146,18 @@ static bool resctrl_is_mbm_enabled(void)
 static unsigned long *closid_free_map;
 
 static int closid_free_map_len;
+static u32 closid_legacy_limit;
 
 int closids_supported(void)
 {
 	return closid_free_map_len;
 }
 
-static int closid_init(void)
+static int closid_init(u32 policy_count)
 {
 	struct resctrl_schema *s;
 	u32 rdt_min_closid = ~0;
+	u32 request_count;
 
 	/* Monitor only platforms still call closid_init() */
 	if (list_empty(&resctrl_schema_all))
@@ -165,14 +167,16 @@ static int closid_init(void)
 	list_for_each_entry(s, &resctrl_schema_all, list)
 		rdt_min_closid = min(rdt_min_closid, s->num_closid);
 
-	closid_free_map = bitmap_alloc(rdt_min_closid, GFP_KERNEL);
+	request_count = max(rdt_min_closid, policy_count);
+	closid_free_map = bitmap_alloc(request_count, GFP_KERNEL);
 	if (!closid_free_map)
 		return -ENOMEM;
-	bitmap_fill(closid_free_map, rdt_min_closid);
+	bitmap_fill(closid_free_map, request_count);
 
 	/* RESCTRL_RESERVED_CLOSID is always reserved for the default group */
 	__clear_bit(RESCTRL_RESERVED_CLOSID, closid_free_map);
-	closid_free_map_len = rdt_min_closid;
+	closid_legacy_limit = rdt_min_closid;
+	closid_free_map_len = request_count;
 
 	return 0;
 }
@@ -183,8 +187,10 @@ static void closid_exit(void)
 	closid_free_map = NULL;
 }
 
-static int closid_alloc(void)
+static int closid_alloc(bool managed)
 {
+	u32 first = managed ? closid_legacy_limit : 0;
+	u32 limit = managed ? closid_free_map_len : closid_legacy_limit;
 	int cleanest_closid;
 	u32 closid;
 
@@ -192,14 +198,17 @@ static int closid_alloc(void)
 
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID) &&
 	    resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID)) {
-		cleanest_closid = resctrl_find_cleanest_closid(0, closid_free_map_len);
+		cleanest_closid = resctrl_find_cleanest_closid(first, limit);
 		if (cleanest_closid < 0)
 			return cleanest_closid;
 		closid = cleanest_closid;
 	} else {
-		closid = find_first_bit(closid_free_map, closid_free_map_len);
-		if (closid == closid_free_map_len)
-			return -ENOSPC;
+		closid = find_next_bit(closid_free_map, limit, first);
+		if (closid == limit) {
+			closid = find_first_bit(closid_free_map, first);
+			if (closid == first)
+				return -ENOSPC;
+		}
 	}
 	__clear_bit(closid, closid_free_map);
 
@@ -3202,7 +3211,7 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret)
 		goto out_schemata_free;
 
-	ret = closid_init();
+	ret = closid_init(0);
 	if (ret)
 		goto out_schemata_free;
 
@@ -4082,7 +4091,7 @@ static int rdtgroup_mkdir_ctrl_mon(struct kernfs_node *parent_kn,
 		return ret;
 
 	kn = rdtgrp->kn;
-	ret = closid_alloc();
+	ret = closid_alloc(false);
 	if (ret < 0) {
 		rdt_last_cmd_puts("Out of CLOSIDs\n");
 		goto out_common_fail;
-- 
2.39.2 (Apple Git-143)

