Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998294;
	b=T6YgyFjIVgsovqMBQq+Ol/O1XOs0xB4NzGDeaDM0B9YseLrT+9bKYQxRXt45GtxoStHr
	 T7DiCyGt1J8iQ+iUmeEMzbODSPbTiAVOHwVcah0sVPUV9V3hjJNahhOzq7Z4souy+M8fN
	 7pcb7IU4rchh1vbCCXAG8q715PS2saTKJ2zJueo5uBTvkUjheJ13H4qQCPul9YBqLyECb
	 XoZkrGcbZ4OH/JjHB+KIbILGi+vMgL+Vs05H3ZLi35pbchWPznCLhYuiBxcW+ZwZ+TytL
	 ix494fB/6HhdEh7KUBm8OFhxmoxO1R4QmnqPTD5hdHF6pmJ0da7TKoH0uwgKbTh9XWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GnbCz2cnY8XAAVRvMT5RPXqqYxVozTR0MoNIdxYL7tQ=;
	b=EfHIZBdvunIwlGHDncNSg5TxB50JaYU1g9LFdzrQNsxCYKPq2BDEV+bNCclLKThwCSYG
	 OUeKbXa4b8gYedu1tYEqR1tvuB+qmQTfm34+hE1lssYslfb03fZBoj/ave2GSaYvLSJjv
	 w65Rgy3++AGizF/ED3lVfLl3NpwzVCt5TiARFliupP2YxgPHdZ/DgUuevG1VBfLbVWXVC
	 e23rFsyzt//qV4hWHrGIRlg8KY64llHDu3zHcxWnnyu82ZZMSu2vNf5PuA8pd2AEf7mIL
	 OUHoQXOCHCulkfTqNUnclpVFXvEV9pHaccSbWJCE7+HWZzzY5JzaI8IilFFd3HG6VkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tc5IyFsB;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA57606A69B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA57606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tc5IyFsB
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491846221ffso560467f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998292; x=1797603092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GnbCz2cnY8XAAVRvMT5RPXqqYxVozTR0MoNIdxYL7tQ=;
        b=Tc5IyFsBFAdhFwiRS/gXtoXF2rkeymMUit+TPzxvTap/+sv07ywfRZMRuUWZfoo2DF
         +2wCbCWM6s4d48k3wV8s7tEOEO5brJPm6urJ/OyQHMlPz6UaFZxZz7yOX9JE0OhxNgZQ
         A22fdGGdbQPEji2nzWZWWV5RkhUZck35AynMvbmws90yAh7v0yqtKyea/YRfswyUI5tc
         drMhmv/yImwEVvNxhInJtsgTeuZu9lhsMm7N9+JkcvtHG/wTgUkmNHSwLN36g3oR3/aJ
         ZUy4z43LXENzhVsJIQaYU8uBLKhisuOQ6DszCLy+RNEv+bLQT0nW958h557H1vaNdxgZ
         po9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998292; x=1797603092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GnbCz2cnY8XAAVRvMT5RPXqqYxVozTR0MoNIdxYL7tQ=;
        b=aeH9RWtJu5eHKhzm4INhrlvNilu0zFAZy/bj3MpidA5O4RMx+lJwbc8qBHvuepmn1I
         PC7znlhG9Ip4WIeceoaRGwyWLbfo+zuy2pA7MBrzmWOry83INKKbxwogY8/5err1UgDm
         u6b+g2w22qRqYVvd7hUfFUSgUk3g0WoKq/DMkpczHkMMcUaXRnM40jqBCebe0IE3oXUq
         S4GRQIVX3AWP+1f6uxazVquMKRExN3qTgtVrRy8iT8YnPnx6KyBdqsYKpduhwxUpv4UA
         hxPIpSoQUrKRLPx9fQxyud3E5hPR4mGLz56JsNZ2Ep0xTh0vCHueZEmtPP+smcOymlxT
         m74A==
