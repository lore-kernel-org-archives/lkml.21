Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997431;
	b=pGjU30JaIqoenCo+9sKIYRLYs9NNdcHkzBjeTjOecaTcX0Hs1rke325Zi5M3acOOEUaC
	 lpaSLET+qqMKV6voDZsQK/ilNaI8zcr+rEZaQiGL3WDvSbfYaim2/C/HMAbNXPbQTGGHu
	 XGcmB7gbXSTY9p5O7itrWe4pV6N4PnUnAE854oPI6ZF6O98SihwhGESnWBdIL18th2u3f
	 0OSSCeQ74py0KgR2rUaJiHzzDeYa6zQS1JzEwYt7EYsiNLsDKb9cS04wLi1Vm0AJdxLaN
	 PscxwbtC/z4BIfDiHAT30e5NUv0S7KJBEpkhQy7EN3T1K2uwspHzzTGdk8pWdlQP6qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hreu9bq/ZABhuEvhAAR1diDdzz2RLytuHOYesiki/N0=;
	b=AGwcjSUSF/+UyE3pe0ZX5urR/TGhvaZvtu9HWPjKiw8IgjCl9pSAv4eWUXHhpBA0qY8/
	 LZp/FKes8BMQeZe3870UV+arrtngKFBUP3mJhiIwcqDL6GDo4Fpynfmry7SU1oPFqq7/Q
	 +H84dA2YDul5CZUf4msRGAObZOBL7qNjufgbzV7/3OUyqpdk0R08LFMI1JvZ99PQwPeKt
	 yeZjBy5dBNJeIWFo5g7jDLJPoXnA+G20f/i/juR+gup1HUekCO9FLco4fhhthirOvK32w
	 3XMHEEt4kthCZbQ7St6NfIN5ZfgfNkwHPetP4VY+05+OJksZmhXiEbyf/7+oj7pdY9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4Bjlh8A;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EB7606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50EB7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4Bjlh8A
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385c497bf94so1301190eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997430; x=1797602230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hreu9bq/ZABhuEvhAAR1diDdzz2RLytuHOYesiki/N0=;
        b=h4Bjlh8A3z0ODFKiBJTTfYxUUJ+qV7i66Sw4LOGtoquzEo4YZpJqg/AIzNpmIEkwwl
         Te2Dk9Z811gq+drWeKe0ipp5MzTHhxUSOA4aADMGBaMLbU7BVtnPZpvUfRT715wMN8w/
         01yrxKEHyNwXpsXsS+7BezUwvKpEsXujmk7pZF5bfjKZrAA95wcrtInBG3gmDLIfORFK
         7IqQGxYawWf34OGi+3mgAec0fdebmFD9y2NZ6CLFpXexAowe5n/v5VipwYisz/8zCaN5
         UocAcgoIiMR6BSFvlHD3I24V0su6exB/RjZ9Uz67GKWdg0EwpszIl2J2ogW9lQYmXjAs
         dL6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997430; x=1797602230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hreu9bq/ZABhuEvhAAR1diDdzz2RLytuHOYesiki/N0=;
        b=ltR9QkI0GiK8xCzKwN8HjvDQ043qoG8YaaT61CT2nb4tTkwqszp84MsBg8ZhPQX5j0
         Svruiahu5gfsG2sDM1y9oGu6X11lggL1+oQMs20mPikM+4IVSxoMfrOITMfDv4T1dYe/
         Y6b4usG+snRK68dIblftnW+yASPK66meQDgP/7Owi0jOXC/+krT97J2ktbvRxPPmrt93
         MU+IaGHnCQaDhjWa5x/6e+K7yjIR3m4FOj7iV0GsYmDa8ootdU8+7UCay+SMGExifK98
         5mK6LDtJUoe1R3urWlICtcMlFZRAfrTRUVzBNZTeE56bcjHohkkpl77na1Q9odqiwRBs
         cRxw==
X-Forwarded-Encrypted: i=1; AL+hErFPeMNGVEYMDQV9LQH3e4oqk4zot0U1AIfI9god7bNNXj1WKqHuQxpE3IoUKLWIL4Eb8rYdb/rrylFOzPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGna7fFyhRdukZq1EmVKsZ8FQVLnQbfk2xqGisv2+ZLcpDdDSmC
	x8QzXyUvAneVass7PxFeoVcWohc4anuFx5bfn5kI5D143w/HDu/cz8oJ
