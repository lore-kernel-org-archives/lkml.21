Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998306;
	b=CxV1u7ESJkL9JW4UIR3XhvszD4KIekoDgDCzfOyTjdbRqNwsGiZ7UlcxzGum+tI+pF63
	 DyLiNmBecXXJG4xNtSYtUhvHXmyQsWO0WpDqrNElUxcDC9FRPRdbIE9uNXixwZT/ND0mL
	 2vzP6Jb/5LaZDwIiTtJ5qXGIcJU+UxRdFARIcxQQntsbkgdLlxIv67rgMi44NGH+mPw9O
	 bnNtunpZKLYJpvAIZPy08EJ89brMkFoxh4nU+yd9wHOtN1uSyBzKGs8Lq/QtwfqUkG7JK
	 PVPTdq465yvrdI+t4f3V1GTa4Sza+OUAFEkuQWCPQDVg893wAMMZdGgsPV+/l8uE8+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QKyo7jft1QAzn5anFDWnuP3ziifYp8/oXZSKwYKaTEM=;
	b=2ZjpamGetd0kis6ganIU/wog13nSGzqiQXsVyDLh9Dfcb65UMHeXhT0SZQebAsFVEyAv
	 vBKk00BjjyJymOBhgoGe5SqtZl+75GbNl2q3NFNNdP57bnkKi9vYzHOFJtzrLUcrUIYlu
	 m/fW55LnmzMsgXts/yb2zmAQofkn66xJk6ZH3SrGfilOPn9SdCqzi79JpS46jmqR8sAlz
	 IAe1knaSd+xINfr8ZODm9JZ2I+GQtf0GOpjngudKIBH/3FOOLwbFuOa4mp3dA4WEBGX02
	 MhEWkdcXf/a7AKNlgOMfQHp7YBjI0RqwAZKkHCzE9w5/ZI7xlrEKnx8gAPk14y9KCEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r9o6k83Y;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A29606A688
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A29606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r9o6k83Y
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492690dd5daso689602f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998305; x=1797603105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QKyo7jft1QAzn5anFDWnuP3ziifYp8/oXZSKwYKaTEM=;
        b=r9o6k83Y1eX85P2fd0fkkvIjmgaKvK48RETkCvJz5hyIQL7Rtgt4zipBNCdNouqjq8
         MemiJVQMifh4y4kOF/z9cyElkRH/FeL+YbXBu6/1TxoCdm7vlRaAGlmIZSpth2sRtgaJ
         cBshvFNjM+Mm2/FNzUAMCXD3sfsWSz8WJbvap7NWNoFJGr+qHeL8Uf5j15Hqh0HM8mSL
         hdNf/Ow+WPupouSBlW/9HC/PXrDLGBeyvrXk3KPlPPTcbBU7N41lUwwcPqCga3xsEyQ1
         H7p46RhwuscxG3Kp5dW5vki4qIHQXfkY4JY3mbQN2F5MtMzGcSy3+T8k2DXsfsv9PpcQ
         4jMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998305; x=1797603105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QKyo7jft1QAzn5anFDWnuP3ziifYp8/oXZSKwYKaTEM=;
        b=ltjHqysJCP+i3Mba5GbiFBOoQb2QRQkAUdeh8vxLEyTThrRKc/vJWkKyIVQaaoVNnq
         LIlDGGD/Hm0fG0CzJsE5vD/Ek3SoX/wyN0hh/IUBfKQhkFSXP5N6XhKdGrc3prEDct/T
         h8YWJdaPdwqQuDVh+SlnZzNUrptzZ0kIvYJ8tWBx0JzR8U5B9EF2LVSbQRi2G13x6fJ6
         zrHRS8PI+3kR0LbtQuLUnq8I5a5hXLj+Z+Ikjo9y3ty95lCokq4ablRNIu3KAHSOIqEl
         YKhREf8gVolkRjAjj3Yz172GfDWMIX4QI34IP4F622FcMwPEHMoiLAwfRbPqOgPhFBHW
         ST+g==
