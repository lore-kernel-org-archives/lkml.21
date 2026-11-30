Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998788;
	b=IGIxxPAxX4dydGGxFEfixJ9YnGkJBeCx7PQLer+q6Br13qPixnerKo4sbEu4W7cUO6vE
	 w/8bG8hbbM6eC61LuR1svJ2jODdgn5T1CqJFbQlPJ517ImB1KdQJ/iKMjkcaPDY7bfAn0
	 O1GqtxGv42TvvV4KxqQXnpnAIg9B8dfb98UhgAtXA8J1NxrYnSLUynXPZT7kW9iOslg0y
	 9W8nbL3SP/nZIn0jMrq/zYFAYQPq9vW24y5gMeeyXeU05Q82jalxr+N1kF9WDzWcYPe/Q
	 3pRSbtoXAwEHSWzD6kCeXwev9N1P0ECDv4irg90JC7w1UQicVXKQOV6JKFtSxCKqD5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=34tU6HrMJek3yd07dTVyy3fYYHk17RtxRCj9NQDeJFw=;
	b=Mf9sX4VA1M1Wu+/k+7oWY4d3KH364pXdnIf/7hqrez7s9NYHWGpsp4AJ7de5Z2maEUy1
	 ImoxYRLi1Lj6WKgcWOURYRHHdv1xtWDOdvgH7orKObzGpJZL3J1zL9IsKYzNFe3oP4LEt
	 0IflxABp7zARetX9F3nYsUZoLxGzF2+zPRTwIVLdrVPqTPidgjX5foO9hRVtJDDIWcHNb
	 4SkE4dfyhGXq1j5lBUnVbbrAPDw0iFrZO2Icn7LqtHVpp6yLtgSd2ggObhOrgtZfpK6nZ
	 d1wqhJ1VIgPC2/uJwhJMtfKj4IKGpSBvh9ClJIwfmGuDOI2WS600lm9cjXkKGGhXRTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngLj0V1R;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09E7606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D09E7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngLj0V1R
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-57e468d51b1so2322850b6e.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795998787; x=1796603587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=34tU6HrMJek3yd07dTVyy3fYYHk17RtxRCj9NQDeJFw=;
        b=ngLj0V1RoH847lw+7wJ35Fytgs149HlYoYP4yW30Mexwzm/g5iDwdDKFzfkpLqa18W
         yW/DAZCc6c/Fe2rUSwOn4VNnmD4jZs1xwbWvx6vYSsCPRx9Rpm836oDXCztK2xDbGssp
         WDw+P7GFGK9YS1IW8c4PQx1izjeU70tmdGyLwOBrCK6Za2lH0QYjwXX7zgFKIFKueCj+
         nvOGIeKbb9kh1MCLAAi3Yr09xNp8h2sriXnbk/ZZf+AG2tfRiPcReUgevcIMC9aKXW7j
         57P4pTYvy/vR2Ynktsj30+0zaui6Ng9zAhhNzN/3cTHvjuPXjOWw75cGJsyzEwWjJeRO
         K04g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998787; x=1796603587;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=34tU6HrMJek3yd07dTVyy3fYYHk17RtxRCj9NQDeJFw=;
        b=RGSsPX/E22QtZhr9UUwGAsnFIZvEtFOIU0/8ntVKVdwiX8qlq0W6Mwu0XiO4pNEdoq
         fRx6ZKjJWsyATveRmZ5mT/nzXDOXKfMnjDWk9Mi9/oDIlKDVrMfFJ1+6dWzq2Vj6TFGo
         Pw3Z9KWkcq6bjHBmzs93GTNGigHf/ZU0o/hpyEtzG/Ed997yEzUcpGSnNDnSCbzSvwik
         fUcUlvz+oHQkPYTNfYrTRmvKcns0loEB9KmtCcRQrtEmvhCQQZpbJsL0RfnMkSLh+gug
         7SlXwlOTWQiHWkl8YWi8GS7PIo+FaOqvGeXTYeKHgyScdooNw/8qUDjZFxAQQqO/VTs7
         Tp2w==
X-Forwarded-Encrypted: i=1; AL+hErHk9miwdSZCN27nsJcPml/Kee+gSsTJ4Pj0Inx7bQqIm+VPUx/WJ3NTr9gOHn4j/bYkolOqQuPnCC6i9Ws=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FXudpgoqhy8Kjal5/G+dBWGXq/kDDTqljHqI6YxW51W/ebXtm
	l3LoD3L3qllQcGEUedEfFvRtxSuA9s7lbM0m6VXUmIR7fhHrbM2+UMk3
