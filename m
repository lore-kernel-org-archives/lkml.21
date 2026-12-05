Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453759;
	b=BPS09o/8IlQ/leucK0pm8CvU7YSTcuXNb3ID9cwoTuePSoQpMrsAwJOS7/ytfNUGCLpw
	 UtrpyFymtyF4C1DCqMG61EmyEnluTTWBlyE/EkawIFB3XeHygWFW8E7I9n4N2wBFWvJFH
	 RtS+U5wz1mgMmiq5DQhzl9OjJGzPplOK8QgSuwGzhUR7e8A4bD5gx8i3nf8XGHsvWsfqg
	 zjm2KIKixA4iWFpfsglHtNxrrPffEQoJKQEAVAkmuJPQtYlRoPy7ePxKbCzm2pTsNPCU8
	 VRCq3XMkYZXi5cdr2OckblsQFDGegC2HdE+sJrZYnAXU8J4uHDix9tq82s1mNGD/PHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=LlCsVaEdJK2qY9uJavIiMF8SoU7N66N3cXkU0SYFEYY=;
	b=nhHl4z/9oGPqYn9097nkxlJ0kiH6zlrKj4U4f2DSDQPCT93psVZ7oHkW7NSQhRNXVE67
	 r73Z1/659xvvH1qmB4c7xnccfQOZc9qksFBy5uPch0T7c/OeQgeDqSBQxE+IP9dpQEGFI
	 z85kGGJlc3KsI8lh2J4X+/a6u8e5NkI9X3hHVOpEc1tCbkffOHK9CKnyEI7/Fh6HmeNoV
	 4csZnmtCH5K6AQsFCrFmkRGi0W2qdhAp8/bxy3c0OpDdUG1nvZZ10DnG/+E7ziXJ3zTii
	 G7hO1aceKuYhOggMLk7Lc9+c8GqwSTB1aYWwLRkPIv790+0nraIL7zAwKi7VGb0t6pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hB73a6DS;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3696A606A33D
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3696A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hB73a6DS
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cddc4bde4adso997254a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796453758; x=1797058558; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LlCsVaEdJK2qY9uJavIiMF8SoU7N66N3cXkU0SYFEYY=;
        b=hB73a6DSIEbGGRYMCtyV7ccyudD1dbzhBwHzpDt7vF5CoJZd04PWeLF5yInhEz1yZ5
         7zsUOhg4CP4H4M1LFCOUXICIw/lRsrOtGz/SeHclYNs2M5aXQc7nxqKUcncraslGmjgw
         MNg1OvylVVnriJXJ4CQzABOYinYDM+drpz7KjuVLth0lzhJkMTUNb515olJ9CVd87R72
         IFrtEiptTOAnPWmcjpmwRX/0Rdpt0ow1ihM35PHboxt4FswZbpuoZgZozIGO23jc2tZK
         JwlA5bOE3c/SuguQrMtiJR9wVhJ82GhXs/g9mPeDl7agLU338KJwR8Tq3MAz1+6w2XQV
         tykA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453758; x=1797058558;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlCsVaEdJK2qY9uJavIiMF8SoU7N66N3cXkU0SYFEYY=;
        b=TqOLr1w15Gper8kGRZIkYEC9rqzsuKx51ctllmhmMAfshR5Oqt3gWoAP+7RAmUG7uE
         1jK58t5xb1cqLU84vQfB9FxFCvA7QzUDU7UeoAJlpyKvvq56qoB8A6gsKad9O4sKHj9g
         2GcpoJv/6ocdj/NCjhVw/PwVp7uk87Ae05fhUVnQ+baSEjE82u6CLQi5/iQZcNNFAj/u
         ZNjkRn8N9/gTd0rRl+2fJ1p7yQjNIkbun3+dVHdhtpe4Rn2xCNyVXELUPGUJ4d45zXdl
         S0FOhvmWapt1OcfOczgRGCJ8uc3fQxsh9Z+KaRaDb0jaNK18ieFTcS8x6vDZhSHbeSYg
         +tTw==
X-Forwarded-Encrypted: i=1; AL+hErEkkshwCRRIQe3Y/7FwcOiYGY9KFPlOeR/DLQWyFaqunm6CHaXjcmLt3K8xRBy6XxoR8Lnz6KF/KtN5aEY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kijxaMxkU4W3MbPT+/clsLRG8sK4C1ILBYgdafTZO85HcDYqd
	bPs0Si2dc6LcI/gerdIcdx/RS16q11U7i2qmH7J09SsfQfwRCGsEZlM2PLcJFDFjjC/LS7hWS+c
	TJZC2Ls7U1yxBXE4wrcsG3Mu1Gisf9Q==
X-Received: from pgfd22-n2.prod.google.com ([2002:a05:6a02:6556:20b0:cd8:c6e9:7c0a])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6300:8811:b0:3e2:799:f2dc with SMTP id adf61e73a8af0-41561d360c9mr4410518637.40.1796453758168;
 Fri, 04 Dec 2026 22:55:58 -0800 (PST)
Date: Sat,  5 Dec 2026 06:55:50 +0000
In-Reply-To: <20261205065552.2594113-1-samagazaryan@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205065552.2594113-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205065552.2594113-3-samagazaryan@google.com>
Subject: [PATCH v2 2/4] i3c: master: Move generic IBI pool definitions
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Bart Van Assche <bvanassche@acm.org>, 
	linux-kernel@vger.kernel.org, Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

The next patch uses struct i3c_generic_ibi_slot and struct
i3c_generic_ibi_pool in i3c_master_queue_ibi() and
i3c_master_handle_ibi(). Move both definitions above those functions.

No functional change.

Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---

Notes:
    New in v2, split out of the next patch (Frank).

 drivers/i3c/master.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 2bd1bd25c674..17f9e8025e49 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -3660,6 +3660,20 @@ static void i3c_master_unregister_i3c_devs(struct i3c_master_controller *master)
 /* Approximate time for IBI handler to run */
 #define I3C_WAKEUP_PROCESSING_TIME_MS 100
 
+struct i3c_generic_ibi_slot {
+	struct list_head node;
+	struct i3c_ibi_slot base;
+};
+
+struct i3c_generic_ibi_pool {
+	spinlock_t lock;
+	unsigned int num_slots;
+	void *payload_buf;
+	struct list_head free_slots;
+	struct list_head pending;
+	struct i3c_generic_ibi_slot slots[] __counted_by(num_slots);
+};
+
 /**
  * i3c_master_queue_ibi() - Queue an IBI
  * @dev: the device this IBI is coming from
@@ -3706,20 +3720,6 @@ static void i3c_master_init_ibi_slot(struct i3c_dev_desc *dev,
 	INIT_WORK(&slot->work, i3c_master_handle_ibi);
 }
 
-struct i3c_generic_ibi_slot {
-	struct list_head node;
-	struct i3c_ibi_slot base;
-};
-
-struct i3c_generic_ibi_pool {
-	spinlock_t lock;
-	unsigned int num_slots;
-	void *payload_buf;
-	struct list_head free_slots;
-	struct list_head pending;
-	struct i3c_generic_ibi_slot slots[] __counted_by(num_slots);
-};
-
 /**
  * i3c_generic_ibi_free_pool() - Free a generic IBI pool
  * @pool: the IBI pool to free
-- 
2.56.1.915.g69d5ec7298-goog