X-Forwarded-Encrypted: i=1; AL+hErFILWZQjsZSpV3gI9e8UTpw7ExSsi0yTwMDt6ZVrlGkReMJggbro6UxYkvnJr4UVF5IY84CPgPg2cl7oz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIpxz2sP0ZfoeqY1kATHjJs1TUdvfBwQm9fmNnowSEwp962SNU
	b2SiZy5HPCXe/khpfGWw4F/+Aaj8dWNnzIxS/TQc9fg63gvdEVqumCMy0hqK0oThvQQ=
X-Gm-Gg: AZFdTZfXHXLPp7hbcagdbWVSVjG/YVaj0FPoOPuVpNQ4PwYXGgG4XsqP3l1RQVIFui0
	2OsgSMxK/CV4rYMaZpBvDuHW0VjYDaGtK8lMdrFG7YhSae6rHNkRCljDCHG/qxdrbKMjuM8z2mA
	iUCmUrgYl4Fs2A0dywo2VkjbPD502BsqmOGaW4+2vGTgdg3wQbtSQvvJowf0lJ4IWONsykklbzM
	muSMpy2Z8q+Vi+w0dfKsQxH3IqQOiZlDBk7XLIjZvweO66UbISb+tJQSIyyJJSDYRXgrhJOvap+
	iiZEawYPqOO1DtRxW+yPefViN2E7G5AOJIFQKinjU/ziSEBALOpB6AbGOTMgWxIpNMooQwr3ESl
	kabZYW6AfPnRLDntX3At5mt4c8YOKTMscTghAmOGXidPIH475TwyWOSSD8pA/gjjDc7djrXhSsx
	0snXnKsCcRSHSmrDlPUsB+sLqe5eTCetoKCMsQDhF8+AIfrEdCGwfnfDGY+k9nuDqoB1xAAKDQx
	H6NXo4KqWbT3JGUPO6F03gavBoNPhdhqACMHQvjOero/pzZuV9dedm4SNZedMdnwmCYwdaWYxC9
	tSh1l30gabaoNXj3oG6IG9j6z8L77R3v7B9YN3x79TARQA==
X-Received: by 2002:a05:6000:290d:b0:4a7:b8ab:df75 with SMTP id ffacd0b85a97d-4e33e0d3352mr4396059f8f.44.1796998292286;
        Fri, 11 Dec 2026 06:11:32 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:31 -0800 (PST)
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
Subject: [PATCH 05/20 v4] sched/eevdf: Reset lag when waking up on idle cpu
Date: Fri, 11 Dec 2026 15:11:03 +0100
Message-ID: <20261211141119.1442608-6-vincent.guittot@linaro.org>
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

When several tasks wake up simultaneously on an idle CPU but their prev
CPUs were not idle, their final vlag will depend on the enqueue ordering
as the first one will lose its lag but not the next ones.

Reset the lag during the enqueue if no fair task has already been picked
and set as the running task.

As a typical example:
- CPU0 is idle
- TA with vlag 0ms and TB with vlag 5ms wake up on CPU0 simultaneously.

Depending which task grabs the lock 1st, the behavior will be different:
 - If TA is enqueued 1st, TB will be enqueued with a positive lag and will
be picked 1st.
 - If TB is enqueued 1st, it will lose its positive vlag and both TA and
TB will have 0 vlag when eevdf picks next task.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
---
 kernel/sched/fair.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index b0bfa5d98760..be48bca84081 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -939,12 +939,21 @@ static __always_inline
 void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
 {
 	struct sched_entity *se = &p->se;
+	struct rq *rq;
 
 	WARN_ON_ONCE(se->on_rq);
 
 	if (unlikely(se->vlag == 0))
 		return;
 
+	rq = rq_of(cfs_rq);
+
+	/* You can't claim any lag when waking on idle CPU */
+	if (rq->curr == rq->idle) {
+		se->vlag = 0;
+		return;
+	}
+
 	/* Lag of migrating task is handled during migration */
 	if (flags & ENQUEUE_MIGRATED)
 		return;
-- 
2.53.0

