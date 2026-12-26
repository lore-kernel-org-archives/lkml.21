Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276468;
	b=JD9ditbti10tAzGnUs2JRsFA0t+A9EbQgEPV22w4G9YGOQc+cCl9LlAloSI6cdVDoBml
	 qe+FmGwMa6z9au9RLU5jv05Cx+MqorC+M/s27mdLqgh996BV+UHaOYJGodJ4F537Hprfn
	 SlRLGOo98/qVIdJwNii2vjfH7ZLuuOrh+A0PesC935OOMirsunonpxadtvYSman0Lv8e/
	 5E3+sVS91+ptDfU4SdByWZoPJUXhjoXhes+qr8Qrw/oAo1qx6vemAJkuDVyX/GgeBZ8xC
	 jywV32F5M4en+EPGjWtOUsG6vZ5k/XaLwNw+ezZrbbdhJtt7BLx2zb8l4p+G+jbDt4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xagdQRM3z77wkdY5eVe9yTc8zm/9XO7n19qyQHSC2YE=;
	b=tyrqzCy1gOuunEqet9wsXsixrHP7+rYpImYligK78rZWedYSoD+m1waMf5z00bzP2UVF
	 qxUnov77YQK0ajmBrrKaS4i2Nj5jzYweZtXleZKnkXZNWiRMI01cuYKNfBdrrKdNtmeex
	 NxlL4yc0VEecj3edZEWHbpGNUSp+L1hQsoS49ugDV3rOiV+rwYZzfruFNy5rxwuJqaULv
	 kQrf/wMDBs1l4zXNTIkCuKk9penyc4x5YQsUU5op/xJ/OgpoLd1F/0MqWRQw+QAOsmuaJ
	 nS8xst9S1dB6DTkETL7yleCbsss8bElMOth70FRcP8FO0DFU4AGeex5F0XkmDLHUYoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlpqnTfc;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1EA606A32A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D1EA606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlpqnTfc
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f776e574d7so35051905ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276467; x=1798881267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xagdQRM3z77wkdY5eVe9yTc8zm/9XO7n19qyQHSC2YE=;
        b=FlpqnTfcyp0gdHd39Gw20wzL6lWn7Ia02LT7DWvnrQdLmQy7qO46GUZ4QeCoYYsmkS
         HZd1zktsL11LfO6+Q9HaPmCFLxPK8Q/hZpUyHcmOagwu+pcq9wc60RVInZj7YSpgLdk7
         f6LP8L8/oAgtiefne3VbER9lgCZXZNWqEINzcfnU+sots3WUp7krIH3AbPca1gkugecd
         QeVWZpPoBhqOk7mh8/1QnVLhKyB3KTQR3/RSv3obNi5k+8TOLVijTMlcI/OL/sf6Wjhh
         RgCw8iDv/TJ097h2fs1hUGFnlb80cEcPYp5VHuWGLYu6AQNruXW6VW/FPEb6nnrlc16l
         KxZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276467; x=1798881267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xagdQRM3z77wkdY5eVe9yTc8zm/9XO7n19qyQHSC2YE=;
        b=nq37Q9eHjy0QfZStXj8+yeUxDhW3fqldMpDESTPEdoPQy+117dklQ3p1LD8WM48pet
         /JwcYMhaDM2fEvBwPrkyL3Rp5SFZY/BIvDQGTcqGwr7pFhLtfgeXW1CeZ/2JShEYcHuM
         SO/XCHFzLWPOw6Z2sJaCt9uErwUwzSXx3DjjV5ddNgzR23CYB6F2Ho8svsuaonogG9Cz
         /3YRDWBkZkAuulmZJkGdeNUtjeRR+18F5n70NZ/RYxd8GtRC+4IfNKKqntEjrMtrFPtx
         uh5phtRHsJCnv/mZBVijFG9jsbYEG0vgm7HSjNN6HKkGkW2/sK0ewOzoMs1d8YSlfYlx
         atKQ==
