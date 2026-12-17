Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536563;
	b=wzieI8doleUaLJxajbcSWtbzaMtDCb4wlj1qdLf0qzA69mhcCRiyAX+JPo0udV6OgvpW
	 Zo5zMMG9Jh91WGhlAhPXhlWWYDsY7YcTX+td67iIdZfKx/QHvzWBmjJ6C14RIBZDvhcuT
	 nlDVMPn1zBaU5/KTcwMGyjUrZmDcxXTCuzSoUk8WRt8cnun4apkHP1gGOD8yLX0Qn76l5
	 G3M72gVKMWoozXaUZiRXK3hdBu1odA3kxITr7YxNiHcawRUH4H4WAfcQmI7tb9Zq7nZ1g
	 K/e8joHu2/UbOxoZTW+aIjP1gKKACU4Nj/4ZUVyx6qH/OZengq3V2iCofj8meia7cYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QYOZ8rkvtZzeKGkeT0Str1U4T0b0DhdL8fSlm3c07Mw=;
	b=qhwHawV4CoN4RclR3Ex0V516qNi02pCdUxvXiEK648dlRZxvY5eZ9hTHrTqICEV2xD6S
	 xb96Hpy1/GgxjbDlr2DKQH/RdubavhGdQNOiXZvecfaItp4ibXzrPEtNcafom+qaNFH3v
	 eUy4BBCBdy51TtMYzceFbRkA3xZmdKQEf+nLAm6LIdjQLfoVQPPfkV+W9LuHMJIN/lnub
	 t2kfWIOLEfVsjiqeHegL9A7WXhVstVQ4E8EH5xuTjaMcwjfKvWm3alEa7tQ8m/kQdZxYM
	 7xBePyaR/HG99DB9t2zvcuca+XD14OC78vbDx4ESSDZzEDeC6Mv2zWFbm3xEnQrLhAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMNDoAD+;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D58606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D58606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMNDoAD+
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so7337085e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536561; x=1798141361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QYOZ8rkvtZzeKGkeT0Str1U4T0b0DhdL8fSlm3c07Mw=;
        b=WMNDoAD+MfEMg/3xl5mF8WHi4gLFtM8hdo5o86Fiu4PDBMRLjpZh5IJ6eEZPLCnWZn
         p4Phf/Jlh1A2hYq+zBTr70Pvodb73z2EUUpWSYNuOfk4xukCRc5PK3DGcxf/ycJyTt+/
         QGvzmsK5uaVuQkwZEWZk+xRxBfaV8tmYhg46LWVP986dhKo0e0yP7M+sUC1jKp4qKPHK
         K5bOIxh5YyMQQ86bJ8bJDMDOMxm3l3uCHh6Z8VBukC99b1exn2XLbZqvw8VbR2lmZf5s
         nw/18sIPxRzHjDB1bYbRXypfyrmF9u3D0bxiMxpnKcTK0liLfa1p29UmDsaIO2bUMZKq
         kgBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536561; x=1798141361;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QYOZ8rkvtZzeKGkeT0Str1U4T0b0DhdL8fSlm3c07Mw=;
        b=nFnMrTmHwkulOCocfnvSX/8OAcnlGJsKPRomrwAktoluJ742t0aKAk46WwTFDLBgoK
         ZZ/aanUeyf7atH5ptoHU06Kue4/fwtM8tbQLVleUKTHFOeOpFX4FYlN1mjOwxLrvd4Xv
         Nkqpu9uFd44KTWv77Od+u3CEvyKEtcj/CpybbCM0T/XSu+xV+j0PyjiVvNZOJWCIazbq
         pI1j0MYOZX8kkx5h/Xehe1nwIawK3KtNDu30PzsIcReM4jEMN1D6SjdCCHGp+zG5CXiZ
         etYmFJSwRyBqEg65PxbSPLayuz+E8Yil+kzb1EdvO4h2jD3MlOpj8IAxdgwXQiFfsyMN
         xICQ==
