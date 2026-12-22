Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942832;
	b=pUGKHf2y0K4xTowPCAo8dEKHxStabaR48XbO0VKKILwm9zxoIoBP5OM8wTbOJOi1jfAG
	 49WniSK99xe8LzAZQn1A8RGnskJj+yFfDRs22tvLwD6UMBIdwXfZTkG+xDtJ4ovrG9x25
	 UCMz92VIyGV0FEjq5WR30fqhaVA1jEnS2nuipt3Oms6fiKl2zANWrRPHXFTcpEU/k5Bq0
	 kD5VJSMNlflPA+VtNoFGGacELn/AMfqV08scCww4r7LDo8T7GalHnzIqgU5RT6q18cARk
	 /6ojQppbIlpP/72tGJko4WnET149l6gskCz1Y7iKYOFYS1bxVtz2WscjTbAjjwk4Udw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
	b=pHzqq/wRC9ZORd2WL8eGVpsCZFqWGFKL1ZKUzOqlLI4hsekzdaDJ2w1m75KRbk3i57+U
	 iKLcu6KEZN+i/nw0gIchpX6c1izgIByVtwqIGhyN5NGGJhxv1UO40uisLRZBuU7cI70cM
	 3qwCAeayF4pi46OZlz7k79/oGH4g+aMPcOsjMK+7BShLoGGAsmAvoUlMC9pVimaWyCZm3
	 k6Ma1IpUE7FbhSyRg79uZ0BkAUsqqwN+zFlzxv1igtiqpcirbHGNZ0Y8wic0AnG3Z/0z2
	 i5THtkUmufIj70fYxqDkrYV4XGCVkeKv4quSyxNMpAnynFTcQbZn5krhBhE6zykrkmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIFxVgRQ;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557E960A260A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 557E960A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIFxVgRQ
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so451640f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942831; x=1798547631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
        b=VIFxVgRQ2EQwe+lxwmLcj61Rz5xsrTfzdCpKvWMG56Hcu1VIiH9Datpz5nYALovFEw
         PTzvLg4mM/QMhE2j81UkLsrYIFPcyy6C5vtYutprTwsO1ck3MHrCQ70zbn88thGZSb0H
         5VeTod1SkLQOgIYEwVCU1rQlBD7gHwedDsV7fJEdjlPAKrxciH/I9t/qAJqU70XXo1BM
         MQhUuS7QVDbtmPnnKO6LK3BVkTMoxb47nbLQmv0w+WkAGm3YB1Yz27nGB5D3hzmnX4kl
         Ba+ubCmLgR2HrUFBQkmhEHFiUvrMGDyAELw5bxL+8YvyIOpxqag0xj2zj1mFeab4foLs
         wNBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942831; x=1798547631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
        b=INGYzz/Dtdj7JDIFIioN/2Y6kPX1zxHBBUFAZ0gGjqIjY/U0TZl3XEukPkzbKztZxd
         thAtuZPI6SJdSlFeMJwxyhF4Bu+Rc39nJoRbh9p6PlOySqV8wl9BVjsoS6XghGB7zyPm
         MHrmbzQ3097egR0oIKDcWLRdW3mq8g903Wr1QJ6vo9BKGq23+97f9kgPd7EXJm1ZDpyQ
         OWJVdGd+RqSLwjwD0suIU8R9wcbUpck9NNvSXWucXqQPfD4DM4WhZLzcglEgJAt843cf
         PSO3aLCuOmzWZp3GIzwraYsIarWesPo4Kfe1RUWEOyFymyti9nBQ/ckCMflgxgF4K8JG
         K9iA==
X-Gm-Message-State: AB4q+uH2ZrogALG1B6S4aIGmPOMC1O1Lr5KEioX6uiqUZA7eH4B5Fyfp
	/w0elJCeUds0lQ3ryD4+ewLj5/TZwWEdr5r+SAXa4swPG1CmU82Fa15hXnlCsI5U
X-Gm-Gg: AZFdTZdsoxmeahiS8TAInfmw4jryny6OXPP7TrVUZrg4QWbIMzzE6rkXvfTUJXv2JSY
	J4Nxs4hTMCrQZ4eOZ6rB3oxzjl1LC9kUcz/F9SVh5fdPBXT1NCd403XF4BJuguoEXWZ/vxW+F8J
	WR4ckW0//jKIjpaCSF/3Wai6unCPmGo1smswCzVsLBz8/lPWjEBQhxhROGEg5HcuqLc2RrwleCX
	F4/PQkxphK4tkfPryk9xqXwJMY+G6FsDm5Px6WdUrwzjeOuZzQFov3EHrWmiVyznXWtSU32W02V
	q/dPJM5wUUA2eapk1icn7Z7WHHDrnwb7ug31+ASgFDgdoaN5AKz6V3hT4EaJDb8w9UlDIvXFEbG
	ptgeoMgyrDk0Zb4wLNkDRs7tWrdH/XRp778cWDqiLsNMELJBkYO2b9dO4L3CVtTWjZHCqC47u1/
	zRpGr+SMH1kBwo3/lpDt1kg3ykVVZLN69UE4gJg5V6/jUTYdF/8WE/li0hh/YhOVo2dHvpwV7r6
	lZEgurHdhQE8bnNTTUV+4+FzeunpHISrnEqMFsf7F8J7Wk+QDt+hqVFC4Dzn5gSay6jBOfeElIL
	xF3TqKRpyvuR4ii67gmgOGqByDi9+typyxkn2rsRPShgQnPJjH6Y6M6QAosA/5I1DaJQPcKLvqS
	kPDkV3ZfNCVjvI0g8YZNb
X-Received: by 2002:a05:6000:2990:20b0:4eb:e7ec:4119 with SMTP id ffacd0b85a97d-4effbcc0e71mr2506529f8f.22.1797942830665;
        Tue, 22 Dec 2026 04:33:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:50 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 08/09] accel: rocket: Return the error when a job of a submit fails
Date: Tue, 22 Dec 2026 13:33:40 +0100
Message-Id: <20261222123341.89205-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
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

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before. If the error is
-EINTR (a pending signal in drm_gem_lock_reservations()), drmIoctl()
in libdrm retries the ioctl with the same arguments and the queued
jobs run again. Avoiding that needs a two-phase submit (prepare and
lock the whole batch before pushing any job, as panthor does), left
as a follow-up.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 8fa7f844c..2729ea09c 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -746,8 +746,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
 
 exit:
 	kvfree(jobs);
-- 
2.39.5

