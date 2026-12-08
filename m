Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745991;
	b=3aDvw2sGAmTzCmc3kpCjQJk6JZdGyQZIyC21yiLdLYzA5g8RFVtckfz5ebLpWAHjRqGn
	 lU9Jt3LbpgcAfXcNB5Lx4WXTQ/Gc8JD763Fi8uZFZB4MIdm1DkZBlxPrj2EhPD7Jz8Mcl
	 W/iFJ4pen23iiRuxbq3jzms+f9DyiTcyduuDTU8FhnpDt0V40b+vy5us1vlx93/cmGWL4
	 oUZ7do2GvSDbUAW8fBL6LroEhObE8iTn306XbUVbuWSJv4l7/8i9C68YTLdV2IUbXXJPC
	 Jfn9EooxLvkuIfPTYlpeN4UHqxI4atJHzPasjvDzugai1a64EYn7c0iF9ghMbzhFAAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JaJ42Hugw5gmjDBZVCnb9e6NFDtsmpX0rapngF9KxhU=;
	b=DRqC8AXzY9Yf0NLNJX4qH9OXE+sdqbRAwMEATFW6gcZk0v/4kG2b5pK33wTphUc3GBM2
	 pIGpDZU0z0K5feqnEQj1L6TthmISjXG3nW6mFhGvasAxZUGdARPkoOCYyJ6jEF1R5b0sU
	 +4zB9ZpS98fXbeNdKJCgsK3Jr1OeMHW0xhyzpRZMDld4kpJmZbzkjFTy3jFjN1dSedaJC
	 BuXbIgH4RrmsKKeqgXEkKTQnLpWvp1GUgO6I6Bn/AMpaUHUiFsgy9mm15YaSADoDNUPtc
	 A8be6f767zu8W/gMuqaYGE7e0Er4j6Im2O9WMfxy37n+PQ56F5JxCo+DtJvZg+REeGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6a64QVA;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE27606A688
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE27606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6a64QVA
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so675895f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:06:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745989; x=1797350789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JaJ42Hugw5gmjDBZVCnb9e6NFDtsmpX0rapngF9KxhU=;
        b=L6a64QVAmw8ukVG8uLgr0wdg0ceIS/t+DBp10z8ZsRgcPNlPwphhKtjsEa6u2DBYKS
         cP5Xn0k8Sj0dONPIS7ith8cNFF54Dl7CUdFQsSfHoWVetm6BuJnuU8WHWYvZtdQ609Nm
         hKCdtsQfdiT2kBa4R1DnZWtpHUBoXw/mLeCSf6bVjUyGgCuXmeN8Tea22V/k94vQlpIE
         iuzHs+LRWuHeqx+Ebb89KS/KK2JYu9h/XojFBIkIt6/uGq5Tr8vOH1Hhw+iCTahXF9DF
         AnfBhPJ1I6vd4NbdOWd9KP7MJweETwbJhyz7RSrvdALZsFbcXl52r6t+1QmZAybR2VMr
         s2RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745989; x=1797350789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JaJ42Hugw5gmjDBZVCnb9e6NFDtsmpX0rapngF9KxhU=;
        b=Nt3seHjrdoXjTboUie3lOmuDnjQEz2nH/n9u8c0NO2z8esFkySGpqrc72G3ypKOVkg
         vMB3uTLTlnLWD/9EyETsCaXQMggH0mI8R9m2/tsbdlt3Die9vr6ttyXEyob9LLIZVNOs
         hyQ1y6F0DMi7MQjcKs6ZsaFqqa/6J7yjV/C6+eLL1ETVAPeSjYh78/XAw5l1DouGKtHR
         fnnsrJFVjicDCJzQXivPKghZCsyCzuefdP3mMXxAISiQQZBKxlfCi4dKQAhMOZ6mKKr5
         Nrwm6UKGoFEKF9pvWV83nTdANs9WEvivUWB6mMMzS/9baNJIghUTwJbkeZ+uaTk1NwQM
         NURQ==
X-Forwarded-Encrypted: i=1; AL+hErH/mvkKatZTeSyZGwKVlfvFc1rO2OsZN9H2NsIye1QTRiZD5pr8VK4aeHAKaYPbRa2SRdJ274qBzudVQ44=@vger.kernel.org
X-Gm-Message-State: AB4q+uELwHsFmLc7YFEmmqNh6uXj+I+1TDrXh1vBXgTVjNwPunbNeAZL
	Cm0/gLDdOFkj4aCTtpuqHzqIi9fwPwZfnU26uw8GYNF3bBi3Odk7pa32
