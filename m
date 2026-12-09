Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854153;
	b=lCFfPHmNqzXY0F0bNYxKy10TAXpFi8M9twwnnS9+Pc7mOHWXSZgWSYXzeR7AgJgE7zhV
	 EZ7fbDv7Ob01Mr5I5dXIGenJZmzF7hlY9icwB91kZJk5Y9QTwnQdUkEcDveXMJ1X8vP06
	 /NRb5YVZZREvOqGL5Zxkdx64dP93i269cGHqiU+owU1NdGcvInpDa8+mjntrfudcF3UIQ
	 oX/Bzzr27/0ZaJMSEcA/6VeNeCLzsd+q4P2BY5YIT3zKyk/bjksuCqQ6AF7OCbHlFdnyG
	 qK2jaxuOgwSNdtcgJHOExLaUTVEKoQyhcEmuKObcD3Tyq4wPP20hKBl2srjqEr/XI3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854153;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=Ts2cBIL86J/GsoWdpeFLSw1hpsvZLSdO/zhtNIgvyjM=;
	b=M5DS9vVd+uX00ZqIvC7W1j7rDphqveMC2JSGBSAjUmFT9M8j3BdS0gA25hdD/n0u4lQ3
	 lHbEC2kSo7PXl2gwsoYHUtvRQhsQclbQCaEOZ+Bssi14g/QTxFR9e+cY0zZEH3niYUXy2
	 8v9mQgRhJrRMl+OxuLwih2BO0BfD6TSngm8v6e1LZEaN/iYj2KdTeyHijputWzMlvBQx4
	 Eq1kNemj4zbUrYLvLSiQzOiOxfsTdnJIl3PY+WPl0cp9vjwSfeO6zeXSSi1fMcxfWugXI
	 Let30cGHKFxppKENricc7gnc9aUwZftIdGBK20OH5SpFYUXagqPTnd6iF6lXnV5/6nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y1TGIgJX;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ecWbYQHh;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276AA606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 276AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y1TGIgJX;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ecWbYQHh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796854152;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ts2cBIL86J/GsoWdpeFLSw1hpsvZLSdO/zhtNIgvyjM=;
	b=Y1TGIgJXm8P+TKulXRFIsLAHBsQWJAl9KxBoj8BLcNub4FVU9cacFwv0XXiX6FpiBfv5rS
	ewC0g3ItfeMArKX4Va3Vp/bUlFvZYf3SSYqjrzMORBM95R++dl3vfL/+yJUndKUOmQ8h5f
	Dutcc0A4G2k6cbjC3kPVnL8O0AllAJQ=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-376-x80iR9IDPBOAys-IkwKvMg-1; Wed, 9 Dec 2026 22:09:10 +0000
X-MC-Unique: x80iR9IDPBOAys-IkwKvMg-1
X-Mimecast-MFC-AGG-ID: x80iR9IDPBOAys-IkwKvMg_1796854149
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e011829easo827535f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796854149; x=1797458949; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ts2cBIL86J/GsoWdpeFLSw1hpsvZLSdO/zhtNIgvyjM=;
        b=ecWbYQHhGrmEcqnZ6SFvpn0t+toO0aaTCLDDjagJ1rKDtVKexi/cvCVzVdOZvrTZiv
         M4sQ0yj7oDyShiLoAFEV1nyiNKcJ3GuRCRNFUnNajhUrCNpo9tnlewM6ywZYbpMsoYHP
         Inmi5WoFOuIQ/bswZHUMtGT8125LjDkGxt0oTqRJ+Gun0qjojtuIl6tsyqo6OP3Re8Rl
         UEHef51GIc7bz4qDNrJOsLOtXLo90MFBeS3pVsP+nhIt5ghW+pOfV/TpZAnSD8YUQnET
         i6+0Nm21C9LFOGC+rchoMu4kIoy3feznEL/6ldjk5wH+SBPb81t21oKrX7LOe9n/prId
         Ptpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854149; x=1797458949;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ts2cBIL86J/GsoWdpeFLSw1hpsvZLSdO/zhtNIgvyjM=;
        b=bOMT1NSg47H7NhxUwuYsGdTCrgpDxlbP5hy1vTU3GuWPUbdyMv9dBMzQYL9usPHbI+
         VQVrzmN6RNBQWuNeUKaxEt8tJfFx14o5iarOXcVXIZ5NM0nfx6QnWC5u68OzAshl3QCl
         iyYwekrWHivUTqjM+ZhWf1NP5Zdmx9eBjaD+eKYG9YVDLa1LK1JHw5HUFGYWKjhVj85K
         +xkZmnDikb0VSCB7qq3gMdCHI166R//YZuqIDi9/CQDyBMWlRx3eyuH0syXImJ9js+tX
         RCLw736AV//L4daEPEQs/5y09RLxAklLhJxn2QUaI7LTvruCfQ1YcFH/1LgKPyDABSbg
         U6rQ==
