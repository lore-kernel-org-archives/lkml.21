Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947082;
	b=N0StBPGBKiE8SSoNCh61/RvGj9oxXch0g+6NjjJ/o9WhZ5fef6iI2jQ56mEcDIVe/QvP
	 cyP/1/Ya76ZMMOVbOMD1LSqjENufubpsT7ON/fej5d3RSoA7pD7pxGl7YCStARbBy6y3s
	 bS1zIsr/ROvjAteh1fYdAqOHFNoHEQHnPcUUJmgNLHFlmmTYW+ODO7mm7tf46lm+5AlsP
	 h+9xtrR/m9VY1qk6KqM2ldZwC+vkmA46gTxVdO0OGYltaC9Opc3VLwnhKwj9TYbc+F4KE
	 zavvXGjgo1lMeEcfjeNLWsf97lnc2aYw7HMQlicv8Gm7NaUFKqFNsbBvAtH/rnmbWKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
	b=zh/XHeq0J95oFNd5rOcZdCfaTgtSCd5Q1DSIq4pt3B3/oM5XA+eMP6HSUnQKXDWYsaPu
	 C8kiB3Ffd/tuACnprQdS3rP4+jNXWYQO5b2vY+K8MnLcZ35gOu8fQtbDPY/TrIacdP2yF
	 E3it1w7TPhYAvFiH4i674iAxQFK3gspfQlthKRinPKPDd6xEVzSnFAKY50okp/Q7lUI5g
	 6pIHPufD8P1LGoqx3rbbbN0ZwZJdM2pqlhPXkVmljBusPDX9rvH7pP2czlqhR5/3xOGnz
	 5oqB0mDFDpFF6lIaR3LBACBAOmM8hJfMNoRGYMLfohUvDahRWa22ex8kJMiz+ZO9Kiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tws7Be9y;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2ED60A260B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2ED60A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tws7Be9y
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-49d05d51553so6104315e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947081; x=1798551881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
        b=tws7Be9yJh8x5ddOpSs65FQYSTkpEDPEILKTpgYvNTw8HPedXFoAwTcNkldV1k8I8Q
         nQDSxwBk3nnuRGs/R+kaDgC8TSwCml6lGk7zAuudw4XKAKlbLhwGcTHLvzKa9pi7ZoJ3
         HwAgjCN3I5AmfRIoXa37lcNuJLEFk+6T37PLaWAOa+iYt6AsxV0cwVuhfjdOYDbH8Yl+
         DOWroD4SWPeNIxhKbeYBZfWacaKXY2lRSH7M6sEQGYQi936GJo1kKahrU4+Kj7XVqIbm
         Yzwe/bbLnK6MT69lci10ck/pxxqJPl5DD9rFx/Hm935N0eirm75exIeJOaxIEdA97sWM
         AWMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947081; x=1798551881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
        b=fUuOti2dBnxUZGH+ruElc+E7x9YzCMB+YLjIv8zydLlof2wa8Ip/0AxeqD08qXJcd5
         YZEyNpBM66fif4qFMKsk6W8BJWgBvaFoAFU0O/BSO44gRbbGlcHbE/B76vza86XaFtVx
         B2F436jTP++sD8X0HM3IOjLro6DHYe5bAoasZFHzFTZkKQddEJNH9wlPNdT2GNZxMwhK
         a28d4VXqBvQOmZphsR1kLSwPUA3G/L7GidKwrCp2GEdsWBEWFO4Y2gqchbGpv4UZ7Eda
         raCo2KiRbHHzVgeNb8LsH/pR5rtwknLmmJs06DJxMm03LPmcG1MVi2gwNGRYaxul89YY
         HE5A==
X-Gm-Message-State: AB4q+uEs42lHo4nWEN57Bgkr5fB3GbvR31zf5/WLIat/rOLyzONIAHCK
	+168TvDgaZSDvKwYe1ihb8dQo2Q5R/HdYoXA1D1gLXJIqtjkgEXZt1vJQpClS9fr
X-Gm-Gg: AZFdTZc887bR6+TQhhb9ATIv1NlDcj9Y7n995BtFtx3DNzfsAzdAfYcHrzrLd6dfsZW
	m73LrPpLSIZv4KMwK0DBZdkGXy8NVY1TWIHr5tTgooxg1olCBvw0GWuw4qCyiixc+EvQ1bxh0y6
	AKTv6wg0tnkzDD3ScCEwC014SPa04QwnVRJUh5hnEn/ekj3LcUGCDlV38BghIBfBf5RZE8dgrJu
	ekSGvi1MMTidfRLtyeBW3HXs9CpwRfAgN6YlzYTCEflTMLF9id4x/BP4gG7SxjyEy855YuLbHpm
	PvNNamhiOE41I0PECQliqAaK9FIW3YQE7nz/4vyWFXxV/xz5kpOF/EVbBo9YXw1jCu+oE+NdJ02
	zzhVEmuHeUzFQwp4Z8VMt4zTcsqJ3zcoMpC9s+ucfCxt8+/Xv/gUx/zndCJbYmkyvczKlgbfePx
	kTva+AYXr0/5vzgbkRkY7P4ChKDigm9dGso+B/NhWtOLZtg6tLBtV6iQ0BqK74OFG/CWedrmTP3
	UO120LuZC58oOPiJ5tTkYHehjQapqR8raUpCtnOjDiHos07jxFynO2/GV2k+wmt8Hh7Ne3V8DrP
	kE0SUlZaaT7njmIqHOytfqRnMZ+UJr7lVYwpB0srtFhPIAJ7PbOHbViSez3gBCduokPyyCtHgz2
	ab+31h+XfbYS1/SiC++Jp
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdcf8dd21dmr38896415e9.26.1797947080841;
        Tue, 22 Dec 2026 05:44:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:40 -0800 (PST)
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
Subject: [PATCH v13 07/08] accel: rocket: Return the error when a job of a submit fails
Date: Tue, 22 Dec 2026 14:44:32 +0100
Message-Id: <20261222134433.120031-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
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

