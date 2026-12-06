Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525114;
	b=d+nL/y3Kz5hYLyBBsuO33J4x1CR9ePo0Oxfnrsg3CeOyVk1AnCSC1RarWSNKPR/qHJ6c
	 p4tktT1hp7f0OF5yFUKhv3M1OyC+E7dloJLkb6iL06qKkTpSrC8Skm9quDjRqrQZI1U1Y
	 dltKLuN/qNnAxmauTjgGy6f2OoYk4qVX8c1htyRS5S85wyWhQ0asiayBGofewLVR+twv7
	 4Nsy7MzbpOzlWBoCrTqZ1Gv+IHIHN+XPPMQO9w1tsdrqdsOwpnZVDxa/ojPrejAKOjtT2
	 C76SO4HFbtBiUvFfRR7WSzeJHtoVUIGHTtzTmRsyRe1Lt8FUgUeqK28AV77F7bnFOkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3CRo6U0IW2z2tGwa8rzq+AW2sgsxL7lf6ryGWDRwQUE=;
	b=pCGgvX3si0oaQQSS37gbV2yJIvHJ6+DlT30Z6pyP7ieUxSqvtxit9R8J1KUkySvQnPx5
	 oMqyxpq2By+yWN6KwXVRvdRrXlnpmlDRXuGzfA9l59V2VovuAN/sw50Wy/6OjcjiXX1t+
	 hnPsdLGjcD4W/sqZ6GTUpWH/MnoVtHI5IpFl7nYoL/e7TJTXUYpjuPhw62xsOCQfF+WvB
	 Gad4OT4Bp+OMSRExzT+QBM0yOUcZQ9VmwQVeAnLBD+OeIJR1ujK8/s2PTm0zKyWKvZ8OC
	 kFeZnIBYwEqYqM6vyY9vN9aUkmwODsRgdVBdDDsXPIk6c86NXCMGPRkAs4MPwyU5ZLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuoFD07r;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3F360A2611
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C3F360A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuoFD07r
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso3628326eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525114; x=1797129914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3CRo6U0IW2z2tGwa8rzq+AW2sgsxL7lf6ryGWDRwQUE=;
        b=HuoFD07rcBMYZd4rouKuH9VWshyRC/ZV+J/4IZyvQ6HQZfKM8+qcJI5SOkP3Gb45mU
         eVNC+hBdPX5jpH6NFXCJvQU5Jp3c9ywrrI0e+XtvuIZ//wjwZZfFHwYhO5ZjN8e9UaaK
         9vY1m6P2Wb7kFAuyiWL/PR6gv2UhxleiKuBR4+nk/m7V9Imxc5EEPSinbE8wwa5YmC/b
         hWBF6wzSrIiUKqY8o6V2rI6Gr0H+QygfpdGxiNeTexfAq4NTMFv0FLVZK4eRGooriZkx
         GcB3OLaV5oqUqR6zYxwrpQ5gTJDlLKuCtHBfZo6T0n7b80KrX9538ZxBoC6Ie8YgbgFk
         5eVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525114; x=1797129914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3CRo6U0IW2z2tGwa8rzq+AW2sgsxL7lf6ryGWDRwQUE=;
        b=Sdcb27m/ZJGf+Gato7yxMpIX2i1FJjzccDNg/8W8VvUjsAfCjGVwxPHRhac+EUae8A
         mmx1SMHlWjqXH7SPm87FDCE34iXWb0DdErB8XECbgt80p/FNiFg0pdgcucGvvB5MyXk6
         NfggVEkQAuLYft7KLVrjCYt9fxQg1gWFAnMHzNjKgknrHcqYxtLifdPQsWaNSob2u4c+
         MrdAXWpQJVdu7pjDQ7u3UXbsQC5hUYWipgFmi2UKoT4URQXIe9z2bZqgR257P7mYdwKh
         Iwfp/Q3RoPALCnN0OO6ueimyG5D/FL7jD+S7GEAYNUztg0WNVzqzeCGM1iZ2MSsf3LAL
         9QnA==
X-Forwarded-Encrypted: i=1; AL+hErFtHY8/6UX7ivP4IWuplKo89q2yAcOyCfcWdz7FIKxBgMB+G9kle4TSpdH8T4ISYCeeaVxw+p8bVKlglbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbI8IUz4rfCV5qna2rzzQYAZHDXMaLBn8zyVr7pec5CKs9yGnx
	poqXoYiH2Z5n+V24oAfEHMighebvB9Kzi78U0SCsGrwbsyyhsfbBM6nz
X-Gm-Gg: AZFdTZfjesiSv9+FsR5Yje8hHoGhPN2SrpxirQeKnh064/4LIvv8ZwAocxbwBsqEVIJ
	sGOOoQqnf6rSvNAOwFzgs3SQtfGEBAxUpFl5ySHodjk1iCAIfG6wyJZsJIhqKyCSo4v4ekteQsw
	3t0fqtRE+mf0rgSlWpZJhlX+ywFKINqr/nbpTbYn1Uz1iGHKsqwCPGAUWtLXQyZJV2AinX1XTpX
	QeygqZbk3Ku8qZJAxXZQwx2OYniicO7G7+RoIks4Gyr44KY9Njsq7jqDiy+Z+mIQ6YrGKplLt7i
	nMCinW54nNR4LTy9G2jena2ut7+gSMOAmQikbgxcMJy2S0FSHtmy+ljrD1CbNVghwbPAPuDF86m
	rxHKBubYczTMqRgwQqJPMdrUvRORr87MTwja061Mab9KpLx3J8ABeR0c3pS83ErN2I7M4dkPk9q
	IgvRTGTHWEXr+vbJ8JIdEifxauItpASSrfzpuiakyIkDDOCGB6jLFdAU86Gnc8mhVAKCXQkSuVO
	3Df6RcC24yglubma+iCMbMa0FSAQFiH9bvyc1NdxXzIOHEzedhXxng0iV20jkEcJUUH+ezckeZd
	jF+kYyXSO197slEum/66/WIvKIlpyJUIzTD32JWKD6QZTRvZsxWOOL87nCNcgKYhnTVlIBx0DK0
	oWu5R93ptPV+kxn1u6D71bUNadaTDHjZXU0MMxbUD9Sbnwx1WbXmL4BYJjlVKkaCLiex2IjcgaS
	WmSnE05cRit02ud6o/LfKZZ38=
X-Received: by 2002:a05:7300:802:b0:386:b745:ac60 with SMTP id 5a478bee46e88-3875218d975mr7555786eec.18.1796525113618;
        Sat, 05 Dec 2026 18:45:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:13 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 05/12] usb: apple-mfi-fastcharge: Constify power_supply_property array
Date: Sat,  5 Dec 2026 18:44:49 -0800
Message-ID: <f9eeb5dd866fe29f8dc1e9d89f3e273afc8b8d1c.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

The property list is never modified at runtime, so make it const so
that it can be placed in read-only memory.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 63ceec5c2c3f..24d6a11cb5e0 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -147,7 +147,7 @@ static int apple_mfi_fc_property_is_writeable(struct power_supply *psy,
 	}
 }
 
-static enum power_supply_property apple_mfi_fc_properties[] = {
+static const enum power_supply_property apple_mfi_fc_properties[] = {
 	POWER_SUPPLY_PROP_CHARGE_TYPE,
 	POWER_SUPPLY_PROP_SCOPE
 };
-- 
2.56.1

