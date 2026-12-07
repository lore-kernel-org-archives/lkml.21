Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657558;
	b=cFAed3zQ3Snicug/W5N+47YgAa+WslzFPrQwTR4Y262WBcShpjVwD6Hu//7JObWC3KYm
	 ESi5cm5mrGOUral5T9Q4j9gGMe/tpxTG56rR8+rXstIoFbMA3mhJkXRfnqwlZQIU8Q9Zu
	 DA5oYqTzgwmorxeSCbtL07NPD+R4LRAsj7YzwLLP1yxM44jAX2C+Xyffy2a8CWJenG8/6
	 i7WVAW9PuAg/9LB9y8qktbLVO7CC4f0zE8ovTYGPnJOcbuP5jRaf6xvuJAMTjN5p2LIcN
	 10fZMcLUN1xtwHrDFFAUcY61+ttimFTfAqq4KuqmFGa65sPIEqDmGnVqhHbmmMEwnDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=oYPY2Q5njKf74m/db6G7CrrRC8YdSLNMH8IVZ+hEzxw=;
	b=SSP1n+hVUqMg1f3vZKlXFSV24+jiV2BVds+h9C5I/nIij7ZNgfcgiI1klRfah6CSJN7R
	 0oZJy4d2zcAy/XzAURZoyCsLoXAX3MY9L7xIGKtnEV0DNh/wzkVhQAiIP9SHFqMwVjG0s
	 d1IDx7eRRFvitPpzJg43hjf9RWbx0FtlEl/Ow7CE7InZV7Fci+K2oz1sUeHHaXoGcWDm8
	 xjVLX71q9qjXKGbEgYGctMMGDs70ZWw5538AsAlDxuAkb4CU2St1VmPkEoMfA3rrWPLhj
	 +h2yppiBnTCNAP9cIMuLoFkAlmvBi0+SqXDd/7GwFZZ8Gfub83++qJsiT2g+fndL4cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=So2CEaSw;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658EE606A68C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658EE606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=So2CEaSw
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so1277392a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657553; x=1797262353; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oYPY2Q5njKf74m/db6G7CrrRC8YdSLNMH8IVZ+hEzxw=;
        b=So2CEaSwIdO5gokoNKEfGKvrdN3jnDnxVDCWSkTSchZlH+nHQ+Tc4qzb5DncaItR8W
         KWIObAWBz5xubmgKXwPqtsjYTVVmgo0y/6KlStZRkkiBoPRUum/yqDSn/isKYLDv7b06
         I9bBQ1dUmpoelgj6gAW63RbFEmPCUpEzuCiPV4xkITBD8OH4p/zIat3dJc44QWFpRTkl
         qIkvD46T3fpbdTLslW1zO9hN7eZfVTGJaKu1HiufMDzISr+jT7xLjS+w6fOJdmWdvIuU
         V2vVTxVbHbuYdgPXNKeW8xQUCXuhSiAvMo6s1TZiOY+0lfrq9s6VwMkmXUztEUUEKhHN
         qpKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657553; x=1797262353;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oYPY2Q5njKf74m/db6G7CrrRC8YdSLNMH8IVZ+hEzxw=;
        b=gYmniBZ9Ns3BetnwJfPgoMiPu1tmJX6qN0Ag2O7XDukM1ihEgFnwTwwFVA+ftpiONv
         XwRK8P4ohUM7CjzuE7V0UB8g2jY/VfiWV41s/CoGTUiMeODL2J4ZCXt05mMxqxa7Z5J1
         RShD//OFrI/mwh7uOjNrZKDt8+xdK3aHXrUeQ9TjCH018o1vm5PO5gdiuwvb2R908SX/
         c2HNAGLARsv+iSHVNuG2mWKmeI/wsxCas7BeLKnSW7PQVTP2wdlGIZ8YQkiEH3Jd+SwF
         v5soJE4nG0V6pYYcgbf3mrli/dra9y3V4Cqmcrb21gfpYqA3HDtmLDpv+dqxzPPqvcDw
         kwLA==
