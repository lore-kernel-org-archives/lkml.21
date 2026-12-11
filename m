Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957981;
	b=w1faV1k1LFOFQqprPf+Cy/Jkrr6jxVaxim725SJV3KDTHwpaq1OksHLAjmjS4YLzzLES
	 z/Zuaub4nFrUvB98b2Yy5bYM2dbopcwX8Gky2LqQiyM+D8C+rqb3DsOyTdqdCdHc6U3Bv
	 m3uKytjsoXji0BF7h3KNM1Jjr2XcNEGIhQi5O2X4DG1FPfDfc/zTwoK1bY3d5d3ZIRAk+
	 OMKbR6teHINfECb+I9mlDy4s0fACZEs/qWZZsEsFyajuld+YbZdNnlKTW9X56slKgFRiH
	 XTAI3aKdEKJCueitRJAGeAmv2qPk1KJ6BK7kNyG5jSjo8bDVh5PdV5LivrVgexmW8+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iSg2LCXGGZTqG9Y1Gh1naU/C7D/w+AMzAedpmee0uOQ=;
	b=vmPRBNi4gLP6AEw0490VsRWwYVQWfeHyjgsqekZD7KUdGRYRqeLo0aQUvTdvQFIGShVJ
	 O18JsqB+anvbdFiUiEtryPN/bU5ONagz3XCfjgR+aERWZpLZTk/ftV4+H/z0znINYS4LD
	 aps8dkwEcEUyxrqPP43Jmn1Arsh6NsSOEdAPXsN+fmv37A4JBr9z/FUeqv2WqHSCkb+Y5
	 sDGQWVoiTLDB1Xz1UBnaVf78Vsh33qL1CwI3h/7FU4layf36Bu7sC3506+a/nZJt+BEnk
	 RSJIQkLfwnz2bok7uw5hYSt/bbevFGh0MNVqdb2R7wdHwx2s5tWIncXhN6pqEwzkD3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vKFzbIq7;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453DB606A6BB
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 453DB606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vKFzbIq7
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c524ceb14ddso4006266b.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957980; x=1797562780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iSg2LCXGGZTqG9Y1Gh1naU/C7D/w+AMzAedpmee0uOQ=;
        b=vKFzbIq7twk5cXqAfi2y9sM3mpCRHqrX/mN+6whG28f3EgJGkT42nl0tSTV/biTC14
         vX5xRkswEkYvkXFaQzpfw+SjK9yRL60H8qO6dLOwqhyn6eKusA0OKoJtueZ8v4toZi64
         sqdt06vQTRIPig6xeJjoNJ8Rwf7TpTM3k9i+WGImIQg8CHmsGM5RrUrLKhy9tJj3Q2lt
         Vc2egiSG7IYWoF52o/WukB6x8p8n/FDDR7Rqew4Bz0a3bObTnXMM8oLJ3X6+M+T0Cpmm
         +dA08qZukDIiV4lZ8JxasLvGuzW5HzG94okELNeUe3xzj5323RHr28p6jTSztHjz2BhE
         ObMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957980; x=1797562780;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iSg2LCXGGZTqG9Y1Gh1naU/C7D/w+AMzAedpmee0uOQ=;
        b=zZFfy9BVavcwDjhimuezunF5OptUuhvLC7HxTRcTm19+Pxk+ehQ2eKqrww88OipOsy
         cY8O5B/Ik1PNxzPNu1Xmb+knCORkeAbcyCrwoni7lygAvsPg/QwrWCOjg9HzFJ8JxSLz
         piWuDXpcMchDCLL6ar1pyNNeqfz0YSiSdTydMtldiGgQ5QZXt74lab854GMoAwDHhjkg
         /kRta2MJmsGvmbVc1R8alyU3CEMECSOrAh+7ro8WlJCrZrHsri/nLuxSAzgfom/NNprq
         W5Cow7fJNXtiUCm/nzihqAtLS+P1B7v2dhF9RrBUqE1+KzDvT0zUxY1pcfSVeoxzVV4M
         B6ng==