X-Forwarded-Encrypted: i=1; AL+hErGXvAeXhgZ1pmvS3Fz7otsIyWrY5QoJswhxLhCo/RMyRtA51HL4dplS0VebClMDr4pHjZRrUN6zvAvmFGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTElovbkilbIhQbvKtxVaUzJOAaOjP+Hs3EJFt9+tVtRQ5SvcN
	IzumTFYztddG7r90XfYqd6l93G97gG8xr7h0JPJD2XZTR4ENHqMSw6wG
X-Gm-Gg: AZFdTZelvGkW1JMtl2+gQRWMzzsfijE4AgZ9XjoJDHU67NlH3n/KuqMsMhBKM5nFQe5
	pnOByuNdyLruBwt/VKciBKAgu8pFWyFUJP4kUb/1rKfD0o0oIZuY7DIoaq+ndLIpcCUR/Z7YLbP
	SMs5rzQle6YbvboCastzU5VjwpXCkCfvaK9TlRYxoiWlEIkQ3dX+8k5DxFieWe2T/OENGrrmaTB
	67BP6OwuGTtlpt8ejAJYIu21TlEehAG2O4UjSPBtehNvv+ow1OmwhQnVNLcGNfuqMq6ObRdaIM0
	ffu05EG0x36CXE56uUw2pB/mVl/FnY+74oVK85Vb4KmuaGwY11c3UT4wO2UPmlllrqhSh/OLgOg
	Kd3sL7+XSHSeyjg3n2AugbeQ0kYMB9ul/agNZPkt/c85wJs3MTxojfzRPURQIvM4RAX8HQ8Mwjt
	/nvHVQVWIAIA6ZpnI7xenUFk51ZCrKcH79aJKvccF0NZW9+2HOCjmTQSdSa0T4LkFsLmeXqBVnp
	OMAaw9JUn14apFXgNRGGTGJE4XYp8waj9EEKaMPuSDP4/58WLDKz07J8yIvMrxBVpWOd3aaNNmd
	+xDkypBvl8rfehAZiKiWbYiEcviZJCj0PNnjwql2GzLwhWAjB4BL/+Bf9iYfRltTpH9/qCzCXcj
	WGxQMpdNkc3ZMWRqzkqFcyRFVT+I0muVBwnwikBeOQot5ayiQQ6wA7Wv+nDo6Wcm5zA==
X-Received: by 2002:a17:903:230f:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f77210e902mr128553075ad.18.1798276467391;
        Sat, 26 Dec 2026 01:14:27 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm115557315ad.35.2026.12.26.01.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:14:27 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 02/17] srcu: Let GP completion take a size-state snapshot
Date: Sat, 26 Dec 2026 17:13:40 +0800
Message-ID: <20261226091355.1070781-3-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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

Allow callers holding both mutexes to pass a SMALL or BIG size state.
The existing wrapper requests a size-state load during completion.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 1ab5a1cdc1635..16b1a6b677e13 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -974,6 +974,9 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
 			srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, cpu), delay);
 }
 
+/* GP-end sentinel, outside the size-state range. */
+#define SRCU_GP_END_CURRENT_SIZE (-1)
+
 /*
  * Note the end of an SRCU grace period.  Initiates callback invocation
  * and starts a new grace period if needed.
@@ -982,8 +985,11 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * instead prevents more than one grace period from starting while we
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
+ *
+ * SRCU_GP_END_CURRENT_SIZE reads the current size here. The fastpath
+ * samples SMALL or BIG under both mutexes to avoid allocation.
  */
-static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -996,7 +1002,6 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	struct srcu_data *sdp;
 	unsigned long sgsne;
 	struct srcu_node *snp;
-	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!is_atomic) {
@@ -1022,7 +1027,8 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* A new grace period can start at this point.  But only one. */
 
 	/* Initiate callback invocation as needed. */
-	ss_state = smp_load_acquire(&sup->srcu_size_state);
+	if (ss_state < 0)
+		ss_state = smp_load_acquire(&sup->srcu_size_state); /* Size-state publication. */
 	if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
 		srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
 					cbdelay);
@@ -1095,7 +1101,7 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* Prevent more than one additional grace period. */
 	if (!is_atomic)
 		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
-	__srcu_gp_end(ssp, is_atomic);
+	__srcu_gp_end(ssp, is_atomic, SRCU_GP_END_CURRENT_SIZE);
 }
 
 /*
-- 
2.43.0
