Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414075;
	b=2rgYPbdmVawrcFrBzCq8jvaf6UPD1D76hkkI6duEisC4ceTV0LZ6xo0ArtIRMX0xVVPx
	 cB5inZnmEIbG+4sxyCyUUs5FPL2e9ZWV1m8dPhjtV/yx5aaWwVre9KjAvGI5D47qkL19D
	 iL8orMysrBa2bs6pRPhwR16wP5cCOWtDa+080Yk+ROTFMUXKIhSW+b6oFwIfC5JY+iXZS
	 YE9yrEMFbS+swFl02D/qk4iu0nWWpLOR7J4Y3EvBDszqs11+wu44ITDa546Y+TG2pqksE
	 y2liCK4KmVMrCg+rVGjoxo7vGPOPFMJSugs3o0KXhh+IX9OzH/OrCzs89a2jVOkZtSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PcDvGl9kxPHSuRG7OBbN+rLZvOLa5mwkmV4PxGWg8JY=;
	b=fC2BiujUj6X8HqER1WOMc/qad1+ZLtJQrW6qRgvttTLNuVxFbGp9z5eWiINse3MiLN5H
	 Fjd/Ke2VtBIJkx7ZIBEnuTw2dc6IxZ5/PQGLTzMjAgIO/PihxFu7tk8nZ+zSC3jMnWqQw
	 32yr6iSJ6mZojjjeXXiQXm4xEQhexUu3x994D40COrCffqS0n6L4nbLUhL5xTzfleiRSP
	 xxdjJ3yq2suCbMTXgt26gv3gASpd3F/47tOfbhfFbumZhLdCYF4PGFffxCA9iYdbgCByx
	 498s3d34Tln0MdAffRkFls6iHN2XC6HeGLfS4Cs+xIxIJE3nqiImhN1ZK3rbeg4hcow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PCu9vVeZ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA0F606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA0F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PCu9vVeZ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so31806515e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1798414073; x=1799018873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PcDvGl9kxPHSuRG7OBbN+rLZvOLa5mwkmV4PxGWg8JY=;
        b=PCu9vVeZRHkn3Hx32wZzFqboeHqSsPbSolT/1BNc2HIld85cbF/I+A2mauCTkswHIK
         7a8HN2p/id0PgoC/MpY9+txYKSiSD1lrynE+EXp5AmD0XoAVSa9NfrWRe1Oe8UIz/XRx
         Dn0RBUJeHGt2xxTFG3PYy4k+a5s8FuMDeE9jjTOSgOe4Bq8S0NLz6KddQN0AnEYjtyTs
         Ntke3RtiHG61kA0VUB/aPRzbJdQJ6K67h3+2g+T2y1pe/SJjk5lUizMhpZX8MN2UHOi0
         vTilIN+AnsvzksBwQVCJdcnd9Yzrl3djKmyjQIPIbw3/DI2fYFI2pVuAm/j9W4PKsj02
         mLqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414073; x=1799018873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PcDvGl9kxPHSuRG7OBbN+rLZvOLa5mwkmV4PxGWg8JY=;
        b=EXqQOFMbVRPz3HqtVFz2+4PtGNoPiayQlwgvvgChX47OppLjbX+VPu/CMYE3uNUBzV
         relAeUPtjd4/rKD4t/A2l8BprY3t7LDPJJn+LpOCva2dmfy6VZG4RI0BVPwEiZ5+TwaO
         EmIPL27ol9XXWZlsH9Xi5mU71TbtlDmtvZQRX8CPD2VtiTU1Q9DNo04OPuZF4sYpDLhQ
         7UmCx0/HWEEa0PBNDyLLQTG+oq0AlqwvhTm5yZGCeAQafGK9HKwAYVp9JVYE2UNEe1Sw
         PVbsuht6neDKHE56EZkzdj6dgQatMQK/qTTqDJ4ySh3/E8y+h3sknid4wPYW7D7zuxLv
         Bl/A==
X-Forwarded-Encrypted: i=1; AL+hErEkYachV3QG5wMRt9fBAEnXl/qDgW6bEKZErLGzzePKq1+1LXiJuosyiUxS4d/rrVoXzp5YTyR8G3r3DEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkt9Nhs4MJ+ST+oJnzNFpMeTiNZYeAofrgglrM2lXiuNwim+Y5
	J86QQC6z4hP8Kc/cGqDMdamIbkWRY+ol3xhh4UdYec/fM54sy8IINjfA1CVekkmWYG7TzXmn2q/
	d92Slz4OiuKyvESiySA==