X-Forwarded-Encrypted: i=1; AL+hErGkmZEkKFs6JjfM+JS/f0aFPfW4KzlxMk3NaVxSvVCGNMoOouIBpF5e7gKyYnpwDBMrzR4sMD2ZtZqhNTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5Z0ik6ljsNcJZ4nmkQVdTB6w9GDe1qyNOcWcYcZybg3TArYvA
	jInRqXuSNffw3pdoY5ASPhczXMSEupQCUV23ixcV4Bd2UMDd1DoV3NM3
X-Gm-Gg: AZFdTZc09ytVav/0tTc/CRr/g5xXApoz4hN//CRxo72qXQNqPLNqWCVjdK31Kv+HcuL
	ZTs8XTK/N9zfmhfqn4QnMVZlX1bpbSr9hGDF9Ubi/FoeGBAeA5mYl8hnUWDvGmQxxYOLVp0TBfk
	BtAYLYpUDdvPLVIJwNzYzerdyWXCs8EqBT2DyO5sw/PvSlw4z6katdVd5K18bzgoQ2dW4rKV8PJ
	An1/aPO1mh+s6bM1lIXa+xuhhtuhjJi08Kcqrfl4+bn1Oib1acQ+rdsIIgzzRoeFjP6IuZMwU80
	AwZ/VpMtKONuNTu8dKEovDtItWRj4UJUpAAVWBWEWP3CyRpWoKTowf869KufM0Qv8QKZbJy1YJB
	Z1ranIA7IK3WYXz14WcIYK8HP1rM3rXxniZBlD6PuZ3bWG48mdn8vG5HUoCETvedh+7knPsA+8z
	RI4hEzbar/3dZMNTvJjw0CN3OtGe/8dMmPAe+yjTOYMd2X115uzmEaaZoNyD/76XFaGPPYEqEtZ
	PuRLBI1eljo0URJ0XhN+/9lMz8XJBOivpPdwO5qFgg8KYFUzBhUvpQQnytgbAJkuXDSaS+/InQ/
	ODnSMYrPNyUCqBByyMzvLtR94ilsVNqQ4JTk+XEd+r8SZA4vI3jwT6OxiveKCmquXJdUvM2pgVY
	TNxR96lk=
X-Received: by 2002:a17:906:b749:b0:c40:5ee3:8694 with SMTP id a640c23a62f3a-c55d2205a45mr49500366b.4.1796957979401;
        Thu, 10 Dec 2026 18:59:39 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:39 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 12/44] HID: pidff: List all missing required reports
Date: Fri, 11 Dec 2026 03:58:45 +0100
Message-ID: <20261211025917.2662277-13-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

When working with a broken descriptor, the driver only notified about
the first encountered missing report from pidff_reports (gated by
PID_REQUIRED_REPORTS).

This lets the loop complete the full check to list all the missing
reports which are required to operate a basic PID device.

Change from debug to error as this prevents the driver from
initializing, and errors out pidff_init_with_quirks.

Report missing reports in hex. There's no reason to use decimal as hex
is used in PID documentation and descriptor parsers.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index fd0675d58acf..f3e65b865c55 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1192,14 +1192,16 @@ static void pidff_find_reports(struct hid_device *hid, int report_type,
  */
 static bool pidff_reports_ok(struct pidff_device *pidff)
 {
+	bool ret = true;
+
 	for (int i = 0; i < PID_REQUIRED_REPORTS; i++) {
 		if (!pidff->reports[i]) {
-			hid_dbg(pidff->hid, "%d missing\n", i);
-			return false;
+			hid_err(pidff->hid, "report 0x%02x missing\n", i);
+			ret = false;
 		}
 	}
 
-	return true;
+	return ret;
 }
 
 /*
@@ -1561,7 +1563,7 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 	pidff_find_reports(hid, HID_FEATURE_REPORT, pidff);
 
 	if (!pidff_reports_ok(pidff)) {
-		hid_dbg(hid, "reports not ok, aborting\n");
+		hid_err(hid, "reports not ok, aborting\n");
 		error = -ENODEV;
 		goto fail;
 	}
-- 
2.56.1