X-Forwarded-Encrypted: i=1; AL+hErFkTeUxgg7pHDJX2LLdO86mYsPhwOoi9g/OghZlLSV8jEBEOV+FZCs2YMhQliIdK/Cw3UEXR5zJcXqEegU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6WeR26/SHBTXW8dlF6hJU5yzvrtQhSKn5omHcSv1p8dCvoGYD
	kFhvtoek6RTE17AfZscpv62vmANng0qnGktN0I1mC5dlAPIpBXOsBivWPdMSP6x6dIHeHxZKz5C
	yV0AhjfzxO60Plovk9xZAKIFNBEaxdY/pPrP0//0X5LtaT75aB3oGkKHyYwAnlDt5kQ==
X-Gm-Gg: AZFdTZet7VfeY0FVqo9lTXvhDXnRMDJr+PMTMjxADXvNm6YzPD6ddDs+P6VzR9hbYDP
	FOlbEJg9oGgkNkBIcV+ieB82yL+9leiK8D2H71TFLy2soFxWsG51uS9wH7xNTitnAcuHaem+Vjs
	mQdwBz3iPjwVhFPivnc20xUQuHUbjiuSrh4UEBY5aYZSPDWiAsEpiq4POln2FI4txtfb7xHTYr1
	NFMjZqNofwEWGHV5E2+EFqOTy1xYdwrFYgX4pyBAuWinPsmhtlVuWrEKwKqqRXxSqbqReJphMmX
	8irnu9VmnkG2+th59djgGN6dihUDHgMJebeI4votNDm1g7rxa9/eJyoI6SvDHYEw548K4DAUbrD
	5f/+oW/i8JeBpyIHvdUpCwhT4bMXj+HzksDOjF3Jpr8b2jGsSRBx+QKCkfmFgpWZCWEiQtLuw/u
	+18kQCgeP0v3t0c4VooEYIOQrDnI/ppwVAiw==
X-Received: by 2002:a5d:5589:0:b0:4a7:e4c7:2775 with SMTP id ffacd0b85a97d-4e04912d27fmr5602144f8f.45.1796854148725;
        Wed, 09 Dec 2026 14:09:08 -0800 (PST)
X-Received: by 2002:a5d:5589:0:b0:4a7:e4c7:2775 with SMTP id ffacd0b85a97d-4e04912d27fmr5602112f8f.45.1796854148248;
        Wed, 09 Dec 2026 14:09:08 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e16a450786sm3209534f8f.32.2026.12.09.14.09.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:09:07 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>, Ingo Molnar
 <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli
 <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
 <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
 <mgorman@suse.de>, K Prateek Nayak <kprateek.nayak@amd.com>, Barry Song
 <baohua@kernel.org>, Yicong Yang <yangyicong@hisilicon.com>, "Gautham R.
 Shenoy" <gautham.shenoy@amd.com>, Tim Chen <tim.c.chen@linux.intel.com>,
 linux-kernel@vger.kernel.org
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: Re: [PATCH v2] sched/topology: Fix sd_share_id of CPUs without a
 cluster domain
In-Reply-To: <20261208172817.272007-1-keisuke.nishimura@inria.fr>
References: <20261208172817.272007-1-keisuke.nishimura@inria.fr>
Date: Wed, 09 Dec 2026 23:09:06 +0100
Message-ID: <xhsmhik12nm2l.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 08/12/26 18:28, Keisuke Nishimura wrote:
> @@ -720,13 +719,15 @@ static void update_top_cache_domain(int cpu)
>       rcu_assign_pointer(per_cpu(sd_llc_shared, cpu), sds);
>
>       sd = lowest_flag_domain(cpu, SD_CLUSTER);
> -	if (sd)
> +	if (sd) {
>               id = cpumask_first(sched_domain_span(sd));
> -
> +	} else {
> +		sd = rcu_dereference_sched_domain(cpu_rq(cpu)->sd);
> +		id = sd ? cpumask_first_and(cpu_smt_mask(cpu), sched_domain_span(sd)) : cpu;
> +	}

