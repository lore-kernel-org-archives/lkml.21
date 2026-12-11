Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998316;
	b=yp6lWvEjuZqwSUPLAm6YPwRwI8SneYo6sumdfKkcE48ah6af/wERO3b1iG3+ty3ywKWN
	 EmuqW3DZ/a/pWn5fn9oY7iv8GySlGmZ8LRchH6yCIURBIfzb3QmxBDwddhrF9dnz0zdSE
	 mINpflf8ZJPCWhZ4c7ykZWYKv6WjceYYoJKnA2C00zK2acSG5TEMDB/GzShrog6OtkUcm
	 HimGQvTKTPuwhfXzyIg9GkucJVXceaV3bqu1P9THsYxQUkzz8c4vHTJQshCUVqHwzXFm8
	 z9Q2YgcZYjUlQZp280dDVaKCHv+ELfZloLAbdwSpNW0I3nlrx0VtBld7cf/luqEb+pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1AczkvEVMwyiADmz9Aen/RP9scTy6HPzxTwLuS0NkCE=;
	b=niXkMh500Ky2mSfsFDFBci+9ZSKZ49WTDHvb0+GOV4lN9O/v7pSg+2o3rhW9C4olyU9X
	 Dr9y/j/ri6vQZahDs4q6J9txut1Cov8XgYoXlRptrjFLfz9rgPGWGZ2BYz8gkzGh2B1Ck
	 ZGcHh/0tUT6J421idZbTJd2TQZ8jHoQqD4yFQB+4QL7H5hn7Azb67GqcsgadiT1079Jrr
	 5xYYZRSUhcjT5CFaNj773yS1fE0oOKF1sUSBOehNgZyBDiUKDfAOm5kLMT6XwXvCIsKhK
	 YWEbiCQUH4ZN+a+Hu5fB3K22FSjcaJqpVzONtr4Rjz0LrT/02jUW+RmdgicJ2tM3oJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FV8rfAfn;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5C660A3812
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF5C660A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FV8rfAfn
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo493112f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998314; x=1797603114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AczkvEVMwyiADmz9Aen/RP9scTy6HPzxTwLuS0NkCE=;
        b=FV8rfAfnVG1FL+Rdca3CHQZc0VvkVigXNBJHBQpCH8QG4g9dguGQZvbgZ6cvlC3FVO
         nivkm8ynHhaolMMfbNnOW+jjcpYZjPnzbxOuRuU8jg0jaPJnXlfr5En67nddOO+Q4sIz
         jGc7OuwE2S3XEKgSMvoaL9fQP+riyVVwb7BUjfFrylinAmJplMhWLnRwJ5K9mHeNOwT2
         rGbHgDByoQeZbdOo03zBDB8aNrTn4vdoqr/hN/URymev5AE+PF7CcGpJa9UxPnBXkzjB
         cWSe1wrYiZm6jKuhstAF+CPXYlhHvNkPtYxxJd46CNyr2x4ahFrh1gpQDcPFpvq3g6FM
         Q0Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998314; x=1797603114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1AczkvEVMwyiADmz9Aen/RP9scTy6HPzxTwLuS0NkCE=;
        b=Htor/O0ihfIHlfulagv4Jqop07lsCjSd4FqJ9BT+C1ykXitn0famdEzbI0gS1ZyM7N
         XKb8UrBCLmviq5aDt3Md3kl4Ji7M4knpCnLHKwQ4gPMXI4Rl+uurGdXWna9ThTsj3s80
         YQpyiNZeDfNyf8m3kANkb1kSXAqTqL2UeYB8hsOSTj0l109diGyGBB5bKVdsnleLQaAd
         DYMohP3cknXNN6tlHUHX9/GfNOSlV8fNeeKyzr1jhR+N4LT9wYHNm7QTJXoNBWRNZS18
         NczA+yTNAGRztAbju8E5LCXBxK2csxNF8XfoDOhqQ/mSwr29RH4PzHCXhWsk2CjWyRPs
         cYWA==
X-Forwarded-Encrypted: i=1; AL+hErF3vjd4SlqjBzK92IYiCJhnvmqcJB+KtTithK33T9E/7bx6L0obGkrwLvt+lRYj8Jd/F2WcVrs0y5gBVbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2fvxcaVSuRSsaqAFV5u9zppCcwG8xqeJj2c5d+m2Gf/N4j8fe
	Q6RlwADF5SN/YtzrkgsGs06vVk8M7Rd3onTPGNywxb5oBurgBuizlivFnRmU6XgfMBw=
X-Gm-Gg: AZFdTZcUwAtHxQ2PBiV2NPF9ue8hY4+i+Zz7+NCheY1qD5WAxTIBXZ52HPDskVRQFUz
	MHMLcpA932Hxzc2jnq5x7ncblLgnC2NQKvpD7GmpeyMVYzYtUTuPJCitmRtASzFUSv2FkeeVgoS
	gdDvYxxf4+DoASRv1r41Cco9mm5OGa/CPrFgH7YCsvVfFeQQAiQmvuCGoXlMeA7xgSnR/BkXySL
	F7M32tOFWt77112SbQDTOgBjpxzyk9GHZch2RrBMqkxCPS7gl8zA2LOJxWI4Gln+FnhYOPIIMTa
	Fg23ClLS7slkI90b5UN0XCOzzCNpcN7kFFWiRXWZKG+KCSVyHgZ9ZkG43m5vWxLhGkgYpbWnnZ1
	iuwYt/YygWM5xMS3y/db7+05lqUBYpY36dT3asPwbjNfq+oJeHrqfy0lZozrRXYOqjEeMC31zkU
	YEDvNlC/Csb8xoIzNPPijfuMKorheMu0Gj/GXV2gYDu/3o+Eo+U9wngIBpUyAl0bJLroEPogMEv
	PW9ZfKxfsY7uvr+bXW4WhI6AuilduV16opfavSdlNv+xIRyiyk86GsLlDxLdixypVtfDGmzha2q
	yL+JBP8Ckkg/vUixtXsmWCB2pZI9N0Kbhiw+JCduQVGbTQ==
