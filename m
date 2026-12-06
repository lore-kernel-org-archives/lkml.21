Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551432;
	b=cJdaBMx14xJmstagzEfTATIIwKjDDoA3yO+ub7JSX3ZsSWdjPjqj3DCnNUUx84LVsVeM
	 98aR9qENly+heL+F7kLcet5i63MAgzC0oWMINdexL2ooIVSqKQmJD9GIYJOK3fq0l/kRL
	 1ECMT/m4qRk4vQMABbNMuighl9cOb7v1Q51xljsw7q6ZhJ17HniPDX50r9S0lPLOpg1A/
	 TKiABPnu6mptQk4VHCYnzMtZAh5OzGJ5+vybzD7DLgSwTU7ig3wTARQKbjoT4MrsWZdRE
	 INYduKdmHsUFmLLOSkRZi1eSwCOErBKbhoqzX9sJszPy4hZxXGKuK4suCy1tJN8EVRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JIEs8HsomnlbAaLwhJeKXgkDCqSBTNBLQRb+Xw01CIc=;
	b=uLm7fFPD9xOy4uxoh8yb2kAQT64YnZk27bY+74FhMjzDW7FrQ/vh9rTsU2NUId5NflRM
	 +hNUkjjMcDwhmVcSK5klx/cTr70FL9vlyGrZmAbkt2gcE0OzkwdKI/6dfbaRRqHeLIInB
	 3TkuDhjrw/RqOF38eTLy3w+RT+4vkaXD+2mjfQdR+yCE0CM8hwVzEBhCPNPsh01cmvFJc
	 wEKLGR+bN4YZfHr4k+RZOnpd4Av5HGBQbqaPDEtix3opXotMaqkNoW/lrwS+wbdroFHSQ
	 tueKGU9GtFELrzVbEbS9RoDMTsmDU0WJDrUvS+JLE+jSTangjHCrNhcNELDtCm42H9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TauuMRho;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F33606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F33606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TauuMRho
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so20343771fa.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551430; x=1797156230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JIEs8HsomnlbAaLwhJeKXgkDCqSBTNBLQRb+Xw01CIc=;
        b=TauuMRhonyxCr7FEGMkfH/pmWveubh0FD6DkjGkYeZG8csLyiEllGWIiI4dKVY4Cce
         C7XY2cS4+WBE/WuwDevp3FicD8nHiBHoQGTAHfzn30a/N4mn1uqQdUZFmjvSXM9Yf4Ue
         Pr3P543MlDjd5ZfPxUvVoe4K1HBqL5yrLRz4GwAVxiT4bEWCLVNeQ/3gP+8DcqEq78nc
         snnD5B0UMzZMIl2oTF1KaNIfOSwgv3o6Q5ChYKLrEwao6B7ZeDE1+2ayLEcgrUl5EnCZ
         eKbLgDnSy+rxyZRLKo5gOqgIgBmlps3/nuVbiNj9ysTkcPVH2iNt8EMfRnrhivVFTmkR
         yFRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551430; x=1797156230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIEs8HsomnlbAaLwhJeKXgkDCqSBTNBLQRb+Xw01CIc=;
        b=ymzGZgKO/KseEcJRk7GIVR39TL0rX6Mxm/kKBV1fBapCazBxAYWR6FR0qGCQ33DANj
         i0sVpMPGYJagDfrdK/EEWCyq9rqF5BFzt/9UpHefCRwz187QvQY0SqsrRJY7JH51bVDk
         IL73H48u2rMF802Q+feJcsK3NZ5Hwope80NUn3x0Y3rH6GCedFN4Uw3yFyWAqn0AOM51
         YdeoNWfGGWcKEtUtRFzCcjYxh4CoeWtC5L6CAdC0TYaPpLXBIbtaR2pNwpvrx/bzREgT
         1Lr55IB0M+5xuwG0Y5YRmyaRnnsbra7adaq2O9ixLOI6bpTR9pbJW7B2JaZ4P1FY4Ama
         InhQ==
X-Forwarded-Encrypted: i=1; AL+hErGBeyeK9OMFsioF7JICr0/15ezpJhFLMxT2TQBE0AXx3a5Rb9OUbeGocshdPaPvy6O2UE3w2e1LTeEJrjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ35THaw74LoyzllkAU+vfaaGCWe+Ffe2HIFtOojCaZ8ws6Xg8
	CiMy+j+dtONfktSBYrOP4X6/z1AXKbqLS+EXSZN1/SxxbQHAlvD4pFdkGz0hQGKK
