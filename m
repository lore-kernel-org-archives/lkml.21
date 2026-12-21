Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887485;
	b=lXsLleDQOTdSKPFqivW0XD1TlGS2UNhoRoJCRfPZUY9irgq3uRDHrfCbGpPhXFiXRO16
	 vZWh0IS/DEivEF+vXIt/CP0yhC/sPyCbtBQ2C+4HFqb7V2inbGuRKdjzxCRj75PkquxVO
	 OpG4wvDtu+uoNMtjgCWXOAc/yka4h1lJo+BBuP1zMF6xbwLAp8L34dXGb+7JN7klheeWY
	 nZcBmq0xiaJnrO+V4Ub1es2qn3m6TqM3HgiIo0acmePQiDiSB04daDicFKdypOxIyT6OB
	 cLNQiiNvDiFo+McJN3dAK+cNRqb4kpfHSLZChx+bwVwFTm1nvkKllzIRIErjXYcQ5Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Yk0k/riixTt9VsFW3C8ShCVPON7RoltJQoEcRxe/Kd0=;
	b=swmtdlsk7FsEtKYyIG6uybLSdciC1uWmkVKVsQ4A86jn3Zpe4fDVlzIlHc/arDzw7OUU
	 Tow3m6q2ZxW/nfM6feoqk6zsysHF9ND7uwFIonkGejawnnE1udsyz7pyLslMVsZV57o5y
	 YSCTDUN3jmcq78VeTk+GsXgMEXLNX7vr2MB7UQOeNp5daxjow5zyaomqLn9BD75KAm8l5
	 TbT0lHc1Gx61cy5tmwdo3eFj0w1mD5tp2qlhBifB2ojFI8r93Ktwp7hqma58P804txi9m
	 5zjNK2wz5K/NAINjtyOrGkUbA7L9SHF6bJNbqNn8ceydu4CSbeti9ePNF/ya80HgQzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hKjRUzG3;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76561606A684
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76561606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hKjRUzG3
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38ab915dc72so160537eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797887484; x=1798492284; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yk0k/riixTt9VsFW3C8ShCVPON7RoltJQoEcRxe/Kd0=;
        b=hKjRUzG3jNJaRrwSUW5CSX55jli3gL8gFhw5K8zAmzTclGElWuK/E0YawK5w5qBZcU
         jCNv4AyP4fAxZNmOW7RM5SY+AX472LZExf7wRLo6FC0fFmkdgHN2C6LAgPvD2PlDayBh
         KhdrTm+yicttSd5QBnRY2Isx3f9DKa2mMly1oG5WnI6RgXphzAe1GL93F5Uj4iuKOpIO
         JvM4yHgClE896RuimfVvobCOdr5NJTOzh3dak7/KKqDmihr6Oa007VhEaM6PWT9rhuB8
         Uus+rKjTgcsLKfhG2uIHHr086EjjFRC97vIcfOTPzFqU0FS0dnqo/CAGWQUDPlOFEzIL
         j3oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887484; x=1798492284;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yk0k/riixTt9VsFW3C8ShCVPON7RoltJQoEcRxe/Kd0=;
        b=wfMl0dj/EfA4RHQSI/MjsqEfkkoSIv5rD8bLYLxIwy0rCLxSuPMjizJwXoDOmSDCgF
         0F+B0B7fyfbF1pgW5xXF6HY1dQyO0XRc6hh3hspXBa2SM9Q5zIBhaYy8F8G+pjpPrWvt
         GSG34qLrQeUyxViRnLMt5XaA11abJHh8APah1CUuMtG3tOcMPYCrAoiXZ7ugavxu5HJ0
         XDohFJmaHLDhLKJuUf6/GXi37KB0PnG6U0cxm70JTpvPd81QNOD54GbgOF7QWyshQLNd
         Fb2OxxO76hYRTqNga3W7JY5t/G+M3jcSwcgRylD4ht2S8SnKSIpmk10HfBpUqVyc23W1
         jlGQ==
X-Forwarded-Encrypted: i=1; AL+hErGHQdXgni4+GPdTPr3+ECOiqwiQhqbPoaDVCseaolf0E+obapFswAxHGEiXZcEYLo/B20hLsglCoZCTWIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIr/A+WCBH+j5SR/SapR1m+2/f7SRR0zo4HfOfU1pTRTI+8pz/
	q0wa+qZ/mlYch/66OZFo9UgqDja0tSSUAXHjUT3SV2glh+VfrTCS06y84iRlb/fM3QC2cP8oECw
	gXLRiigChzoJ3FDj3DUw3gp9c5vh6lw==
X-Received: from dycnh22.prod.google.com ([2002:a05:7300:ce96:b0:38a:a6b3:8d38])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:7244:b0:386:c960:278 with SMTP id 5a478bee46e88-38a9a3621b1mr12293245eec.17.1797887484179;
 Mon, 21 Dec 2026 13:11:24 -0800 (PST)
Date: Mon, 21 Dec 2026 21:11:18 +0000
In-Reply-To: <20261221211120.3778774-1-samagazaryan@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221211120.3778774-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221211120.3778774-3-samagazaryan@google.com>
Subject: [PATCH v3 2/4] i3c: master: Move generic IBI pool definitions
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Felix Marti <felixmarti@microsoft.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

The next patch uses struct i3c_generic_ibi_slot and struct
i3c_generic_ibi_pool in i3c_master_queue_ibi() and
i3c_master_handle_ibi(). Move both definitions above those functions.

No functional change.

Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---

Notes:
    Changes in v3:
    - No code changes; collected Frank's Reviewed-by.
    
    New in v2, split out of the next patch per Frank's review.

 drivers/i3c/master.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 409545a6eda3..458063798acc 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -3691,6 +3691,20 @@ static void i3c_master_unregister_i3c_devs(struct i3c_master_controller *master)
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
@@ -3737,20 +3751,6 @@ static void i3c_master_init_ibi_slot(struct i3c_dev_desc *dev,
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
2.98.0.rc2.307.g244b56dba8-goog

