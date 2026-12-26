Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278513;
	b=eZn+Bn+bxKIcEJlCjBkl5bGbT7OzTySXJkWt52f6XnWn4C8NaRFXSBY7w+wI3dIO/cQr
	 pTn3rEUVF6qX3BVIJdoEW06pHCXlpnjVCl67BEM7632C4DGWwnXJYMGkGZS0aLVqxTItk
	 piQrvSSZLW10Dc5WBNs6YDaN2S/8h5qtQI0YiMIQ9RAFiT32brVypZRBafwfPQhQwxh9p
	 qEp2aQpbXiiyzANo6N/i59ZZ41hpG2oM7OjU+ws/gm3PlaRtdnnv95ccbFUwt54ePT8td
	 m98bbbaO/q5tjJkq3HwrL7f5NCvzd8a3DbT9MfuOsyo7N0xFh5VVEJHjuyYFhx4hTrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3g+zx5GXIUdu0qBto848jvC60gVVbPqvDXjJl8rl7YE=;
	b=tONCE5//Ocj6hIiwzAo4wlN0QklqtlVXu775gc8QRjj3Cox/8iNiqV6y6Uu6ek3fLjxp
	 fBzuLairKib3kdtRzbyMI33h46zdZguE/V1Ch1V8VS+6DFPIC/mNqc2YmoDp6rCH6zTaH
	 dVWk4y+0N+l/v9H2Sl3jPCyu72VVehpajFHcY2G3dFbHIM1JlWBDiGGJoHjravn0MkKRT
	 KpIFMus1+PlS4FqgNxSv3LiFvBoukSPyO5IJ6uBK9Rgr0I7mbJHnytmuDb1sDnR5unVQd
	 hQIFZ/LvRfapW6sX6jBIfPoqnpNJHRXL0VddEiQEh9Hox8+Bu14Q/3jtPwKOeLJRncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIC01O7L;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EC6606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EC6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIC01O7L
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f720af013eso25496055ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278512; x=1798883312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3g+zx5GXIUdu0qBto848jvC60gVVbPqvDXjJl8rl7YE=;
        b=nIC01O7LhRfReEEADM8EMgO+U/CQlmIRZWD3XuaXw0qB64SFXaP4qIkxfSEuY6WerP
         S6JZxG2vaxCB9rwc2O5Pjegua0mrs+1H4E0xV+oJ+cfKI2/rKyrYr9MwXK7ugaDx1L3F
         5U9UJeravU0alHKnloLLv1BDFQBeUb1M7Am7HXZCiUnC6QTn3YVEtG52xPlHkbNS9ZOT
         UGX+4F/HQPZGyM9l0vEUATIpzi9CcjWobk1yes/j+O+g0FZGjiXT1ETysWglhLe0StZb
         zXquBO7TTfn60kxBAlF6LN3UVwj1efwXhcskNdQfCYWIGY05T7zlUOugQ8msO/Oxtx0D
         aspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278512; x=1798883312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3g+zx5GXIUdu0qBto848jvC60gVVbPqvDXjJl8rl7YE=;
        b=w5n5DjnrAIRsxkIh3fxT9+87CiKep/5MsZyFuPXzfPyGx77t6eqxTw8hecYhBjuIjF
         xfLRH/l+Hk/0BapHDO5mCs/5nHf6g35cR2MNGcVovwnIUAWj02eJFjf2dxU/6VnAXAxu
         r3dLt9tK6mrE4ByNXO35SYIQY8qYble5Ot3UyRmBzPguRAHpRkXLs/ozDY1XZDtdy2Gc
         63n5xOfmU0PXadjgNCw7DnOb1r3NJRPLFdeog2xsOu1mrQpq7uttnaEMvvuML3DnTYph
         +OOHi5maqPTy1PInT1h8eM+O+cVGS3CtC+VP8dmuHre/gTy/DaInl0ks/TwrHv1U+mQg
         tRXA==
X-Forwarded-Encrypted: i=1; AL+hErFSK1RjYHeAlGUAYdxkT7QCPs796ZxxUdgiMW5mqYdoeG/Kw/KJTaxbmZafCpcSoD9ptNIMO7MVQUCC4Hc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzwrAleMTkkn3ENPraMaA2W+lmq0Usmm3PhT0ccdBXH/HuRYTa
	aXrBNuBrw40yAxkFL1zAr+JzBUILxMvINFI9/qnSYsiZXA3AN7Hd3NdW
X-Gm-Gg: AZFdTZeNgiGQKoL78agfv7Z7xJ0RyAjFSDLndZat/NkiTpFtcCGpHF1KbvORTvd1Q6c
	Rt+ApNL6hqB9OX4wyTJzfS5gAK4gok1fw78JKlFS6c1lUM0QIW9PC77KXV1qVH698Ea1stDzxQo
	uML1Kjhi2VkGn78X0KeRSn+a89SgffivfI5Duuy4cRdSbTgHsaMf7O9jsTTtufr14GHecWYvJIS
	2FkYgNxCkQanEOI5ahMLQ2Dx1kzpuSTZTElNXRv8WbP9S+FZDHtO0qNUZb+xUXKK9Sz9rTon0/E
	lhSzXw0Zw1f5/iax2fKP++dIfkZDFHiBDoUvlDSb4w1Pu62+q+F6HBoEUEG4TlHkEMfkTCqCbhV
	S76xdyx2HIQCtEpEcsj2SUXzs4g+beDufXeaqpbwA46ISs9ZTrKfqt8lYFRVlqf+gYgt2bl2XJg
	xl7w6g47KOOOG4UHXKvgB7P74k0JYMnuUwFMHuPdkrcP/ezG2zNQCjEFeNzVpR2Vgjt4OrQHiVj
	D12QH+a+OTmi/0LQk9HG/7GHvhcfV+PAbxilxrAxzcFFdgWYEXt27j3hc3gv+8dXtnm2hDY+hWg
	jJpTLMw7DSPuusGy+f+WzYF4gaAqn/QuVxrlKkSONg60p+4YyX4toPXEk7rT96+RY7e4nlUxXVR
	+bCkTFvkcfS7J5WV2F4uXtsJSghAPGoimGbS8DT2wxpd99YG9YFWMWo00rjGMcuUo
X-Received: by 2002:a17:903:46c3:b0:2f7:2cf5:b83 with SMTP id d9443c01a7336-2f77210e247mr102918395ad.17.1798278512275;
        Sat, 26 Dec 2026 01:48:32 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:31 -0800 (PST)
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
Subject: [PATCH v3 04/17] srcu: Check only the boot CPU callback queue in SMALL domains
Date: Sat, 26 Dec 2026 17:47:52 +0800
Message-ID: <20261226094805.1081268-2-kunwu.chan@gmail.com>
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
index b3e479fd511b6..7421ec22cdf87 100644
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
