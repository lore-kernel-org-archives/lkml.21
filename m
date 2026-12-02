Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201606;
	b=WWk2VNXlq3PhX/GBumPI9sI+I2KCeFSQDU9C/cy5iGWcqkmI16SYi4j3DMiTYgdPjkDj
	 94+uQQQdPv+luTWSS0XSWl/aHIjGgNGyo/Ok+5dRVrwEhxVcVo1InRE/+jxES46oZXx6P
	 PqoUzTEhJWc7mqgg0G+V9ad/FcufHUByMwc8JgXPv07gF7M+eWRct7/7BlmfcGUlOjHgH
	 iNKKYf8pTMe+jmEkhZxZOw/iUd84os0vvz7qwBNKJGtOKON31NT761dhF881m24pxq/i1
	 0QvZ5T6su9nwwhaaLImR/zH+ex3SdmQT5I3Svpc0vKxFpvfg4gnvR0GicZAeYtWw7QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eU4j6DlEpgYxQNHMgejsvmVBJ+SWeHVHFxTfJheNXJU=;
	b=iYqWxexPbK8+SXgOBqzXavGByNZVw3ICJKU3uzD4HmK6ZsIKLhFFSvBePMQFXvglcEFu
	 wM571CbN75ILNoGUT4z7p/kbM86+1u4a8MdddPG+78+yP24o99oiRyTfQyigx/N6DFCIu
	 fZFAYf4ovkH/b1t8ta03GpjexD6sOXybt7Y1GWBkIrX1BGvGrxvRXx/YlQdmPXk7XwS3A
	 tUfGq88Lb2f3zPt+89WH1LBQhtCVY9tX5hn75FTV92rROwthze/Gvdr476Lmdp12K2ETk
	 kIaYWUb3SWlMGcjoau+HtVesoniLR7Xct2JwFS/XvzAvW1XtlSxaf2oaMLmIO0O7L/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Aw/ePIeI";
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA294606A69A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA294606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aw/ePIeI
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-cdd769c49dbso5916861a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796201602; x=1796806402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eU4j6DlEpgYxQNHMgejsvmVBJ+SWeHVHFxTfJheNXJU=;
        b=Aw/ePIeIaQn6kV6VuPjIByMFvk1MoJz8UU6bzrWdqz+ncVRxRbwIUgVix8635I+hQM
         nj4gFMlE6w7RRUqohEAHR/RNaRZdVKrl2UatdQ7mk+AH7D/l9wGhL9ixStZqXcePtT26
         PuYYBxNVpaxKuhhIHORsK43SIV9RxKFU7TyTcb1Z+uIAlzka62TatALwX5K0d3v+Jtlz
         JtmM7hshvbkX7Er1JMhgoJIWIFqJpkkbqN4u+0QznZPGejFay3ysqvf6itPdQTvIkhaC
         xNdXGRAoyu3gKDwkGMBYr9GczzvTAyNwhT8NDFIRpgEYdXyLM55uf0yAai9lFfMsCi0y
         X8vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201602; x=1796806402;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eU4j6DlEpgYxQNHMgejsvmVBJ+SWeHVHFxTfJheNXJU=;
        b=bgFMOa6WUqkviC5N4jU6D8e8gZkN+ozkEZoJXSutnZhYIpH1ul5Ij3a+bzm4AfM51s
         CsuusckpXvTkPrXFxoMIxLaupEfDkfQ7Vk+vB1tz/A+6Rc4qhqx/eXo1gCqW7O7kraaj
         dIz/Y9PTXsSSeAeYk8dxpgXBHDJhVZA6lBeovBI9YWxLLniTNcnFVBfjAae5R74PafOa
         8Pc1TA4tV7jhsh76SU4a1If696Yarrh5entGL+LYQQI+vnkRu02TXd4ZqQqmL0CjrTkx
         lV+86I9PvIfWJnSKZMEQeaI7FhRtU/ZAT4GRRXhoMp2wYkhz/itpkQd4n1UphHq/ZD9i
         yClg==
