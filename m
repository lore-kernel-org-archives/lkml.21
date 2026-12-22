Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925632;
	b=z+mLX4iZRQI9oJ16T5TcDW1IaytKNo8+p974BHHuDgHyekOye4WmpsHWO6Sp4vJ3xu65
	 G5x91VGHNugTX5Saz3b8kq9xoxUt6UNvuNZMrIskiZ4iI4+1nLWLbtkZds2aZl+HnRB+C
	 H58H7dvf4Fv5ZxKPOzEAU+Ao+W+mW+oKf13nrAq2FwtTZ7SLtizisUiNtFJuWvtwEyxvb
	 O1IzZDVmsE1o9sTX3Xn6iXIN+H7n5dYNHiQoHuWY9emK5kfcs5qUI59PA6rMR+8iyY81m
	 kzUOztCprrndlAKS/Lvu3N21lFJ7wmCQcW9DT8gma2dM0bY9evTvivslsDmu8WBwQXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iG7xYQq72AlE/vxGjqO9J35b+pmYY07veTJtAGtSkQY=;
	b=jEMJZd33lyTghLR96k9m8ATVSZ2ABnDwr1JH02iXJKTFtELm1kmD1X4UxxIs/SxXuzS2
	 mDvHFlyYgLMJHNIdZVtMBLVu5v8BoivmL2Lb9j9mrK6/byS/PdtfExuUY34VEqhlzaZ/e
	 +ioO61zBoamyvkI0GQEj2JrQFqTQMqyea9mZyMi35j2JYQLNo8Q9yRAbjanyFcrkLqcxl
	 RpLKMHWxYp4WMIuSBD81nzLbCz12zWi63ZyihdDlzg1ghIPAqgU8ER5dyvicTKSzbBl4m
	 oCwQUEAARnR7reMQpXKasaMXRlDuJJiDvhOda6Akxmx+8ONvOtkU55nzABRbZO1jFPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wt9lHV/X";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607FB606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 607FB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wt9lHV/X
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec860521d9so335856f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797925631; x=1798530431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iG7xYQq72AlE/vxGjqO9J35b+pmYY07veTJtAGtSkQY=;
        b=Wt9lHV/XYabdod4vzNFZPjQqRMlEGYv8No+cdHdOB7LehiZc+vCBXGdgmYkzvCI8f0
         MiVFAI9yJ+26VKFn4YTROBFdny8OAod02ue5WjZVnoaZaWRGBOn5PtfOoFN+tIaAZXYA
         3M65BPoXNPSMsb7feN9Co1q5R9lHir6T/uIalxXu+F3pVzZUy2zfcxsJ1Z/imrlkrLu5
         coOW/TMRQVFxAmy3a9vfasv5Cu7vyr+XuT6RPuGk04z2lsbMjFJXeSdbW0WivoFZ/+v5
         8k1hUvVtw2oGph8xvN60PFHMgSog77CkEAgqsPVZeHA0GASYIJ+boJrLGdJLoX61dPau
         UPnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797925631; x=1798530431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iG7xYQq72AlE/vxGjqO9J35b+pmYY07veTJtAGtSkQY=;
        b=dB/3839Q9YaghMHwRdY/eFWvoSpAAj/1t0rK4xK6lHoEqpT8SaDL54moAAsdyLCsCt
         juJOmWrsE0IzZj/E865I7eo9LyYjaSg61RqSlDpZphlnOuCObHNHsI+qS7YpJ4GebC93
         ySmCiJXbQm7+6O4TG1gqSIg2ePbbglJrUb7q2OEgptEv7l9wKHsiVGmOODW7cVpxo+fz
         GmC+Rpu3wkktNa8mmeRht/dawUJ4NL2JBGRCae3TQuwxI5ZaG/xRAVXTmf6jSJ6QtiHR
         ikDNwjW5+q/ojts0PZUBeY5KOhKQNwsOPQdIb/jYEPSpF3oxLAU/ZWQu4XBBxpg9vPfQ
         LGng==
