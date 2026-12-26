Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303640;
	b=3QGqmMVtnuEtaBtK543hGpT6CyFPaqPc/H89YKOJO6vRToYhEInK2PTasHT4XW6o0Rg+
	 4c56GnbpmKTBd3pjsRM4GS3tAY/AA4D2U3LSWadIKZ3E53ecBVAUIWZqYYa0ZK2wjKHjI
	 cvSyQEM+N4LHlTXPWRYU/cVAq0PN0EPey80fc0do2GkmrZLbCqg8vkuGjlXkeHyA1PKUp
	 FkDLR70sm93GETNrhARVWHCW/HZgy6rdAM6jyQ/gyRFDGljFsW/TImzABG8X/mePPnNpJ
	 Q9WjNDTg949BvxDIc09Gg0piMrJcFz9lLCBV0DrH9oI5MbtSUhTCJCDhJA1GjUvNvyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lgvOy5AT5skBI7rtvISpfJawIRAeZPMfNkYKsVZReOs=;
	b=lR2FeyOHhFjVhsXsNR1ujvaKim3ua5Hq8bCQTTA9BRrvPoQAPbBd825gHUSrD0f7s5HF
	 syw+sA6an9tclXoJESEpeePC8Ef6EmfUS7K8AtZGkWeUhSEg0MY7TrroiAyvgb0jgE+Ra
	 Be9mOm7h01SRf+z7r4hRy9jHlRgTlTql01Sb7XxqqHD5bvdIrjcEPkkW33SIxv6oqZK3+
	 5SoCfrRoGBppJP/Y/LZKTO3BK7cNRH0eYt44Irs6OIX16BFE9E3/VfZIy/o1rzCxLD1K6
	 7Wu754o7KyjPEbt4g9rhaZOynpSMtK46CUssXUdtIH4r2A7z50jz7DrsKZp4nAMRgRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgRYUPJo;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED53606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgRYUPJo
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d03109f4cso3094498eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303638; x=1798908438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lgvOy5AT5skBI7rtvISpfJawIRAeZPMfNkYKsVZReOs=;
        b=hgRYUPJoAdl/p3RtB2tJ/h1/+HjBy/jAngw3CIaGg4QhLgjPW8phqvHYhnZi23mBiL
         y9ibtO3SW2Jifp4njqOnqs6fwbpLCgjkDybrA+4Mu3DkfzIBhyU/M1Hh9XaKSU9qAEMJ
         Wc427+97EF7dZ4sNrDr5Ub58vPDAJguXNRrD4yZzbR3ntoR9rxGpaEGK595NW2vwGIcF
         8KnEAlC0xrXNRTBn3fHUCn9hi2J0A+SRm6C+JOyu/KccjjTfIPGNjfDzXHoufOiGsbRj
         xsjEBzOuXawDlxnBj4GAW8bFFxAcESxV+35av4MN5PSUmA4JCRWb7eDhPc3KDTDIRktW
         XoWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303638; x=1798908438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lgvOy5AT5skBI7rtvISpfJawIRAeZPMfNkYKsVZReOs=;
        b=jD3grH4HCIyVKjORSwoJ7yK7gPMzbTXg3JPc7d9toqVB2MxRgCbHK2ynNNFX6HaV5u
         JAvb5WNbUr3XwlCReo0mEAUw4yXT1j7+9K1ToeXKrAQ/RMtB2qv08Ap4PcbvNV8490A4
         tvTJGY3sx9YXjNo0V2TB+URGAN3UWse0+PnwIxGesAwrQpHSMFoL9rP4sQEoC1vkWZy1
         T8hY8oLRddxH6ocz812TRPQp1zeAXKFDxFbK71DfdNJA7xuSdMxJnxWQ/I1yUyagJGkw
         ZOayAsA+hZGKyMsb4Y0FoeeeJhIINLzkB0q3bWezFyvxsrXC/4fgxKEtEq/r+dY7s2CW
         W/Zg==
