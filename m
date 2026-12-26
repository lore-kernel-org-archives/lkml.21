Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301099;
	b=W1eqRKwx2Kn1QbRMi24/XIQo/bmeRFkw0nSJHDAoVTWHLYpYZ8ydAF+r3DXUOQXi6em7
	 GRfNnSPakLKyyY0Jl4jPVs+Y5may9yc/ITIZLmMew1j+Ee8Q7+MWOpBRD+G07obHli9FI
	 2X6tgXe7pZiITWlkq/4L9X61+UScZWP2XXXtxxnJC++WPl1A7OeUXaCSuJLGZ23RjAYlk
	 NS2noajsC6Qrc19wPiJJh3zymaoYOfBTPUHSrmfxv48B4MBHdk6vcDOETtTjXhyv5ZklE
	 h9YOR8tUSAlTv+wc7c9mFKNBEWfGBYh5T4KG6EUj980t9DAHh0+7av9Xreoehi2mnmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VMoy+4u8rEVbMHPsvMAEwcVsWGpLYmvDfjT4OzRZcYA=;
	b=i+z+9gCINxudLcrkT8RxlUC2lHZOgjK0L7PzAmHxRKP/RXJ6Oz+l6FerTc40A/MlQrzp
	 KCljuwW6L/FNNVC5b1lS3qbvoQwcPKXvimFFcQ49kf8vSJTpvVplj/PmuFu2UU98H77ON
	 0mm2rELWwVhuskegblsVM576gvhH0B4EsnCaLP2PTYjeUdPSgzjIO5xhUbHRNzzTwk9L+
	 tuSt0wnsupiPFgQuD7cS7dr901Xsf17/r7X/vsgCwc326Qi10HzyX2FAT63xG8fsr3hZY
	 rb+saCHz+xW2kzQpkgKlOAq0qzvzINgnHm2Zhvyr0z4yBCZplyrKFbMZtErf99Qlm2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVmAqqQ6;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43114606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43114606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVmAqqQ6
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f29820c39fso725167b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301097; x=1798905897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VMoy+4u8rEVbMHPsvMAEwcVsWGpLYmvDfjT4OzRZcYA=;
        b=zVmAqqQ6CGHLQTsW3Cqoa8liz2MHP2Tb5GwN7eRXN9HooCdlc0zlFaHuKir593jQMH
         B0yu72l8m/wNBN/ewHFBSbpkmKFNJBq71NAmxbUt8U2qJw7iyzQ5nDfQC/7cCd9Iqy9X
         ZVlRczwtFRvXzUbG717rqoLMUyInJUkTwkWp/Nh+YxBMTAVngbhkXGV1fRwi0NCMivwr
         fU+fO9Q1YknWbI57IhHlTjcTDG6VmGwwkB4gZmsuFiAg6KWZ7N+OeQ/TGmrHzJBQ1Nzu
         wqN0VjWTs+M8ZUO2gRb0B/goUsWpykzVv90PEfSfIVM3SgxWaBFBcZXdiIHutnuxN/Vq
         zz0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301097; x=1798905897;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMoy+4u8rEVbMHPsvMAEwcVsWGpLYmvDfjT4OzRZcYA=;
        b=nysHBUp+B3Iq0GEGHYtBXY58JALGQ5ujUu42ctffw3uJBPY+bCIVIqu8ngurDgpeAt
         zvMYxOjSIjljBIZe2Orc9dQkoshx3lc6kY2q6plFQ5h7FjL84TTG7vgZFHDJgtKMSsYj
         knm6EAJ30II6cb/n8e8fgkJOSslKJwx8Oc7IRW1XrbcrGzPJv1G4wLo+HFsgWf66N2fz
         VQQ3lySdGRlszS1BaN2YkjKrSXePQuegJ4Jwwwk4/Yg28XG4wtJuiwZESYNOgtw1ZwKu
         rtTBmz+K0PHNQkfNsp089DalvR2qjiGwu9ra5pE5PZi+MuvyMzrD3lKH5I7Svif/NUAt
         LU7g==
X-Forwarded-Encrypted: i=1; AL+hErF7eTxoFaRB2JNAbn9io4591wxp3OBaVAlq3QHpgJYRF8/kkkTTLYzEFDIT6id+ikmmi9e/jCMXv+uy4bQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/Zkx8UvR+fxhry+to5E6ZgHqiSluQ8KyQ2dLatqe318GByKXG
	q5bwD8LQAf6tZwcAAkwfbAij1ssR5vCXWK7HYE7yQQhxJyiWuw0XA0S7
