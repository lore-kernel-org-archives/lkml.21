Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925654;
	b=FaCXddBttWry2QKhYkbDcF18dM6dzFTViF01lPVlM40u7GhUsR6gDJ1dfrWvzrvjBQde
	 ox40jEAe4AZ+gkSwqCtlZ8HBFHixkmP/3iFCGsRISiRFYP/QTeaMSzi97J6B8zocdffbq
	 Fj72VnuH+Fgqtn3bTon/crvUu2zwxSNzuKGHEGra+2sU5wnKQ0/l34xgv5eTfnPrf/ae/
	 FcUTOQBaupjwPr4gfxS8cqP2OwrI8MRzmpEYuMZR5r7izuHVDnbMuuPyjKZQQY+BBKrGp
	 6u4yb+KNfyC22lzHI0I9aOMQfaKmWxaFdfo2w4cRB5WgwdORqQXDSI7bRlyNV4k3rhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+h0+ynU3AGdWFX7iZnKIiDwFQqBYeoL45vkchpwQyLE=;
	b=fBPwxHV1j/UQUrQrZEXInYq6o9pZTwWgzMZX5Unbx3n78lMQSWxPmp8xvJtfUvbYVtcd
	 swO5+ecC3p/RWUf2abebFS2EOn78dG9HERXS8DBWoNvjEenMjWf8dX+QpREHUqpBT6FHQ
	 J1KcfVXzUTASh4rmwoAnWX407zhm0xHMOfIej9TEu7k3lARzRnH9jNZo3rQlRIP8DLaAv
	 Clokfn9Hfcn4d8qfVMqC8yLla1BejdNf5wqkn7rhodwhqOGTfnQokJyoXaxZgZ0NN4Isz
	 W9vbjLeKAhx7hvILB1feLpuZXv3NwD7Fw6jXQvD3utp9swO2kFRr0R3WtLVfHIxOi0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfzGaKiy;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B2C606A690
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B2C606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfzGaKiy
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so240362f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797925653; x=1798530453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+h0+ynU3AGdWFX7iZnKIiDwFQqBYeoL45vkchpwQyLE=;
        b=vfzGaKiyUdQT8536UxUpEWB9ufa5zMequoFi18BJZbvr09hjwqdxbKz0vn2xh0Nf0Y
         5LqehOVQNJbtnJsa4AWf4T9EUviFFWrIiUhyJH3GOcZTEa1obdDAQvFtd1YyEHeKgIKT
         vhnxB7/yhlXAyo8Z31QXMnK4TDRQbFiVeJaMJBDCiplfEk/zN+P15R11CbGquZAkTLW+
         PsYwZz616ojAz52C9ubYkMjblDCSqWBQKBEB5nsixvinUnVks0kSzVPAhulNFNIcgBzt
         vBGeoVqPUGny+72R9uOnkm4FGlCWMjlOiR/ftkoqYUdMicw5ZimN7f4HXXbKe0rhQyK7
         ihUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797925653; x=1798530453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+h0+ynU3AGdWFX7iZnKIiDwFQqBYeoL45vkchpwQyLE=;
        b=ubca6R/Kpa1JkENo/S5WS8yZlVNrMUcECtF9bVCrHnJ76tLgdWql86++M/1Z3tkt6m
         tlC1JEmyd3Sj4Yax01gY+B4qFHx6smTVadRaMfzNDBKzKxu4XFgyh6Sa0cyg1ljKV7Ei
         3kiHWhtaCvRpIhHP645EyNpW2Nz9QJVTej3/2vbg2n1xBrybl+r91MVMAZ1P3M/r94pU
         EzoYV565E8yzdyrWIHbNZCwrgv7L62M5tx/Z8uQhKkykilItZjYeqj018O1TjRgpTJS4
         H7+O4w8XatOGg+1n0fdUxfIFHHksVE82UZzfClZkNhoxE0wqi8LWY6ZMYmpfPX2MpmLX
         dAxQ==
X-Forwarded-Encrypted: i=1; AL+hErFmFnaDVzR33OpaASt07OccMlnGUySPfRm8eGZrFyCPPZBOLByYTdLe50s0WyzDh0KoYpia4GABNN7opTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYzrS1w2WrHOtW/PzasHwNul74Oz8Ih8RJclisioktUt4w+7XS
	GYj7QOhqJfqfIvFVSR520YZvOBq67tWlHBz1W7V5aoqzw136bGOWQaVa