X-Received: by 2002:a05:6000:2389:b0:49d:f98f:4666 with SMTP id ffacd0b85a97d-4e399546fabmr4147372f8f.11.1796998314156;
        Fri, 11 Dec 2026 06:11:54 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:53 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 19/20 v4] energy model: Remove unused em_cpu_energy()
Date: Fri, 11 Dec 2026 15:11:17 +0100
Message-ID: <20261211141119.1442608-20-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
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

Remove the unused function em_cpu_energy()

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 include/linux/energy_model.h | 97 ------------------------------------
 1 file changed, 97 deletions(-)

diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
index 89cf109cbca6..c4f9558b58d1 100644
--- a/include/linux/energy_model.h
+++ b/include/linux/energy_model.h
@@ -244,97 +244,6 @@ em_pd_get_previous_state(struct em_perf_state *table,
 	return -1;
 }
 
-/**
- * em_cpu_energy() - Estimates the energy consumed by the CPUs of a
- *		performance domain
- * @pd		: performance domain for which energy has to be estimated
- * @max_util	: highest utilization among CPUs of the domain
- * @sum_util	: sum of the utilization of all CPUs in the domain
- * @allowed_cpu_cap	: maximum allowed CPU capacity for the @pd, which
- *			  might reflect reduced frequency (due to thermal)
- *
- * This function must be used only for CPU devices. There is no validation,
- * i.e. if the EM is a CPU type and has cpumask allocated. It is called from
- * the scheduler code quite frequently and that is why there is not checks.
- *
- * Return: the sum of the energy consumed by the CPUs of the domain assuming
- * a capacity state satisfying the max utilization of the domain.
- */
-static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
-				unsigned long max_util, unsigned long sum_util,
-				unsigned long allowed_cpu_cap)
-{
-	struct em_perf_table *em_table;
-	struct em_perf_state *ps;
-	int i;
-
-	lockdep_assert(rcu_read_lock_any_held());
-
-	if (!sum_util)
-		return 0;
-
-	/*
-	 * In order to predict the performance state, map the utilization of
-	 * the most utilized CPU of the performance domain to a requested
-	 * performance, like schedutil. Take also into account that the real
-	 * performance might be set lower (due to thermal capping). Thus, clamp
-	 * max utilization to the allowed CPU capacity before calculating
-	 * effective performance.
-	 */
-	max_util = min(max_util, allowed_cpu_cap);
-
-	/*
-	 * Find the lowest performance state of the Energy Model above the
-	 * requested performance.
-	 */
-	em_table = rcu_dereference_all(pd->em_table);
-	i = em_pd_get_efficient_state(em_table->state, pd, max_util);
-	ps = &em_table->state[i];
-
-	/*
-	 * The performance (capacity) of a CPU in the domain at the performance
-	 * state (ps) can be computed as:
-	 *
-	 *                     ps->freq * scale_cpu
-	 *   ps->performance = --------------------                  (1)
-	 *                         cpu_max_freq
-	 *
-	 * So, ignoring the costs of idle states (which are not available in
-	 * the EM), the energy consumed by this CPU at that performance state
-	 * is estimated as:
-	 *
-	 *             ps->power * cpu_util
-	 *   cpu_nrg = --------------------                          (2)
-	 *               ps->performance
-	 *
-	 * since 'cpu_util / ps->performance' represents its percentage of busy
-	 * time.
-	 *
-	 *   NOTE: Although the result of this computation actually is in
-	 *         units of power, it can be manipulated as an energy value
-	 *         over a scheduling period, since it is assumed to be
-	 *         constant during that interval.
-	 *
-	 * By injecting (1) in (2), 'cpu_nrg' can be re-expressed as a product
-	 * of two terms:
-	 *
-	 *             ps->power * cpu_max_freq
-	 *   cpu_nrg = ------------------------ * cpu_util           (3)
-	 *               ps->freq * scale_cpu
-	 *
-	 * The first term is static, and is stored in the em_perf_state struct
-	 * as 'ps->cost'.
-	 *
-	 * Since all CPUs of the domain have the same micro-architecture, they
-	 * share the same 'ps->cost', and the same CPU capacity. Hence, the
-	 * total energy of the domain (which is the simple sum of the energy of
-	 * all of its CPUs) can be factorized as:
-	 *
-	 *   pd_nrg = ps->cost * \Sum cpu_util                       (4)
-	 */
-	return ps->cost * sum_util;
-}
-
 /**
  * em_pd_nr_perf_states() - Get the number of performance states of a perf.
  *				domain
@@ -407,12 +316,6 @@ em_pd_get_previous_state(struct em_perf_state *table,
 {
 	return -1;
 }
-static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
-			unsigned long max_util, unsigned long sum_util,
-			unsigned long allowed_cpu_cap)
-{
-	return 0;
-}
 static inline int em_pd_nr_perf_states(struct em_perf_domain *pd)
 {
 	return 0;
-- 
2.53.0

