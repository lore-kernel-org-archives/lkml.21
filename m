Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544686;
	b=SrEZ2ViXCTtjGOi0z6Cp7B1QgTrzbEPfm20ebeXklMwnlN1zxWIV2I3+8lbdODlz9LGu
	 hIGeUpkwjQczw3HnbU2K7F2GMMvrFG9u3Hie3OmIY3hkzgRQCFDfSbd/JbgcvO3zPMUBX
	 zvBQEZfMjQZ8tcwPJOEusBtS+GGpSblMJDR9B5G26sgbHNXFp37cJ2Vv60KCc6J2NkbTc
	 NHyiDsRgxQohlhgCn/+wroV1R6MgzhF6EoMfsM9VFjENuDVac5V9xQPzPJV0aEya1K7ax
	 HOXf+Dm2Rs/x6mu7ElRBnTJrkePd0BoVxpLD2Rm3UsJeFw0keBPuqo3OhLdtM9p7scw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544686;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=Q2j2Hewbz5B4tIcMBrqz/+slc4kqDstDNy8GHh1rgUs=;
	b=OSYKNf/bNk7v9AVeI5mpgiV39HG18P7NCRnowM60gSqft6lfEwIkY9KyNqT8v7Y0Ud21
	 2JOFHnfzdLt3zXGB16an0GPDXa+SJlcd8OmAWNCQ2iihIF0VAsj8gzuJEtMImst8wr7Ur
	 qn57VkzdduAWwMDPHH63wiv7k2/7n5ycKRYKkkAcwDkldEoaRJ9NLxvp9VhKJVCsBapC2
	 LNEM6gXl1/GiUIR7iQamS2DqKS89MjmvNLZ34X3xYnw+lIo5yWfn9OfyEbzIAiGbDczNd
	 x2cRxw2XUY5sIqKaAJ9q7IE7UBsmx9h7RWo5Qy9PHC+JPhOZGZQNJcI0MUM3+2Dfisg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=kI3mferN;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556F2606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 556F2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=kI3mferN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797544684; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=Q2j2Hewbz5B4tIcMBrqz/+slc4kqDstDNy8GHh1rgUs=;
 b=kI3mferNdMAzB5A8KT7HmAfpuK/1cWEm8/CkPo8dPRHY754LjaVGLQLewagoVMtVaIk/d
 iHEB5QZGXmpN9A70fxbdMeQvbV5jTuvxUUJ+5QpfYiEBR2RVZ/S4R5DAM88dIaoWRwXMdPS
 2bMPhJOIerNGA1G/KQs98wuvDhKFUy58S/mtQ06rFWjOpQGqnZBB8elEOisjPIyHkC+4ifn
 a7aMeWau05PvVCc1S+TDF6mo5qVQ7q1NI8jw0OHKTzUYiRwC1zpCrQHIxtZJDxQZ5QgMler
 07ljBEBi7KAASqkGSpOuDPmNW8xDJ+aEiiamiXv6F48nEvr/krKvZnK/i4Bw==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xeJU6-FnQW0hPymoy-Kplr;
	Thu, 17 Dec 2026 21:57:59 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH v3 1/3] HID: hp: Use hdev->id for battery power supply name
Date: Thu, 17 Dec 2026 18:57:50 -0300
Message-ID: <20261217215752.707057-2-sofia@schn.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217215752.707057-1-sofia@schn.dev>
References: <20261217215752.707057-1-sofia@schn.dev>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sSObLEDwju
X-smtpcorp-track: qvuPbRZpf8ZF.Hs3MsTvQVGJJ.vI09cw9bc37

The HyperX Cloud III Wireless dongle reports a hardcoded all-zero
serial number ("0000000000000000") in hdev->uniq. Using hdev->uniq in
the power supply name would cause a sysfs filename collision (-EEXIST)
if more than one dongle were connected at the same time.

Use hdev->id instead, which is guaranteed to be unique per hid_device.

Fixes: cdda4107e527 ("HID: hp: Add support for HyperX headset devices")
Assisted-by: LLM
Signed-off-by: Sofia Schneider <sofia@schn.dev>
---
 drivers/hid/hid-hp.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 723e4bbf9f29..70ab2cc341b4 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -286,9 +286,8 @@ static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	drvdata->battery_desc.num_properties = ARRAY_SIZE(hp_headset_battery_props);
 	drvdata->battery_desc.get_property = hp_headset_battery_get_property;
 	drvdata->battery_desc.name = devm_kasprintf(&hdev->dev, GFP_KERNEL,
-						    "hp_headset_battery_%s",
-						    strlen(hdev->uniq) ?
-						    hdev->uniq : dev_name(&hdev->dev));
+						    "hp_headset_battery_%d",
+						    hdev->id);
 	if (!drvdata->battery_desc.name)
 		return -ENOMEM;
 
-- 
2.56.1

