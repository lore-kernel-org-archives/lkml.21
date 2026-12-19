Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715842;
	b=avfdTkAo8X8zOkH6PdyK+LFQvzYoqPgsRT8lspgCXvzotp7SvFQ2QAbQVWVU+1wj1F1K
	 6j2cXVe1Bu+AoJWsUgogXFQ9WSoHRHWvNvs/Ux3DNjJnvsylVtqcvat5sgCpY8blfl6H1
	 CD6Y94o6eWYa/9UQO5aeJQhbK8WcHBN6xVBbqj5PU/E1fcLQFml/tr81pN1MEX5z050v3
	 p/00rJk6vX4XOgjBplmG1PM3IEJSjz9bjj0OAHYP2smy9JJoyhXaUyTU4iTYvi+JUb0Vh
	 VxXkGg/DPXaiOWCD4L+QC0b1fhoOpXLI9bOjv4KiVbJ3Qf9BIsZQX7EzOoSx+ibQpFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WF3E8MJ6sj0cCM+ZYTdeP+5EwJGldBAaQLC2VkraeAI=;
	b=I18TaN6c9POFrU06NVYYIC+1IkIx075QbySJGydaL8DcdugfODRTBw2qtHuc3gR8iVLP
	 DvSKWJPezsUB87w2Ql7QmEVKenPfim953EtQ6ttQ2/yk6QLtdXFOFojes9/B3sUAFwtb9
	 nwS/LUQKMjOf6D0eVI0cSu12sq9qKnNG3TnSg6kxxJrD4tpkeflf8lyDGRwmVs3pxLez+
	 VipVgW2VXQV5ZxTl78LKu4lrF3H898pl1Q6AJgL7yWQTqVBc/KCBJUaKwVE7c0x0YYy3b
	 +MPej8pl6KpPo+3JpDenZ2/W9bm6DKPkckdbySqwq1w4/sgf7H5L6jbpIpNyNtVls8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EYMt/Pip";
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E92D606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E92D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYMt/Pip
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7dd8fa8e291so229845137.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715841; x=1798320641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WF3E8MJ6sj0cCM+ZYTdeP+5EwJGldBAaQLC2VkraeAI=;
        b=EYMt/Pipx+X5yI5EprXDmORzlC0FLpgHPRtSq6Q49ItAR7Dt2hbAiZ7CkfYjz6t9Zf
         PPs7srMzHdqmeDzgp0GJo9fJimK83fH8iWNk7WV9ScFP/8rtRi3AaOYwiQ/Tl876irik
         lv+aDzMhHqbvXQHhI1zbzOw7kVTtJ0bbeUmgSTlDPggNRUSx6TQATAb1oITEyX8n/yUJ
         0o/rl7lubWfuGI4zi4z0jvjqAQIqlbp0V8KYcx7hEp9tP63XaKMFiBuuiEPKQ1zKcDEk
         kD7XyJy2ovVAHpPM/7j/jcHjGCe6Ow1JxtkmYz+2eyPuf1kp64fMJXOIZwDYQu8wxpvh
         g6DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715841; x=1798320641;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WF3E8MJ6sj0cCM+ZYTdeP+5EwJGldBAaQLC2VkraeAI=;
        b=Jd1byybXaftM8++fi41K8/IX4LtXnpXs/mBaAzksnzSQJSpMKl4aan64MWApPMmmsj
         8tSgxhKf7xv557jAgILkkOGL5c079UHf1Sc+4uCv6bw7ONTS42ZczUKwT8BgYmwP9YKi
         LKD6Hhg12QE81erDo/5tzKBNseINYFI4xq+ikw7r0fEMtPDjpRt/k1gsfliJh8ti3X2m
         c0Riv5Wm8k2ld++HxmKEBTxJw2+X9AxX0b3YaExQAh2d21DroFeMcFzYrNe9p9byFfvl
         qV75tv3XeIVEWLt6jrHC5jbso6Q4HLHwn11AvwP3unaHeECxUOXc0MIT5cR7tIuIgyyv
         h+qw==
X-Forwarded-Encrypted: i=1; AL+hErE9bCtOtAJZXAJjQhP5q8f3GR6ggNPC+iGunyxm/uPLz3qg6y2wrlPI18bm7UAflApimo5xESlRJ+/cO/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiHE9BYWfoXzOQFJKywdRVeDg+0Iv3YdThITz6Z09V3+CKT5tF
	cW52hmO23Z3hhZ/bk3msq5ENxx0itjaYFIOtEhNGrGjVd3pQ9zH/dmsO
