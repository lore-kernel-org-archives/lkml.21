Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471075;
	b=DrDr7bnbK0jTTsIHKdwgknAHZTOiPW8F01ypgKfb6kjRKCP+CffGQdaEAPn309r8m6i2
	 R87rKbe3371ZWg0vUbOfM83OsDw1MqKh3V2VyFqhBqgg3XL5kxcvLc+1XkJsZQDZvEtSr
	 ZmnGSUgagdyO2RlqjqTMjlWwxj/dH37s8sIdRuAIO/63y/xN4pcKqNp0+wersXmhsXIpY
	 IwtC8VuslPxAu8jb8rjoVbGsn47PCmp9wLMjvaQZn5TFZPUN7GEE970cUWukfXQbuRy8v
	 CtN2OkYEJ0636ET8pAZqV0UJZGVaM3mhBf4Uzyd2u88sX2uCvbfzncfIw357uD2ayZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PONLXbGBcKg+AM9ESEhp4KuLjutfATJor9ETdbf8xeI=;
	b=APZixJHxAdErajkj9Pq72n8fIUpjvb4lF5da9Jslwu8eGliMxjbg+tUoAprhJ7mIT4S2
	 HuKqBPKWHmQbbu9voO/3sQS/MsojujnarmNySP7upg7rfG0qCfutNiQkDEoP/QBKXXLbv
	 rbG5pOSVy4MriCIDVb9DSFE3/IUMlWBuLxFnbBempyYG2ZwhV6VpeOQibvAL4oYkJ2S54
	 E0tzqyjpA27ToStb28bDS2hpZxpx3zF/N/+lbGduxF3H6X/VtkrElmIXwOBKv6dvykfqG
	 iobBajER14VJzpQAQaxWBTmaog79n1NFZMIC/5jfqthoZIjFDcr0WTUo23rT9VJ/5NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6huQ5Wt;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A30606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 11:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A30606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6huQ5Wt
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4049913eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 03:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796471074; x=1797075874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PONLXbGBcKg+AM9ESEhp4KuLjutfATJor9ETdbf8xeI=;
        b=l6huQ5WtBrdn2ym6tu8tmvoReNSC6RPJjhFYVkhWu2RxCgxusQUeGsA05DkBk6edpK
         aHwclO1k5DixYMC5UahmCEGAabFx4vl15CmjAwnfW+fvXKHGCvVQ73+74Pvn6i4A3TNb
         bHLFUyHtp0NDlE/Og3ERaK/K+Q+I0Zl1JZSGqLKuZP9FglFntipBbcsQFBJqS7KHKNNX
         iQ4KGN5LiPWrPDWcp4C8MgobEkP1dUOVhiQE3nG/z2JnrGqmuOGcuwssv0UUpngSLlB1
         zKaRGCkl6uPMs7llB7dILT4DUvKutg+2L3tvvVbbGpNcNHIXUMTOUl1IsAYzh27EPbO7
         9nCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796471074; x=1797075874;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PONLXbGBcKg+AM9ESEhp4KuLjutfATJor9ETdbf8xeI=;
        b=I2vM7K1vmnQf28P2jocXGFl3Q3dJ7tt5jcK6mkZMOndW3rl6sYDHghxjJhhe6ngr6L
         EGhezD3PpdSx7VCoRv17OCHBQd4tRincW1mQ1SbD8yc0e8llyEjV37n8cIT/4m+PAm5z
         3YxN/ucEpFZ5VqNA0mhML7sWX9HjfAqdXDFQSjnpemMqkCcn5PaDdLeSCnigSbk6Te7X
         XqAOBw4JggzgINH0GPOHI858D71X0gSCJ7ceSc1DnuHhpJ9SHebTZaqQ2kwsBgbciupu
         PXv7C3G8sOr7X1oU4LGTRpL/jlu3YDCnM3uA9LxWvrT2xto7R5g9PO4Cb1LwVvjQ/tJ0
         h44g==