X-Forwarded-Encrypted: i=1; AL+hErGdjIeT63w40ZjM82fJsXJugXCqkf+TwV9IR7ekpo9v0ejoBu07T38x+Loxb5zXFj16xqPbykN6QB3RZ8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuSV4/h5xm6dGzwPf7nHH/fL5LuWCUWUxDEGg4Mwi58jayirxu
	4pmWvCBJh16FnhBWTETHWsnlfaPnmj+G7Xtdw6yrGfJawTkAuKvOiKRK
X-Gm-Gg: AZFdTZcipgx5NiRLtHnEjoI86I9KhLfjA81s0bGijZkTP76ePCuBd6VArFWGbB/h4ws
	vqLaniqALwvyC9ZuG+gtM5BSgkqx8iYHNfYTKnt91sukf0TjiaCs8TCSLGzHCJhfiv7iXLcBYyW
	e+AXUdMThcYyN1ZDp5I1FkdDQ7hOkzSA1oKs2DpK7+5dqYoKLDAqqFOxHnZCk8dGxA3xRnXmm49
	iXIIT74xiD1uoScgLBYBsRXgvX5Ho+JFbDfoBq5BSRZkZkR+eMyPxez3X4FD202I4CKHNyB14yj
	//ddeUX6oEVauqzODeoCe+9sussZHOLODOcZfgMX8/6EnKmeL7ITDpQeE1Ti1dRi5PLwuOATgBO
	l7UK9yMfQRMzET03X39RFZ3nvdDHSSn5z6Hb+1XRBmsG1SK2a93h13vhn1h26c16Kv9ofeJFzhC
	+nvCOizhOHq4MSQ/sgJoxI5KY0UfREqgf4ciyBB8ltQFBoJ/qLd/S1jzEvB05ParM8NE1NTelsN
	/thVXHtYbV1usxxou6VHWnLYKhhzrT8MjJ2YiJwnWOZqx7vhORtiC97JzmWH2eCLTAQw83RxZiq
	+QjU2hRwWAXXli3D7PG3lWNDAI2PR3h7sGYhYRCp5iik+w==
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr23215454eec.27.1798303637895;
        Sat, 26 Dec 2026 08:47:17 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm36270713eec.25.2026.12.26.08.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:47:17 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] HID: sensor-hub: validate report size in sensor_hub_raw_event()
Date: Sat, 26 Dec 2026 23:47:11 +0700
Message-Id: <20261226164711.1326572-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

sensor_hub_raw_event() advances ptr across report fields using the
descriptor-computed size sz = (report_size * report_count) / 8 and
passes (ptr, sz) to memcpy(), kmemdup(), and callback->capture_sample()
without checking that enough bytes remain in raw_data. A short HID input
report therefore causes an out-of-bounds read past raw_data + size.

Compute the total expected payload length across all fields before
entering the processing loop and return early if the received report is
shorter, avoiding both out-of-bounds reads and partial updates to
callback or hsdev->pending state.

Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Validate the total expected report length upfront before taking the
  spinlock or invoking any callbacks, avoiding partial data_fifo or
  hsdev->pending state updates on truncated multi-field reports.

 drivers/hid/hid-sensor-hub.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index f3592df1a8db..329f2b03623f 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -545,6 +545,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 	int i;
 	u8 *ptr;
 	int sz;
+	u64 expected = 0;
 	struct sensor_hub_data *pdata = hid_get_drvdata(hdev);
 	unsigned long flags;
 	struct hid_sensor_hub_callbacks *callback = NULL;
@@ -560,9 +561,20 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 	if (report->type != HID_INPUT_REPORT)
 		return 1;
 
+	if (size <= 0)
+		return 1;
+
 	ptr = raw_data;
-	if (report->id)
+	if (report->id) {
 		ptr++; /* Skip report id */
+		expected++;
+	}
+
+	for (i = 0; i < report->maxfield; ++i)
+		expected += (u64)report->field[i]->report_size *
+			    report->field[i]->report_count / 8;
+	if (expected > size)
+		return 1;
 
 	spin_lock_irqsave(&pdata->lock, flags);
 
-- 
2.25.1