X-Gm-Gg: AZFdTZdGdiG+Jg3XuayWu5t/DIl10z958L45xmfBeX0ARcgri241v8HD3dkntG3yY+u
	5gDqZBh/TinhYB7Y0LDXXKaOwFb/XJ6op+VE4zTAHoEs7ePz5YfijicN+fHC4/3acsB4pQGvvuN
	62ylki/n7xrilsPn25scrT+MJ0i2A3rM6S+Td0g2bby2anFcw5z04ZCtr1TWClfAmJYDX4ZGnvS
	IJZ0SC4+BUvaoxg0le3+e6lCZf+wIdnHZ8hQfebBSYdu1/mrtM51ot6h4zQIEbALSOp3RCBWrLN
	R4xb+ivWCvx4LJryYci2seXoQS0XThaepJNnab0f1AjIEd7kJkrYaaOtn72h/dyVIJouXpCDXIb
	Lpbe3kR7lGLMRLFpuyUdWfDccJXtUoHifWdf4hd3S5kIiroF2aLvWMHOCCuICiMVhCxn8akiawP
	wRX53JPOpjnjYu++VGmEVGGEiUO6Y2EqkApcMS4D5Kjs+mVJzokGG6CPEFCW4U7x38mNhFtlkKV
	4rTVV31Tzb5QUjE3t+xQ81lL2MqNpN/cN4KCnRB/a7R7lnH9lDgjNaOoGfo44UJ42bvAnvxVCfd
	UjjPRXBTXcNQdgX1amjzqriSGQ8mytU0QvA34tRGkykxNYUP/ZCvePAwGUw/eVK3ecoD1N+MOXI
	W61cxMRpnSQZNHWtLTYDxMQD7KnTdI9uoyIenU85QAaQA/ZTsE+YmRgo0bIYqKtFrht1qqWGe9s
	4G3o6XtRQVLwmf3VqcE+j5kuevcrpc+Ypd1gyfbKzpb9Nbdqtmp9I3yvlKJDpaeAknzV+dt5Sh2
	VPFbU8vkY0tCYKwQsci8FDRqLkhr/vN3LoSTw==
X-Received: by 2002:ac2:5696:0:b0:5c3:3ed7:b7f6 with SMTP id 2adb3069b0e04-5c3861e46d4mr1858839e87.39.1796551429526;
        Sun, 06 Dec 2026 02:03:49 -0800 (PST)
Received: from 77a38ea603f2.centaur-major.ts.net (212-90-93-49.bb.dnainternet.fi. [212.90.93.49])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037def15sm26201791fa.37.2026.12.06.02.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:03:49 -0800 (PST)
From: Matti Paksula <matti.paksula@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: multitouch: handle empty feature report response in mt_get_feature()
Date: Sun,  6 Dec 2026 10:03:47 +0000
Message-ID: <20261206100347.6-1-matti.paksula@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When a transport returns 0 bytes for a GET_REPORT feature request (for
example, i2c_hid_get_report() returns 0 on an empty response where
ret_count <= sizeof(__le16)), hid_hw_raw_request() succeeds without
writing any bytes into the zero-initialized buffer allocated by
hid_alloc_report_buf().

mt_get_feature() only checked for ret < 0, so ret == 0 fell through into
the report ID validation check and compared report->id against the
unwritten buf[0] (0), producing a spurious error:

  hid-multitouch 0018:2C2F:0035.0002: Returned feature report did not match the request

This reproduces on every boot on a Lenovo ThinkPad X1 Carbon Gen 14 with
a Sensel haptic touchpad (SNSL0035:00, 2C2F:0035), where fetching the
Win8 certification blob (feature report ID 7, usage 0xff0000c5) returns
0 bytes. For an unnumbered report (report->id == 0), falling through on
ret == 0 would also feed an unwritten zeroed buffer to
hid_report_raw_event().

Skip the report ID check and raw event dispatch when ret == 0.

Link: https://lore.kernel.org/r/CABE=HBmmH_88d7CVhehXUV-DCCNM=Fepqw_s7i67xtA_AVFm8w@mail.gmail.com
Fixes: e716edafedad ("HID: multitouch: Check to ensure report responses match the request")
Cc: stable@vger.kernel.org
Signed-off-by: Matti Paksula <matti.paksula@gmail.com>
---
 drivers/hid/hid-multitouch.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index f63d6f655..a2af2dc2d 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -540,6 +540,8 @@ static void mt_get_feature(struct hid_device *hdev, struct hid_report *report)
 	if (ret < 0) {
 		dev_warn(&hdev->dev, "failed to fetch feature %d\n",
 			 report->id);
+	} else if (ret == 0) {
+		hid_dbg(hdev, "empty feature report %d\n", report->id);
 	} else {
 		/*
 		 * The report ID in the request and the response should match.
-- 
2.56.1

