Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578396;
	b=1kh+3JCzOoZBnjrLM+zXuDj+oR6acLf0ZxKt7OE9YATjQqbOMvlD/tmkgIo3JUqDVeXh
	 mIhXsodXRocDuAuSZ5gMSIcCNvEwKR5n7T4bpWDUlPicZDfrbWCRmgULLEDsJ7BEkb2K2
	 YmnMA1PdBAmyWvDI1BWxCoRUIE8vfOvsMz7I759aihvuPD4rvRcJQJe11JSg7xU/Ef7nZ
	 xzuzVrGtaT3q1lCw2q8mmD/Xg+dI7pnQGnzmQK2PqqQ9/LUzS/fGPfUJGKTx/pQvzPkBS
	 MwlVKTQ+pdkZ2TZDBXcYqD4NEbjLewYutP+uuoejAwkOuY130BgQQaEv0AINd5o8c/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qz5droPaRN+chJKqVyobeoTlPh9RHGdcD7Zkr5Dl+e0=;
	b=KiMdYtzTwW1iR4vUXyFzrXMUuP/F2IrgwCBXNm5Un6YJbRj9xujPzLvLMytseqSH3wvQ
	 WJqAEFbTW5jq7/mv8/dP7wT05060TkOVgYp37gbLu5h3Am8Stuqz/W0J3Nj9CHclcd1yc
	 wXbM3BvITsu2UljzBtDJFrmAvEgUMorHZyT1skywEdpGkd2QstkEqZnNCLP5xpJ95tmRm
	 0TTiV8M8+AzSY+e3O9Yflp6LfP/6YG0RMS3zrChLwOSJaLskw6sMzdb4yn2PGuVCIloJv
	 KG11S1byOC+MGt+4cTTcZ2zViJD1OuwqjLivQ3WZsFFUPYEGLWcWDqA1rXOzvwx1HKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nZ+8xF3G;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE32606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE32606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nZ+8xF3G
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso746572a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707; t=1797578395; x=1798183195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qz5droPaRN+chJKqVyobeoTlPh9RHGdcD7Zkr5Dl+e0=;
        b=nZ+8xF3GhJ7ryf98t0wXCDTINbGJW021MNO6Hw8fSyIULL8tauygC40SOZs+UQ+tML
         0zgCbW+GBHUtYDY79USTB9VS9KEUkEfFUNyo2+gfd8bAAHgThaq62gXwhbuliTJRhzVf
         x5dAd8sVP+2QNqcZ0zzgNTE5EsUDtKuZQeA0pFLhAoFqWUcQw8CXwSJkD98/IesUYebJ
         T3aati1r3NGMS5ESALyiso3caBKZUsvfYMMew/6ZwF+uQxtNLQXGOII2GnAxDAUNFv3I
         vhyiDC/ivXsGNCnYyF2qBZuPeKiqTBnAu2YT93nWqFhUVYadgbKd9cENFfrYOh/L2YVo
         ai5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578395; x=1798183195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qz5droPaRN+chJKqVyobeoTlPh9RHGdcD7Zkr5Dl+e0=;
        b=OI7vMfdAb7MMJD6DTLxwXonK5lTyZG56lAvN7TDeskTYKkCqkZx/514So09oN9IxcU
         pEPsPpL/lZTh5s5pJxN2pN3Y8s4MV99LcFJbOlz9JZHJ37NA72dfT+bk+BRyECn2gce/
         s5YroGOccU5UUBdSLEX2qpqP506sy0x1dsKaVe0nMehUfbxzRZAubBXGH0oV4vghDUbx
         z7/lPq8ZwY3qdT5QBuids/VyFfwufjFLp6NqdJ73BqKonR+HW6RB2QBIZF+DckwUPO/M
         CGxPYDR1MgOLXSAWMQAI0cCJOtD402Hjvl3zqeOVhnqHglPxLAStuVVU2iouIODPiaV+
         dc3Q==
X-Gm-Message-State: AB4q+uFmNmoHanqHeGuvHqqqEdcreR3yDflTPPmte6n+f8Ct15x29Jzq
	ZZai3mLkhGp1JFAhTpcfSZRT6W+H0MiaUHH6dcg5xy0hyAAqHqVfoVdjRMMPoaEPn+g=
