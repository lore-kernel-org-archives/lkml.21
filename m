Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276466;
	b=gwbaVwDR+1yDknN70BihXo1ithAtiYOGahbuM86KUQcCKaWM9VUyNvXqQ7BJkPZIal12
	 r+gikOdKfe1rZuRcPClxu5DoxcAXmQUptqyVOxwnbpOKRJV5Zh84erKHfETx+0aoQo9tm
	 YcqlfAz7ftcI5ElX+R6lREgYFhoL2OiOhsqImIfsqwAoOOC7qpf5fmlSG3BsQEK+nn2TY
	 9uHg8RE+cMQ3TKlhkqOqVWICrGxSLjjzHGpF7dDumINsaPXLDgX1GTkxaCfU+not+n0Bt
	 gUaR7fGpcgLQwPAL90Ht/FYY2NPpJxl7HDJF45Dh/xY6retDXPfTD4qVUwn55b5rmBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B7Eugc0RaLU7JielnmfJMLIlK53G7tu/2aBHhnYl08M=;
	b=CZXnSaeBvfyzoQKKikc+rMqJuNflPB62iUnVtwayVSRLa9l36UTysZvVraikCG0Q74uL
	 mCU/dfPLFhJFy36C7PLYtd3R5j9C3SXsBfkEFrWsY1LwqtXX3vxPhmUxTBzIJ4+/2RMq9
	 xPmkcKZpO7o+p6uJoE2bioW5kCAkLMsYZgE3pOBU/ChdvK7djvhk1I1PfHx9+AQ+2VoAL
	 fmnkV06yD4IdMB8zPZK99/CAnJA9RQLIdg29avbUUPB4jrOoLddN/6RL1vQHrAoh2e0sU
	 X4ThAZ7BVCwl6mNJ1+1Xf/zVIttgnVsR1k4MifzWBTHMg21yldnKeGHfVa5r5YPthxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH59Co6W;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EF7606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80EF7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH59Co6W
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f743644693so23458795ad.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276461; x=1798881261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B7Eugc0RaLU7JielnmfJMLIlK53G7tu/2aBHhnYl08M=;
        b=QH59Co6WXnS9uEDTSjqnHomhGEy9akUns4rNP0oFLtJsBZunABA9TE8iggbMzJbWQc
         TqtVucbLMbmfXyb/a7ECDT7g4kMfUlwR6h/Qckdg67H6AKYgrycTUnaFV1SE+sKu9/8J
         wkn1CDuX50LJPz8YRCT9tx1SatzSI/YhVmXnuRzcIzVxJNDvs1eLKt2b2N6JLVMW2UBf
         DxiuDs33rK/dc791+uTpgQ8NarBXQIfLua1YmsH6mvmk3Y9EjXG1dgziQf0H9SS9uLas
         o+XH7FZDcF38NK39BlAp0oUxLMzX+ICNM6Vy/+673befc/veL9K0JpB8Wb9Ju1zJDsdI
         rItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276461; x=1798881261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B7Eugc0RaLU7JielnmfJMLIlK53G7tu/2aBHhnYl08M=;
        b=g79swDA3yup4WFoCteldTeT3pNSBlFklS+VvvebhPgywXlr7LYNCAPtaEHt8Y01DsZ
         0N37R5Deo57kg1g6DDhtRnF5NoneWwzD9lnxqpfVxlzFDei9UYeeDQqmgGBbMjc3I2hQ
         5/yfRwW6yOPf3S4gBYTWX/Ww8O2nZHBfsUusYl2QgcZNJuhKMw5IZbx+SMvz7k7tVhr3
         VMPRLsEt1UWmFCyTdCxo1iGNatEY8sYPv4QSqPIdxtXYVvI0iK4J7Dfii/mLaORTcYly
         scUnKSB+QgPJRimUlyJoXsnIVisE6bmaNv6Nj1Z2Q41VTpcKWuuJyGtGlw6njEqLw0n2
         mmPw==
