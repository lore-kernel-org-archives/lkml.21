Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445423;
	b=1/BGUAfIL2nTBAwG4Umx87wFXmTAavxSgUhAr5kU5pUMcoZiZWnPp3nLLAs8ESWqRbNV
	 84wFhc6iNJ2ZYr8EGCcY5vrlhqK4uHilAH2yZaDrjVxs8kaxzTeqwvGRhi8ZJa2oeMsvS
	 XZTjQi7GE4fKKIicmOMQrJ8BniJOUH1qZY2HGmsRQoWqHG6nAPE/G332g+8UPwT7vYkWQ
	 /610hHZ+iJC9MsB/BJax96bDG6L5CXXHZ/FVyaOyuyFQVqZ3d3MqizKqmnMlWOdsT5Vn5
	 6icKI7ehlWI+42smy/1K0Z0Ct42TyS/MQNh+DommQtqSt7+jhqYZ0yLuHwGqKT+0GkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fAwYowmp5rKIlhov534J0DILWsCxgpEFyuZ1q4WMVYo=;
	b=dLM4FtQG7D4v+RgOadV975OmzEG/zkWQ4FEftZqe/weg89xKHhSCZhG5zMo4MoEB536Z
	 12WlVZGIWgHrFKd9mfob7hs0QucYn0DanvsKYewdD1FfcFru3QLL0RG81qrlhUfuecNrR
	 YrsEDJW60CrQ3J3GtM7FgbrkeV9TOEFGKkV+vp+uU6shZiDyQYJx3MB4aBA1VYX5c3uK7
	 dIZ7gx9wL0UwtTNjfZi8PDd6ViHXfPX0L7kmQqRMbI5SPhZCSTZxQFnpex0QnV3LQUAXF
	 gJUcfk5tKs0EitpmmSJDD2BX1cydwe96WKG0K82UeRrYRtiaVDsKz3v86LYQfnhOZGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="UnM4sL/5";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4B7606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE4B7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UnM4sL/5
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a4824d836so4485858eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445422; x=1798050222; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fAwYowmp5rKIlhov534J0DILWsCxgpEFyuZ1q4WMVYo=;
        b=UnM4sL/5zB0BJtZ1opz0rE0PoCPO3CafOWLxx3akE1y9thVBWXlG7Xepr7GI/s72Iz
         yvSOBtTm76ruGBojwR7niI6CQQ2zjuABzBvhN7XbN/2z5oZezpqka2UZ41tMZHDpjuj2
         Rd6w7j/fCXoukupKSbxrU0OHfFNQUKwlc8D7u8bT9biNaJS7UIi3MfVuEL2VV7BBO2iA
         Sep7la505e3tkLpvV2Xz58XY1bHWHPdiGu6Id4WK4jdGOFqWhCBvX+n2rMKC5COalfQb
         3ZXx3dH92rh3A4HjTToY54ASMGKG5yiFkEPdgmErgK+uWPXWfbFrbbTrC+YRf5dmDrJL
         cYXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445422; x=1798050222;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fAwYowmp5rKIlhov534J0DILWsCxgpEFyuZ1q4WMVYo=;
        b=EcepkLvK0DPQKL8qvkFkV6KwYbB07QDY9jpteQJvOBbc+KmlKo0KTSsAptFJ8O+5YH
         j2ZJPatR5SwYyRm5+piB2sDp7r7svNP6NKdOX/+1TV7E2VnrkHjTWyaP+yQwKevezmMF
         E9DywilS5kfYDiqXVaKcNoTtnMPLJHsrvVLpZFDMMazFd+tJu7ynUP8TwuUN4lbpGEiS
         saHlBtS1uNGGMzL8y0pEGRsEKDp16Xib4+3AXD8TAg9N+J1AA1OXmAPJpnD+Fd1Ofti9
         wgQgqSsGSxnGou3WGaVYj+3tIpVDf2C44y7a8oRM5jUUn+PSLfj+MZzsHMBUqp6HGnEp
         +LLA==
X-Forwarded-Encrypted: i=1; AL+hErHq9XoFZQQYIWo6gGCYI7JyZXhj0fVVRcVZFRlASG0PwZTyDSvuFZwqKg94hBfIZEaRCT4UfFaXCuycj70=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu9RNygYwp9Zpn1vClVGT8NrFhAGCJort1QBPd+Keuzf2t8ifM
	pWfBI2a1PPTCVk+rO/D/ToofUr49/QDjkZP3k8nZUae4qjGZMq/Z4yAYdlsM6nDuEO4dGwV2/hJ
	ExsB5ax3plQ==
X-Received: from dycaq7.prod.google.com ([2002:a05:7301:7e07:b0:389:c27a:e557])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6c20:b0:376:6530:248f
 with SMTP id 5a478bee46e88-38a60d2c14bmr2027781eec.24.1797445421453; Wed, 16
 Dec 2026 10:23:41 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:35 +0000
In-Reply-To: <20261216182337.2106581-1-mrungta@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182337.2106581-4-mrungta@google.com>
Subject: [PATCH v5 3/5] genirq: Export NMI APIs for qcom-wdt
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"

Currently, request_nmi() and enable_nmi() are restricted to built-in
kernel code because they are not exported.

Export request_nmi() with EXPORT_SYMBOL_FOR_MODULES() restricted to the
qcom-wdt module so only explicitly allowlisted modules can promote an
interrupt to an NMI. Export enable_nmi() with EXPORT_SYMBOL_GPL(), as it
is a thin wrapper around the already-exported enable_irq() and cannot be
used to enable an NMI without request_nmi().

Signed-off-by: Mayank Rungta <mrungta@google.com>
---
 kernel/irq/manage.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/irq/manage.c b/kernel/irq/manage.c
index 365cf3bd257..9e7a6b40802 100644
--- a/kernel/irq/manage.c
+++ b/kernel/irq/manage.c
@@ -834,6 +834,7 @@ void enable_nmi(unsigned int irq)
 {
 	enable_irq(irq);
 }
+EXPORT_SYMBOL_GPL(enable_nmi);
 
 static int set_irq_wake_real(unsigned int irq, unsigned int on)
 {
@@ -2352,6 +2353,7 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
 
 	return retval;
 }
+EXPORT_SYMBOL_FOR_MODULES(request_nmi, "qcom-wdt");
 
 void enable_percpu_irq(unsigned int irq, unsigned int type)
 {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