X-Forwarded-Encrypted: i=1; AL+hErFYAo20FVYFXRMZw5pDrfYSDrtl1Sq8oKWF/ygzs6ZWWoE5OZOnfNn9/ngEds4WGxarYa9MTSsncfrV7fI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6WgXYWAvllm+1EfRX+2nePmARXqQsqMkw0DvpBMa5rAUIA3tj
	f86OK/m/gCsyH2dU0/ovKsF0UWC9ZXcH7RxUQ8zplALx47QomzHYAhwR
X-Gm-Gg: AZFdTZdz8yl3NaoFsZZAh7rqgU5nbW1uEfmZ4s2eb5S68N94RZWucmSssmhUKtVu6TB
	aKrhCTV9Tp7S7mnXUX9Yrm2wN+5vQU4I42CjGkPtnvis922EjnD3whyxKVSnS2k86TYf+C/mGBR
	nhv6Me5smPocpuH+7B396Tfu1qe+n6jOB1m8NlmRMMKyfRACY/5vuVJFnJB45NCq9WtrCIxYgcX
	aydyHxhnLAgpnvCNBY/9cdxmQXAnjY6QcJG/V6HxtDov/YISpYMSZvrhLfkXzsRbjujFRizS0ij
	BEXHiy+85zCB4VuhO2WE2q4fzjFIOImE8ZORH+kqd30lYy1L4doR7gc4SII/edKsQOoR1Fy6r1G
	IXb8m6razsUmO4SZN4tIUK0uUzUgml1J1D/ekeBhnmemHtbws4Wfm8cxhmgLmpWbkYJGKvBQv7p
	zU9TioN9rTdm68TXDjITbHxniiGNGF3Et1tK2yGYrZxw0GKRAQl8Hf/7kz4b5zNSMqAOhyDvSKE
	sWOq6dT0MTrnWIBp2+H9KAEpcejx1w6HyqVGwCS14QipRi5ZWTrd31IbgFKIrG1wdm33/Ttrzcq
	VLoK/xEBBWk2gCOj0TRmLJ6aDOeGmT/cC8wMfAcXarA9OtCEfPN7VwbBdQMeN9RF/Gz5PBlQ
X-Received: by 2002:a05:7300:c019:10b0:381:1eb7:938e with SMTP id 5a478bee46e88-38751fc9377mr5380630eec.4.1796471073857;
        Sat, 05 Dec 2026 03:44:33 -0800 (PST)
Received: from localhost.localdomain ([103.178.204.68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm18954321eec.23.2026.12.05.03.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:44:33 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: Fix PCI connectivity check for parent buses
Date: Sat,  5 Dec 2026 11:43:49 +0000
Message-ID: <20261205114349.4074-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The connectivity_check() function checks whether the i915 GPU and
HD-audio controller are connected through the same PCI bus.

When checking their parent buses, both parent pointers can be NULL
if the devices are on different PCI root buses.

The current code compares these pointers before checking for NULL.
Since two NULL pointers are equal, the function incorrectly reports
that the devices are connected.

Move the NULL check before the parent bus comparison to prevent
this false positive.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/core/i915.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/hda/core/i915.c b/sound/hda/core/i915.c
index 6c068b135b7d..1eed61ce65df 100644
--- a/sound/hda/core/i915.c
+++ b/sound/hda/core/i915.c
@@ -85,12 +85,12 @@ static bool connectivity_check(struct pci_dev *i915, struct pci_dev *hdac)
 	bus_b = bus_b->parent;
 
 	/* connected via parent bus (may be NULL!) */
-	if (bus_a == bus_b)
-		return true;
-
 	if (!bus_a || !bus_b)
 		return false;
 
+	if (bus_a == bus_b)
+		return true;
+
 	/*
 	 * on i915 discrete GPUs with embedded HDA audio, the two
 	 * devices are connected via 2nd level PCI bridge
-- 
2.55.0