X-Forwarded-Encrypted: i=1; AL+hErEpcHbOsXdZWDrl4NE34rrOUYfDRVSk/pkn09cpaIwrlxn4R1QqGK0V0cJq4AIgUycwLv9fZyeYQjiqDGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF60RmQl2x9teiZ7udGfR+1B8FxT0VTEaLyEAo671kK/YSSAEV5
	2W8b4s1bVfEt1EsEiuYXwbMaC7dWI5KSVnbq8axPiTSThETIaA0bb70oyM1J3YTVOY0=
X-Gm-Gg: AZFdTZeEPBZNpONoPfTVeKVIxWwx5yosVy4fYih8XBY+X7LrTwCrGCjWCQQDf6yEaty
	mQSwbE6vJz+n/XFt7rq11BFNxNwk3oFRoXTKDr8lJbdoViuoCjKqRbN2B448xyD1mnGgCx53oIL
	wcySqPk7frlH0gklNUVhAWFjforgcwVz0QwK5FeBSBYnpsv2bssV+fN901KDQJvFm4EeJfLIbE1
	Zo73HB7Dbt2aii98Q4jVvmyNpi6CRMTUAvfo42kG2fCFNJncj9I10ooL6L1kkfVKkFJfUXqILhy
	sfHas4ngUIcKuB/zX7kpnDLwsg3noUbXNdgamRdqM9i7g7idBOmwK2LPUtIhVvZuVY5uEc4eQhp
	ypZK7j+har/jChH0ZhQ5MCVozOqWMtszZYamLt3pQ9ZJNKybx1YhQeknQt7tilDQcuJFRZtymCv
	jc3sFcs8HwIUD+t5jxZmsTuvgpeV/m5gW1lJTw3FsdXAjn43ml8A2/VOz6Ng2aCTXuawd4I8EUI
	psy6WZ3d4cuJtzyRNPtd+omWgi0twP6xWAbgYKZ5KJQekC8/lGzcGU5FGz+WG4sT12VcJDTGHmM
	G6makBBQ4GzDToB0UkZTO/GVIP+XKNyvSDY0d9v+S4h8N9u3VmL9/WXitNiPjL6ZLudXdeRn8PK
	2mv4OE0A6+n4p6O9Jrb0RJZeIu3dAXQNL3XindfxKsOLAOF01mNUEnsdCE+RAc9x/NiPwCkNLC1
	djbR36dpN8+0i9fyh9vqDTYgtlXcF/gNT9OOFMe96d87YDjA==
X-Received: by 2002:a05:600c:350f:b0:4bd:971e:bdff with SMTP id 5b1f17b1804b1-4bd9e0dbe8amr54312475e9.20.1797536561319;
        Thu, 17 Dec 2026 11:42:41 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm220453795e9.13.2026.12.17.11.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:40 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	Denis Yakovlev <denis@mfthesun.ru>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2 2/6] platform/x86: huawei-wmi: Use bitfields for the quirk flags
Date: Thu, 17 Dec 2026 20:42:32 +0100
Message-ID: <20261217194236.15777-3-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217194236.15777-1-christophm30@gmail.com>
References: <20261217194236.15777-1-christophm30@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The quirk flags are set when the module is loaded and only read after
that, so they don't need a byte each. Turn them into bitfields before
more of them are added.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
New in v2.

 drivers/platform/x86/huawei-wmi.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 59b3f7d9def0..7518d5faf3a4 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -59,10 +59,10 @@ union hwmi_arg {
 };
 
 struct quirk_entry {
-	bool battery_reset;
-	bool ec_micmute;
-	bool report_brightness;
-	bool kbd_backlight;
+	bool battery_reset:1;
+	bool ec_micmute:1;
+	bool report_brightness:1;
+	bool kbd_backlight:1;
 };
 
 static struct quirk_entry *quirks;
-- 
2.56.1