X-Forwarded-Encrypted: i=1; AL+hErErg7QKCh7lRbu7ZGcxrDntO6UmWoNeHOs3b8gQvIUqpaiXl7BkDw4PkCL8vFKn9+f0xaqI1pxEDJ7RsCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzO2/29CYjuVkSj6pVgwEKzA3TS5j6Nj2mdyCrBJrsaHg1eg5j
	0Nv2OgSK+scKwJWUh5G8u+7Hj6p0R/3sO8DwlSK4VTQ6Rcnu7ACjOUKD
X-Gm-Gg: AZFdTZfuWmkW0r5Az+XWI37m6XyBw7oAVTOqsE9JkcQ0F9UVtOmkeqFG8A5aAvcJfDn
	RGtdp1Jj6p3VPo+8JO6fb7x1KCl4HUAxqVcIcJgUzfTY3ye8vmneH4c6SIKqxrfb6bCecCoZOdH
	+qDG+/uFIYumHPZ445Nan4Ob4+NFZD29EPGfsHfiOVeepamWnjToTbinxSeHBEqbockSlIl/rSY
	NPfSPwNbNvMYkumbKFuq3nRV5x56IZNdP39MrVX20HnPSotZiA9E6kzfmM0tpm02UKSkyRWZajQ
	wHWVtkponkav+uM4pwnI6M9S/w6jxoFiZ8Pl2Cj8U0eHrVktryAyhstgYfBs556xnejEX2YnpVa
	31ocl4eVSVNVe1HXaHiz4sgjBSi6yw1L4SVaxnjyuZuASyfuIfTv/1vL7MrbAa8fUii1lFRexrI
	ytvVlKQa+4/HoUWSmEOVhyvPVaozxtb2QvxAodBPzw4Wq1vcwVEW27lUf7R4PphFXis1IuV5ent
	CGFEEEzHjys6rZadYg6+XP+D02erC2FgN7vnIh0Y5Phaj5F/Qg3MpHKopygb/k6ddtQKoeUDQ/R
	cHR6EQFiLItYssOR9OtdPAq0rPSeU1q70Xn131FY1pLUuo3xI7jSHqueem2QnTnWE/BjBcfvSKr
	TKKFDklct4F/SM7f2XhuTiq4bYNRcsew2QeIBsgVqIjXmx6vgqVTSDxH3fA2IyeRQQw==
X-Received: by 2002:a17:903:284:b0:2f7:2f20:790a with SMTP id d9443c01a7336-2f7722fe7d9mr128114725ad.32.1798276460718;
        Sat, 26 Dec 2026 01:14:20 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm115557315ad.35.2026.12.26.01.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:14:20 -0800 (PST)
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
Subject: [PATCH v3 01/17] srcu: Move callback mutex acquisition to the GP end wrapper
Date: Sat, 26 Dec 2026 17:13:39 +0800
Message-ID: <20261226091355.1070781-2-kunwu.chan@gmail.com>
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

Move the srcu_cb_mutex acquisition into srcu_gp_end() so callers
that already hold both mutexes can reuse the completion body.
Keep the size-state load and mutex releases in the completion body.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 75ff54c9025e5..1ab5a1cdc1635 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -983,7 +983,7 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
  */
-static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -999,9 +999,10 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
-	/* Prevent more than one additional grace period. */
-	if (!is_atomic)
-		mutex_lock(&sup->srcu_cb_mutex);
+	if (!is_atomic) {
+		lockdep_assert_held(&sup->srcu_gp_mutex);
+		lockdep_assert_held(&sup->srcu_cb_mutex);
+	}
 
 	/* End the current grace period. */
 	raw_spin_lock_irqsave_rcu_node(sup, flags);
@@ -1089,6 +1090,14 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	}
 }
 
+static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+{
+	/* Prevent more than one additional grace period. */
+	if (!is_atomic)
+		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
+	__srcu_gp_end(ssp, is_atomic);
+}
+
 /*
  * Funnel-locking scheme to scalably mediate many concurrent expedited
  * grace-period requests.  This function is invoked for the first known
-- 
2.43.0
