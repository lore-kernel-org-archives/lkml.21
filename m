Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808402;
	b=up6HX4mxnl7WsE/Rs4wR8HXtp0p16inaEXugPyz5x3KIoct0lhYTk6C+yNjkWn2cc7b4
	 EHzSN5pUpznjAFzichpS+RZNFA/xaZajnOsokgwtxioFahDJ0HwY9zPZCCgiOUYfQz3G/
	 J/VUp+IJNJCsWAYKPk19PMqSV/wOqZCmSj3NanCq8jwz7TsoPqPkcfS1mLLCir8TnbKwx
	 XTvox6AJ8Pr0Tm2/vHlpY5qv3YkdSxSTqf/b5bpGpWV7CYxdX6QUeXaW/HMlcLPNeUNI1
	 wZ2/YoU4kYaBpSfNMTS3g/FSg7AcEFgat2LR2SYI3OmjVShazj97nm2VDtNZOE+8XOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
	b=4ZIj3nfWjsqP/DioWAmSF2B5vyvMSUw1XL//GhiHZU42EkFRCVBoCoLTJM0aXZzyGAxl
	 jSJSsRunT7SUkWhXe9+Wrx75QMcMYssFYRVuMgwHRmvq+VsZSpKPfpEsKAbvJnmInvUrP
	 IqRc0vG/CvPd6RVBJ7Cdc+fiaOzlHtEsvw164K4QkZHd+O40XfpdaTb6Q2PtqaXHywXd8
	 mPNfvtjHqvWjFTIgxz3Gx45KUhZet8bWsYHtuGx//n9v+6lrzlAfDiDPjOskRJI7rMnJZ
	 7fOJNiwqPcI5eIHG1TA5vz/iRg2mw+WRdjtSReeWkxm0/PTEdVoA52ulEls4IufENzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buaFhNSQ;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAA8606A682
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BAA8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buaFhNSQ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso765082f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808400; x=1798413200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=buaFhNSQriixSsFkoNvsZJc2F61OZ728Zu/gGCg10XdZ9nf9xQHrM34f5VOGXAyM4V
         losxBNvlXciH0qsnDQdEzY9na4L5WRnkmDPpIuvzgo6QNmmwwReqbACX6zyATK7rMsPV
         PSc+PZlKrpmDSgu4FvGp5anI9qh1PuZaloHUaJOhGIsBndBaAa51aQzOtfONKj/I4XVU
         MgJuE1P0L7nOUPajsTwZ5L0tz76lPEOrVWQN9OFFVtuJvJe4PEbyM+YR1CjsYXmRGpgx
         u1FoiQ1K+dWu3KdEv7SoZUlTMhUoIQOAfZL11fsavMRS+1rU34fR5FGDccpxG7xEMOqK
         /ScA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808400; x=1798413200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=b2gkU7+QwO8PnBXfosD73dt584MDCIlHzGlmhl6fka2UxNYJ1hRoYDJ5TsKySEZTpz
         A1wChqs9YYEJavfF6jSH/9lUqzvtbIvyVsUmw6P3SEXKRqsMVNsCHhqNcg8gJdghpjyu
         XqlBaG1Mtcn4OmGGJC+ZKJPxguny5XJzVfo5Q9CXb4O5NHCYFYcIuhCX2kO5SFooqIUR
         xr0G6zmhh8WEYWrOqnC6bhkEA+QYQLn00H0uH3It2LhJP9Nqg6McKz/nRDYYL6P7V+Fw
         f93f/Ps1hiPn1qRvgZiT40OdZPYqUCXfB8evfW/xyx98y8bEOfV1jS06UjyuE0S75Q8f
         QadQ==
X-Gm-Message-State: AB4q+uEveNVqybhiMx/Me2GMQtEUq+FU294PkXdDdfv86TrEaimhxuLZ
	wngSZXnTpuCm2FgqNy2GxX3xtulMEvDhUohKEdDvk/pi06M6Q17haZnWKWwo41eP
X-Gm-Gg: AZFdTZfx4yopAyF8H0wj0br+6ovGNrmF+YPWLLBdlGlOFmWlr1tAmie7wPb4d7KEZWs
	FTgknO8DdZnQhyA6MbqUHcLeoodFkz1Za0o1+BA+eNlFBw0WhmQVcQORybqPON+eCTAXAt9vSps
	CH/T6PWghIopLX7yr3hLMXE0H9sybrih36hyA3wxrqAS1okKhtnu8MJyXW4Vb3sf+duBniCzHk1
	wNt+2fW9t0DDFQ0Ln8bBCv8uBtisREf+3lI1htevkhqCqLAE9xdqdfKjiJzvBOi0XuZCmjWPzrN
	rYbIeu80aYrC3JrrlfWmP73SH2swyBEuryOkbICg5R9K3pgCPobS+rbnqp3R+eC9N1bLlLVutiU
	XG8libXuNcL66ov0wrCUKtIK8SJ67GE1Lez94iVAE/jpg2nIHp5lvlY8abEZcFwHsNXyz9rEl/Q
	SaPj086/Qdbs2iTE0fCpzBiIQdVPfd9N5kweqezMqRdyraHy6pQCvC7Rrz5BA11ViHO7pckm9tt
	Xbu66X6YezDcpzLS3QYgbGj5CyXchF3/kPj2H2naTQlek2+cuMIPYWmX3+eg3mdEGZwM8sMf7PH
	eeYTB5sbJfXl4Xt/jIn7MKXBGOpm2k2G3In5mA4ctpeqhiWupldz9du1O+sjbP+4id03BjTeCNY
	S8TzKo7AqDuCkjnAGsO8MDbSu
X-Received: by 2002:a05:6000:184b:b0:4ef:da14:d2a4 with SMTP id ffacd0b85a97d-4efda14d551mr1824001f8f.11.1797808400467;
        Sun, 20 Dec 2026 15:13:20 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:20 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Mon, 21 Dec 2026 00:13:07 +0100
Message-Id: <20261220231308.40951-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