That works, but it really shows that we want this be a transitive-down
property of the CLUSTER level, which I think pre-degeneration processing
handles better - I know, I know; but I went and wrote it and I think it
expresses the requirements of cpus_share_cache() better. What do you think?
(blatantly untested)

---

diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index c6337416d03d7..3dabdafe44817 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2247,6 +2247,9 @@ queue_balance_callback(struct rq *rq,
 #define rcu_dereference_sched_domain(p) \
 	rcu_dereference_all_check((p), lockdep_is_held(&sched_domains_mutex))
 
+#define __for_each_domain(start_sd, tmp_sd) \
+	for (tmp_sd = start_sd; tmp_sd; tmp_sd = tmp_sd->parent)
+
 /*
  * The domain tree (rq->sd) is protected by RCU's quiescent state transition.
  * See destroy_sched_domains: call_rcu for details.
@@ -2254,9 +2257,8 @@ queue_balance_callback(struct rq *rq,
  * The domain tree of any CPU may only be accessed from within
  * preempt-disabled sections.
  */
-#define for_each_domain(cpu, __sd) \
-	for (__sd = rcu_dereference_sched_domain(cpu_rq(cpu)->sd); \
-			__sd; __sd = __sd->parent)
+#define for_each_domain(cpu, tmp_sd) \
+	__for_each_domain(rcu_dereference_sched_domain(cpu_rq(cpu)->sd), tmp_sd)
 
 /* A mask of all the SD flags that have the SDF_SHARED_CHILD metaflag */
 #define SD_FLAG(name, mflags) (name * !!((mflags) & SDF_SHARED_CHILD)) |
diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
index 6b9f8292f6418..504bb7fc569d3 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -702,14 +702,11 @@ static void update_top_cache_domain(int cpu)
 {
 	struct sched_domain_shared *sds = NULL;
 	struct sched_domain *sd;
-	int id = cpu;
 	int size = 1;
 
 	sd = highest_flag_domain(cpu, SD_SHARE_LLC);
 	if (sd) {
-		id = cpumask_first(sched_domain_span(sd));
 		size = cpumask_weight(sched_domain_span(sd));
-
 		/* If sd_llc exists, sd_llc_shared should exist too. */
 		WARN_ON_ONCE(!sd->shared);
 		sds = sd->shared;
@@ -719,17 +716,6 @@ static void update_top_cache_domain(int cpu)
 	per_cpu(sd_llc_size, cpu) = size;
 	rcu_assign_pointer(per_cpu(sd_llc_shared, cpu), sds);
 
-	sd = lowest_flag_domain(cpu, SD_CLUSTER);
-	if (sd)
-		id = cpumask_first(sched_domain_span(sd));
-
-	/*
-	 * This assignment should be placed after the sd_llc_id as
-	 * we want this id equals to cluster id on cluster machines
-	 * but equals to LLC id on non-Cluster machines.
-	 */
-	per_cpu(sd_share_id, cpu) = id;
-
 	sd = lowest_flag_domain(cpu, SD_NUMA);
 	rcu_assign_pointer(per_cpu(sd_numa, cpu), sd);
 
@@ -761,6 +747,24 @@ cpu_attach_domain(struct sched_domain *sd, struct root_domain *rd, int cpu)
 	struct rq *rq = cpu_rq(cpu);
 	struct sched_domain *tmp;
 
+	/*
+	 * SD_CLUSTER represents real underlying hardware properties, but may
+	 * be degenerated out due to hotplug or topology layouts, e.g. SMT and
+	 * CLUSTER spans are the same so CLUSTER gets degenerated.
+	 *
+	 * keeping CLUSTER domains alive in such cases doesn't make sense, but
+	 * they still carry relevant information for cpus_share_resources(), so
+	 * record that before degeneration.
+	 */
+	if (static_branch_unlikely(&sched_cluster_active)) {
+		__for_each_domain(sd, tmp) {
+			if (tmp->flags & SD_CLUSTER) {
+				per_cpu(sd_share_id, cpu) = cpumask_first(sched_domain_span(tmp));
+				break;
+			}
+		}
+	}
+
 	/* Remove the sched domains which do not contribute to scheduling. */
 	for (tmp = sd; tmp; ) {
 		struct sched_domain *parent = tmp->parent;

