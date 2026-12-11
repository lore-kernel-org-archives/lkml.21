Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997459;
	b=Xt61WsuWGku4zdeFQ8gIDJaV4MzWwmkJQfD3E5xSISlBR6+J7224PBSoopTqE6v/1drG
	 akz7JRt8Led4yzdCGjwqTuAu3ZNl6gLMAVEvZTLNfcJnkV6fdPoBnA10xKmHlm91zQ6e8
	 /jgdeQRBeOJmCtkqQ0iZl66W0J3gePN6XyPFh/WE1azCzMwg41EE+ksEAc78Zt7J7wioe
	 lWsJZNNo4TtTdr8QVajgr9WY1vfGEYZJcKlKCTqdPT5ZZCc6ExYMmYNjaXjiw+zV1JF4S
	 vZ47o+ph8O3hSQllXTHwG0zG7tBKJ7K40JcXr2NauWtxONXggPjuw1mwjxo/DTx0xEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
	b=43HSI8FLMRwAbgoucho47yE2Td+YDRj1OHp95sShM+82yzSj613eMDI0zbYmZQK33ujX
	 ho+Fp4jWQU5W037xwaWuAwv9PE5Cyv0qnSZuzTqh17AfA8Fu4APH633zmb4Ef85morDiL
	 Uo3QB022lkvBvibFrx46LjajhdmJsY92XBFoqQP46J9N9j8p0dkOPDRrme3P2KNt4PYrU
	 f8mnR7CR201q+Try+lQ9bDdzAkSb9ncsyt4QH1nayfBVUNmhg4pRGKvTePL4GF/1vOrIs
	 hPejTcnHhYYhkEDzPGX7Ik7q7QhuHkL6DS+2Llg2s/tAAaaLFTjumeVcSUzg+iGO7mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dBeV7zP/";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C65606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C65606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBeV7zP/
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so1990566eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997458; x=1797602258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
        b=dBeV7zP/Jatov4/IUWZAmHf/emKGqZ7J6ciqrhFlam/gYNqWD1/CJ2pdIFl9eXUVIc
         9V4p5pOXgoKelhkMOkkHvaTwwmVf7Kwpergq5HOma3jxZ8zb5NBg7zs8r617YLWg33Mp
         7sxGpAseuwXz7SMRByQz7vqetdAFCjGx/5CcBwVD5jAUfxvvCF2Cl74fe3W3M6y+7NMG
         GWdnufPWUr0LoKPGGs6Aih7DiFqruXNT/7apB43L6FPNdVQs/o7M75/K/TAtpRkGqjd9
         LKHhdjtOX+uBN4Vzi/BJLCju2n7N9MWWbkz5fT1cj249WhZAJHvWsd4pmED6AhJ8FXwn
         ZR0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997458; x=1797602258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
        b=f/VyVK+xQi6QoA7H8nlORhYt8DxG7gmTv1GAcuu+20EB7rtHARM/pa2gIvBsE1xrQb
         j1aKQ4HFIso8vjVb9+z3XYJt4wZy/txartlObtDPdyZRvb3gzEzhb90csxiakvF8YgQl
         8ofr91xDx1zFJyjrbMv/ZEqHVTc8yaUPuAqHFXQfB1/gNBlEbDpT3MrJChK5j5qJJ1gF
         SERsTCmyTjm8KsF8jlZ6Rrl/YFdzS0UKHvfUeRydMXF61UawjdifH8p1IndBfQN+XfDF
         kEfiGASeSAsnhr3Q03S4fi5uzWBQv3GxF0GeJelB8L+kZ0qYo+2XWuJnkjvdVu6ZTtnp
         v4nw==
X-Forwarded-Encrypted: i=1; AL+hErGES/pJjEsYVOsdQP0NXPNQ8XVEeePOi5q4NeqXqGMwZBn2nZYNW1RneKc7mYSoA8Bn19bfiX+Ie5y97hk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUEw6Jf890qsGAqccLb9D5JfV5/eZ6Xuxg+3SrAMQUztMBtxmb
	O8gdOzoh7Z0fHA1rrJWZkBP30paf0ECizZM7Be5Dv/TcPV1CCVd2/u2S