X-Gm-Gg: AZFdTZeECuBi9/sC8XwA+g+BhDgqpmK5gzdCqN7uTnJx6yHXMoPvFEyM0tp1Np5DAot
	UUSMhy13XTxQaZJhCCcORuhVnjTPBKQQTvuDVBLLMGvogPFbI0NnOlDER73MG5ha0CGbRVPdGih
	kDEddpGbEU9Y0KONOeF+JImeo8ngccCTyCJH0VawtwdqDYnI5DUc01XyBZ3MHMzGiCBoSISQXDP
	vdhIv2i7aGuNqQqN0kvkBwUS316anm6UjXrQxIvninr4rFhXhuSFmRgdMspoZsu/Y01Srj6Z9gd
	1XuqjIDT2AJKjgZuc0+SByqbTGh7cXq1d7aEaTxQDpkSolOP4BKI7qg30vBmFmOGDQ6Yci53Ul/
	ZNtIml5duyeUgXGULVJrIzcL/PTNtSphmE6bcoGMpAsk7A5F8zz1ABr/gz0Fflg9xgyR1780Cps
	6hkVXVPdiIswoFBFBSCD+ueU8JRW8i+AOYUVfk0qes0deWYUmGSSXJR0pesQ/AY0WW6yKx8hgzp
	D9sxNvgNz4KBI+KMtOKKZf7gS6QRqAXxpnXoa4ijWsHGt7j+HoFh9B0dKYFy90jl+SX6vgSDPKJ
	DI63mcrvePmvML3mNHuq48UVh3FQx29LC6lLdcULXHUfk2L1QZMmTAfsgdfFQZjrtKkWrucw9tl
	uzqzpUcRDQY3Rx3B2JxwL7sLS
X-Received: by 2002:a05:6000:288c:b0:4ef:efd7:bb7f with SMTP id ffacd0b85a97d-4effbcc14damr1952962f8f.25.1797925652756;
        Mon, 21 Dec 2026 23:47:32 -0800 (PST)
Received: from raspberrypi.tail8df3e9.ts.net ([5.195.128.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm18540519f8f.19.2026.12.21.23.47.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:47:32 -0800 (PST)
From: Jizon S Arakka <asjizon@gmail.com>
To: asjizon@gmail.com,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] platform/raspberrypi: vchiq: Do not lose a message in DEQUEUE_MESSAGE
Date: Tue, 22 Dec 2026 11:47:05 +0400
Message-Id: <20261222074705.175565-3-asjizon@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222074705.175565-1-asjizon@gmail.com>
References: <n>
 <20261222074705.175565-1-asjizon@gmail.com>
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

vchiq_ioc_dequeue_message() takes the next message off the queue of a
VCHI-style service before it checks that it fits in the buffer given by
userspace. When it does not fit, or when copying it to userspace fails,
the message has already left the queue but is never released, so its
slot is never freed. Each such call leaks a slot, and once enough slots
are held, no more messages can be received from the VideoCore. A buffer
that is too small also triggers WARN(), although its size comes from
userspace.

Check the size while the message is still at the head of the queue and
leave it there when it does not fit, so that it can be read with a
larger buffer, and use dev_dbg() instead of WARN(). Release the message
once it has left the queue, whether or not the copy succeeds.

This was found by code review with an AI assistant (Claude) while
auditing the VCHIQ character device. It has been build tested only
(W=1, arm64 defconfig with VCHIQ_CDEV): there is no runtime test, as it
needs the VideoCore firmware on real hardware.

Fixes: 71bad7f08641 ("staging: add bcm2708 vchiq driver")
Signed-off-by: Jizon S Arakka <asjizon@gmail.com>
---
 .../raspberrypi/vchiq-interface/vchiq_dev.c   | 35 +++++++++++++------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
index ac81014fe..7409bfc55 100644
--- a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
+++ b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
@@ -255,26 +255,39 @@ static int vchiq_ioc_dequeue_message(struct vchiq_instance *instance,
 
 	header = user_service->msg_queue[user_service->msg_remove &
 		(MSG_QUEUE_SIZE - 1)];
+
+	/*
+	 * Leave a message that does not fit in the queue, so that it can
+	 * be read with a larger buffer. The size comes from userspace, so
+	 * this must not warn.
+	 */
+	if (header && header->size > args->bufsize) {
+		spin_unlock(&service->state->msg_queue_spinlock);
+		dev_dbg(service->state->dev,
+			"arm: header %p: bufsize %x < size %x\n",
+			header, args->bufsize, header->size);
+		ret = -EMSGSIZE;
+		goto out;
+	}
+
 	user_service->msg_remove++;
 	spin_unlock(&service->state->msg_queue_spinlock);
 
 	complete(&user_service->remove_event);
 	if (!header) {
 		ret = -ENOTCONN;
-	} else if (header->size <= args->bufsize) {
+	} else {
 		/* Copy to user space if msgbuf is not NULL */
-		if (!args->buf || (copy_to_user(args->buf, header->data, header->size) == 0)) {
+		if (!args->buf || (copy_to_user(args->buf, header->data, header->size) == 0))
 			ret = header->size;
-			vchiq_release_message(instance, service->handle, header);
-		} else {
+		else
 			ret = -EFAULT;
-		}
-	} else {
-		dev_err(service->state->dev,
-			"arm: header %p: bufsize %x < size %x\n",
-			header, args->bufsize, header->size);
-		WARN(1, "invalid size\n");
-		ret = -EMSGSIZE;
+
+		/*
+		 * The message has left the queue either way: release it,
+		 * or its slot is never freed.
+		 */
+		vchiq_release_message(instance, service->handle, header);
 	}
 	DEBUG_TRACE(DEQUEUE_MESSAGE_LINE);
 out:
-- 
2.39.5