X-Gm-Gg: AZFdTZe1LVhk+mhXeOquJiQcs9GE/C2eIOxaf2BG+wUzgwmfMg7nr6d+g/fALv+P+fH
	vfRkpgyLHlyLew3qA8TKwkRw3gfiEj4B/9uT9sdRGTwDXfQfLSp5B+2+he76KY6r2hKKlCBZ0kr
	SW6YPNREdp6sk5u/CIJ4uHmfCr84MBVZomfG3xZ4dSSFgJxnc/0LJyhoIo+s8ksUw5PxCNt2b91
	zSybArD1VP8bnbTMmoeBVs94JOJdXx9WTUtNSJIKt3fgg+ePFYDtw6RwZvVAw3Y5/HuK3muPq/z
	8o+6AYIunKgNEg0cUE+4DmS9sMMEBzYMC+XrVaZGyJulkEpERSV18GT2XmhyUaVaxyX3UwcGL9B
	OvajrBO8Zn2otsFqN7p1npHNxr/AMBBu/m7Kuj5NeRh5el+x9mUHIJz5fzayrx2Q3roMIApCNCs
	ex5qjbEq4fMvFzWd3RAz8BY6z7yUSyeHr3p+vjx5CJkjZoxEV2XGVN2mBL4W7ZSdjDrSHgJdbyX
	tvvWoV+L4L647QOODQYwSplUKtWs8F/1dmmcTW+OfC0M7cABP8OvLTSQogk9/6FFrwpi71lSgFD
	Ndsld4ASQPxrmC3QfL2jZ8ZWf/vuQrheMaeCZwzWBnqPsz0NjBNnp4bK9HAeh2B2r/euBiaW68S
	ArcoyWTMx00CbpOiYMNB6WUP81Q2atESj0Y1+YKPjmP8tWzrViMS5Ehy+nN/+OzrUIOg=
X-Received: by 2002:a05:6808:c3eb:b0:4b9:e5fa:8a17 with SMTP id 5614622812f47-57a0a913526mr30631410b6e.28.1795998786674;
        Sun, 29 Nov 2026 16:33:06 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a2eb50d63sm23932048b6e.0.2026.11.29.16.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:33:05 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Kiran K <kiran.k@intel.com>,
	Ajaykv <ajay.k.v@intel.com>,
	Tedd Ho-Jeong An <tedd.an@intel.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] Bluetooth: btintel_pcie: Clear bus master before freeing DMA buffers
Date: Mon, 30 Nov 2026 00:32:52 +0000
Message-ID: <20261130003300.1166041-2-oss.patchbox@gmail.com>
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

btintel_pcie_remove() and the probe error path free the RX/TX buffers
and the DMA pool before calling pci_clear_master(). The result of
btintel_pcie_reset_bt() is ignored there, so a controller that failed
to reset can still write to the freed buffers. Clear bus master before
freeing them.

Fixes: c2b636b3f788 ("Bluetooth: btintel_pcie: Add support for PCIe transport")
Fixes: 8bb9a261e856 ("Bluetooth: btintel_pcie: Add initial YoYo debug support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
I used an LLM to help write this patch and its changelog.

Compile-tested only: QEMU has no Intel Bluetooth PCIe controller, and
KASAN cannot see writes made by the device. Based on bluetooth-next,
where the probe error path frees the buffers since 8bb9a261e856.

 drivers/bluetooth/btintel_pcie.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 3b2c8bbb36e9..ceba0fbc5405 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -4972,14 +4972,14 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	if (pcie_configured)
 		btintel_pcie_probe_cleanup(data);
 
+	pci_clear_master(pdev);
+
 	if (data->pcie_alloc_init)
 		btintel_pcie_free(data);
 
 	destroy_workqueue(data->dump_workqueue);
 	destroy_workqueue(data->workqueue);
 
-	pci_clear_master(pdev);
-
 	pci_set_drvdata(pdev, NULL);
 
 	return err;
@@ -5043,10 +5043,10 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 	destroy_workqueue(data->dump_workqueue);
 	destroy_workqueue(data->workqueue);
 
-	btintel_pcie_free(data);
-
 	pci_clear_master(pdev);
 
+	btintel_pcie_free(data);
+
 	pci_set_drvdata(pdev, NULL);
 }
 

base-commit: f57f78086ab54f3b3122fbaeba2c842ba7bb6d00
-- 
2.56.1

