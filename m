Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044220;
	b=s3LRE1npQQesoxaFjSpNCLHnYKWo/ChWkooedl8tMUCFVlufx2Wz5snsbBwGGqqpNXGX
	 dmt+gX90u1BUKbYc5m22taKnMAMmUTS+G4F3RvbA7bc+cN3KRgjIp+fyI27nCbISh5WT8
	 +DzeOARP6kUkee8ZZqvoGzXgN5Dm4W3ofkcq+QY+54Y6OQmJksPUhv72ztuMnogVhshlY
	 PSndxXLnPYGov1bDJqV2pMgki+Bx/b+Xd3H3xRt0D6y5dMGnSA8JpqjcE8/nUwxkkJvAy
	 bIa/IkaY9bquD8zPKArzaxp6zsgforCTZXYKQR9aX5ztvfosFF9sqONJldATlv5IadA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PgJI4hzzrii7fRnnLf/gChO3TzQd3BifDUR/ENXnkeU=;
	b=dZwF5iy1zRfX5eeuEA7ZPRKWj7dFgb0rUan0Hf5hwMRGxHiILYm9K2CI1qLNh1vg3jsH
	 LNqs27nqOhGOZjm3LQmPBCn/DsdtChjTdEF0z7hj+LVry4rvEknY8RoX/Ih4wi/vnmQAt
	 R8ns2QVI1GwlkYVLTMOPkkiru1IEpUzj82mtuABnRv85S2H6JoDcwuSCchtJy+apDtPkc
	 eIgOek7b4VKkjH956McjH6qrpjypfc7iuVG0YX59ACTpU60oI+xYLE5AgTTESici1Yzbk
	 KfGi1GY2t65tp/ER7OJKqRhXKNO/gM3cXNm4ss1SnQngNe5Jr8bRDbBDjb3YxizEnDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1bqdFqA;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47383606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47383606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1bqdFqA
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b3b4944a0eso7561835c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044219; x=1796649019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PgJI4hzzrii7fRnnLf/gChO3TzQd3BifDUR/ENXnkeU=;
        b=B1bqdFqASML6oxJ62nX/F+8DBG9eIb8gAIUQFKF1o2g45PGwZ8Z6oPsYkA+ha9mgtf
         F5wvwefG3FAL/ozzppIxte1LPOpOGrT/vVrCybVqBcAg+nHGXA8R2r4aK2RyV0C1D3JZ
         83lL36G1e6ul8BtcJ2uhsALDa6QlOzDonvSFJbT+RNLS94aTztYjZWtbBDCMgRRcskJ+
         2Y918YZzjqfNTnBGSE8X149TuQPRPcaCKsTBJ9ECUpqWOGPpFPfyVtAxBwpUVYzDXV3g
         NQDYZpJcBqrgEZh6RqrVJgGgWCct4IiWCjk6fxqpbNfQPAH9HoPdYL86fT4UmxeIcMu4
         ZenQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044219; x=1796649019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PgJI4hzzrii7fRnnLf/gChO3TzQd3BifDUR/ENXnkeU=;
        b=yuxgcLlqGsg++eMUlV8VfubwG7tjXXCQcv2N2YDpOj0atpCt0nN7cWcKvxNMO1vkLR
         DFkLUzpVQEa0LpknLHJNPZ5KlHXQE07rZz3HLt4hv0wuitE8HEAyyCnK6iSE7iiB7uGh
         Ro0bKet8svAj5D0TIt3AXtPW1Y1A/vaY9589I4RmKn1SKISTeZDgTYogqaYrly6cAR/O
         eniQhD05brGYbWKks6aohCXdPQPCIIkQvi4Lzd+FRGRQDiciIjzQK2LTgJ1FapgrrcXi
         94jmAW+hxBC+ZoBTpDhY606AsF8xDggspYBgnvPzS9/VC8U0NRzguyWAVUn7tHT+zrEp
         OdzQ==
X-Forwarded-Encrypted: i=1; AL+hErEDNO486DkzMThNtuAByG7ad26AbR+jjO95Z2HtFH59IZVcYgAiz8T1OTGknrDG2T84Fct9iB8X4iH8hQ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6junO/WKHbkXBOTZk8MuegMt7XjWJrZKFYC2FUr1vwe50Tr/D
	mTo3hBMMOtZskKK6au8Vo934Z6gdQD3Ln1HxuP706zTYHz+mirPq8Uje
X-Gm-Gg: AZFdTZcyNEQLrdLVqvfDNKI4LnUUxsSWIB+NWeeR+xfWKZn3rNueiOxQUC7kg02eovr
	pYuNZXRSyg0B6hitayk//eWCc2H1xseOGMBFGeyv7K8TjUAPhVv4/SeaSAWOe/azrwGre1kOg4O
	Cz/KmYHxsHXJw3hbJDKZZcWKaVWWkl/w6Jc+kT32tNOqony0G3WsclHSHXy2mD1KSj2goCD3Ppx
	AOPElyPrkRstbmLLpom36e0rIO2nnUDNH3gg0KE4xmG0uqsi/Zj8jsgZN9t/1WMvXpmMHRSnHQ/
	dpbWdQGww0HowdPMbUQS4ri8AgBBXXNHVn/9XlhXkad8Y6aU3AhcWXyeDhpGzczl7a8UrqvRIEk
	Ns5OAViSGBnHdbLpMfq72fU98HSOEutnxkVHkWsNkpn8OGTnymEvneZSwvHpCkaJo99v2L/ZSj+
	KsMzn7m34l/6k3wiPVmC5aUDdK1JHDPfr5pgHiOaU3meULTT5FhUM4mQGpZpnzVgeJrqqzLzeU8
	tmDNJOJKzCaasB0YwGsUHZUuDkMGzP4fkhQ2QZzAQGWthZJC/+e5EVU03W7Tv0o3R6gyWT+gqLP
	keTk18Fj+XB9A4V05hudj4FZ5AmG8lkmorn07CTNvWJCVt0=
X-Received: by 2002:a05:7301:6405:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-38570254ec3mr36560742eec.22.1796044218883;
        Mon, 30 Nov 2026 05:10:18 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm170035534eec.3.2026.11.30.05.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:10:17 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: udc: renesas_usb3: disable runtime PM on probe error
Date: Mon, 30 Nov 2026 20:10:12 +0700
Message-Id: <20261130131012.2347007-1-congnt264@gmail.com>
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

renesas_usb3_probe() calls pm_runtime_enable() before
usb_add_gadget_udc(). If usb_add_gadget_udc() or device_create_file()
fails, probe returns without calling pm_runtime_disable(), so the
enable stays unbalanced and a later probe of the device can warn.

Call pm_runtime_disable() at err_reset, as renesas_usb3_remove() does.

Fixes: d998844016b2 ("usb: gadget: udc: renesas_usb3: should call pm_runtime_enable() before add udc")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/gadget/udc/renesas_usb3.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/udc/renesas_usb3.c b/drivers/usb/gadget/udc/renesas_usb3.c
index 0ebea52cbf2f..22d9839ce4cc 100644
--- a/drivers/usb/gadget/udc/renesas_usb3.c
+++ b/drivers/usb/gadget/udc/renesas_usb3.c
@@ -2966,6 +2966,7 @@ static int renesas_usb3_probe(struct platform_device *pdev)
 	usb_del_gadget_udc(&usb3->gadget);
 
 err_reset:
+	pm_runtime_disable(&pdev->dev);
 	reset_control_assert(usb3->usbp_rstc);
 
 err_add_udc:
-- 
2.25.1

