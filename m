Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006838;
	b=dOBt8f8mMi7WfV0SoH9eYacVduli6+pbm9flrnZcujAf6SksgL5gI+kRIy4CoX/wEq6Y
	 Jn9fp6PWpoCl2+F2ASF/Y/0SIHEJ/ov3MhHjEFV7adt9ETjKpEjvUxRLTNkRUlI3ykmTA
	 OU20YWqOWxhvltQeIdhJ1dIy3OoFH5sTSdyiGBpoldNdgU+op07QFfiXkAvX9JEvG/HRz
	 UbtlfQ/VUGe8eOmYD8ruNxRMbERDEELFITfxO8q1MtP4jdZzHhIBKy5cWhtbGPcRGwBhH
	 hNZRVKkJ3DysmnP7giKpPYtvaqDLqvjULegBkeL3CUJWMgIhp9HyYIIOTlZpLiF0kNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jErAyW67cw+w3hEmYdSUebEmJxH73L94/HNLcEjychE=;
	b=3hPs4jBN6F6HuHPWFnNwQldP8yCIWUjCLFrvSvy1xZIPEDhcr5LBCO9vb2Po9DXR7XGI
	 qd3ECrC1dgjiQJ1NYIw3ivdHELYxv/MBJrgneTeHbq6a7Beskibaa1ktXELpuJqPqwdr5
	 XxszjGuEroxLX5DhsILqeP2HpamI9FbtcNmFEvxdOswQwlCpowpda4H9Yplj2mhrd9Kcq
	 lFOLwjSM4f4wEPipKDJ6ZIXAFHEocw+gkBCn+fikIYvRuj0trfvD7/aFTJx7FxFb5JYmj
	 xJwe+V9+O48W0G0EccKYdZ1bBbqYafKZeqn/oyumDfj8GxRVmRoMF0IGbJxBLvECrXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jO6a0Zzn;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC57D606A686
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC57D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jO6a0Zzn
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so635164f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:33:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006836; x=1797611636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jErAyW67cw+w3hEmYdSUebEmJxH73L94/HNLcEjychE=;
        b=jO6a0ZznK5Cy/oNn1HO8bRUnpcUPQKDYGArHLtfufTw7mVhyV7SmCOurfhOuPQ8DYA
         WEHlXqnhvtFiOaR9EFdgTzihnBo/hy9RdMieK2x2QpjjZ7bILg7Fi7nMb9pKYsO5VIVA
         f/11XzCI0RqZ6dx/+cIVjqDtZjdRYIPyHDmnL11UPsTWwYMRWEvPu0dkyhBoJwjo9hl4
         tit3DG1tIvsmEjPfdYo/vMsf8KPsgVTvp0RjloDblVYreYTKn9mO0A2WECuXs8UiHBqB
         1OGXFXq+ppnFJmA3ly9+QgsO4U9bOu66h0BgzZ1FUEXZLQ9yxbD5jGWmJrn7Wo+7IKOX
         qDPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006836; x=1797611636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jErAyW67cw+w3hEmYdSUebEmJxH73L94/HNLcEjychE=;
        b=xAdmAJ5YORnyogTVTl1T2V8XlW3OKrKQzATtPDTmZ5A2sL8MUii8rb8PwKd3oR1UZw
         ovuNoRE9wIBh+siRT9JiR+F+glxwhu9n54rvVSN/fxLZrX5p7VzGeqGvPjytVTlgndM7
         s9j0JxdE3L3Lwq1ynOJywYT/TJayUdqWhVTquVjSzrwwP+bmy/RgjVeFdLUkYpogEkXM
         InijWvADrVJaTi2o5NR8zZpav11N6aNFjLOJKCoxV6KI+o0m9BWX/8xbr8gjV6niuiFc
         dV6Zicz1ytKoW/4D+8KCEm+m4e8o0qLNulz3mThBzFg998PMhtBxghln8ZRiMMvUzaOD
         6y5w==
X-Forwarded-Encrypted: i=1; AL+hErFDEkwDxGibUsCmVg+mm5jDE1aYXDESBRL6seO8kVsC4Hpnld4yOLt3c8KTFlJxLxPTmYWsQlsi9G31koE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Rxfyhjq976zUZXi6J0O8AfCAs3i3JdaXkt1IyvQbAGBUjLSUa
	CNL6woLWBgPObPQpHghip0qOOA/sijG6BgQd/RgCOUMb0ui/nixznlOf
