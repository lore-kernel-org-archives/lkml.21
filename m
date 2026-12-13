Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148296;
	b=r2aqO7yUFl3o1K2J0yMQ3J1c0o69syEWm0TaHeX6fduTTrw9n7xxW6fHON/lpEY+CvJb
	 +4UBTZMddn4KlGInEgf0d0eIw7nn5TTMt3EcRejrxzEVm9BNTEeltITFJb3k1GVj6Tltb
	 HHOvFdu0cPaO0YmlTt5Z4g22LRM0CKQUEu6fN5HRSc8H4rKolDTulGn5ag9BuWt6wkwrb
	 2w64t0prETqJFyKUg+4VFFpYyy1AN0kx9A5qHtDthY5KFYke6teWXm8znJu5VVWUfJ9r8
	 VD5Ts87rxrq1+pCz7p2MSYhBnFgsIybEVxJ4ArKgIs2nay9Gftcft1J7JTG5jLm9zzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148296;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=Q2j2Hewbz5B4tIcMBrqz/+slc4kqDstDNy8GHh1rgUs=;
	b=GszGANiaiME7J2BscLDW16xAMvRHCTstOLLoLbjZYeTP2lN/yfDoISgfkn/PNPiuoC2o
	 xlAKzmdSQM4tuJzIFzWEwrtFF4+gJiaEcDaXy+jcK8bHziLMxK+MBWPCqeR4luZuMiIcQ
	 j71X28d8etkJUn9GbRUUIpJWU18zdMcbXHElsT4DVZwcqn470t6o9eP5AQ63oML6KsQIC
	 NKUpMbOYCxQkXQbuL5wibAzfyfguANSZsXMTfY9MgusPAja9JU5MZclZkMxcxgffX65oL
	 a586iUgkQPt9tNNK2v7mL8082t1Broam9/otK48pOA2Hp4Et1sReL+fkQPEBTxlZSgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=DL04AKOo;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1F6606A330
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C1F6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=DL04AKOo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797148290; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=Q2j2Hewbz5B4tIcMBrqz/+slc4kqDstDNy8GHh1rgUs=;
 b=DL04AKOoxzERKMNSF7zywm26sf1S7cr6F9PM/saQB/+WH7EN4pbJwROdc08HIuMX38bma
 tdk3dKWGLwa3wMoPEowG5S3p2EHdnLLIBPuAv1iJEMBqTj9onUR9H+dJFSt7wLu535H29Yz
 dC67Q+dr7PbRkm5cKR4uVsp/d7qQxt3gLzOD7m3FKki3JW+LTVYX0fx1Zz8X2rGmXEzVyDh
 M3PMAqIFyBzmx38WG3w43coTbpi3Dvi4ydqIOnQLpQ+Ch17TMZPtY0OayU+gX9uAk/n5K+t
 9qw2/BlrCxsOshXrNExUKHpAf5XeUSd6FTxQLQZy2QA0865wq0OkTVD/Qf3A==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xceMf-4o5NDgrr47U-mG51;
	Sun, 13 Dec 2026 07:51:25 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH 1/3] HID: hp: Use hdev->id for battery power supply name
Date: Sun, 13 Dec 2026 04:51:13 -0300
Message-ID: <20261213075115.553207-2-sofia@schn.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213075115.553207-1-sofia@schn.dev>
References: <20261213075115.553207-1-sofia@schn.dev>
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
Feedback-ID: 1293540m:1293540aeMqBQq:1293540seezrCX_l_
X-smtpcorp-track: gi8hOoBzpNP7.Qn9i_YZHnaNV.IVGbqw2CmD-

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

