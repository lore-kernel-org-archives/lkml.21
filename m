Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408717;
	b=cgjTdCiCIQf65e7VPIIjPU275b6MvUlU8pCTY6Cg6KeDwc4Mtaeo81SEOgL5bhUoisuj
	 baP90frPtl9K4AH1w8QKiuM0GYU2c20Ic47P85yArJIsaVUaJ4dkmeozD9GTs7XYw6abM
	 4Rd/NWGm7FjQtI/N7rT67pyGp9DUD5HMvCfcchqzKlVPsj8QAZLeStOl+NUpWviydnTCv
	 aZQ0aAaOW1gv5KKiY9ZR7e4ib9jQ37gKT8meKDTnifMpp3zI+fTFKKCHdgDuhbDtPlsPG
	 GrupLtwZZxmGBN5q8bLWj+YJguRDoYgIXNbz4zVN7Tda2qTvAnmCDsCJxropXZ9DbeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W3cvSpKT4oZrko7jgMqOU4M2cX5z9FLTG2lAYIjFdUM=;
	b=TYxud+ISuKfkHoY1s/IbabTZkSJmlwBrmO2i1vjFBxSPZLC6E57Xdd/5JohbdnDDEjvS
	 LBIvtjf1CACCFv4ZE0k4T84rpgQPOt4T8GOXaDsHFZlvunwGzgLfwzSQDmrjkpbdcKY53
	 KTFivnoNIOTODsHzovA0XK9CVQlFqB6BRfJs7uce8K0XMlRKre1SRJWfecqtHVLav7zpu
	 BFjQGOqhUQesXeyXZMFCHufVQ1zRgxqaVbHWj0byGMeVisCK8fN91fVRe3I6XW3Uwc/UW
	 fLzfzRlLI9VFXZ/UBN2EzRpE52kzgPga21U0l3PSTm2PWMSoEJHI1qoJsueDHUBWCnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abvSzmWk;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C236360A3830
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C236360A3830
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abvSzmWk
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so535591f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408715; x=1798013515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W3cvSpKT4oZrko7jgMqOU4M2cX5z9FLTG2lAYIjFdUM=;
        b=abvSzmWkgXGzUpv8qlmI7ccHEikMl9sSw5wO7uWNfSkGzWjfFxIZQr3qfULK//rchw
         OqjivoWnKqpk7SCmbTJGfX4Vfg5PHoUFJxbLRpgmGxv8XZK5WC4Yhwk5O8fXXhhlBUyV
         ffikVnz/KFgnO9yWEViOK8mx2OqoLpNDIpzvgMcvaRT5X02H15u8Dwf7+ZB4eXLPw6hy
         aj8UHv1F6mRog/MWCG2VLYp0twFTjZdrNDiGuxLZ6r9IgZHCjhI100YB9qX7883IImF5
         ZLtjzlKEJ9tGK+LEdPabN9aqsuXVfvdFOMjF7vSUQm0Yg6vy0Oz5n20SoSR/X/JuqwAr
         ffnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408715; x=1798013515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W3cvSpKT4oZrko7jgMqOU4M2cX5z9FLTG2lAYIjFdUM=;
        b=RKVcyf1+7VqQ8mQLqQTj+xXkCQXS5WQawIqcL1o2HTZ1fdge/MtJYWFXaJ+Nre0zdi
         IFrtbjgV69f9xtgpbpd5R9P9KxMQgClNvYM++QPxb3NYrKX64s6uaNmJXGSNMV1iVwGx
         /j1WnXUjtmAbU32duUBW8e1qbRqTTT6tGcrvo2SJaDZhfRfqvFt37RQp6MmSAhbNclBf
         ZgxBvMSaA4tuQ11IXVzSOvtqhlKOnuD0XEt3Zi9FhdrznkR7OTNRT1OJ/61Y+XCRhVYH
         RzDnic9ecU7TKoph/0RfiUqevgFbSgREiV9fdUKjdz4tCvTURlZIWw9KhMNpindggiUC
         LCvA==
X-Gm-Message-State: AB4q+uHIIdP4dclZU09sgWmjhha7EteOtGKmook7f6AxJuUJs7XzLXQ9
	aJ0k4U+cTSTvhjuEti6RIGH0PLXah+Rpdx0r25uCis5dhvBTU56K5r3U+5pZVXLj
X-Gm-Gg: AZFdTZctcEr1vpl5PrL0+lcHKda6QP09DBsu6Xt6OhD8ydKwRFAYk5FRDiJfOo0U0zT
	pWg2tOuw90++vJJxeGP71bQGH4WghGJ3PVeSQ210BpKHJeGEwWjva0BWZTd++/ZuX6YkhTWtd3g
	TBBPIxjdAX3CMHk5nHy+zECxXoAxBGAajZWWG6uyGHT4YMoQNW0S9n0aLy+EGrYRF7FyclUz22W
	xMCjPk0yX9czZnDriD13DZS89Lw1ByCyKeL3dG+3PaeaxmdxnyE1np+JEs8nYiv6qfw7VFcU/1t
	JqXyNUyZPjYfUKW0Txp3KSWMNfPy5gp2KQkJhrr/dXL9YK4xSXlFB/jVI+vP6XNgWm9lv8cIa/J
	ltjhtOCkgH5D4A5YbuEHdom6GlLRNl+tEiFWC37xy4OF8rR4BFbhJ/WbEmOyua6tIC2+7SVbTm6
	yogorHyV0aW2RtQlV0rV6/1jKJ1fWtnMjeUgGYSYfLxcStf+xuZqMOJSHNkPbckpbFaC4ffGW+o
	f6fOUT3TnEHBm1/kSl9xn9GA5THEiQReidX/kJrj4MQF8Y1w8X5FaebNvKolH0FQyfX9j0PDfEh
	EZR0QXWXuwdsDERlhdFprVR8gnbRG+Ko+qid2kDGoEJT+gul0IwyNLPuVoJL0RKDjqFKsrf8ufk
	Osh+1QOUY+x/zeLEMVZln
X-Received: by 2002:a05:6000:4a04:b0:4df:5f43:cdec with SMTP id ffacd0b85a97d-4ea800fdc18mr2539945f8f.55.1797408715191;
        Wed, 16 Dec 2026 00:11:55 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:54 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Wed, 16 Dec 2026 09:11:42 +0100
Message-Id: <20261216081143.2332759-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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
have been queued already, as before; the ioctl returns the real error
(not -ERESTARTSYS), so it is not restarted and replayed.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 464c5768f..8e2fd9452 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -728,8 +728,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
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

