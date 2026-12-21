Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854232;
	b=QVLHUOQo6r9PP7Xt2RpHc7yZAOZ7rXhsLlOT3YsU8iS3yPlkIIHlMgoHILjTPKF7M9B1
	 97PcXgCa0Y9l5l4rqfa7jQik1F/zl6Yq3LCYU1XgxIZphBdKAYDgRwX+6UdHSNXOvWyzh
	 VL/g9CpZLgBxUM0MYtfBQ5Do1L8rHDXTTEwt0dg34gDNsh46Ry78dGXZKetpFOEXCoMbC
	 i+xJd2UiMotSsZWfSzG5jAQGoci7O5O7ruZkrRYYdafoZTCIZmLhlF7b/q5hSW3r4e/va
	 UOarsEcV6/I8C+fKRCaWWYnjD7tKvTpdDCO8nhOhW252MSzKNlf+8HHnqPg6on8NMIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
	b=qRzkW+BnIs7Geat4GJUVROeytlPx8pM1AJ+fnZoORxJcazH1+/jBJZvP/uWbSEs7ZNzE
	 rHKBONsVh0kaOQiW+kPNOpeac4TKLcsKL7agotArJ0wg9u8xaf3RibCff/0/LxzwEXzO6
	 XW1y9e4GExhDsUDPNVQ3lS4PICGobU4fokvHh9a6OSbdYKw783X4N9A3ehfLmVhCx9X6c
	 HikxzU9WTYEYeRLvZgV5oA0j+MwBDXy2bzf8ej17kaNRLWbeWBoEHLOE1QCRxqqo08Byf
	 XXHdK1Ry8nJUHlGlaaQUrEYsOF+uBSFc0wmpCjE+gZacqXqT8sj6IRYLjX1ph5f/okw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LGB6yOEW;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CF8606A686
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54CF8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LGB6yOEW
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso35910265e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854231; x=1798459031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=LGB6yOEWfY8lxLSWQBs0XPvi82rdfLyOO/fKV55JL2eWY80obuglPkzi8QAJP9ED3G
         4SfliMo6bq6NOXDlDKw+xYyqa2aXZD6vV+CVrnbnLVti0tghGjM3Se//RV7JNlW/Pgmk
         zwVRt26JkJYGsKiP6c3EERB/HucOMoQqFtmfyjpXKz6aQckBxHQ0NcBzX/6lsEndWJqW
         RbSxt3Xa4TWYfkSjFPceWKjH3TS2DqbUJLWt3ufLA98H7+WyKBgdOU0vQ+dDhsht2bKX
         texgkFTMOG6s3uz03z56HeG+QwGAI1NBzda2Sz44pjJGRgtHoqbD7Z/e3tH1j2K9vqUZ
         BNjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854231; x=1798459031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=Sc+1YxVUfPaVrbpufJAh7EdHm+d98AyZTwIsDqroslF92rpYpP9ZG/yJqZBBIYbWKe
         E0uY7TpI1bjq5rDHt1ecjNJr2YCiYmRy0kPnQ/FeDC9bIBbC+986s5RzBnAXhQ5AA9rn
         UJ2L6kivPD8qUDQAQT426LMXZs4mm3YlAUXSePt5MQ8MvVbD2DaiLFtHYAVCpP3vT0u8
         CzmLhhAhZr1uhMF+gQggywjyk7nKoN861djurCMCViXj+l0paW6tSb9uVxYeUJxef1kJ
         lX1wWZKTCzLPSBJFec50PgrznLSNZ3prW3wXgrBp/VifzVG5kYIpM9RlOOgZPUiYyMlh
         E3YQ==
X-Gm-Message-State: AB4q+uFwqCIRIVfgXhm1n2/W4yrqZnkVnXTy2XQj54H+ri0CRcTiPXcw
	yaz8YEcssf+d7z6Szb2QJCPkFXROfx2rLWEXWnJFFTZVvotkJD75nyF+bLw0N6v8
X-Gm-Gg: AZFdTZee9ngd5HCo2T8lGFVjHJzBSKFB/8z1tFQSdieuwGY41nu82Bwk0NROzz/3Bw/
	E0MxrNXFIXGSUWtz7Cxk22W7asr0ibebH6dYNIvF33Nou/GIxg646N0gik0KfY9qvTLcvIUNznf
	QrxZe+3DrlvR7s3ciJMyLMBvROg0AW/xplPFL9xS198pFT9UGyDdovV+Q8Ayot40C8n3k5GocLw
	/fWZmCTeXwkwpXxdA7+xwV20bH0kxBOBISuUrRRlHHdg7l1RpmEJsllHsXpUi4214HIDECe/UYz
	fWmJQWyt13n40sNQux27Q8kKQ8pUABkMBTTYTDJX8y6Thxz/f48CZoXNRTp2091hxS1yIcdyql0
	dw64/vD+kP/rFvso9jF6l06uR1kEOT0LEqM2D1bwe/VTG/45qVwzSOkxeRN3J9tMQaciA8zRnFT
	AyEmKWVlrvJX3utoiNan9fYQlLJyjx97h4HVSUhDSt599pvQaSVL5doaVidqaAcwNa9JC3hTOc6
	6h+PbwttKQoc8VoUrAmPPYFFraznuqqh4rlT8CuityT5l7sdec3Hbqx0Nd4BzWHrt/Ol0DjkVev
	IjJ3FJ9+I+tHTTT7/mZiQl3Igqii9F9JmB9tkXypcZTfJZNw8G4b9Fzxh5KcK0Kjt0zBTxm92Kh
	Ai9xA0e1UByO6vcwTAEzbloR2ZGaQmygIXbo5cr527g==
X-Received: by 2002:a05:600c:8b81:b0:4bd:bed9:22bf with SMTP id 5b1f17b1804b1-4bdbed9247fmr61074375e9.16.1797854230657;
        Mon, 21 Dec 2026 03:57:10 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:10 -0800 (PST)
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
Subject: [PATCH v11 08/09] accel: rocket: Return the error when a job of a submit fails
Date: Mon, 21 Dec 2026 12:57:01 +0100
Message-Id: <20261221115702.99742-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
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