X-Gm-Gg: AZFdTZeXxnG3wphPtvSktciY+RnbCQMSPT8KZ/IuXJKhAVZPt/Ipj/Dw9LKQJUHZR9W
	zXPZThO6zmVgCQ71Zq9BBUwLe8twYdE4WCwqcvJT0erQr0Au7maAzBx+XXpfXMqfVyHMs1qF1H5
	E7e9rcrzMz+oDyvZxxG3E0srotH6YKi1V2eZ/H0+YnqG58x4jVmbzPUaZe2RY4KsCS+U8wilI1F
	xHtTIePgWfsx9TtILxaAD/BiyiwUs70Z+J++6ZjlW+11uzDBncUvHVRVGTYtQ7589AK4pXkn2W4
	NveATzej39LvvwDAwguJw2UXvQwboHcI1zVT7J3SL1w1Ei2Rwe6yKc88vrjd8hYkS0jPRgUY7do
	jQ/CN7lUm6KGuGnxcDm491doyyU/kx+FPB61MUOOfY1qkGg24hOvSUIoOTmFK2kcdun+i7EB8DM
	WHP2R8vRCWXdHaX+7udqc3Jv9UpFhXUmNM8Nyt/hUiI0OhE/wV9QLhNo0EsWNeSQqrHsP7ts4xd
	Fpejwa7OQ6dXhVMStnaA6RkF4dBrQYSSmrCka6/j+j9JI6cgC/NCyCNsKsrvrt3mLbnl79VhPza
	Qu1uw6D9/cp/N+jJXJOERarZi0BaKsSeZudDvtHMWhB780IHwMYsCS/E/J050U4Q
X-Received: by 2002:a05:600c:3b83:b0:4bd:bae4:b9c5 with SMTP id 5b1f17b1804b1-4bdcf85bb9bmr234859035e9.4.1798414073520;
        Sun, 27 Dec 2026 15:27:53 -0800 (PST)
Received: from aerith ([37.38.24.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm33880340f8f.55.2026.12.27.15.27.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:27:53 -0800 (PST)
From: Qais Yousef <qyousef@layalina.io>
To: Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Juri Lelli <juri.lelli@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Stultz <jstultz@google.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	"Chen, Yu C" <yu.c.chen@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-kernel@vger.kernel.org,
	Qais Yousef <qyousef@layalina.io>
Subject: [PATCH v4 03/11] sched/pelt: Add a new function to approximate runtime to reach given util
Date: Mon, 28 Dec 2026 02:27:12 +0300
Message-ID: <20261227232720.37002-4-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227232720.37002-1-qyousef@layalina.io>
References: <20261227232720.37002-1-qyousef@layalina.io>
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

It is basically the ramp-up time from 0 to a given value. Will be used
later to implement new tunable to control response time for schedutil.

Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 kernel/sched/pelt.c  | 24 ++++++++++++++++++++++++
 kernel/sched/sched.h |  1 +
 2 files changed, 25 insertions(+)

diff --git a/kernel/sched/pelt.c b/kernel/sched/pelt.c
index 0870fced6ac04..25a0106cde208 100644
--- a/kernel/sched/pelt.c
+++ b/kernel/sched/pelt.c
@@ -508,3 +508,27 @@ unsigned long approximate_util_avg(unsigned long util, u64 delta)
 
 	return sa.util_avg;
 }
+
+/*
+ * Approximate the required amount of runtime in us required to reach @util.
+ */
+u64 approximate_runtime(unsigned long util)
+{
+	struct sched_avg sa = {};
+	const u64 period = 1024; /* ~1ms */
+	u64 runtime = 0;
+
+	if (unlikely(!util))
+		return runtime;
+
+	if (unlikely(WARN_ON_ONCE(util > SCHED_CAPACITY_SCALE)))
+		util = SCHED_CAPACITY_SCALE;
+
+	while (sa.util_avg < util) {
+		accumulate_sum(period, &sa, 1, 0, 1);
+		___update_load_avg(&sa, 0);
+		runtime++;
+	}
+
+	return runtime * period;
+}
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 476788800b6e8..e11de757c7e8d 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -3779,6 +3779,7 @@ unsigned long sugov_effective_cpu_perf(int cpu, unsigned long actual,
 				 unsigned long max);
 
 unsigned long approximate_util_avg(unsigned long util, u64 delta);
+u64 approximate_runtime(unsigned long util);
 
 /*
  * Verify the fitness of task @p to run on @cpu taking into account the
-- 
2.53.0

