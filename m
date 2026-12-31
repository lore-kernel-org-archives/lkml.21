Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706505;
	b=X+Y7tEsY6eI59EjmqkjD6FikfQW6oQ/rkuqzjXPbHF5a/+6tb9iuxxuQTbRSZw6fn92G
	 KcMveqNV0dGF3QzLNMjDTsZKQjJk/bw+0obqwCSLKRKPMnZLJBUN7749dzsgh5a+AQr3T
	 70xahyAM6KL9UJ+1wNValNRVODgJWXRPcTXV6PcM+obxeXljINQs5sfl6V94z5PR+XQay
	 +dW65DrFJB6Wze5zJ15om18JpssjKGpfY9hTButXmTIzXd/KUfJYyL5HUB6VtfMxx+God
	 icZly0+2IIbwd/zC1BToY3ZpxSB7fm2iVWeu5sGFLHR42tPQntG18dzDfcHKaVOo5VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yimGIgbw9tBJEeusKDXEI/AVe89AKWVSLscEGAna7zo=;
	b=fPsVhu2HKVmqBqlw0Tejn47zsb9gBpn9OMEFcG14kyqpXnu2qql74P/3Fra/Vbkh0YK6
	 hYsiCGifzoZxyePz10EsnWe0gdQZyJMTzvX8o5ULTU8WbPgHKXAMJqjJyoBjTpEQFbz7/
	 8ndUkxC6pdFhgaEB/+nmhOP3jO7y3zqXLr6IjeYPgsxK6T3hv3SZruJNrREdBffhUiKjf
	 Or8dDC8QYV68gHcT8rsemnmEnQb1okOSgNoB5CE94nyDqwWIqNiqb/gN1HbhNqzyc5PvX
	 Yls0xVqqXkpdcO5vAxZJezudfWVLEtO23IccYMDUCfx0UCw2ojVVBz28JukD3HsP30A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGt+EBEX;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA89606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGt+EBEX
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab8092b33so11935495eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706504; x=1799311304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yimGIgbw9tBJEeusKDXEI/AVe89AKWVSLscEGAna7zo=;
        b=YGt+EBEXcpeAEKk7CGyqPizCH6MDxCb5ZAdrFQclnw16BwqjCY5qFsKlReJiRcnPtV
         9y9AlKx5m4eHGl+xspv1mhT9zoO0KcKiNhlx0pl2aQfuoHovPIFuCX0C7BKjj2IBvSph
         TE5Y+sTlRHJgwadza6dVwZgh2V55gO8yLdQM15V7CL+xyv/hPkRgCY7zHK4Xn2lH7YwQ
         whNUOcR3TdhUkcsL/2NlMfkUL8BAyuyDks/zppwDEVsfK/EIukvTqRMWiT8db02f3qwF
         MiM/tXmjSOAfYZgJwKdYT1npFicMhmQvUU7lUEPt/nC4t6DfTrnCyYr8RwcUOfBpTK8O
         8lNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706504; x=1799311304;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yimGIgbw9tBJEeusKDXEI/AVe89AKWVSLscEGAna7zo=;
        b=d8m6AnVKmv0WMtfImPgleDdXtvQ94EGjli5MMqrKxPYMDsn2RzyebtXI6EbHD5vltZ
         OZJnG232lP3oUSv+iFPl3Z+HhmfsXLrDzlC++EZ1PHYdlwhTMXYyv5SHysS12BTZVtov
         LqR7Fo8Ze+sX3EDzgfSI90zDZCSITabS6B/NQ+zV7CPk72yBhvmAT9Q5prGDEZNNWotL
         Fr/dv2hlQ5KUvi5fyY/impWKr+8mweRMFp1qMohHXoWnAAEMnjtSm26BR9RQBMDEcjx3
         MSUSxQqKaMEvb6ASkjbO1VBBnPHg9lrvl9AOL97WuDh0Fy/C2QMim97PP6GLoiS4OTgq
         aPeA==
X-Forwarded-Encrypted: i=1; AL+hErGaimJ5+xTyEGQfnwm0jqbMJfo6aXF+tYUnDGkhcYe8rQEfKLZvpW45OgA+8R9SX+lWv9azQWPrsQrMRoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uExdOLCw77GJVR9W+s8OiBesKJP1T7n+f1m9XPfqDkj/yl7DO++
	YnV4rIMPy5EhPlVn8pXNV1q0kWXyVAHMgJkY30eFxRl35HgzwXKoKz2zhmk95Q==
X-Gm-Gg: AZFdTZeUMHlATaxTtuLj3DOkFMzBB+FyiFDsRy7hMFvC9JNjsejP1pwstlAms/yYaO1
	waHc8UiU70qZFmoyg1R9TIkkQepeTkk/7wCoRSplWHp9+CnbEHPux4qls7+/kVj6he65yv9Msuo
	E/cvohmLDNRGAh/daEb9v8f3rJTPZLkE42f5uA5vfieEDb+8uqrUt26lAAbBbAaTXJUgJda4M1w
	NSlX440u2bffMQor2APJ2cdRo0jk4RNBduMGV81fHNRYMG1g2zm9kzT51podUtrWQR2CEfcWEDA
	wcYLnpRNQjVcd3KfYfnFYtBAkQcgRlCRA132HYnBw0gYoxK22U2CpkBSgIJidyAlfcdv19h4Fz5
	yDxndTFFDRsVkKq47qbHJsgu3Yfm2LEnHVFGMJ3cZFRUJFy6mu5lm0vUfM0L0uop/vg1B6QH23s
	hvzgZwp2G0hVLi+sXtdY38HqlE2cn0aWqXZFqXA02Nvq2Ef5Il2XdHRqkHZNNlhlT4n+8m+peku
	o/999iqTOHVbhRCiuZBrrTfLuoHH5asEzRAFkKE7E5egwko/rZM4B4fS/2q9fbJtdn7DIRPg/4t
	MInV3YZdxa9FzdShjkhpQX7gmIskVdeDDQ1t/Ysd6Ip1AA==
X-Received: by 2002:a05:7300:1158:10b0:38d:2282:5d9b with SMTP id 5a478bee46e88-38d22825e5bmr21757112eec.20.1798706504352;
        Thu, 31 Dec 2026 00:41:44 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm76270874eec.29.2026.12.31.00.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:41:44 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] scsi: mvumi: Fix hard-IRQ OOM loop and event work teardown UAF
Date: Thu, 31 Dec 2026 15:41:36 +0700
Message-Id: <20261231084138.633091-1-congnt264@gmail.com>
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

Two fixes for event handling in the Marvell UMI (mvumi) SCSI driver:

- Patch 1 clears DRBL_EVENT_NOTIFY unconditionally before allocating
  mu_ev in mvumi_launch_events(), preventing an infinite loop in
  hard-IRQ context if GFP_ATOMIC allocation fails.
- Patch 2 moves mvumi_scan_events() onto a per-HBA workqueue and drains
  it in mvumi_detach_one() and probe error paths before freeing firmware
  resources and the Scsi_Host.

Both patches were found by code inspection and compile-tested with W=1
against scsi/for-next.

Cong Nguyen (2):
  scsi: mvumi: Clear DRBL_EVENT_NOTIFY before allocation to avoid IRQ
    loop
  scsi: mvumi: Drain event works before freeing HBA on detach

 drivers/scsi/mvumi.c | 16 +++++++++++++---
 drivers/scsi/mvumi.h |  1 +
 2 files changed, 14 insertions(+), 3 deletions(-)

-- 
2.25.1

