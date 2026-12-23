Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013015;
	b=gdYQggTxev7+kpixUfxXUWX/iKmtcz/DrWxdG6ZCNARq7mpIuEZnRK73FUG1pC8mD54t
	 FsfKRd2ag1me7xIli1mJxdYP8dXiNm8w8GrY9QK2Wg726e1NiddjuQvjGGRSXaMX+72Su
	 wKbQzMY+hYEsC1r7QfYxw5a6TnWbVrtJjwnUswTFUOU7/mUBt1+17qtTLjRqfpW+fCJiI
	 E1YRW6QqMLk1iHoywUCKV718RxsiW2mr5YQ+fmPOhuipfz+c0HNHFfHkXcwcbp2z9UZz8
	 41g3EM4zXxkNvEWLVdRny93VuY9FrW3L31Vt9k4ffY0UosDP3fR9fArRwE2ZRqDsBiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8hWxaFZTrUANJXUCUYxdkI8hsIzThAosZy1sGHYoIIE=;
	b=W3gmqsGeP5mioC7akf8361UnPMDPmNr8ObLstaGuoj4SFyMMXSILxUI+bEOlrcMh5CQA
	 TBg7Tf5ENz21To+C0Rdqybhc+XSX6zZV75RXjNlhbKOCAYBFSscRAMS4aqxwlsb3PIIHs
	 lYCQoTlxLvkSYuscf3YxVJqc+X7J+MrQBtlPjU366PJMmyp8vYZbpoRoX6l/MqAX5aDNG
	 qSjvwIzq5+/+Sx8tbtAquUEQKqBmyeuTO68VPaZcKTO7jGj3iMiKYJ7ZfXGVwHixldDL7
	 n+6bmjkw8cJ9KcBwhnZiuEt/3dMcmKttN1X4ryQofOhDJrlybCtaTiosx9SLrXzNEKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LsUnPLf9;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B60606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B60606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LsUnPLf9
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so837019b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013014; x=1798617814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8hWxaFZTrUANJXUCUYxdkI8hsIzThAosZy1sGHYoIIE=;
        b=LsUnPLf9BFsGaoP6s6Bc7IukVsiGfBog9xEo6xe6rHqq2W8gEuM7m4m+A7BWapH6gH
         pH1X6r6ZrB1OtT8fYwLqFNYhGLgZ7/Gd52dTvflLHs65YW5KEQxjz8gJIqtCi2BjI4g4
         KTwakowO4d0sZLtpGwMlPDgZkVxON3+5M1vezZS8SlixMT+q/I5SeveCeAm6QQtBkT+3
         oU9AYCO29qy6cSSKNClQPeZWiLlr5kuHBty74LOk8/Iz1pqUmO53m1J7MCgzxfgSkm1G
         Lm1ZhC3Lt2nvbEfkXrSFfOnCIa5NPqe3Q8qZ78QN+RWlqL8J1Ta0nTFCeaag/P8Nvldm
         F/6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013014; x=1798617814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8hWxaFZTrUANJXUCUYxdkI8hsIzThAosZy1sGHYoIIE=;
        b=t71OHyAiB/d3aFu9iQLxa2N4S956wZGTPQQYViSrZO3N34bX9sEDPftD7fBgMO0e18
         LWqwcTundDkLLhPzYfsC8pKclCa+pZRmke0hGtulGDcAavFGZrJH4UljqLq1cwGHKIg4
         OMbdABrvlS32OCSo9XjICItyynV4YNPZBAevSd7ahVu0uANn/6VbtX/HHX3bia9gQDqc
         bhLN2JhGfeIixDy3KPmvY2eeoWCMFqKtJBXmkdu5hBz44T/vq+RcROiMrT8Xp60d2HMC
         NsMSq3pvbXCL5q9IfMMW5wk9qykkZ5S5mcMuByyldiPPxaZXOhv12yjArIHpELU5yl0O
         eCuw==
X-Forwarded-Encrypted: i=1; AL+hErGKVlFhJXq6XP8ylguUo3PyOGE1Tdi2ScfjCtNcd9uZtTk0LkRYmZ1oLA7ywB358cDscPbUHlMo/l0Wa/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGv7/7KnjgecPCC8/siXt1jE7/PZ66+4EHtAsR0WNDkIlXAB5Iq
	nv/5HW8jdRRw6qKOJWJIauM0kO/1Dy42VYJnzS7RsaSQIIdbDcmLi6cs