X-Forwarded-Encrypted: i=1; AL+hErHdm/wZLXrH9fon5T+tRnhl2eO+Gh0CSRhP5b7fxSuXa8/MGlBMXWPNIUp51GBS4GSe/zG0ZiWgFECAF2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFix6YtgvVfxwna9jrzUV3D0ahnyQI3KbYdMh7OAIyTxa/2B0uF
	It245Do0FevZIqImVdz2xQ7FBjzROpiW7+qQV+89xuDHJXjB0UFZimpI
X-Gm-Gg: AZFdTZdKl5YKrpNyjX8k1XRPwKId8KpBxcdCHRuxcnnLjUvlAjIDltgF1W3R2yu3ofm
	Y5BVusn6HS4qfZNnB/JArqA9Hl8uCFCjihFP4/o58jn+2wMQ7ZaLdMi56vI1uUL97TXUkgKuuML
	yy5kPfmhrd8LgfN0YqkR9+8ShrrjZIx2obwEf7fJ7CjbcoZoVwIL6ciiEk16fzWN8DhZ8z/s1Gj
	ox5GsjtLp0BMtHHJsu3nYsFcHHz2LEhHm2eUpoJsVhP2ph+IA3EHZtgM/K+pkcSmETX4SRdOs28
	uiJaeVILBO+M/Xm2R/g8QUrZtRXBSQONLHm5/3shK85koOoB7J8IRtG9JKjNDWrDxIapPrHRrxZ
	Q1V9W2c6q/86tu3HFBIGhYoDqLQHSdWSQj45riGI4Aogv9gnfsoF55+cf6sVIakqZhbh3hYV0hv
	OMD4/0D+SqZWlnE330b3oPOk2uiSwnXo2JTpmAAVcVJvUriH2Wn2wvthSUm5EXxgQNSxPI3Ph1n
	kdwdzsMnz+8vopRKEXfuO/omAQCg7VCA697tXYov4dCNbNSakBg4Ox9hx+tAa7YxqE0doaM8Y6D
	V9Ra2itn9MQTfKNWuUi1HNQOpHumQY9g4FkTcs/0
X-Received: by 2002:a17:902:f78e:b0:2f1:83a2:7276 with SMTP id d9443c01a7336-2f197196604mr105440465ad.34.1796657553200;
        Mon, 07 Dec 2026 07:32:33 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79422f6sm51416705ad.53.2026.12.07.07.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:32 -0800 (PST)
Subject: [PATCH] md: Clear MD_CLOSING when array_state_store() fails to take
 the lock
From: Alex Guo <alexguo1023@gmail.com>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>,
 Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>
Cc: linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:32:27 +0000
Message-ID: <179665754767.1181434.2769941940308082551@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

array_state_store() sets MD_CLOSING through
mddev_set_closing_and_sync_blockdev() for the "clear", "readonly",
"inactive" and "read-auto" requests, and clears it again at the end of the
function. The early return when mddev_lock() fails skips that. mddev_lock()
uses mutex_lock_interruptible(), so a signal sent to the writer while
another operation holds reconfig_mutex makes it return -EINTR with
MD_CLOSING still set.

The array stays live but can no longer be opened (md_open() returns
-ENODEV when MD_CLOSING is set), and later array_state writes and the
STOP_ARRAY and SET_READONLY ioctls fail with -EBUSY. The array is stuck
until it is reassembled or the machine is rebooted.

Jump to the existing clear at the end of the function when mddev_lock()
fails, as md_ioctl() does for its own error exits.

Fixes: 99b902ac1725 ("md: sync blockdev before stopping raid or setting readonly")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Similar fixes:
  9674f54e41ff md: Don't clear MD_CLOSING when the raid is about to stop
    (same flag, same exit-path discipline)
  md_ioctl() clears MD_CLOSING at its out: label (md.c:8567) for its error paths.

 drivers/md/md.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a802..d9643692e636 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -4719,7 +4719,7 @@ array_state_store(struct mddev *mddev, const char *buf, size_t len)
 	}
 	err = mddev_lock(mddev);
 	if (err)
-		return err;
+		goto out_closing;
 
 	switch (st) {
 	case inactive:
@@ -4792,6 +4792,7 @@ array_state_store(struct mddev *mddev, const char *buf, size_t len)
 	}
 	mddev_unlock(mddev);
 
+out_closing:
 	if (st == readonly || st == read_auto || st == inactive ||
 	    (err && st == clear))
 		clear_bit(MD_CLOSING, &mddev->flags);
-- 
2.43.0