X-Gm-Gg: AZFdTZeGDMJ0cCuT1pqW2CnUbbZtQOs66Nse+5E4FFgPaWsTZaez40S6vLk/MDhnN9A
	EtgDkBnZmDnNxvRUGe9bFRFtv6cn/jn78o34azVUtFSaMlS8um9CxUb/fnPB4rVzwQKefUdS9YA
	8eOx2/7Pbfz0oyjunWuwNH/dfgqAPzZKl72Wk83W/KGk+u/HSVHH+slBRyZk2gRrrujcDqAobOW
	x3/d95JPWYotc0fl/ggeZaHRUPz2zGJKicnk4Za3Wweu+A225UFjfY+q+ynILEU65bkfTBxzzqe
	xYdU9p01Jqix6XFCXlsBjeQUXP6uv4SguPamEDnZ3Ff408ib+fCy7GnU90neqFGYtkcTxh6HAXm
	foGxxyjhxeH6bWbPgrUifHQbcA44ClA2vUlseEUbKO7GVw9ZqGMXEpXdDWjcK0xPOVnicnevi/8
	m9Jd29IjCxLwRPhKklNavaKfNrzifqPVIzg+hjUEWiNhMS9jRZ+anbyEkC3H1gCVO32Lo5bM7zw
	GZw6S92adu9WAfzvPXsl67gw4EI/INm6wtFZqctTiwEhusrB+vJ9ymRoHDU9U5gkLinc5imrQh7
	m9YamYhvyuZw2JphKQZKnSicjaLOwSF4/uBgovNzFzono6/Rtb91YEPQn+aeYX5l5CWHKzNyZcH
	BAcU+V2yTp+ehoQrh6NRZh2RQSbGvRStPqBzlSVw1TnAdy6q0UtV59LEaYSggcnlTibXf5a98VJ
	0MZG9IAJ/8Dz9KfU2KVlBW+s4CqCrJV3cJplsEfh4=
X-Received: by 2002:a5d:5e8a:0:b0:4a5:26ff:13d0 with SMTP id ffacd0b85a97d-4dc77566438mr9787603f8f.14.1796745989236;
        Tue, 08 Dec 2026 08:06:29 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm32739960f8f.11.2026.12.08.08.06.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:06:28 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v3 1/5] USB: core: add helpers to kill and poison several urbs at once
Date: Tue,  8 Dec 2026 17:06:22 +0100
Message-ID: <20261208160626.17200-2-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208160626.17200-1-ms1qaz@gmail.com>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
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

The following patches use the helpers in cdc-acm and usb-serial.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Suggested-by: Oliver Neukum <oneukum@suse.com>
Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 Documentation/driver-api/usb/URB.rst |  9 ++++
 drivers/usb/core/urb.c               | 73 ++++++++++++++++++++++++++++
 include/linux/usb.h                  |  2 +
 3 files changed, 84 insertions(+)

diff --git a/Documentation/driver-api/usb/URB.rst b/Documentation/driver-api/usb/URB.rst
index a182c0f5e..f4c306652 100644
--- a/Documentation/driver-api/usb/URB.rst
+++ b/Documentation/driver-api/usb/URB.rst
@@ -185,6 +185,15 @@ that if the completion handler or anyone else tries to resubmit it
 they will get a ``-EPERM`` error.  Thus you can be sure that when
 :c:func:`usb_kill_urb` returns, the URB is totally idle.
 
+To cancel several URBs at once, for example all the bulk-in URBs a driver
+keeps queued, call :c:func:`usb_kill_urbs` on an array of them::
+
+	void usb_kill_urbs(struct urb **urbs, unsigned int count)
+
+It blocks and unlinks all of them before waiting for any, so that the host
+controller can give them back together instead of one after another.
+:c:func:`usb_poison_urbs` does the same for :c:func:`usb_poison_urb`.
+
 There is a lifetime issue to consider.  An URB may complete at any
 time, and the completion handler may free the URB.  If this happens
 while :c:func:`usb_unlink_urb` or :c:func:`usb_kill_urb` is running, it will
diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
index ae0d61b50..5cb31a7bd 100644
--- a/drivers/usb/core/urb.c
+++ b/drivers/usb/core/urb.c
@@ -806,6 +806,79 @@ void usb_block_urb(struct urb *urb)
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
+	for (i = 0; i < count; i++) {
+		struct urb *urb = urbs[i];
+
+		if (urb && urb->dev && urb->ep)
+			usb_hcd_unlink_urb(urb, -ENOENT);
+	}
+
+	for (i = 0; i < count; i++)
+		usb_kill_urb(urbs[i]);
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

