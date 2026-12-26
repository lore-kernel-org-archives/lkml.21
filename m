Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278546;
	b=qaacyTIrLy3Al/wakQCBjh4I2wlS/Cq/C77RWadqgotikuvupZoeWSJvPUddOl7CaTxF
	 +bO8uyO/Tm/qzAevSNBBKv7aWd9K4ilSmMhmSIewgGBhEr5Ft6MHiCpAslrQeeQKSfa39
	 ref4THVxYOpjvdbo/QpmRB+n2qXTYBvldLHQ+q3u7BT/U8nxNBTrzp9E6f3TQ4VUM0+2H
	 qrkm+L49++38fsITirujMXjrkTcKr2j8zoU/WrFTjHjybZyLNxqTWYgkT0OL7JgretOpb
	 E0O3CaxxKvq5ldbbtaNpcOiccDdXpw1V4Gh2/QLP8CSuzdV6+qOTfxHjVj0pRER3cuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
	b=wWk2Y+f84Sq4zq1fnBJacd36NmgRY9oVptw/eVeXCfZIm58laJOF13X5/wCZ4wTPonh4
	 8f+hcfpcDm4Jh+vlRHV5MwUXDhf6Su29h1eEXeD8/64Dd91xDVFl9wAm9z/LouYVEYgar
	 32XqKLyjEjDHKtVkSQYzilOStxD4vMYQSvbFCiLm3cf15xju6nr40WmzMxQQC7CTuB4wu
	 BG+MfjoJ/wFBug8hW+0zb8hG0K6HesgEUGgZWHINNHtjszhALJu8IJcpGMM5W3PYTiO6v
	 CDBJuZY+0sxnb6Npsq/PoBx5IEV0JUjOakwjUPfkecTphE/WzbO2Rrs7FhpBhLmbxtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYwb6zC4;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE153606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE153606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYwb6zC4
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f717c964faso33510225ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278545; x=1798883345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
        b=FYwb6zC4WiWeRSJVDG9GeEPxLKuDe4JHf6rP4PwwDMGSt5TIiaGAUxaIj5VGD6XEeA
         xiyVEBUjDF7hdbh0oqlhSLwrXthSG3TZvXRbEAr1+rI63Yc9nRMwk/m13tQG5VeU+sNX
         SCFr8ZGcoHLLnjNX0CkIEu/Tme5HM5z7jb6PRQMbX1NvIVP9UlHPqMwN1VrAJ3DeMGim
         xhrDSVzpYWwScveRt0gu09+GE+tav0NEYXM0OQCbGxn5CpqHcuJoj1g3W/hJJY0pZcI2
         smmp4Y9veHfV+dtoGM9EvxTtCuikeylfNK3MAwnRT/NtEY1oVKxGbXZCZCGDAleJ2pOJ
         vFBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278545; x=1798883345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
        b=m9E8Vu29bz07JhRCMhjIr1ENtm5JElrlkXPZEU6W8qpUEqITRZzd7Szk5YGvIDTtgU
         Wob+FnddbW7pJb6y83PrkaXvWrWQZKDYtLzIDYMV88QIlGu1Vngeb0LSRQr/FH18dZS2
         EueU2Y7AhpStkUx/8PosKoRkgjTxb87XCqPx/D9l1ijtg1ByQSvoymgaixlEfqJ7dDN7
         xT42R7EUOnBzR/00+NpFBsIIgeo6sEGEcHvMlKjzUlR09/mHrkL/7g3N/39EdE78ii1T
         IwWAgbkSiAdkeqnSVYd5CuQ8Rxjd6ul1U6lYZm406x2NfavFRYaltWa38J7DpBPe1nmc
         YpMw==
X-Forwarded-Encrypted: i=1; AL+hErHH/3YbM0jFUGfFEOQsuFP1F5vQNo1/954LgCyH0hM3XJrHHum52gCXSOu8mWsabcX1F0UXflIrMyd7HiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXd4EtoVK3AEFcN30U6qgSyqrLPHkslJci0M4Jr3hdyt4aMmQ/
	rY+Ry2FARwf4LBGRbqDbQgmjmVNUKHpeNRFx7qxp221GzgER3jauMMhm
X-Gm-Gg: AZFdTZeqXd85fDRXub4J5hzahMdPjFGmSdbiMR6B5pN7Hkr4HW70g6KT4Sg21XbYXYH
	CoTk6f+VeD6oovb5oUmzzjjirTGosxxEMrZ0fvbizloRwiOh7sUe5Cwe88AhUCbLarQwNrEhTVh
	kTNUNBCuK2cJbBHtCpqLPL+5M56Orkl2KE4LVeSyaMzgnr7/fzqiD9eeQdecvlm+kqqQs6FL3C7
	vdYmTPKMdWtZWMSH1Ytj2/iSohj5Ogg9Tym61eB4AVBSP7dZaiKXAkddaxl8Z4EPelzULRcSwE5
	siCQNgyCKq6uwDxCq/AVmiQK/BFalM7E/O2lr1DkGiiN6dkUUaansj2pcLHifbps1rCWGU4L2Di
	hB3uy621nQrFtElYgYmWAhs/k3jIY8zrWmIv5+7+JJM/vQG8jfdY0xbA2tqfh4oQ8IRAO0Fzlpr
	aQWvI+jk5wu6KQIDmLS3s9K8S4gJJaChwztl4X0EL9lkHlz/5cT17Z2HSkycFB7pV+9LJvSkflF
	J+fTtguxuVIiKSDzT3qhzZAszBIZ8TBigZ/b7wG+yR9zmLXpAbX3YIYUS5Tg8g+JB2rr1Rxcv7B
	YZB2n2j4wwHUXClCs9pUlASe2/QoOkjbBu1IldeofhajlrC3IptIGOY9zkZFSyvn5fkexrZ962v
	5NpWo+eGG6iFi4ifiDTwJkJulWfO96mSkS9TZQFckmeMrizxcpdqR/4NynZd6+Svr
X-Received: by 2002:a17:902:f78b:b0:2f1:950d:f7df with SMTP id d9443c01a7336-2f77210dc6bmr116779345ad.1.1798278545141;
        Sat, 26 Dec 2026 01:49:05 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:04 -0800 (PST)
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
Subject: [PATCH v3 09/17] rcutorture: Report completed synchronous writer waits
Date: Sat, 26 Dec 2026 17:47:57 +0800
Message-ID: <20261226094805.1081268-7-kunwu.chan@gmail.com>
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
