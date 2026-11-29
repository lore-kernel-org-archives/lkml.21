Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962668;
	b=k6/Qgm1Wzo4k77D8a9WMSKDjBctRD4hzHVWa/0oBEzLCH4Xp+PPZY3xLOtc2TVrQ1t+r
	 2DHljnbNV+UtBEuNuTT2h7o6Su8hWCWCk3WkDBBT7npa8yP0hY7YxrSQgO89xzotZZY2r
	 wADcP1SBC7ZusvqLJmhVVuxhHHLVUiLB++AWd4GwzAXVjoKImH+komNuahxEV49vllAWX
	 I6mx6jHsvBGxndjqnlGGzyR7v3hECLLfHSFmAqOH0XSctKTBDj8PmR88x5UoFixXqg7Lm
	 4ZtDoCoKksKosv5bS+rMZds1ZaQPf3WbN7nvNcf1t1wnIaECzbff1hB3Ht5dZjKgbxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=aeET0vEm3v28kwkVD87T4k6f9kuB/JFtGq606KK8QdY=;
	b=ZVK0iscs+1Cl/ZfpQoOC4tLfX+RpCl8cUgEbztrhiNgvfuiiWA31/n42HV23q4SIPCYX
	 28OXu467ffiE+AdOHhc27YJd32JWK1UYXNGNVVOmmgZ224mvxZywaRaL2Uv1xTkW2edO/
	 +XFm7LmE+ue4y+ag42qlW0cAZZ83rfcaULLBKaqY/RO7ibBhjnNlwmriIjtXdXtz1zOGR
	 TBZlptY5OZGBvKGw3MGVO9nM6oHvPsIMq8/hry7C9xMNkhTiuq52Eij9sBq998/wom8nz
	 fIzw+WqxnXCtPDsJvPzR0pExYbt8Kt8zKLX4ZNq5Th3d6HpWExayk+Wxgp98VvFVZWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5MQvhxi;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1EE606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D1EE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5MQvhxi
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921367ef6b3so69155226d6.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795962667; x=1796567467; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aeET0vEm3v28kwkVD87T4k6f9kuB/JFtGq606KK8QdY=;
        b=S5MQvhxifajPlTvW9Gi4l85N+SVh3uXeyxZFBIBiVVXLI51YhX1JG9CIFXzhir9U+T
         bBfMtJfv2zNwrSIvaotDMdsF9e3W+byyaex2Yab/F0TpMib5IIXTuq5BdAiBIytE2QKb
         uGqqNkiPU3Q+YKP1558iQdp6ydVgL9vOYFd+40PoVl0FtYqYtMPVimul9OX3gQIEfxpy
         hhUFYAXxP/rKereJTLqRvy6DUmuq23KCPzDHz+SVh7VkxEA9A4lEugQHWkMB1nJ8oID6
         Tl7cfh/E0phf+TcPMIDfeSnmJn2ldrmYfEyvOY7ThqSx5el3K9xR21B+ljtUQzgl1K7x
         VLYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795962667; x=1796567467;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aeET0vEm3v28kwkVD87T4k6f9kuB/JFtGq606KK8QdY=;
        b=1DJzvd/LoX2+L/+3gdJ4Csn9HSQvwPmcemnyD2LF/NbJqxjvOoG4GjLleqHCrPrMOD
         xWecZWsqNBgSRh3RFjYqQ9W5xNqMsVjwMdisg93xLnxUSUmPA/k04noXG4WuSg05bWH+
         wawi3SvPUIYfNV/OBEXROcILBpCpR5juUsAodIHS+44e6VpSkRllkejd5iGSyIiSfNAq
         eqnVloDCask3reeiaBpPh9jDtsKte76U7e5dWiTh6KCL7iHXxkhlEBksDtLOIG/r/N8+
         Ba6kJJmFm6H7DY/nmFRukbk8mmB7/KdZ81S2q4aKUiWD/LZq7gXnaIFEVCNacPU7BKbw
         rYuA==
X-Gm-Message-State: APuU4Z/jLG2EglCv/kpo/Hs6YmaBUJxj7C+WsaL8QGN5epz/D4xyso1x
	bsR0c2e7Q+hERTd/S+U7AQsnGHp3IZ082ELfshaWGHQuW/o3A6kcQc12
