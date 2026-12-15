Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331427;
	b=B2m0E0U61wTEH4n/uKRA5Fg4+YRmoqzHzfvtlhAfkl5Jx6tbBSgYUReH6CLormw60xgb
	 akZ9MfqLD9ydt9fvrKspH5qDjW+0maE2Bzx2SUPa3Xfm9/orBdY9SxBfw/i7bQDQc//HM
	 DLggeRVytYgliJqcnFMNQJh3sb59Icnelo/WDpUGD8UWCJdG1OFQX100hmZNao/bVscqE
	 y8/A3zDuH7W0/l53jt6i4jXemhPuj0lUFonLnDfiFiC5A+o6A1wsCdYCADPaXKJFtY2NK
	 D9HDDaNZKpj4BbBkuZQRpvNd4vxGIqlYaorZMRrUqU0CkffGCFvkGIyJdUYI6DlvwNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D+oxIPUuHvser5aoClq1KRV/h9Qj7cai5brnlzBp4ls=;
	b=dOvEjxRJuHXGrd5Dq4yLE8Eb7nEyYF3zx55f/EcIA5ADE0oh4J8eYYWx4YZfq+NMMJbs
	 18fl6zz4PI5Rjhq41CNWJCerYfZn8xuDHB3zNTEDsKLnGWYWwzeYEs11x+CF+syX8rhgU
	 OQPqeYNfFnqDde2MqhMRDxWQuZltfk+s21G3ZmLIEoQf/qpDmEMag57UFfumexG9UQqG3
	 W7HZKk5qkO2obRZ6TA9veje+synsae4atnJ6M514gN35qBmT7sFSei95XBxfNEbOSSZaI
	 Wq5ezqZxbXGDa0asPF5C9aPp4HSaTpvio5GGmyR+VgMkfundhZSszDKJ0safAB7wVPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+qBkgZz;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B57C606A680
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B57C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+qBkgZz
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c84abcb549so487882f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331425; x=1797936225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+oxIPUuHvser5aoClq1KRV/h9Qj7cai5brnlzBp4ls=;
        b=D+qBkgZz1Po4bQ4l0dI4kVw+/lcgZ9jxw0SzPuDmcTcRe12DWE7SH/4XALb0F+FIh5
         I3qxAu+m3l2bd3U7/dDAEtCFU5B8ByJmOeY6nUZ0wOKHlAa1Qd7W6R0YEsYdlx7UoG9w
         EyXPglMHjTfasGg2M8X1qVQEWMwo3C6NmlHtP1zX3eXgYDTuKMkitQju68AGMStBR6Xd
         CYCWlhiK1VZexJOAUO8H6az/ryWSuJIdzNGkfwWrsUPon9SfBA5rkvVwRw1P6r1Yr92q
         L6rzcedzRzJeUCbma11WmQpiJ0H6IdF+zdvc6VKZjQvtSm8YBkqxuHf+dlTMEgHN7WZU
         clcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331425; x=1797936225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+oxIPUuHvser5aoClq1KRV/h9Qj7cai5brnlzBp4ls=;
        b=DD6CnctGgbG5Kk4skSCPfFk/P7QIjqgUNlOYOsiwAn4yKAUI2cZXG5DX6JGGjs0CzP
         h5FzgjyxlP48wnfbgYbh/kob7bp0c0Kuq2whL9IYedYWMV8ORcO0H/lrgonuM9X23ePn
         oxNtOAsVCbYb8CZHAQvn8IRSSTrWbuly9FaxljmZ26GM1iXVX/WU0nEMN4PpOJTKW2DO
         5+sqhZGPYoWGlH0fWMdnExUgOmBSZNgw7w6382/fhMDkQNeRkc0IJ3JSbmxQvCe+lqa2
         huXKLZpRGyGlIO2e1Tch2qEihsVw4nhjPcXfZ5p7vffhJZz6SP9ay7E2ihEeMKz5RHCu
         MikQ==
X-Gm-Message-State: APuU4Z/2EeZ8K4uICpZ62ZYjaCj2Tqd5aN+P1roiTauog/pEtCh7ICLd
	rilpwYghnxqsuPEcWw9l4uLfHJ7TwhLITdFX/JH//2FJVH6Vqi2wH0+I//4SrcZU
X-Gm-Gg: AZFdTZcXiLH7fwZv9Br4zfhTsFSF4kEYSr8QnLgEH3K+TANHFPFA9Z24RM91gBDkyIa
	beqZUc75i6UgPa/d5pRGHIcWuAkXNS1ZJv/KwFN1iFynT53j116StOVgOBxB42DTZSYRigJGe9W
	J2YVlrmVeoYAkR9iu+PiVik/KM7g3Kr1OUl/IpebnT/rDCzhxLzWCmePyhBmb9nKAhaZcbQb0Ym
	0XPZpXONJUaelnyeqITccbQeQ9QfcCPu9REvENi1mULGfZAKiIsD6lIP32l4Q+IlwjN2DCdAChd
	c5Tu+LBc5ZQ85eOMCsJuu/0sZnDLScDmDZ3j/bRucECg60yVM2pXtxk6LKk1qc3NAo8tsBg10FG
	ClnfANicw89STmo+3JgBhJTLl75BgPjmFqYSt0t9wCEVsNEWndrCZgD8tZcHi0tdY/mpX6ocVTd
	OMHZ+qUMQBQ2YHKuDe+TEpg3H3PVN8EtaPmncrP8hDcd33ryeSPFWLDqhrOAy4hADRHtux1WWUd
	evYqCTiLoBWENAWRmDVeYO/UZrqPnX+F9Im8ZFh7zor1P0KUUrpA62nltzQXYZPYa3XZ9Ywtx5W
	RJ7PrU4ECLeNuH+Q3nVjV1WM9mh+E0TjN7MC+TxcmDsDHcxnNsDnrNBqIf5fX/m1Bj7nOCcKvcr
	V
X-Received: by 2002:a05:600c:8b63:b0:4bd:8449:7900 with SMTP id 5b1f17b1804b1-4bd8c4fbe29mr28732495e9.35.1797331425053;
        Tue, 15 Dec 2026 02:43:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:44 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 15/15] accel: rocket: Return the error when a job of a submit fails
Date: Tue, 15 Dec 2026 11:43:32 +0100
Message-Id: <20261215104332.1959585-16-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Jiaxing Hu <gahing@gahingwoo.com>

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error. Jobs before it
have been queued already, as before.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 8c4d04880..40121f29e 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -719,8 +719,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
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

