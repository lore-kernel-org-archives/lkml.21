Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844547;
	b=l1L/DHGBxAPDI4X5Jqw3urX6yiJnw0DhfgASQ3xRuKgJ+gQcE1RcFy3lkfrXo8bV1Hg+
	 gUVAKWjpe2OpU5ze/RNAZVnDKZZuI8ZHRMqALEH4HMedSOIcy+DDPJM5oU0n9eQFF+JSX
	 EQAtMcETBllGum/za0hfIuLTai3dD6WI1sw5zH9CEoB0vBXihFjfAph93RfoRgUhnyVkk
	 jvnVDnBs5+ID8rDAIwYm2ZqMJgslR091HK9KClIlk+db962RIysSjTjD79i2Ce1d3yP8F
	 lf/DhN6a+b3iqeljJKiu32xk2RGa1TwwARS0hEX8whBmvKUJpyk3cjBD5BJuNwEhv7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
	b=0fi1T/VwsMJz0tNboCbEvxmTsmE8IUIX4FWoiGaFqZr3hpprH0xS7v8R9qsGstEJdIsV
	 b/qfYjCIih09p9NbKaOv7tNzZNBTnedw7Q2cI4ndIo+d5rNO6ddEAJXn6bFAfh3HDz9KC
	 csdi7cmH0yd9WFiGldxLz/KByEq+6sI4V+S8Lfoo0LQ01PKMJXJYrbIewYoSCONH7ioQx
	 M8BPipX1ip22MtZCHb37hhote2zZLrnZ5vkGT2AhXFsR9H8QWqRT+BOQFPdHM9CR62WwP
	 bX7xUUzVi2sxR+h/TahAaYBZqq0biFU7iwPTaz0wkasDkTa6vC3equSbk37Kpue/a1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+d6hwM2;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1513260A2608
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1513260A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+d6hwM2
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so476171f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844545; x=1798449345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=g+d6hwM2vl8v6LIA7p+FfAF5yGDc1UKi4zJUr86UXY5M/rx+lmPBgjroHgq/BDAhOC
         XIxNeNjpzbgY/F5lXHBiBHMqA+V4GPBJ3thcz8JtMbydMymbJGfUuhJbxGoWaeCduZCb
         WCockErknVYHc/+GNlpszx1exx+e6ELGUD5Lkkv6Zo69PlGJyVrFHZvPIAiShvhw+h8u
         Z1OCC07dil4FyqAhBmgv/YOdg5s6FWb3mm3LJoNDbtNKZtSDPsOd/PDI8GvI1EobhsCh
         v2tPe9vQE/rV0K9LaTLxo3LLDAcVMnM9g3MHNA6I1GsMYKcX3K1EQnvLVrR41yYgC6sh
         75qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844545; x=1798449345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=p+l8z9iqY9OCsD91iffrWoMyhXUz/tyYLf/mtx/cwy98tVIfzcCw+dIpepJrQK5G9M
         bsB2ljXhMUakkzBHyvNSnFhrYLLsgQMjKMnz8hIUUMydoyf1c4ZFXxQuz1iMz45de7vO
         HN2rXvS0tOVWUlxBudM6oVGFhQ01D8BNYtKlH2SsUh3/pbSnUIr2AC6zzOvQoZALOafF
         qGVytmIoMyKZjLI+nXFmUNLSy6sxeca220mSDZ25wUcHPjiRXxTqiGEGpi3gEI4EVQ9i
         ILnkXqvbfBaXB2Wy4Y4Dal+0ggcsFDOcxpv2Em4ksjVP2t4OPapyvFJaYkA3w8/buz+h
         tCXg==
X-Gm-Message-State: AB4q+uEhQySNm7yWdab59WS1kFZd6lxHHvrrKchaWJpk9djHUeEAcxkF
	AaoLv0ciSA8esc157U5wYBPyr61pC0R25S9Fa39DRmqkUNFlVAp78+TpIifeqeFe
X-Gm-Gg: AZFdTZdQZuW11i0fb2CkhhYzHA37l2cG60jIvzRIFLGW7NcoY22wqmj8FrdsMeLVaOg
	HIpjIsgUEMMrauu2xjPXRhEpAWo1k9WqzY4NxwIdk6GaL8c92LyeYiNxGedAskHUdoOPyxKypts
	JD/AjcmrQ/VgN8i6PWL1IouoB5ZnX5MAonZHCFzhMCDh5oUGDCzFgYhgGBhLiG6MXLx0ow6lJ2A
	yinE9PjQzCoXK2XwGqL6ZBd2bnvVFnk+2EB/vbqdoAQXeFwhNsPxzzdTXwEUW3xZ6JWri+hNBVQ
	PFBIzwiqeescSlu0cK/sKchgyF6XbPnKkOS76n3DRc6+XMzTrjzXYdCbdEewvz2Ip7cEA3I8fYo
	gFqZneX70T2mcr02hNhwBZ+xFjnkM5Pij1XiqfXRTzCIw0li8bcN9BSqjKfQXhHGENLN+TC84aT
	NRKMkdn8X285mQJcA572z32oGt2rwjrIkLX6FuHnLhYnSq9Mn3tzQbtzEur8MEkcI7PU14rL8rW
	0c1jOIcphNn020hWczPBPxyuaQLwb7rPGWqS3vFHjIkL93W4jZeUCOXykO8h7neGIxoy3iZoSJH
	DB1XdbE07buBouDoOpVbN/nuQUg9hN6/EyKz9jonoQMrON3p3j8t/tajLRMF9KVwxbPl287YoqX
	9GhDzxWSYcCHojdKF+jHU
X-Received: by 2002:a05:6000:2482:b0:4eb:c1f5:7737 with SMTP id ffacd0b85a97d-4eef7b76ee7mr8300175f8f.55.1797844545339;
        Mon, 21 Dec 2026 01:15:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:44 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 08/09] accel: rocket: Return the error when a job of a submit fails
Date: Mon, 21 Dec 2026 10:15:37 +0100
Message-Id: <20261221091538.17135-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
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
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before.  Note that if the
returned error is -ERESTARTSYS (drm_gem_lock_reservations() inside
rocket_job_push() can return it on a pending signal), the syscall
layer restarts the ioctl with unchanged parameters and the queued jobs
are replayed; fully avoiding that needs a two-phase submit (prepare
and lock the whole batch before pushing any job, as panthor does),
which is left as a follow-up.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 851166af4..3b66bd1a2 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -732,8 +732,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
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