X-Forwarded-Encrypted: i=1; AL+hErEdoIZM1ZR89N9OgASXMbiqTMdgIMr/EMTdf85fTWHMAXNju3E7iYMl/Xb0Lt/tBUmWmAp9qbEmqxQXzQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFakXnRyKd/0WyX/LkVhPMwk0WRGwIN48pnoYI6hNFiVcAEmaFm
	+kd9qiXE77UReUcech40jPIvYsYdAXY4bwf8fGz1vR+bXqVEYsKoHFsxp/3+fLo89w4=
X-Gm-Gg: AZFdTZf3XpvuUfcMWZYXNujpUR4te0atBm/jVONmgyhJ9Q7dEu+oxB6a9x1u4+cIaRD
	gP35aUAg8vChA8llrlRp7T0w2cKFaErZwxiS4hdt6U8hzdKOWQxGAgA2ubmvH2gfDRnwWgoxwEB
	ejxcNBfdUtVYtDPdK40fduWLDKdC3ZWpip7CAG4ZV3x6N/3pyFpOFfVjAZOQV10lG0sN3fZCefh
	8qEIjH/xwjQatpbf1oncKpr3xKWbid75pWAntmOw4Zbdm4S1bAGq7oRnwEUSdU+eNIPc+SFo5Vi
	2bg8Opu/LcTtA1umagk98xbUKvVUj6FhpWEI5VYbRiDVr1IfWyrhR9vX2i5jHlqZBUOS6pL2iOG
	MeeEA7LAtKzP1+4lhaTjXtyn18ZewwQuSURE9t43F2Ny47c5O95s7CTTJROTkXLDxJuuxbXCR0s
	IQH73FIzqc8njB1S+WG2TDe3kYTCWIC8zIfwIt1nLCxVqkfx9qsxMqwCj2uF6LfZprp6MuWCzpS
	g3AeTDDI9vrw7Z4KlYe/zvbkMz+VIx2zXsxJWAX85K46rSf9CLzyMacqhYTDR0ztP29LHsGKJyS
	hIHDqQoq7fFCBXnQ76HcE49t/FXMNX/VbhyneVL78Dmu8/yhSlbyiEWtppk3ivAFrkI=
X-Received: by 2002:a5d:6507:0:b0:4bc:5a78:9d9 with SMTP id ffacd0b85a97d-4e33ff9d072mr3581048f8f.55.1796998304802;
        Fri, 11 Dec 2026 06:11:44 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:43 -0800 (PST)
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
Subject: [PATCH 13/20 v4] sched/eevdf: Try to push short slice task on a better CPU
Date: Fri, 11 Dec 2026 15:11:11 +0100
Message-ID: <20261211141119.1442608-14-vincent.guittot@linaro.org>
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

When a task is put back in the runnable list, we check if we should try to
push it on a better CPU, i.e. when fair is preempted by a higher class or
the task is preempted by another fair task.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index cd29f0dc9be1..94f43faefee6 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10163,8 +10163,28 @@ static inline bool  __check_pushable_fair_task(struct rq *rq, struct task_struct
 	return true;
 }
 
+static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *p)
+{
+	struct sched_entity *pse = &p->se;
+	struct cfs_rq *cfs_rq = &rq->cfs;
+
+	if (cfs_rq->h_nr_runnable <= 1)
+		return false;
+
+	if (!entity_eligible(cfs_rq, pse))
+		return false;
+
+	if (pse->slice < cfs_rq_max_slice(cfs_rq))
+		return true;
+
+	return false;
+}
+
 static bool fair_check_pushable_task(struct rq *rq, struct task_struct *p)
 {
+	if (check_pushable_short_task(rq, p))
+		return true;
+
 	return false;
 }
 
-- 
2.53.0