X-Forwarded-Encrypted: i=1; AL+hErEPs5WcsHiggvpW3ctEmSjxtLrZU0bgZYmuAYov1eYWeDPKpJDc5kvMgs/1GVVV6RVNyiuRHnkc1oyRfiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFHaLHLESYl1PYAbq6CpEdxud7B3U95AK39KY9A+1iIGBliDkv
	As9oFzd1ZHHj6e70tv10LbFEHWZaGyk4I4Xrysa846MjSLR6RXFfTJzs
X-Gm-Gg: AZFdTZfL6/dmACSzChLd35xgqqoUCNqDhxYfIWg97OkkZhAp4pFomTlNGrzqeG37nY/
	Pmc7I+w+M11pxqX02GWZGOJMtJQ/57OZzT978GOzutFNSROQyIpv0VHJJs8akR9tlP0bVee2ybx
	RofpGh5THlYrEiQIApzblpnhZMNMpJSBDsu/drQPAJu26hcSE9nX28mqAn+mK5tWR1SmiwtElXb
	bS3w3jgy98nr2HlN8cgY31201NohIoHzgFumOMjATd/eWAbhp9puTD3G2Rf8iXCVEK3UqlsFJ/0
	GR5WB9GozIVQr9e2Z9Wpo0u7dszAWVBJXw1OrCN0EPBnccQvyez5eihgyRd+izgNRkNlH4wwbOV
	JWbc4UXoyzgac5tyATIQg8F4u1LY6WejM3iSR+ZmkvQe7sixIbWIQ9VID1qxUmtQo+epgrrQzhb
	Jkz10K6HYaz7Lm4IFjLHrL3nZwNYCNwCY+e6tXwvlWZRnt04xdvYDD7F/cotaeXpXEzt1iHsKza
	0FQTyGFb4ty8fXFBqqWvCYeUvDwQtf0m6CwLG1H/BKht42r9+M4MZOfFKD22e1sW0ucpVHaOY/m
	lUwQ2WryJfaw60TnDNClu9aJm57aHsKzG//+J5iiiqx051ePYvUYlEQfS+yWVIKzq1WzD+2Wg4h
	+LWi5YF+oVlozvkKRyPzF5f8dKg==
X-Received: by 2002:a05:6000:2011:b0:4e3:a4e:4370 with SMTP id ffacd0b85a97d-4f00deea025mr1915284f8f.34.1797925630535;
        Mon, 21 Dec 2026 23:47:10 -0800 (PST)
Received: from raspberrypi.tail8df3e9.ts.net ([5.195.128.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm18540519f8f.19.2026.12.21.23.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:47:10 -0800 (PST)
From: Jizon S Arakka <asjizon@gmail.com>
To: asjizon@gmail.com,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] platform/raspberrypi: vchiq: Fix message and reference handling in the char device
Date: Tue, 22 Dec 2026 11:47:03 +0400
Message-Id: <20261222074705.175565-1-asjizon@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <n>
References: <n>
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

Two fixes in the VCHIQ character device found while reviewing it.

Patch 1: VCHIQ_IOC_AWAIT_COMPLETION releases the message of a
completion and drops the reference held for a CLOSED notification
before it copies the completion to userspace. If that copy fails, the
same completion is handled again later, so the message is released
twice and the reference is dropped twice.

Patch 2: VCHIQ_IOC_DEQUEUE_MESSAGE removes a message from the queue
before checking that it fits in the user buffer. A message that does
not fit, or that cannot be copied, is never released, so its slot
leaks; a too-small buffer also triggers WARN().

Both were found by code review with an AI assistant (Claude); I have
reviewed the changes and the reasoning. They are build tested only
(W=1, arm64 defconfig with VCHIQ_CDEV) on top of mainline (v7.4,
commit c912c0c963de). I have not run them on hardware, so testing on a
Raspberry Pi with the VCHIQ firmware interface would be welcome.

Jizon S Arakka (2):
  platform/raspberrypi: vchiq: Deliver a completion before releasing it
  platform/raspberrypi: vchiq: Do not lose a message in DEQUEUE_MESSAGE

 .../raspberrypi/vchiq-interface/vchiq_dev.c   | 57 +++++++++++++------
 1 file changed, 39 insertions(+), 18 deletions(-)

-- 
2.39.5

