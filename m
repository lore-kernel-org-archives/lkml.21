Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401726;
	b=j/hMvW0U5r+rvQqa//ed/dAgDzS8jLqzwMd7A/eOPCcrjXtOSMrhoJ0vNnUC2YTYK/A7
	 3fcYPd1ES38MjhjRiZ4wTSA9Z4A/nAYa4yRhXUXBVBG0++G8wQmNHzJkXlFqQ+xUGOer1
	 ImEmbe2cJ6olIkY0X2vrey5TuSPquyvWCa/OJQDWfaTczcSN9KPdU89J4Tpsj5kOuADei
	 VJmjxPF03WjJjeIU1N7v5waDAB+NgWk/JToqWeX1hmf4Btmycw10q98k/HhxiHicTSiMj
	 pVRmFcMF61bP+t5tf3jo13CuS26lQBwPieZ/TNxq7eyUURy2GGlyt8v+yPuDxDWgE6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7yZzFO1suMwCRZSDcBGn2tA2uLoRRvDWMvd3TZ3UwxA=;
	b=voY4e8LjUhyDYtx0GuLkZxuSoa9GP4LyJFUfdDrisN3d6HkjDAgR/2Q1YUE01qTSbXrn
	 clgVblZThSMwMf9SIKgieKq1ELReZUrTa9+0DRwdZO21oFnnZ3rrxWKGoWQxFFmlprGV0
	 Vsa9QBhwZ62dtbFdQhtumZDeEq1M5M0Zz+7zf1R7dqwdzUAsjUK0NxyygTNs00d6cab7K
	 bWkKaCunYBN60In1bn0/KRX5vc2vKHBAcV8TY65m9ady4lGTtfb6vK+NHYsT5CXWFSB6Q
	 dBTHTZBq5UnzlvqCXb/mKfgftbMPdhNfUlplQSffps2TuRTk25HlpC8LvZ3lUIL4ubw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wndws/IA";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB999606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB999606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wndws/IA
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-18818daa3e7so1334534c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401724; x=1797006524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7yZzFO1suMwCRZSDcBGn2tA2uLoRRvDWMvd3TZ3UwxA=;
        b=Wndws/IANPrk0FZ4iHBdUmQRk6IagQTO94bAbAzJLvwG8zGZD91VIKP7nvaJnBZUEZ
         CiUx9BR5XH7PpLYlrnwcdL3LLVRko2ztZHKREI2ZBPLRVnGlyS7pj1Rw0t05MHAYUgq2
         wN4c1IyXrS1GbDdTyGHVoFrjYPjvE6CNRTDduSgfEk9/92jYflXWwQMNWu8nTccdfebm
         q/Vu3OzHkff4aRd1fayXt+x28BEuaAtwy3qYcvQicUTbNFP58vC1cwN4JNK/CW+1XzRj
         oLBnUmpv7WOAtKdlFzJKx0r76il4gBkhXsVWwPCmcH4BwLM/rR8RW5mR2uai5SpMH1BL
         guZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401724; x=1797006524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7yZzFO1suMwCRZSDcBGn2tA2uLoRRvDWMvd3TZ3UwxA=;
        b=D24NgxQDvT1gKMO2oJt8SQ4C0qzEuKka8tAA2rx0X0CIk+9NQK7bIjQ/6YrnMwzFij
         qg/8jprzRiMOh7+I6uf93SfJ5q3WF3hNa/owYgDRViVWc1EDd/rnehhu9mPIBBNY5IdX
         a4Uin+zAs5YN9kbB32VwhNLRU2qpuPzqQKU/RC8/ldFj1fgRZRK2eNpPQWSxaYR6f7wH
         f93eL94sOoid1Ox4NW/uypyOrewtXgnywSkYd23HuHDTd/ijB/swdWZ7DtXKL0mXsfol
         A86y+5jM4LTCa3GXqGZW3EZBKEg0SO9dTmK1fgFhj+Gw9kta3OANK+DowK36Yv+Qlxvf
         v+yw==
X-Forwarded-Encrypted: i=1; AL+hErETx5hRPqZpaQEj14m1FHAn86KicwHqDxYIYzE15hORS9weAsAx6WuAbg5qlneIEin4qAiKP1yVHOga4PM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGcG+DhhcJUW7NzHb3sI4OAoXCdQs1putmxeQFSDfLRpNIP9hQ
	e1C9pktiDzGHK2nulNqcFMv4mG1tGayvR71PJFXpqmhIUJfzyoptsAti