X-Gm-Gg: AZFdTZd1VZeulx4amspbC1x2wotI6dBPsT2Akb+kr9pU3s7Ofeg9OujdCo2F7bKyVIU
	7gvopx17mVLBPRBFWtm6r4MDgRYEbrhL0wPnooF5x2lOJ8V+VlrqNiHHmvfdImAixDAdMWQR7Do
	2OPtVtjUMUUzuEV9S+Ici4Qmea4Rn1Lb4t2MseC2M/oH8s45ZCcUmJr7/aU+AnfunnueFiIpPfT
	30Ix6/Vaoz5PTsol3Y8SmLN9de2jk1Z2qKfL/Hffl7maPypVEPWISjRlVco0kZikaZe07IPihxb
	l/WNNn5AetAZzCLddDPqBdKlQ2PmbSQuix2I6UyLy9qoAqkAKG1NjPTsKFBB5lJEChoEYw7yc95
	ljdPpAbMUkYeHUqp8ac5FsCKbH+8Mvv/AAI7wpqIKvMbuXe+qCcslKxCXRk9hFyjb3Cbw4JdO9j
	lM5TjMZBofcGQHcPUGxitoUtsKbYChGVd9rOleB0CEpyJgB0fZR6O9mgExT64OTBniXug4Qumud
	kx5HgjtcdNIdn+VqvamFSTh9C9aJnW5sutk+tX9Cm1mpGBDg+Xlx/FH6ImoMSIDlFOcBGbvO2Iy
	HBnbfy1RcnaSi+pV
X-Received: by 2002:a05:6214:861f:b0:91e:7aca:9344 with SMTP id 6a1803df08f44-92134a78f39mr561458426d6.17.1795962666941;
        Sun, 29 Nov 2026 06:31:06 -0800 (PST)
Received: from [192.168.56.1] (104.244.89.145.16clouds.com. [104.244.89.145])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217efd0637sm114520386d6.42.2026.11.29.06.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:31:06 -0800 (PST)
Message-ID: <6b0c372a.1800fd7e.25977e.57fb@mx.google.com>
Date: Sun, 29 Nov 2026 06:31:06 -0800 (PST)
From: zhengzongmin <zhengzongmin8@gmail.com>
To: linux-usb@vger.kernel.org, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] USB: hso: fix skb leak on device close and teardown
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: zhengzongmin <zhengzongmin8@gmail.com>
Date: Sun, 29 Nov 2026 18:59:36 +0800
Subject: [PATCH] USB: hso: fix skb leak on device close and teardown

hso_net_start_xmit() stashes an outgoing skb in odev->skb_tx_buf when
hso_get_activity() returns -EAGAIN. Neither hso_net_close() nor
hso_free_net_device() frees that skb, so when the device is brought
down or disconnected before it resumes, the skb and its head buffer
are permanently leaked. syzbot hit this with an IPv6 Router
Solicitation packet allocated by ndisc_send_rs().

Free the stashed skb in both paths. dev_kfree_skb() is NULL-safe, so
no extra check is needed, and clear the pointer afterwards.

Reported-by: syzbot+bf62ca9997f43d2fa521@syzkaller.appspotmail.com
Signed-off-by: zhengzongmin <zhengzongmin8@gmail.com>
---
 drivers/net/usb/hso.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/usb/hso.c b/drivers/net/usb/hso.c
index 71caa37..2f46d51 100644
--- a/drivers/net/usb/hso.c
+++ b/drivers/net/usb/hso.c
@@ -726,6 +726,11 @@ static int hso_net_close()
 	/* no longer running */
 	clear_bit(HSO_NET_RUNNING, &odev->flags);
 
+	/* Release a packet stashed by hso_net_start_xmit() when the device
+	 * was busy. Otherwise it leaks when the device is brought down. */
+	dev_kfree_skb(odev->skb_tx_buf);
+	odev->skb_tx_buf = NULL;
+
 	hso_stop_net_device(odev->parent);
 
 	/* done */
@@ -2357,6 +2362,11 @@ static void hso_free_net_device()
 	if (hso_net->net)
 		unregister_netdev(hso_net->net);
 
+	/* A stashed skb may survive hso_net_close() if the device was never
+	 * brought up; make sure it is freed on the teardown path too. */
+	dev_kfree_skb(hso_net->skb_tx_buf);
+	hso_net->skb_tx_buf = NULL;
+
 	/* start freeing */
 	for (i = 0; i < MUX_BULK_RX_BUF_COUNT; i++) {
 		usb_free_urb(hso_net->mux_bulk_rx_urb_pool[i]);
-- 
2.55.0.windows.3