X-Gm-Gg: AZFdTZf44eMaxJEPQs8GOXZiSels6ThyvdIDsxznMOwQ8t/5n/I5fK3/r2I+PPG0roP
	YRjVepa5ndvOoggTOZ5m26Lp2zaQ1nNfUTPHa1od8XV7X7OlCxNI0ZF51FPnv71ivq5AjtuSuYl
	wcbTyP1FroRD1AnqfXHjgj7gM/ozkCoJ0w5cXCkV5tUWxX/aZgPlJsbxDHimF5S1ygG8nVzL6xm
	HeaNxlPRY72pLfpQH3eCrVQQKUaltnztjVZjGUC6cENKnPQJoGS5GkERbIUO2ZiHQqoCGuPHMGy
	GL8faozulMfkYUmYM3C0f/WNG/rFxY/8xyUvr0B63ALu6qRgR3YOy9TuY3H3bOUJmPuVMdl1wiJ
	ZcvFKaf3OTA5NkM/+y5hvvrr8xuiasYRxeuDVoBvitvFR+Yw4LHsi4lx55AutRhTBUE18j8IuUE
	ILxwJijaEvREgn+gmlEShuB4xVEj0us3F6jn9dMChS3mKo2oxm6zP4GYKbBJqs+5IcN6LXCu5Z8
	3TDN1+Dm1v7g6D0GoM5xCQpEwvQ0dBVpgHlL0YH2Un5MIRWhL3mlYJ34j/vkgnGavSO0Y/Q+aou
	M+UQDsOOA/mSHigmdawJ4BQBP/7YV3cKLNDmGc5O2ycdYr4YeYvxX5Yeisi6Q08NjfDPSusUJx2
	+1xCi4MDr1zxBD38v0ZsVrAW867QeKarpVaFFz5gd46c=
X-Received: by 2002:a05:7300:cd87:b0:387:3d9a:d2d4 with SMTP id 5a478bee46e88-389e35f3692mr2940892eec.19.1796997458072;
        Fri, 11 Dec 2026 05:57:38 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:37 -0800 (PST)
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
Subject: [PATCH v2 09/17] rcutorture: Report completed synchronous writer waits
Date: Fri, 11 Dec 2026 21:56:22 +0800
Message-ID: <20261211135630.1294602-10-kunwu.chan@gmail.com>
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

Count completed do_rtws_sync() operations and report them as wgps
alongside the version.

Read both counters after reading the current object pointer, just
before printing. Otherwise statistics can pair counters sampled
before the per-CPU scan with an object published during the scan.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/rcutorture.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 397220ed70643..8b53a68865fab 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -204,6 +204,8 @@ struct rcu_torture {
 static LIST_HEAD(rcu_torture_freelist);
 static struct rcu_torture __rcu *rcu_torture_current;
 static unsigned long rcu_torture_current_version;
+/* Completed writer wait operations. */
+static unsigned long rcu_torture_writer_gp_completed;
 static struct rcu_torture rcu_tortures[10 * RCU_TORTURE_PIPE_LEN];
 static DEFINE_SPINLOCK(rcu_torture_lock);
 static DEFINE_PER_CPU(long [RCU_TORTURE_PIPE_LEN + 1], rcu_torture_count);
@@ -1808,6 +1810,7 @@ static void do_rtws_sync(struct torture_random_state *trsp, void (*sync)(void))
 		  __func__, sync, cpumask_pr_args(cpu_online_mask));
 	if (dopoll || dopoll_full)
 		cpus_read_unlock();
+	WRITE_ONCE(rcu_torture_writer_gp_completed, rcu_torture_writer_gp_completed + 1);
 }
 
 /*
@@ -3313,6 +3316,8 @@ rcu_torture_stats_print(void)
 	unsigned long nmigrates = 0;
 	unsigned long nups = 0;
 	struct rcu_torture *rtcp;
+	unsigned long version;
+	unsigned long writer_gp;
 	static unsigned long rtcv_snap = ULONG_MAX;
 	static bool splatted;
 	struct task_struct *wtp;
@@ -3343,10 +3348,12 @@ rcu_torture_stats_print(void)
 	} // Same for "j", for the readers in NMI.
 
 	rtcp = rcu_access_pointer(rcu_torture_current);
-	pr_alert("%s%s rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
+	version = READ_ONCE(rcu_torture_current_version);
+	writer_gp = READ_ONCE(rcu_torture_writer_gp_completed);
+	pr_alert("%s%s rtc: %p %s: %lu wgps: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
 		 torture_type, TORTURE_FLAG, rtcp,
 		 rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
-		 rcu_torture_current_version,
+		 version, writer_gp,
 		 list_empty(&rcu_torture_freelist),
 		 atomic_read(&n_rcu_torture_alloc),
 		 atomic_read(&n_rcu_torture_alloc_fail),
@@ -5200,6 +5207,7 @@ rcu_torture_init(void)
 
 	rcu_torture_current = NULL;
 	rcu_torture_current_version = 0;
+	rcu_torture_writer_gp_completed = 0;
 	atomic_set(&n_rcu_torture_alloc, 0);
 	atomic_set(&n_rcu_torture_alloc_fail, 0);
 	atomic_set(&n_rcu_torture_free, 0);
-- 
2.43.0

