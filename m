Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141981;
	b=Sojze2il1S6lvxR0S/kLJMbIm9s1g9Zwu2BvAulDqwnS6JtIeCS/KOaBdOpmyJMaNE/9
	 PO77yRlbR3JAH7vNDcnHgvBuyyrAlZdnv6Ua3x2gVTo/ZPGdJdNPqKXDJnJX/sZcJGJuO
	 /XnvbUvcMBpUVuxjRhhMPaAkCIHVUrub6YS1heJIQlV5R79fs5JecUHB54GHoypzZ8Gqa
	 aZ/u2f1s9jhHjvM40gFypknl3H7+Lw25dIvrNdfmmmo8wWqkY1mNMXDqF/bfqsDdEyjg5
	 dPIT+BDttooef5Oc9jhiyJqWcAl4j3COFw8faIERQQiouNK20E7f4DcBL43i1XW5WSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tV1oFUjeFr79rEkKKTA4NtSOv/5kT6c4m6yO32EfXkc=;
	b=Bs4cYScpjVIFWKCcirJM/MXcrYnepnBpUzw/8KkZCV4sDUGq2kyXqi1m1fhYxj9n8mZV
	 ZViPslpVQ9dHoycmptMJxU3Z8D0+VZRRMaEYgaYKG1DwfbOQFL8mxquAtIjEIwIJ8m11t
	 KvGxxVhWsJmnQgLqsY6PZrXR5qXEYgszyWMVArn9Owucp25AirXGiA10hi1ObQhHcb06V
	 9UiEPyDqnx4xwWs2x4buuyWmI2M0FhNdgVawPKAqO8A5QQiva2zVYWlyG71FRZS9uPhq0
	 JVOoGPZRaItA/xWMXdrxFbq5Lc7/uPypMII7ERBeREqsocJUSI+o17RTowDTonS+jRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXvd6jIn;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924BA60A2621
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 924BA60A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXvd6jIn
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3863db981d4so16508316eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141981; x=1796746781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tV1oFUjeFr79rEkKKTA4NtSOv/5kT6c4m6yO32EfXkc=;
        b=WXvd6jInspXrzi88New5qvVX2yAwiIt5OCj4icsTune7kp1NwFyib96kl2G1Z35dww
         2Dj42WYZnkDinSHTm4QxFo4AsQXX8+ePC7yNnUuxPanXX2rz33a+yCjMWKEEgLGqwEOc
         /L/vJKF68gHdiJttXCbj103pUFwSkGnv9W+xoEPW/0DM+KrcCFTDPrQRPpBP4ijSGr1A
         BgcAaAHPSv2BFR0UY89wioMybupu/SARRcnghIz13MtcO3asUbFWo0YDCZXZpfdPsdsL
         yJKR79MW8QgGDdb5T1AYmuX0CSdBxXYBrmCqlGAyfaNK0kz4akdAKGwFHdSCdddnkir5
         4eTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141981; x=1796746781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tV1oFUjeFr79rEkKKTA4NtSOv/5kT6c4m6yO32EfXkc=;
        b=iq5vTc2bPzwWhEMvAPNYa0YhVUdxHwSR7qakwVyy62LIf03XatoivF/3GfAxsAAorv
         WqUsSK1TPfnTeXPyIg1Z91k4ApZy9nasWsd0FHc8y0rgsWGxqzEkqnkvZ+7Avy6S8HqL
         Nwwkz2kAufDzebYpfOCS8sPnIbNXq2NlQ6uS6mv08H37QvB8+k6Pr7zg9SKVlx8BKUym
         oGYHO/OZeZv0i2rNLPePyUU7sbHGFvyzP74gGSybOC3bjNriucdOr904x5e7A368bFtJ
         Krc6sSIW88xGehcvqvWUWgu6PVntZoMB5VGwqpdT/eQp9hQH7BEKkunV8o9ySG8V8tB8
         0RaA==
X-Forwarded-Encrypted: i=1; AL+hErF3Qba3Ff7E45yldU1oTtk2YtX5V5QE/92zEIuMXJfbUtCXzEv20PvuS4yPLstbxZXGg8xum/Zk6iYDzUE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ipyxu17fYsA+NeyZVxM4QMv/5QIDM+GKyLf1lkZLmzUDOP+bi
	9abn9jDTQCQ/oBFk3MXAC+U5vw/WCiNnBkEJ6EBNP2g7cfFPhnXznopD
X-Gm-Gg: AZFdTZfDzcDK08Ccj3j9fNr/Q8BSbmleN15J5jg5CtaMqvhgUQtzseFtyJb9/nJec2b
	r+CWhIIdcGip1INNzI1XASVxmvwV8WZIaAttgm0DEOU9k3kYpOJj+yf86cuWfXMOW0jcGgroMUW
	1H0/WiGLLHAnJpZqGbMbojB8xu9j0Cr4fOLqQFYOkeJFPZdnvhAvIclwf05VcZJltQrLdqXqROV
	7RbajBsaq1XOU6gkpJxr4xgoqNarIq/OIVdgYitoQCAwe2ZNjDTPhLk3u+QawMHZpFKDQwKJdoh
	VxMRAYorQkZr/0etgarzLuRAU155dvZPs80p1n94s2HBbC9n6Y0HhLT+1nzIZ3hKNBwDpx0HDB2
	4sYQWKFQcpWl7mv28h195vV7yX3iKQyZ41pwBnxhG53/evC/l0Si6PAev6K2Rv5PWDHMtJd71cq
	qvrpeAGEUsRwQlsxZvtZ/YJis+4mteUOrrXUc6zXNVvWg3NZG/HS0iNm6Wb9U92RQ85Pb8kKsO2
	jEND5UgFDOISStYdzSfdK/A/ToUHysxkTVFjGMkjwdiX1+bw8aMZaQomJtSLF9zOS1oMu7zlqFz
	ZX8dFXnKScNgf0/YEsYkj7ZnRlloILMOc8j441pvjQP2mAsvfHhgcp6EEdYUK2zMd+/bNNn/jUa
	GZiBu+QY=
X-Received: by 2002:a05:7301:10c4:b0:386:d310:4c1c with SMTP id 5a478bee46e88-386d3104c52mr25852926eec.21.1796141980243;
        Tue, 01 Dec 2026 08:19:40 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:39 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 09/17] rcutorture: Report completed synchronous writer waits
Date: Wed,  2 Dec 2026 00:18:07 +0800
Message-ID: <20261201161815.1637481-10-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/rcutorture.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 397220ed7064..8b53a68865fa 100644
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