X-Gm-Gg: AZFdTZd5KqD1ETS6F3ASZe3he+024kPnuxXOS0BzbPvNFvDA/f+a1GZHm2xPPXuzqGQ
	EKj6K9bcgZWIEKf9UtRRoT4tG6fxLdch7FHt+CfZUkd/nBhPe+bIG5Y2G3jgWN7yr+KTUaRtVEb
	j4ZWLqwaXY8RSCAj1xzK1jWdpQ5IqudssA8+TtFtfYBB/AaSgCT5kZIp4ce2mCP6teHlMpI3UTm
	U6IGTAmMfcpIKAEU7FqvPoBzDQnL4+komPbmIAHaD8kYKEaxfeMeCulgMQ/aOtF6HI26lxjS/tv
	WbqWgCvLaSLxJzyeFmBiVTKuIzxXFgQX6XViypQcoQ0rADupug25Luxr/APxuumCJvSdoZjJ+c5
	dza+86tLNiOGGvzN4vKI4OnB8Xh1UJpJ3Z5I2NrLrdrVqC090w0IO5RTu88H/qeCzlskZVDKFOh
	xg6sG8MO54O9qAEth5ivbxNJRY7DHwQCdUAsh41kXoeYIaP2Of6x///MxeuwelIasxGTlmK46H8
	kvXA/qvlXeUC9YiSBXBtmVaJ2QU2ueX4pEds4X2beXg0F6zYK9o9UJPDyR9Ulyfpru5zGtBHaWa
	wO6DmNM5/57lh6wezuvpAL5s4jALZ/MolBqMyZcbS9xk0Wr6GmOz0ToGFxaw1+GK0eskrg==
X-Received: by 2002:a17:90b:48d0:b0:3b9:bf02:3369 with SMTP id 98e67ed59e1d1-3bbbb46f5f6mr3197018a91.30.1798013013304;
        Wed, 23 Dec 2026 00:03:33 -0800 (PST)
Received: from embedsky001.tail6d6b2f.ts.net ([183.34.142.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm14711391a91.15.2026.12.23.00.03.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:03:33 -0800 (PST)
From: Yonghao Zhang <hyz3367@gmail.com>
To: mathieu.poirier@linaro.org,
	andersson@kernel.org
Cc: arnaud.pouliquen@foss.st.com,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yonghao Zhang <hyz3367@gmail.com>
Subject: [PATCH v3 2/3] remoteproc: core: Clean up after a failed recovery
Date: Wed, 23 Dec 2026 16:03:18 +0800
Message-Id: <20261223080319.1633948-3-hyz3367@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223080319.1633948-1-hyz3367@gmail.com>
References: <20261223080319.1633948-1-hyz3367@gmail.com>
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

In rproc_boot_recovery(), if rproc_stop() succeeds (moving the state to
RPROC_OFFLINE) but request_firmware() or rproc_start() fails, the
resources of the remote processor are not cleaned up, and its power
count is not released. Similarly, in rproc_attach_recovery(), if
__rproc_detach() succeeds (moving the state to RPROC_DETACHED) but
rproc_attach() fails, its power count is still not released. After that,
rproc_shutdown() or rproc_detach() returns -EINVAL, and rproc_boot()
returns 0 without starting anything because the power count is greater
than zero, leaving the remote processor stuck.

Like __rproc_shutdown(), clean up the resources in the failure path of
rproc_boot_recovery(). In rproc_trigger_recovery(), print an error
message when recovery fails, and reset the power count to 0 if the
remote processor is in RPROC_OFFLINE or RPROC_DETACHED state. If it is
still in RPROC_CRASHED state, keep the power count so users can stop or
recover it.

Fixes: 7e83cab824a8 ("remoteproc: Modify recovery path to use rproc_{start,stop}()")
Fixes: ba194232edc0 ("remoteproc: Support attach recovery after rproc crash")
Tested-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
---
 drivers/remoteproc/remoteproc_core.c | 34 +++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index dc09a1ee79bc..1abe640ea3a2 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -1816,7 +1816,7 @@ static int rproc_boot_recovery(struct rproc *rproc)
 	ret = request_firmware(&firmware_p, rproc->firmware, dev);
 	if (ret < 0) {
 		dev_err(dev, "request_firmware failed: %d\n", ret);
-		return ret;
+		goto clean_up_resources;
 	}
 
 	/* boot the remote processor up again */
@@ -1824,6 +1824,23 @@ static int rproc_boot_recovery(struct rproc *rproc)
 
 	release_firmware(firmware_p);
 
+	if (ret < 0)
+		goto clean_up_resources;
+
+	return 0;
+
+clean_up_resources:
+	/*
+	 * The remote processor is already stopped, so clean up
+	 * all acquired resources.
+	 */
+	rproc_resource_cleanup(rproc);
+	/* release HW resources if needed */
+	rproc_unprepare_device(rproc);
+	rproc_disable_iommu(rproc);
+	kfree(rproc->cached_table);
+	rproc->cached_table = NULL;
+	rproc->table_ptr = NULL;
 	return ret;
 }
 
@@ -1864,6 +1881,21 @@ int rproc_trigger_recovery(struct rproc *rproc)
 	else
 		ret = rproc_boot_recovery(rproc);
 
+	if (ret) {
+		dev_err(dev, "failed to recover %s: %d\n", rproc->name, ret);
+
+		/*
+		 * If the remote processor is offline or detached, neither
+		 * rproc_shutdown() nor rproc_detach() can release its power
+		 * count, so reset it to 0 to allow booting it again.  If it
+		 * is still crashed, keep the count so users can stop or
+		 * recover it.
+		 */
+		if (rproc->state == RPROC_OFFLINE ||
+		    rproc->state == RPROC_DETACHED)
+			atomic_set(&rproc->power, 0);
+	}
+
 unlock_mutex:
 	mutex_unlock(&rproc->lock);
 	return ret;
-- 
2.34.1

