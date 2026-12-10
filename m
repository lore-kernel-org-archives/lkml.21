Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935659;
	b=V4UOvBVSt9v+SP0lZm7p5/L6zGdPxQy042424k/rOmRZKwSEKvUqs+NRLZnjIEPGPB+r
	 fAY751/tk1cy/LhEUmLhrVSa+fSwBWRIZyl4hjQF1X4uPuP/HQXeUYq9O4rsxl0zaZsZj
	 oYIkckywE4hZD64aZ+KTywBaQctEu9waI0bBhsfn7opnO23OO3CGaeun++2YZmBp9y5l6
	 bgH7+pSOZ6pwdqBTsAgY561UVRM1j1vXeJRU3Qy3BSQ0eMziRmCQwbaA+OWrb6v/k3Um3
	 7yDb/MRVgQ2ozyRso0o5tX5faIb0RQqT1n9ahb0K9ufg6Ud8QzlIBu00lbeKps/z+nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OmPKCwlwGu466axdkx3XZq9mG9WxVKLLVfRIt+xk/TQ=;
	b=Ko5GeNzfa31eAxMmZCiXvtEtu0nAb+mTs7J1N+Gza8sg/iU18HdmpEyRiCx/az6LF5rC
	 pn8Zz4y7hjOCTxUllhrmkJPEofX1KfYR7sr4OrLHukc4XUhA34AeVCZz+l1PNDhF9noJB
	 s+yitgCV9Frk5sM32/DWTYV8vltdwoGOe7W8vuVVWnL5SjwDH5vOV3+C3YAGb6vmjndPt
	 ILhyJ1E7eOMaI3S+CgpdE/zTleuucJ9dEmSm9LObY6hzYIrwjRt+nPTx8Dl72Amr0yGfY
	 TOwVTnkCKUBj++SLdZzu8F/IHudyuqFcn9tWdbCNPcoWYsiFaqYu5AQlv3x8a7g4Hnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sd7Q9Zc7;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53612606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53612606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sd7Q9Zc7
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385d8a00598so205946eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935657; x=1797540457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmPKCwlwGu466axdkx3XZq9mG9WxVKLLVfRIt+xk/TQ=;
        b=Sd7Q9Zc7lH3dUetsMT6t6cPjJ5n1NoUg+Gd5K9x9bmeILWy7/J3YI5M6le/7plhkDC
         4YKLRcc1wNWC7pmYAAT+j5MN9cWmIeRo1JPkuvvPL0BNLNh1EwyR8/XRNWZoZjloB3Tl
         jAaA/z8eravCjQ88JqdQ2zCt1f0rElFOwSV34Ej6VlTBqxyMX+AmCbxgzRNvbXmlX/qS
         WaNz5NPUEIU+B6U6VtaX5elc18GJa+bszCbFk70lWQo2acnZFk6K6+ureULnpW6f6qAu
         sLNytNOm2PR9OdKmMI9bcH6XSe49q/FkrfBEWrJSlTPRDc8Zu9Ilk98LOOv4KHHPuZzC
         dSeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935657; x=1797540457;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmPKCwlwGu466axdkx3XZq9mG9WxVKLLVfRIt+xk/TQ=;
        b=fWcwTzbZhGPvD6N3nYl8QnDlSZ2r24SN1iWVMk1xM+tUN8Xu4rohqXpDWjHifrVc4i
         HiipKuO+zTKs7NIzJ02sErdBGnKQl5QoObs4CvL36WH2ae/wWmoEYcHHJLr7x38+Knmq
         EceMXUqSXhamg7SkCLK0RcSUj8AVP7JpFbk4fF7y3Ol0q/JyViTWOrvfQhcgJpclhbwJ
         m35Sv1cMdj6wK6bq+THV9VXk794arA79q8d6EvrIYrLd5j+Jfi4u29Iap8kiVOkGM6N4
         1fwVBMdfxQ3c8cG0SWJBW9CHQWJQZXfHKqLUKwkor1uBWmTf7NhrD2q+o6KkCgGR5PC1
         9Svw==