X-Gm-Gg: AZFdTZdLf28JJDSA7IkTaX9BNbdtnsTq06qkoSLQg0XqqFJjTGDJtYksnHywYIy8BIT
	u0DNFz6L8hsxxAEpkjAax+C+uf95WPRX9bg1C3e9IHTOiJh5JDapCvNAcvRDtzsRgy7W+gReeja
	kODIdM735jCmXMktfl8t+gfNk2JAQCglWHi8uBf7F04i3FYKDK/sL/gxEVyccmQ5WUow2ytxjDr
	9OaC17iG/pMqfOc6Y6liiN0YGb0+suRjpPjXnqbNUh9WrG7p2nhDVi6tVRlANnPIKj+PO45k3Ta
	EhycA+nXYcrAPn6z5fDQ7kUcah412M5ZsSKEGCBbphWgXo56Ic43d/zLGwTITnWWEJMJXxqecyR
	IQ3YubMuo29zeVPtBgrlT+JoxAadcjiyTZE8EcYsiP+GwhpkAb8t3FhBcJo7Cwod3Oga955hCV3
	EgEmyxcWj5VCSHm+npBD/OBQKbiRDjukIT7d5yMFcL3KZ/TQRrdj6tsazY1szwQpdjAvhZwrIDo
	zlrYzUyHzHNY1UhSi3ZvfBVe0NxDzTGpKZ/B9LNf6VY+3RIPwttQ3H1x+khXqAWjG8kSHuIQ2bN
	4dihgHN18J8DbvID1CdbMEJs5mv4A3ioWpXLGKpFHgNm5YfOZT0I3fsRp7qvuQtBj26HP+TpA8K
	yXqLUsfo0SZ3z1eCDxFirfmeBjU/LBAV1I9jkV33XmLwH3fsaYXBMfxBfT9iuDVf2azg+0HSnxc
	4wwJcfK8hrBHxHLZiKGXQxQjQIJWCOnR3U/DRkef+8wg==
X-Received: by 2002:a05:693c:65d2:b0:386:a416:6c91 with SMTP id 5a478bee46e88-38742db4726mr5344430eec.20.1796401723789;
        Fri, 04 Dec 2026 08:28:43 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9815193eec.8.2026.12.04.08.28.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:28:43 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Yasin Lee <yasin.lee.x@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v3 5/6] iio: proximity: hx9023s: reject out-of-range debounce values
Date: Fri,  4 Dec 2026 21:58:02 +0530
Message-ID: <20261204162808.923774-6-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162808.923774-1-kapoorarnav43@gmail.com>
References: <20261204162808.923774-1-kapoorarnav43@gmail.com>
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

The near and far debounce counts are 4-bit fields.
hx9023s_write_far_debounce() and hx9023s_write_near_debounce() pass the
value through FIELD_GET(), which only masks it here because the field
starts at bit 0, so an out-of-range value is silently written as a
different one: 16 becomes 0 (no debounce) and -1 becomes 15.

Return -EINVAL for values outside 0..15, and use FIELD_PREP(), which is
the right helper for building a register value.

Fixes: 60df548277b7 ("iio: proximity: Add driver support for TYHX's HX9023S capacitive proximity sensor")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/hx9023s.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index b534d3c9f10b..e10463359522 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -360,18 +360,24 @@ static int hx9023s_ch_cfg(struct hx9023s_data *data)
 
 static int hx9023s_write_far_debounce(struct hx9023s_data *data, int val)
 {
+	if (val < 0 || val > FIELD_MAX(HX9023S_PROX_DEBOUNCE_MASK))
+		return -EINVAL;
+
 	guard(mutex)(&data->mutex);
 	return regmap_update_bits(data->regmap, HX9023S_PROX_INT_LOW_CFG,
 				HX9023S_PROX_DEBOUNCE_MASK,
-				FIELD_GET(HX9023S_PROX_DEBOUNCE_MASK, val));
+				FIELD_PREP(HX9023S_PROX_DEBOUNCE_MASK, val));
 }
 
 static int hx9023s_write_near_debounce(struct hx9023s_data *data, int val)
 {
+	if (val < 0 || val > FIELD_MAX(HX9023S_PROX_DEBOUNCE_MASK))
+		return -EINVAL;
+
 	guard(mutex)(&data->mutex);
 	return regmap_update_bits(data->regmap, HX9023S_PROX_INT_HIGH_CFG,
 				HX9023S_PROX_DEBOUNCE_MASK,
-				FIELD_GET(HX9023S_PROX_DEBOUNCE_MASK, val));
+				FIELD_PREP(HX9023S_PROX_DEBOUNCE_MASK, val));
 }
 
 static int hx9023s_read_far_debounce(struct hx9023s_data *data, int *val)
-- 
2.53.0

