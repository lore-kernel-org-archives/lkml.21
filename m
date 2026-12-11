Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997465;
	b=uCOW8DuSIBst29bvFruWjGdY9dXFTFetoX7Y+sRPkzR1945PkSFNhqtYOfmaJq51q8FE
	 kxuwZBLwNV/9w+m3kfE+4CFYnwRbtjsgTn+yn8OX7FBMuDycda5EJx6GMtwaTX/HpZRlu
	 TKI0YODeT1eTdDxGOT9wTb/NEsRclF6e0jLH0fWOYFQ2hEykOE9nOIOH6cRKL9zxs0cEW
	 pxZNqx0xDI6gaiJXo2t8cwOLK3KHNETuCtYixSd7daXEzXTQibmowFRM9fVX63i9nxhjo
	 h2dRehG5z5vYsqw77rOVK2aWUavsZ4dHAG7b7on5WR1+9DKMLT1+F44wLz3miA/EtXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
	b=Q2NvJm0pX2lxye/E/y7dLo2LtvFy1z2BhnD5zjMcInJW8Bo3edX9sQ7wsbLvbyDMy/Gp
	 UZ60Howvl+Mp/Q74daUGWIpI3srPKC7anhgeV83/umwUWvxM6QnV0Cm/5+bIinN2tZ0mW
	 587mfn0VQ+imtMMGFb7p3QBu0gErZlwjh8136CpATIMVMnBcQOaQiJIa93sdsjSQh4vkM
	 gA34mHJpcBG/aUV1uX21fZdqeZgWEBeLWOs1niNdXNWhtD+NM/2HD563Db4Di/Ars4JnC
	 F6PGT6aPHWi8Xfer5ljtWZ2tSLftvKuoz90HuQQpi9/RLpxmrak0BTLLR/TTJwJtteg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzZ6A18f;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FB8606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2FB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzZ6A18f
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1985339eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997464; x=1797602264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
        b=pzZ6A18fLmPcfgakCFAl+AQDOIk4FHGd3gBjY5ySuDoef+Gb4cpLxkIE+izixWeW9F
         7fSoTnGDOfQfe9ck68GLJkay1af2RORF8VmRgJXAwTH0ouQkucWgRPtSi86v98KD7yh4
         HagYGZbNQNAHo7sd8qgMdpzdBT0eHWzXFvySrUBpMv729Fmv4QT4Eyql03Yk7QTmre4D
         jlAilUy4u17YYX/Bw1S0xdFdJkrAZpk7rj+VgoXwkEVm+ywTIjhfr6Muerymbsazs7o/
         61XAmBn9gBZ0QjE7+YmUBxziBRbLU2n7kMDlTdKsVwT3TSg2j0SKt0VYP+Gq26Mvl09P
         kgdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997464; x=1797602264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
        b=aWi3anspHmSWBpHePxfKMzTIesa8+vJCPAfQ6UX/d2+Kah1kI29D+U1uzbqkraV2R4
         TEGA4a5VfUkxWr8QANaxgJUCOhRJpxQQ49iTVvgz+Sbw2YOIPB7e3d3A1C54w2MzFHZ5
         HbMpmgf4Xo/mUyiYHJ3hg1/HVRAZi2nc04C7cg/oWnCRhyAIXVBvy5GO/ZZgxdqjhaMt
         OG6hphPjERu4R6CEqcZcSyErgcvsaEYsIJf0IZLFMcfBX5wHRohLnPKgdnkRDfFpQuYu
         E1qbEBh44OVs23kBM65OXskl5slWMH3o+GR8R8EN2t/adHAGYcJM1EcZh1YlEU37hETx
         wamQ==
X-Forwarded-Encrypted: i=1; AL+hErESFOKT82hTGcucSMYcMHNk/pVa9L6qTSZ9j7OYE/7btu7T1+2jDA/w9DTVDbE4kFQLNhgZxKTzsQa+BfI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfi4gU2+B1fEAJOxiOdQG1DAE4r/crYm3GoL9xQxLz7vv8E0hW
	Ml279YKYK1F6tIv8YqoMeUO0E57CNw4QaJ0YimjPoZHuaYYKVLOuZs41
