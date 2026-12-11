Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950754;
	b=tY7cxwR7EEFyzchCZYykV0ft06xGyh1p8gFwpa7n2MyhqAjynVlPPbWUUeEgy2m0V9F9
	 dX+N+NgSMdwhWyRZsxTZTdd30tjIbNB8bmpfkqPduJYq6Ifsk4DYilJZwo2GxMTP/p8Rl
	 Au0mBG0kIJ6du/tlQcjdIiCRD+k/DWSAI+2Anr76wEYj6xCE04GJ+ABDatzCLRSJ+yv+K
	 gSAifDkSAbTy5aIASBhyFGb8X1wKimyQDoW0n90o+R8uP2D+gSL9y23VeTU0eS7uWWUpq
	 kVNzmWIzynoCUdbCswvn7ssDf+VbDy+RpiUMOSjkjv2/uQsJekx0Mrwum3/WEfBtpHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8YNNNdyECQy1JanUbPi+BllC/PTaMHGwWTsslJbI2IQ=;
	b=ZvtriSQTENuD+Jh6+XauEe58g+zildRYjYX/VRH4L/RO/UI7oGkBNVdSDstq2JWCARya
	 wC/ZwuMJOo40Bw5AfPRE746ox+BgVoJqobeG5Zvx9iosxAK8fKrgYGZxMz04lIJ4OrtRB
	 F/BjbVZZP0OUoo+uRNUybRgsnm9Ldr2Q/bWKOo3mPtYxEsfdViwWXKVZmjNbwT32dy6C5
	 mqXxOYpAmikpMcF7kNVB/xdXV/4qKjlwcPB9pFwwiJm4PlYoiTVaVtNY22CtNYRpZmGQM
	 /7T75HBmpz0DuxJAoFvVsclG7QSTCejFpnOsYb69kP2hCYUFDoGJxhq0NXo7oKdsx2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AujgE4YN;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6330606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6330606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AujgE4YN
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so667571c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950753; x=1797555553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YNNNdyECQy1JanUbPi+BllC/PTaMHGwWTsslJbI2IQ=;
        b=AujgE4YNrEn1JI46OnsBuLdw9DklryIXoa9JuQxDJmh4sXHQEf7NrUfgTr4fitRoAn
         vU4qOApHhidhrz6BgeR8+NLzQsTxZCoCysmP3y0x2c02jIc+ZE42JNL/ths8cymsMo3m
         4kzaosry34YaePcUrBFoN4bnyZnSqBSKyCIF4VXtgyqKnSoGoTSaxl8MmU7QwZ4hmkqR
         3UMkpMuNKXNV2eo4Z9k5jOK6FZRQcCKKyrAzqoKs0SBicccizkSB1WqVxR31kK/V+w4e
         ANwjwC63oql+lSyd6gzeEOEW8bKunZSy7XYdN5PzsvzEAKYzXeHTjlBQvtQ3PvhjHTEG
         /fqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950753; x=1797555553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YNNNdyECQy1JanUbPi+BllC/PTaMHGwWTsslJbI2IQ=;
        b=10WJoSBZNHySEI07Pu0dSG83F4Fx6xpFYfvbwNpYolL3CJrV+apq2xbM5/O/GOb3uM
         xzGnyPUYkCHiJ1VVMltZQ9nYkEntsEgRXfcXNMArxALqLOciVWeHkiP1oeZlltwh4HcJ
         iRlJfXuGwldefpj6QuDzklCTDmIKQ9d2hVr7YCIgU2kDV1FiKGFqSMSiBoaOSYp/sQN9
         ezZWOhSN7v1HNsGeW0xbROtxuWDSEvlhyvaGQNJC+ucgDf+OBgKZ6iq+P7xfCQpmQ7Yt
         p8xGsVVXJcdDdpa9OCJz1171LkwwGfopHiOkM0Jt1xA4/GQRbkWrtij0mgVPPJPz635m
         S5lQ==
X-Forwarded-Encrypted: i=1; AL+hErFY5JEb37zljgRC9PxkiRzMdGFgyqZWx0itx9gCUFppbVFUuD84g7jJU5vIVT1JnQ9EZAWR13rnpDzo3lE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+koKHu4cR73+dMEIQDEFrTIN10fHnidvpjkyFmN3/0fUZRcIja
	Kfo+/te7Hz8JZvHkAcze6wNWTG3VFtwm6KSMJ7BvdSNLsAuczGb4AgV1
X-Gm-Gg: AZFdTZd5iTPU2lrFQq2cu0a5t2TPnelOLOpG5o3O7nfakSeK42ZbCkt7UMQ18B/nYkh
	Z3uRV/BB1Yt9OSFCSAZiNVJHMseZIZ5VD9RJTYXS8ovmf6CmWU4C+d0G7qjENjreshC85ff6cB7
	NLKszXl5WCuP7yXSL1i3iA1x2oZqdkP5LICnbZJfcpFkW/Kp7fCQHbV07wqSMvaxW7VVnyGXJvp
	Pr7vgsandeMwgPR56HrqkO5FcIaQc7A1K8tch51LBLWCriRxPszDEP1L9DwQEjOR8gAqIibXnV2
	r4ncdtTiuu3EMd09ARNmu2QEBtzE8T1ntHZEzLEfiv3zOQafll3qaRDYDG5xvV1LHXLz+zNnUv7
	ekhQBhOdorXFmiW+5m92ZAWry8ERBHdvJMzWbuO6d7jRQUdjWJhqvL1lxjF+EXba+lUs4oxJmUi
	HMjwcLvgyGk7/w8pxXSY1Bw56vPqPUVpXtS5T9+fcd4I9NeP2MndTq7RjgmF4hOMGXkIto5SGpm
	jbBXch1916R/Skup4xRrR4Gna2uMo02w/Ckx3ZjvihKrTy7i1rH9Wy5wm4LrN7e4NfxoVhs3gOh
	xf+zDq87xvxoSCUALcATcXzBvVOH6KTIt7dKKbcaalFUhc3Kg6XMwBK2k0Yous99DBI62+WUiAp
	zLVA8VrOdOOlc3nI0HhRMQFyL3kRayA==
X-Received: by 2002:a05:701b:4513:20b0:1b6:149c:725e with SMTP id a92af1059eb24-1b614dae056mr947998c88.14.1796950752707;
        Thu, 10 Dec 2026 16:59:12 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:12 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 1/6] HID: hid-lenovo-go-s: Stop and close device on probe failure
Date: Thu, 10 Dec 2026 16:59:03 -0800
Message-ID: <20261211005908.1162868-2-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

If hid_gos_cfg_probe() fails, the HID device has already been started
and opened. Probe failure does not trigger the driver's remove
function, so the device is left open and running.

Close and stop the device on this error path.

Fixes: a23f3497bf208c59ad ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series HID Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index c922ed6ef83f..c33cdf71926d 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1749,8 +1749,11 @@ static int hid_gos_probe(struct hid_device *hdev,
 	}
 
 	ret = hid_gos_cfg_probe(hdev, id);
-	if (ret)
+	if (ret) {
 		dev_err_probe(&hdev->dev, ret, "Failed to start configuration interface");
+		hid_hw_close(hdev);
+		hid_hw_stop(hdev);
+	}
 
 	dev_dbg(&hdev->dev, "Started interface %x as Go S configuration interface\n", ep);
 	return ret;
-- 
2.56.1

