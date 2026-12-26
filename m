Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278553;
	b=SLqKe8Ux3JazDoHvRqHk63jtf6UieXLr6/B9QscdV6UYHxD600e1IeOSAXdslDaP7TeU
	 aW9GDL5iUJ8C11yvmYhFeRy1MJ6C+p6ZjXMgRP6lszIpxR11fEsjZx3E0mYBBB5Lx7zYb
	 lNjdyAZ5WRJndcj0GQBggIcKhksOFVmwoa4rCbmpEeujujkEE+DHcxLz0OO+FDlY1JyMT
	 OYetNpgsOWwpAJcR4JYf7hWzRTV9UKlvxkI3RShhDXJEPMmZkXvDwvotngOTUDuojgpWp
	 yeKe5XXBiOmNgsnuMQXaBvuGmmKH557WU6z+W59sEwoGe/NSf3UJIUbVsq4gqlqj7Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
	b=UP1/U8mRTg90qZQWY5D3E4YUp6BbtbkL+jkwmv9gKNSKVpZ/odP3eWmwN9UDkFPLjW5F
	 +DjM9RA6lfy8FT5RDRrfH5UlAKExvA8BhsAGqgJBzRTIT6fHaLl4lAZ9nMV78JmIFtNgP
	 se5NSWZCSVNhWTrRGjG/7euV5cr0yz6PoUidNn10lII2ZOVyv7QZiiRcwqH2iiab2SiWC
	 BdKNyRXQGKsKq54UrHl4aDMs2G4IJGlvskFhDACEnqPsr4I3sloUupfbZWAq0uKO8ZeLi
	 5UsQdHYx+Nkr/tFrvNxTIBWupOcLJE5wyvfGZtysznfskP0fZeBupXYbTsK1LtgYlUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5R5XtiR;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FB6606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FB6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5R5XtiR
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f776e574d7so35187975ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278552; x=1798883352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
        b=i5R5XtiRrcBAoIYAtJ6DAL6Bq6QtL4Yl6zlZqNIO66yVYeyVEssdNtG4LBBuRUN4iF
         PcPNzckHzbf8anQMSIDkO7ScxPqLukbltkNHYfAlfshuv5i5lyB4uH9S7mXmep6cO2Es
         TkUw4Jgxd0CB3qeeMsuXDj4d6aDThic8OCUgWFAT7R+SUdD88lUQk6baItJWrG5Toe0L
         K0P11dpoHtkn7SzDqDbfOmD3PomdRstYJI/wCfhLMWwOO22oR9qrj53g7w3s2rojwRZo
         sS7DSzyz9I5pFCn0QLigBCQ0DZdwMxBIxj0EcQgeTKPE47izi+qqHJzICwY/nnoMpgER
         JqMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278552; x=1798883352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
        b=FWM0BUQplQL37CANXxpzseoBz3zce3Rsyr02fA5g/FO2ORQw3o2aQLAilLO8O/L9lz
         ZYbO7fBpqXKyLiNj4Ff4x3wyuGFJ6yz4bZ85BiUVnV6dHzyqGCN2UJxcGkWpplq9OPts
         zN2jqcSoZu0C1UbLuNob6elsakg1muQzWP2KGXAKGEFANIkprnioqKgIvLGDUONEYMvW
         Y7NWhjZsY0BUdzyEey0MhUzVzTaAtKANwWOzJTCOilZ0vHamSlpg/6hAooyxyy9Uktul
         /HPb2ls3SMT1V72ypz/Gq+sWmKBV3O0IWVBK4KHSkPA+9sDs6FSXFX2fuOVGPBtrH+GF
         /l7A==
X-Forwarded-Encrypted: i=1; AL+hErHsxxRjzszyEOCBXkG69QrifFHuWwGBv4fZMlJ/u7ODup5wNziGRlXdxDbDvMTcNh/SoTRVUBEOhteAikA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4yRS3ErbjwKRDr6cQ4dqwW64Hy4o1hv6cpELcfzeCHirf2AUB
	IvENPhw0rK1VEMdVBeoFcp4ltEr+OCK9n3+PoyW8nqt+D7RbhSict7md
X-Gm-Gg: AZFdTZdtwQWRT5AMR4Q5kX6B1ptKB2ZnrEBBaryeFVPtf4qvmQLNQWMhAuYGbZivKou
	4lW/XospldBlU1u0sMq/m9QouQcHlQcNUTlR133UVlp0Zs7pFyaWCwvdc/TqqHUnA/q868S3OGe
	byCBQ5oeRtswbx0xEsKl4axA1shJNdJqJjyS0HoJZ2hPgBS2j87O8xSmIQBh+X4vd1b2f3kGt+l
	PdfGeFFA/VeTVSeGSNDAWzKzopQIZ/6kdLKA3B+F23IjvClgqOUmRzLb8tUrG5oKYMaAr8YkP51
	At/IsolVFYSqmOxtls12GLts3pt64muNP+f71lJEJB483SxAJ9HTsBqkliOjhAZp1uQlIQN4zMn
	MsxSM4VESPF6lLfjRauaFeQLfmizevUy0l0vzuW3GOOr3/vgNYsn0FC6aiL9gt41KBaGdXtVYPU
	MdydsppuWVTKtjJ0VdRvl4/gp1PdgR19bmSYwcP0iFb5PaBm8Er0RNLuxqupzNP3uMV62Pd0x4O
	WMxhMzSXxIHriQfKsSuWsG8irNHVdAVOrodCgeKB69iA+o/1xJdfSrxdqrVHm2dH4qsXrv1/Y10
	atPRHAGB1NxXvaNIw8In5sEqc3NR5hITG50FqXk2YH+sX4pMq2JIYm6X8K6AvZPslUNu4Htm7l/
	iiB4LaoPhEG/5uuKGdl8bWxZDS4gpcsYVswANrhxXna4grz0v4WL143felyn+XFhv
X-Received: by 2002:a17:903:2a85:b0:2f7:130b:3e2f with SMTP id d9443c01a7336-2f77210e1afmr120630365ad.20.1798278552241;
        Sat, 26 Dec 2026 01:49:12 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:11 -0800 (PST)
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
Subject: [PATCH v3 10/17] rcutorture: Use writer wait counts in kernel stall diagnostics
Date: Sat, 26 Dec 2026 17:47:58 +0800
Message-ID: <20261226094805.1081268-8-kunwu.chan@gmail.com>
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