X-Gm-Gg: AZFdTZfDCxVpYM/aA13DAq/sxplthG36QNPghUOIvYYZW6fZ3hW9PFjG8LVLNEy6UKX
	TQcZGXogXB9ScWRkoEWOI+v4CK91wj6/vWgoilFF2nMUuP9CriNDIVfgt12R1d63jJY/Eub2sD5
	31qFSJ37fMtX3R1tjL6Xc73rHSqjo4sLGMjBS18trlLMBzJJlDo7UvWX5n1WFMpaRt4mEsYXAqy
	jOcLK500Uw90kmAWzoBF+VEZBtIKTXIP5iiZqjoe+uQCxjASwj6Tk67cbTO+KQcAFunFRVnB4lB
	dx99qVSiOIEZvXzSejpGnk4xmRhfhTukDKAMifSoLiCN7WqDBodlil9HONfTh5PemvYj1nftoOd
	rfiwpOlI4Gna77gsa9dwge8RHLPQguNlngOQtZe5a0pym+he45kWN9oBzeBzPvcoOV4fcn94QnI
	2XX/gVGf9jO4mVJV9RSTK3H4/r3Na8c9eYdh+E0T6JtIicU/2u4+b1l6tiv/qUnRq2sU+jfxw8Z
	Ut7qyjM++aMAKp43KUh3YqHt+c2x74bYEy+amGSX1gpZx5qLLIlrZ4EuX9pXvEKE+PLdOlcRta1
	0bkD3iOW6V3vKt+4UPN5LRIe2R2Btw2ipvZqPNcCU+Tk0WSKGZX3luMrk9FPuwMO3t+QxT0ldZ5
	5dumIqGpLK3uPJZ/erXnVg6kYX76XqypbowPSocYvbvJ5NessUAk3pzRmvKAX25+Bz3HlukBcbn
	/zh5x9H8vzVves440PK9N5CE2Rkwr+epEyNULAJLFvOXhj9UenQoo48+zg4TN/
X-Received: by 2002:a05:600c:3e16:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bc27a543dbmr61904755e9.34.1797006836115;
        Fri, 11 Dec 2026 08:33:56 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm47186445e9.13.2026.12.11.08.33.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:33:55 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v4 2/6] USB: core: add helpers to kill and poison several urbs at once
Date: Fri, 11 Dec 2026 17:33:47 +0100
Message-ID: <20261211163351.63686-3-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211163351.63686-1-ms1qaz@gmail.com>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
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

Drivers that keep several urbs queued, such as cdc-acm with its 16
read urbs, kill or poison them one at a time. usb_kill_urb() and
usb_poison_urb() wait for the host controller to give back each urb
before the next one is cancelled, so stopping them takes one round
trip per urb, which on OHCI is a 1 ms frame each.

Add usb_kill_urbs() and usb_poison_urbs(), which block all urbs in an
array, unlink them all with -ENOENT as usb_kill_urb() does, and only
then wait for each of them, so that the host controller can give them
back together. Blocking first keeps an urb that completes while the
others are being unlinked from being resubmitted and then waited for on
its own. usb_kill_urbs() unblocks the urbs only once all of them are
idle.

The urbs are unlinked from the last one in the array to the first, as
usb_kill_anchored_urbs() does, so that urbs submitted in array order
are not cancelled while a later one can still transfer data.

The following patches use the helpers in cdc-acm and usb-serial.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Suggested-by: Oliver Neukum <oneukum@suse.com>
Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 Documentation/driver-api/usb/URB.rst | 11 ++++
 drivers/usb/core/urb.c               | 88 ++++++++++++++++++++++++++++
 include/linux/usb.h                  |  2 +
 3 files changed, 101 insertions(+)

diff --git a/Documentation/driver-api/usb/URB.rst b/Documentation/driver-api/usb/URB.rst
index a182c0f5e..e08c2e66f 100644
--- a/Documentation/driver-api/usb/URB.rst
+++ b/Documentation/driver-api/usb/URB.rst
@@ -185,6 +185,17 @@ that if the completion handler or anyone else tries to resubmit it
 they will get a ``-EPERM`` error.  Thus you can be sure that when
 :c:func:`usb_kill_urb` returns, the URB is totally idle.
 
+To cancel several URBs at once, for example all the bulk-in URBs a driver
+keeps queued, call :c:func:`usb_kill_urbs` on an array of them::
+
+	void usb_kill_urbs(struct urb **urbs, unsigned int count)
+
+It blocks and unlinks all of them before waiting for any, so that the host
+controller can give them back together instead of one after another.  It
+unlinks them from the last one in the array to the first, so URBs submitted
+in array order are cancelled from the back of the queue.
+:c:func:`usb_poison_urbs` does the same for :c:func:`usb_poison_urb`.
+
 There is a lifetime issue to consider.  An URB may complete at any
 time, and the completion handler may free the URB.  If this happens
 while :c:func:`usb_unlink_urb` or :c:func:`usb_kill_urb` is running, it will
diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
index ec302a61c..a3d4a4308 100644
--- a/drivers/usb/core/urb.c
+++ b/drivers/usb/core/urb.c
@@ -815,6 +815,94 @@ void usb_block_urb(struct urb *urb)
 }
 EXPORT_SYMBOL_GPL(usb_block_urb);
 
+static void usb_stop_urbs(struct urb **urbs, unsigned int count, bool poison)
+{
+	unsigned int i;
+
+	might_sleep();
+
+	for (i = 0; i < count; i++)
+		usb_block_urb(urbs[i]);
+	/*
+	 * Order the writes of urb->reject above before the reads of
+	 * urb->use_count below, as in usb_kill_urb().
+	 */
+	smp_mb__after_atomic();
+
+	/*
+	 * Unlink from the last URB to the first, as usb_kill_anchored_urbs()
+	 * does, so that URBs submitted in array order are not cancelled
+	 * while a later one can still transfer data.
+	 */
+	for (i = count; i > 0; i--) {
+		struct urb *urb = urbs[i - 1];
+
+		if (urb && urb->dev && urb->ep)
+			usb_hcd_unlink_urb(urb, -ENOENT);
+	}
+
+	for (i = 0; i < count; i++) {
+		struct urb *urb = urbs[i];
+
+		if (urb && urb->dev && urb->ep)
+			usb_wait_urb_idle(urb);
+	}
+
+	if (!poison) {
+		for (i = 0; i < count; i++)
+			usb_unblock_urb(urbs[i]);
+	}
+}
+
+/**
+ * usb_kill_urbs - cancel several transfer requests and wait for them to finish
+ * @urbs: array of pointers to URBs describing previously submitted requests,
+ *	entries may be NULL
+ * @count: number of entries in @urbs
+ *
+ * This routine does what usb_kill_urb() does for each URB, but it blocks
+ * and unlinks all of them before waiting for any, so that the host
+ * controller can give them back together instead of one after another.
+ * The URBs are unlinked from the last one in @urbs to the first, so if
+ * they were submitted in array order, none is cancelled while a later
+ * one can still transfer data.
+ *
+ * When the routine returns, all completion handlers will have finished
+ * and the URBs will be totally idle and available for reuse.
+ *
+ * The same restrictions apply as for usb_kill_urb().
+ */
+void usb_kill_urbs(struct urb **urbs, unsigned int count)
+{
+	usb_stop_urbs(urbs, count, false);
+}
+EXPORT_SYMBOL_GPL(usb_kill_urbs);
+
+/**
+ * usb_poison_urbs - reliably kill several transfer requests
+ * @urbs: array of pointers to URBs describing previously submitted requests,
+ *	entries may be NULL
+ * @count: number of entries in @urbs
+ *
+ * This routine does what usb_poison_urb() does for each URB, but it blocks
+ * and unlinks all of them before waiting for any, so that the host
+ * controller can give them back together instead of one after another.
+ * The URBs are unlinked from the last one in @urbs to the first, so if
+ * they were submitted in array order, none is cancelled while a later
+ * one can still transfer data.
+ *
+ * When the routine returns, all completion handlers will have finished
+ * and the URBs will be totally idle, and attempts to resubmit them will
+ * fail with error -EPERM until usb_unpoison_urb() is called for each.
+ *
+ * The same restrictions apply as for usb_poison_urb().
+ */
+void usb_poison_urbs(struct urb **urbs, unsigned int count)
+{
+	usb_stop_urbs(urbs, count, true);
+}
+EXPORT_SYMBOL_GPL(usb_poison_urbs);
+
 /**
  * usb_kill_anchored_urbs - kill all URBs associated with an anchor
  * @anchor: anchor the requests are bound to
diff --git a/include/linux/usb.h b/include/linux/usb.h
index 825f03b29..98d701d07 100644
--- a/include/linux/usb.h
+++ b/include/linux/usb.h
@@ -1816,6 +1816,8 @@ extern void usb_kill_urb(struct urb *urb);
 extern void usb_poison_urb(struct urb *urb);
 extern void usb_unpoison_urb(struct urb *urb);
 extern void usb_block_urb(struct urb *urb);
+extern void usb_kill_urbs(struct urb **urbs, unsigned int count);
+extern void usb_poison_urbs(struct urb **urbs, unsigned int count);
 extern void usb_kill_anchored_urbs(struct usb_anchor *anchor);
 extern void usb_poison_anchored_urbs(struct usb_anchor *anchor);
 extern void usb_unpoison_anchored_urbs(struct usb_anchor *anchor);
-- 
2.54.0 (Apple Git-157)