X-Gm-Gg: AZFdTZcwMg0RYdPdoH/v3cRjy4NHJqVly5+MJISao593x2i8CECKthfd7TesO3UF140
	ZZ9qyvu09ML6RIIMzUn5QQ1nR4V51j2EJkmo0401gf/aU+UlquKkEirUhxbJXJTS8FDrdY+JUws
	B3b6uQ8besgeAtYZWDccMoQOAQlFbBhrUOdN4h5wFnZXWppq5jb7PDX1wJFY8qT2bcv7r7tQJh6
	E2hOH8eZVfvbX7U5JMykSsZ2MKNDLchWVLQf6GE3pdBy66U08m708Lg0NYqUYE6OTwMdyFlcSHd
	JvWX1ht7pzDxlhuZKY3cQjfuOn5sE+qKH4Pp6KL51BhF2r21MNXfMpqYFmLTA2ine4lUojIXEGf
	jww5ZrCSIz4GxFKAiQBGfbkCD12ymq71QMFnQX5gTJDn51WQK/AKoMQesX268jwkjVQ8iqy1m1a
	9fcqpCC2OLyIqz9bV35sk/F5jqtfhYxGH6yum38ZeNacqyi270uShcJWd3E3xNdSQIH9900NDi+
	wfUvAmdtSeW0xwGaO9nzLIcgq2PUq4Iu67hl8yYZnBiLRwjugTVmEpk1yAVwIs9Ho4Ajm9jXcNt
	KJd0YRQzowLxpfJcA7+yIbR1OPOjjQGEKzM6pJxjikOKWzRhBcBRxiWwLnrI2ZuuRpQqsX11isr
	xGn/SmZngLOkIxG13W1R/cWhtNgdhQvmZOiuhYqLywLUIImiZ9EAcIirtvNBGAisJAQ==
X-Received: by 2002:a05:7300:6d21:b0:384:b001:4350 with SMTP id 5a478bee46e88-389e364a581mr2606275eec.24.1796997430224;
        Fri, 11 Dec 2026 05:57:10 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:09 -0800 (PST)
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
Subject: [PATCH v2 04/17] srcu: Check only the boot CPU callback queue in SMALL domains
Date: Fri, 11 Dec 2026 21:56:17 +0800
Message-ID: <20261211135630.1294602-5-kunwu.chan@gmail.com>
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

SMALL domains route callbacks through the boot CPU. Check only that
queue before attempting a caller-driven expedited GP.

In three earlier paired idle SMALL runs on 192-vCPU arm64 KVM, p50
fell from 15.25-15.26 to 14.26-14.30 us versus the all-CPU check.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index ba379545023df..5125c0b277c18 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -1741,6 +1741,7 @@ static bool srcu_expedited_fastpath(struct srcu_struct *ssp, struct completion *
 	unsigned long cookie, delay, flags;
 	int cpu;
 	int ss_state;
+	struct srcu_data *sdp;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!srcu_init_done || rcu_scheduler_active != RCU_SCHEDULER_RUNNING ||
@@ -1748,9 +1749,18 @@ static bool srcu_expedited_fastpath(struct srcu_struct *ssp, struct completion *
 		return false;
 
 	/* Pending callbacks are a hint to use the worker. */
-	for_each_possible_cpu(cpu)
-		if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
+	if (READ_ONCE(sup->srcu_size_state) == SRCU_SIZE_SMALL) {
+		/* SMALL uses the boot CPU in srcu_gp_start_if_needed(). */
+		sdp = per_cpu_ptr(ssp->sda, get_boot_cpu_id());
+		if (rcu_segcblist_n_cbs(&sdp->srcu_cblist))
 			return false;
+	} else {
+		for_each_possible_cpu(cpu) {
+			sdp = per_cpu_ptr(ssp->sda, cpu);
+			if (rcu_segcblist_n_cbs(&sdp->srcu_cblist))
+				return false;
+		}
+	}
 
 	/* Reader hint. Ordered scans follow GP start. */
 	if (srcu_readers_active(ssp))
-- 
2.43.0