X-Forwarded-Encrypted: i=1; AL+hErFke1CgffgZ/ePYtHh9aE4EPnx9gqQcqEHboBR6XCJeKR5fXAkMfgHuN9IKMXKTfmgZz/Y9d60mpjzRb5o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Tha0LcamVqk1QQRPoYD/wk4erqzElkcrf87TWOxJJm7Wnq2aT
	O/skK4QGeDpVmBDTD22DtcyVMpZPNmx2dF3XdjMbXBHV+kpQINTGgxho
X-Gm-Gg: AZFdTZeRbYENrrfQ48HXtIlPWwoFQITlPlE1rrU+sythpqap10AmN+lhfk90q22R9p2
	XEaIFCVEEjxoOIfalAj+SEWR94hQ2MpVZWqtXN2CC/JGDXDJs9zBPFi/6pWi2qog1FuLbTE/KuW
	SLjram5jzhLpVVkWSEEopHLbqgkqT1o+1RUdZMpySysXUlfbqoWKmcAyLlflrfD8191+e50lWxL
	2iRuWWZ3y48juhKMo1/gfLUxxb68FlBK/+FxZ2axbIaZ96SJq3LKEXYbABTI+w4PX6j0ymC+IBe
	VYCHZSd1ZquWN/9Mc35TGnmp0AXfc3GvvFK0qbvbT3ZJ4BigDgPOlIANBpYdw3ygf7mfBIvTb15
	rP4hrFtTop4iFaFcUp3987CyNnbXFQ6kD7P45ANxI6EEwGn/tWw2i6EoE3HMq0Mi3cZP7L/oB9p
	QnFo8h0RyfEFsW9gcBgmUtBfuy0VeidUYCMnnFwjJYgzEEYF2frNTRUFLyjLxkGccS9tiLJNFeL
	39CcY2/AXbFHTikuDSUZ5Blf6x5YDOw4PIGBAcA1dSg2ftyWqkEXYQ+neJy6F27pETL4zEzTNXj
	EEAEXxwSWQ2qU7edLH4TlrnzzusRM1F0kTO8Fbhp7taJErdGbOgOgtc8
X-Received: by 2002:a05:6a00:c086:10b0:8a0:5d6f:8a9d with SMTP id d2e1a72fcca58-8c922afffdbmr30110796b3a.35.1796201602141;
        Wed, 02 Dec 2026 00:53:22 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.212])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ca64ec4b9esm19155328b3a.24.2026.12.02.00.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:53:21 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	wangqing <wangqing7171@gmail.com>
Subject: [PATCH] perf/core: Drop css refcount on perf_cgroup_ensure_storage() failure
Date: Wed,  2 Dec 2026 16:53:12 +0800
Message-Id: <20261202085312.3185133-1-wangqing7171@gmail.com>
X-Mailer: git-send-email 2.34.1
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

From: wangqing <wangqing7171@gmail.com>

perf_cgroup_connect() takes a css refcount with
css_tryget_online_from_dir().  If perf_cgroup_ensure_storage() fails,
the function returns without dropping the refcount, so the css is
never freed and the cgroup cannot be released after rmdir.

Fixes: c2283c9368d4 ("perf/cgroup: Grow per perf_cpu_context heap storage")
Signed-off-by: wangqing <wangqing7171@gmail.com>
---
 kernel/events/core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..2499b8e557a5 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -1148,8 +1148,10 @@ static inline int perf_cgroup_connect(int fd, struct perf_event *event,
 		return PTR_ERR(css);
 
 	ret = perf_cgroup_ensure_storage(event, css);
-	if (ret)
+	if (ret) {
+		css_put(css);
 		return ret;
+	}
 
 	cgrp = container_of(css, struct perf_cgroup, css);
 	event->cgrp = cgrp;
-- 
2.34.1