X-Gm-Gg: AZFdTZcGhTpeRsAk9367gh2bnheLwI2GZftvIRX456RpRuELv4wOolf47adh+kkVM/k
	tA6pPGsbyyxP2bIq3OBTgq5p35Aez5GJpOsSoaxa7CDKvoLWkXx0aDHrEFGwsSZkPkamk46f9yu
	Z7iP3xvba4qNLD1Hj1FSshQZaKi4zsTs0Ck5xeLdWUt0wuukpUU9lgpjDCYFPenk377i9qXjkVd
	2RTpNunkncwk2fQRW3pVGZBW1B485CuhutgBMnqeCCf5dfYUEZ0ccCE52rrDKvOFannYNmk0mqG
	PLAmhQZPGQ8XDOKD7k6TSRPoBYYuhRo4DFoil5IIo6WyRr2HSOyw6tFquf0a4iSLELczr0Te+fc
	chdJa8NEEhif2x4k2EX2I5ygRZBF/o8ydYIl3qhYv5zaVF2EGdPSZhQOceipbPkjMPDNHrDrfvn
	PKkHKbT5sBEvd3m5/1RoJMPB0ASLjK9DcwKEimQYPXP+lfftt3WDQ7bE4R8zXjJlha98RQpn/Mq
	u2ajSX9sXaXEI1vcUCjdAcx8ZSzbgbRQ3KGkmLOYRNp4P4e53vNlfDMEEQDEgL1rdzwlzRKUjKS
	0Q+lhotm3HO787xqmco//l76I/vrqmMLC0zclXDLDEmSqa6e63PmlZTfp620/2HSzkYdMFmSYr6
	oP/2oyodwJE7zDGD/P4twWfsCGVrZtnTiMlYizdsjRh4BnRNKQSl97W2WTJf5B5A1lX50pSpPKv
	4mQQ==
X-Received: by 2002:a05:6102:5124:b0:779:5049:87b2 with SMTP id ada2fe7eead31-7dd92d3ec31mr544264137.0.1797715840973;
        Sat, 19 Dec 2026 13:30:40 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a2c1sm762011137.2.2026.12.19.13.30.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:30:40 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] HID: haptic: fix refcount imbalance and error return in hid_haptic_init()
Date: Sat, 19 Dec 2026 21:30:28 +0000
Message-ID: <20261219213028.21907-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In hid_haptic_init(), ff->destroy is assigned to hid_haptic_destroy()
before calling try_module_get(THIS_MODULE) and get_device(&hdev->dev).
If either call fails, input_ff_destroy(dev) invokes hid_haptic_destroy(),
which calls put_device(&hdev->dev) and module_put(THIS_MODULE) even
though those references were not acquired (and module_put() is called
twice on the get_device() failure path).

In addition, ret is still 0 from input_ff_create() on both error paths,
so hid_haptic_init() returns success after tearing down the force
feedback device.

Move the ff->destroy assignment after both reference acquisitions, set
ret = -ENODEV on failure, and fall through to the existing buffer and
workqueue cleanup path.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/hid/hid-haptic.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index b7fadfb..33ce435 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -512,16 +512,18 @@ int hid_haptic_init(struct hid_device *hdev,
 	ff->upload = hid_haptic_upload_effect;
 	ff->playback = hid_haptic_playback;
 	ff->erase = hid_haptic_erase;
-	ff->destroy = hid_haptic_destroy;
 	if (!try_module_get(THIS_MODULE)) {
 		dev_err(&hdev->dev, "Failed to increase module count.\n");
+		ret = -ENODEV;
 		goto input_free;
 	}
 	if (!get_device(&hdev->dev)) {
 		dev_err(&hdev->dev, "Failed to get hdev device.\n");
 		module_put(THIS_MODULE);
+		ret = -ENODEV;
 		goto input_free;
 	}
+	ff->destroy = hid_haptic_destroy;
 	return 0;
 
 input_free:
@@ -529,7 +531,6 @@ int hid_haptic_init(struct hid_device *hdev,
 	/* Restore dev flush and event */
 	dev->flush = flush;
 	dev->event = event;
-	return ret;
 stop_buffer_free:
 	kfree(haptic->stop_effect.report_buf);
 	haptic->stop_effect.report_buf = NULL;
-- 
2.39.5