X-Gm-Gg: AZFdTZf/PQxMeG2G5wcqCVPV/Myqe8U/3EOSqDbBOonJRPu4F48FCkhy2m+RTR8+Hn5
	M9q+b5Bu1YmUfV3eNVoeD0+NuqIffhoy9VmMcPge6PcWkhQFyp/yomvjF4rKvr0rYNpyy5bsO3L
	xfwncvxmgNwfm9VaINzFiAmzCNB40EQtggFJqH/D5ys1hcW97kx2yzkpZeNR5VpZYyPWOuO9oRJ
	qAvCqLCP2AehTRBcX07VKqEZSQUb6yJl2GiJ0a4CYQRVk3KI2/cjbLKkkCPgpHrqzXQF5lAS8Vs
	3x9DPDEdW1GIVyfzsK3ENM9fsqJ+2YXi5TTJDlKnpcBlO3Ai6mPNUushyLMysVhMwr37KhCY+IK
	wo96dz37dI/iH8yNPid5GbsN6s9L+Lo6oUV3iMnRyVE6NBJ4HYNAt64UdRJRguWKw3pvJkUBdsQ
	6GKn6kK/1ZM3y8aYzGuXu5NJGuxKpKNqFoZc4n3nZwJaYts4HTVpus2GYiue51rMF204N1IHJnk
	hL3/Eon5rZorqObtdgZPqvY24BnDjWYrM9XTsBwr2mbTAnTReuEUe0z7i0kUTe0RRB6RFOl2Z+S
	MqY9mKjJ1e2YqvnlNJiWhGg8YkgkxJW5V6QJ6X1+0C2+Gw==
X-Received: by 2002:a17:90b:1c09:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3bbbb8dd542mr12090781a91.52.1798301097513;
        Sat, 26 Dec 2026 08:04:57 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb8aesm39055541a91.3.2026.12.26.08.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:04:57 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: sensor-hub: validate report size in sensor_hub_raw_event()
Date: Sat, 26 Dec 2026 23:04:50 +0700
Message-Id: <20261226160450.1223764-1-congnt264@gmail.com>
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
without checking that sz bytes remain in raw_data. A short HID input
report therefore causes an out-of-bounds read past raw_data + size.

Track the remaining report bytes rem and abort before accessing ptr
(skipping callback->send_event() on a truncated report) if sz < 0 or
sz > rem.

Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/hid/hid-sensor-hub.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index f3592df1a8db..38a2f6807a03 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -544,7 +544,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 {
 	int i;
 	u8 *ptr;
-	int sz;
+	int sz, rem;
 	struct sensor_hub_data *pdata = hid_get_drvdata(hdev);
 	unsigned long flags;
 	struct hid_sensor_hub_callbacks *callback = NULL;
@@ -560,9 +560,15 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 	if (report->type != HID_INPUT_REPORT)
 		return 1;
 
+	if (size <= 0)
+		return 1;
+
 	ptr = raw_data;
-	if (report->id)
+	rem = size;
+	if (report->id) {
 		ptr++; /* Skip report id */
+		rem--;
+	}
 
 	spin_lock_irqsave(&pdata->lock, flags);
 
@@ -574,6 +580,8 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 					report->field[i]->report_count)/8);
 		sz = (report->field[i]->report_size *
 					report->field[i]->report_count)/8;
+		if (sz < 0 || sz > rem)
+			goto err_unlock;
 		collection = &hdev->collection[
 				report->field[i]->usage->collection_index];
 		hid_dbg(hdev, "collection->usage %x\n",
@@ -586,6 +594,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 				&hsdev, &priv);
 		if (!callback) {
 			ptr += sz;
+			rem -= sz;
 			continue;
 		}
 		if (hsdev->pending.status && (hsdev->pending.attr_usage_id ==
@@ -628,10 +637,12 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 					callback->pdev);
 		}
 		ptr += sz;
+		rem -= sz;
 	}
 	if (callback && collection && callback->send_event)
 		callback->send_event(hsdev, collection->usage,
 				callback->pdev);
+err_unlock:
 	spin_unlock_irqrestore(&pdata->lock, flags);
 
 	return 1;
-- 
2.25.1