X-Gm-Gg: AZFdTZda2dXC08cPzrs/yyplVtvazjPiz50ROF4TsdA5LCicAFmOmRj1fwoM107EKTs
	d7rydlyGvJBz/uWjvWyAM0LIrodj6vRIXIRs84qlwrGu51MRB9/2Fl/n+Sg+QtW6p9tnoEbYzKs
	IjGsv5of9Tfd9EWVk+8L1KvqY4uTBQOtY6BcgafdXyTIrY3raDvBZa2q6E9hOz169vTcN3mu9iS
	JdcA5Q5xN1+760fG3t3xjvNn2g+Oopwq05jpOIdo/vmM/vIMpZ5jV7pIsLYADERe98jj+sEV10j
	1pMOHKY6+y1ztsi9WrGRkwsiWR6DpKXHnCfkWTDinhE7FNaeg9Q+ts3mewYK8XanH92lboVFOxw
	aL83QbTnHgJJWviZkz/ORH9MFRw7Gmy26RnNvtfWSmcgHXBYGJ2WzSkWL49AEp6qxf8pqdy1QXW
	U6FnjHeMpKVJQcPqzKi3g3tnc+UfRmzBa65zyrdk6Jbxto3BKxIrzllAYS+jbe9fC8GkSnF2s2m
	fyMGXrA91tb0c+O6yj4NmXzH0gqVPOKtK6AUyVjFdMLmtJEsSzhct8CNF/IyD5uHaEk9uDnMND8
	rCGrWvoNVes3cQXy8uTegVjCtULJFkCM6uqrAuszzFf0228FQEA2gz9waUKZ19Km5PnlFjQY9XF
	b1sG+mQHnv7yzRUJPeseP/Pvml8L++K/lP7vTg1ECc40=
X-Received: by 2002:a05:7301:6785:b0:386:a915:8b97 with SMTP id 5a478bee46e88-389e3616deamr2890406eec.27.1796997463793;
        Fri, 11 Dec 2026 05:57:43 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:43 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: dave@stgolabs.net,
	paulmck@kernel.org,
	josh@joshtriplett.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org,
	urezki@gmail.com
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	dwmw2@infradead.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 10/17] rcutorture: Use writer wait counts in kernel stall diagnostics
Date: Fri, 11 Dec 2026 21:56:23 +0800
Message-ID: <20261211135630.1294602-11-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135630.1294602-1-kunwu.chan@gmail.com>
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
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

Use the version and completed-wait counters sampled for the console
statistics when checking for a writer stall. A burst can complete
waits between samples without advancing the version.

Require a current object in both samples. Otherwise the writer can
publish its first object during stats printing and make two idle
counter samples look like a stall. Keep the live pointer check to
suppress the diagnostic once the current object has been removed.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2:
  - Require a current object in both statistics samples before reporting
    a writer stall. This avoids a false report if the writer publishes its
    first object while statistics are being printed.
  - Drop Paul's v1 Tested-by and Reviewed-by tags because the stall
    detection condition changed.

 kernel/rcu/rcutorture.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 8b53a68865fab..9781b7164b94d 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3318,7 +3318,9 @@ rcu_torture_stats_print(void)
 	struct rcu_torture *rtcp;
 	unsigned long version;
 	unsigned long writer_gp;
-	static unsigned long rtcv_snap = ULONG_MAX;
+	static unsigned long rtcv_snap;
+	static unsigned long writer_gp_snap;
+	static bool writer_snap_valid;
 	static bool splatted;
 	struct task_struct *wtp;
 
@@ -3433,7 +3435,8 @@ rcu_torture_stats_print(void)
 
 	if (cur_ops->stats)
 		cur_ops->stats();
-	if (rtcv_snap == rcu_torture_current_version &&
+	if (writer_snap_valid && rtcp &&
+	    rtcv_snap == version && writer_gp_snap == writer_gp &&
 	    rcu_access_pointer(rcu_torture_current) &&
 	    !rcu_stall_is_suppressed() &&
 	    rcu_inkernel_boot_has_ended()) {
@@ -3456,7 +3459,9 @@ rcu_torture_stats_print(void)
 			cur_ops->gp_kthread_dbg();
 		rcu_ftrace_dump(DUMP_ALL);
 	}
-	rtcv_snap = rcu_torture_current_version;
+	rtcv_snap = version;
+	writer_gp_snap = writer_gp;
+	writer_snap_valid = rtcp != NULL;
 }
 
 /*
-- 
2.43.0