X-Forwarded-Encrypted: i=1; AL+hErHIHVf4dz/jG0WIWWKMjYUBEbC3XbPn2/1s7r7fKDbI72CHgCZ9Uz/HbdgG4+x/5Yvx5rYZBVN2DujojpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFLLC9n6aeRMETQ4PXJYgKxCemhiEm3p9x+94ZnAxLpOeErmOb
	0PigiWAy09MCZee9ZBuvyNFe2c+cQUgvs891KMAjX6xYIHsQTs8i0SPQ
X-Gm-Gg: AZFdTZfN/qCgQKWcfAGCQC03x6uZYg0FBUQpYgssBy0VWpIVX9fOKwAWmAwSIoH6djw
	nYz7o9C8g+xS9epnq3IMzhmnDz+kE65Tz6Qb3gl+RsAdtzzT5TVtlk7VGkgG6w3i75oxLyCWEJu
	Vl1gx6or4Dqu/zoTuhR+RBGQIBuKPxlaqy7EjVNQaKEwHYChWs40Yf+dCHbKmDdNs8oTvV16obg
	t0wObamk+pSc7XDQSZqAHzJUB44Z8aU9udug4kpiVn9Sz5voVbPh48mKdVOd4bHyjbixsaJcOrm
	3WjixjcuWav8MFBpMeuhvDksH/7cukyljJxEIYi+LsCJu/eMmo8G/56+dwzEyVKLu5EXECmyXUp
	5+h9YXTeC056DuYqszjI4YENsvE+YXOmIaTqkT9u05CDxgspqG24s5aMhrFI7HV9qA6eNXjWeiz
	7A4aF+PWZHGcAviK0Sxp0xvUhmnL7XIpO7HkJI0N/e5QhHe7Jzc6t08TvQY5c7SLb4ip0HJDYpR
	L7iSjRNqBjSYY0XMbqNN32uLODgJCFrtjViyJyneYCeMt/yaX8ITecVxgbj1ZMvCgHU9cWiD/M1
	6Jm+QDN8aS7T9RymqckzZkVeDMpOBTowIIcP4VacOcrX/C4HzA==
X-Received: by 2002:a05:7300:a49a:b0:387:492c:9c69 with SMTP id 5a478bee46e88-389e36a24f9mr300765eec.36.1796935657124;
        Thu, 10 Dec 2026 12:47:37 -0800 (PST)
Received: from localhost.localdomain ([205.254.168.151])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6168cbc24sm193185c88.9.2026.12.10.12.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:47:36 -0800 (PST)
From: sindhukapuganti@gmail.com
To: gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: krzk@kernel.org,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	linux-serial@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sindhu Kapuganti <sindhukapuganti@gmail.com>
Subject: [PATCH] serial: samsung: Fix clock name buffer overflow warning"
Date: Fri, 11 Dec 2026 02:17:18 +0530
Message-Id: <20261210204718.290615-1-sindhukapuganti@gmail.com>
X-Mailer: git-send-email 2.34.1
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

From: sindhu Kapuganti <sindhukapuganti@gmail.com>

The clock name is generated using sprintf() with a u8
clock index. The existing buffer size may be insufficient
for clock indices requiring multiple decimal digits.

Increase the buffer size to accommodate the maximum
formatted clock name, including the null terminator.

Signed-off-by: sindhu Kapuganti <sindhukapuganti@gmail.com>
---
 drivers/tty/serial/samsung_tty.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 7ce8f2f993e2..2578924680b4 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -1335,7 +1335,7 @@ static void s3c24xx_serial_pm(struct uart_port *port, unsigned int level,
  *
  */
 
-#define MAX_CLK_NAME_LENGTH 15
+#define MAX_CLK_NAME_LENGTH 17
 
 static inline u8 s3c24xx_serial_getsource(struct uart_port *port)
 {
-- 
2.34.1