X-Gm-Gg: AZFdTZfOzA12N8cp0IWkIIAnRLUg90b6eM/1lbpXu5QkJcPKi4Yxxh4Z6xTVjGi3rJ0
	zcfbWkwKBwyoe2KUXUqIM74yFcSkfv2GODc7zSiAuYxUWWmMnJfFW8aXzvWmV6N/ojWNdRPenTu
	1Zdf7K+y/7/0DSqylGuzMbOVUidGlzzVFqQK0njLj3Fbvp/w0MxOjfUnyfVIKuMBiMpbyIOuRIZ
	TJRGnA47PII37ZJY9Qf24Dz9D85icgOGhcx9uZN3hZNicmsCLn9oTrLuw17gH31R3Jmc9fxLXO7
	sWlcaAOmTzn2LlPSWYGesu5MMZA9kBMwyRerZaZoW4FF19IxXi3ydmyJxBeoEj45nF4qXbvjkaS
	IqQrkzpFdYC8cLyWvAqaNzKPk+RE9h6PvwGQVG3rhjFaYRNPKRnFyEEQFcZQnktRZJtTNq0d8il
	TAvolIuIoSwpbAq22fklWCmqTZWKaO3aR3RUgzRjMN6g3NktSuCU0FQcp+jnIYUkpJfa06QxVVM
	oMomWy87S0kWy+UuGpCe+7VNtWUeWH1YCWuANrGkb2s5QPk9VIiN0WAB6rqLKehznsWssFxlbSO
	cllYzQ6ifMci+HEoyxX0xguhijjkOUgmudE8Y9XQut4xHin0omApD+PbcxYXgrg+PFZoFFgiPJW
	EYm0ZwLqj+cFPLui4lCM8/A==
X-Received: by 2002:a17:90b:58ed:b0:3b9:4abb:b3de with SMTP id 98e67ed59e1d1-3b9701a33e4mr3601869a91.42.1797578395159;
        Thu, 17 Dec 2026 23:19:55 -0800 (PST)
Received: from DGP100608209-01.huaqin.com ([103.117.77.121])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db32f32sm1105124a91.2.2026.12.17.23.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:19:54 -0800 (PST)
From: Cai Chen <chencai5@huaqin.corp-partner.google.com>
To: linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <benjamin.tissoires@redhat.com>,
	stable@vger.kernel.org,
	Cai Chen <chencai5@huaqin.corp-partner.google.com>
Subject: [PATCH] HID: core: Initialize hid->inputs in hid_allocate_device()
Date: Fri, 18 Dec 2026 15:19:42 +0800
Message-ID: <20261218071942.3782604-1-chencai5@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.43.0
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

The hid->inputs list head is currently only initialized in
hidinput_connect(), which runs from hid_hw_start().  However, a
transport driver may call the HID driver's ->reset callback before
that: i2c-hid treats a zero-length input report as a completed
(device-initiated) reset and calls hid->driver->reset() from its
interrupt thread at any time.

If such an interrupt arrives while the driver's probe is still running
(i.e. before hid_hw_start()), and the driver's ->reset callback walks
hid->inputs (hid-multitouch does so through mt_release_contacts()), it
dereferences the uninitialized list head and the kernel crashes:

    pc : mt_release_contacts+0x5c/0xe4
    lr : mt_reset+0x30/0x70
    Call trace:
     mt_release_contacts+0x5c/0xe4
     mt_reset+0x30/0x70
     i2c_hid_irq+0x15c/0x210

This is observed on a Chromebook (MT8186 based) whose touchpad
(093A:1806) raises such an interrupt during hid-multitouch probe.

Initialize the list head at allocation time so that it is always valid.
The existing initialization in hidinput_connect() is kept, and is
harmless since the list is still empty at that point.

Fixes: 47a9acc1e720 ("HID: add HID device reset callback")
Cc: stable@vger.kernel.org
Signed-off-by: Cai Chen <chencai5@huaqin.corp-partner.google.com>
---
 drivers/hid/hid-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 7a3bc4fdce4c1..c96568ce743fe 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -2611,6 +2611,7 @@ struct hid_device *hid_allocate_device(void)
 
 	init_waitqueue_head(&hdev->debug_wait);
 	INIT_LIST_HEAD(&hdev->debug_list);
+	INIT_LIST_HEAD(&hdev->inputs);
 	spin_lock_init(&hdev->debug_list_lock);
 	sema_init(&hdev->driver_input_lock, 1);
 	mutex_init(&hdev->ll_open_lock);
-- 
2.43.0

