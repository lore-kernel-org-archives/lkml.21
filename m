Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769042;
	b=y0WW0A30BY4cjR7J2q0ftvXtz98BTOJ0IwscCMmYJ8WZZsFPsoVukRFHTImh4QOwzJtk
	 0DznLsSIHx0NpfNrBu7YTPUlIu8KveQsGPCYwgeamqh01Vgk0q9rElF30uUkE6nyruExL
	 Lum5z7u+9VoTD+Ez4hCRJamIRD5q3xcWLlt5WCUinj50pYBSrZ2YtmCkmpKP4CIwGSVub
	 7MNlnDxdwDfUhv8p1+qRHXZtPSDB/vDE+I+LY62u67Mm02RTA3JBzYWiTVculu0NdfUQ4
	 FDgNzq8/oNjTY0d5abumYpusGoL/yM02X57Kjbd1Z5IgkSjlX32X/bb4Nfnu29yxZDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j2QMzIjJK+w0c54m7Ls0GLMVXXh+PSsU1d72Omced5c=;
	b=dv79b6P9csnJubSNatHzGwoGvEDB/GFU1QCcAclutFBqCW9Oj31z/vK6rSeCG3tZfokK
	 FvakCrpExOQWf0H/cecB0U4TNYxBPtLPHUAOPHr3Sq9dK9L8dyltXfPDX0/uEp31MlUPt
	 kT7TNSCzb9DbiZejl/yb0ZU2HPT0jDgajJsaJJabCyLqfZVnacFZunoBBfaZi+VlwEPKN
	 eWGrrkH9EhKKyXmahN6yzGQZWlsCceFrqV5NImx4fY80/uBPPeDABsIf/PWrRjx3TKPSS
	 QKAZjY4o9zzjtI+WVua4B1Qi/k7jiTpEYBWYANwEap5jOFXp26aV7odvvEBHOAA0qKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMJGuVeX;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAFA606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAFA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMJGuVeX
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f1d18fbb98so1081685ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 14:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796769041; x=1797373841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j2QMzIjJK+w0c54m7Ls0GLMVXXh+PSsU1d72Omced5c=;
        b=BMJGuVeXg5SEJ445+LPQBAw1k8mq2DdN4e9DKkBK2tLVLaYuFMxN3gvUl9BYKrnm02
         qWr7IP7gtpTAZTHnni6olrk2YMt1jVx1T8fxBoNPk5ZzeXIPFbSjNySUUxz78jdfWciD
         +jIyUOriHLH5EEbFa/L/4UqAiqUkvab/gJBGSsL8sqVGJxv4+3EF1Ydmzv9CURA8MJMp
         MU03G4DxC+ToGRTn0sSRrwo9YfgsHPCmNtShMoMyaZcJxAam/s8V1TU4IJluAfU7eGo+
         PdAzZFAXxQmCaOQioz4n8PNW9f1ydgXv6sbc8OTN2GwS2GmTh1lmtd7AY4dOA+stBYo+
         XrQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796769041; x=1797373841;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j2QMzIjJK+w0c54m7Ls0GLMVXXh+PSsU1d72Omced5c=;
        b=qGgtBiKpdg4WFQiqL+bvJMro322wEj5aqGrEkhg2kOqi04BX9+qZvEwdmp3JBzQw9r
         c4POypqsh/9+UA3nAQuqtsb4Y40XHPEmo/MaQLriqnhfsAKBnsbGJINGLA3xbZfSt+RO
         dR0K9UmfVI10WKvR25CnhM813LuSN8Dbbvwi91Y15OWBS6+zjlf9zidv2PRWvmAhJQlg
         cnpuRrz7FwnAltz53VenbJYivUeMaEvyWHDBKnEbGoA37rVhPz1uX/mQ1R2L7EJUIhMt
         y7NiUj2a1ULFR1H1Lxkn9ALwb7NY7FzGrIDeKE2JVcjgYj7QCwB9JkvDFRx9Yhv2AyB+
         jheg==
X-Forwarded-Encrypted: i=1; AL+hErHuviuZLwJr+iSrZtOoO5O9MX3QIKNCvLdSE0Z9WuYaMJbXvu1v1/VU1vUFmy3uzUDGXYNa6jrfVam9ZS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP2FgnVUXvcnyaS1LsMRd/XpEWswVK3xTVf129dR3Al8l3n4/7
	8l0k9ggZMndyrcyxjHeEuR3r4vXZdkrL5SqPBqO50VwULPZ3dR8zLWF7
X-Gm-Gg: AZFdTZdaIc3gTtMG39c+Lh1a+rN5cQRy2/YKQZ2/QBiIzx1NjxJS+xI89vWrYzOQFXV
	SyybOwM1NFYIzH/4HBk6pl1NFY/8ndIVemLvEorU65wRGPOyj2wHa9f7/m25EVvYLx3KOJ51ZJT
	XgKZddSZrcOoWoWY4tTgIQoEOTtF/Yk+QBFpPv2bRDc0OMlTGGvnGRrN8Id1Mao1smRKuQ4jkz9
	3m0K393xXdLsYK38q3wxGE7aJrDsKECJ/RtnbMohOVBEWg04IFko3hj12FmGA3QI+/pHfFcv/4+
	v7/8Z/agY/iOgjiuUctvt0+g/SUSf6iXIg/AoJQ9IyTrCxHDpbBKhtDrb6rv7SgZOjo4bB9ukbM
	/nj02oIbiJYe8EBTZcAFJDp96YbN2V9C9KJyzG4AllGA2/RS7RP9RGITHjXJ50/SYfjZKre1bJ0
	fGzvsjv9+ujXlGwCirN1Ij1e8rm44KapoiNtd11xApA41TodlD3qswKN2ZZFujdMQXjruOSWR1L
	+Iupdv+EK4zMhTmFVJpr1w/EnyfagjGunBr9bsBqiIERUbKeMF4ItkyGXmCcu8FI5TFWD3vyho2
	abeoJhSfUBHoUJ+MYUAjcoWOMfQ=
X-Received: by 2002:a17:903:388d:b0:2f0:345a:25ab with SMTP id d9443c01a7336-2f42c54a1b0mr7022575ad.59.1796769041374;
        Tue, 08 Dec 2026 14:30:41 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5eb2sm2910665ad.23.2026.12.08.14.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:30:40 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Minas Harutyunyan <hminas@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Felipe Balbi <balbi@ti.com>,
	Paul Zimmerman <paulz@synopsys.com>,
	Dinh Nguyen <dinguyen@opensource.altera.com>
Cc: Inochi Amaoto <inochiama@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>,
	stable@vger.kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH v3] usb: dwc2: gadget: honor pullup requests in core_connect
Date: Wed,  9 Dec 2026 06:29:53 +0800
Message-ID: <20261208222955.23724-1-inochiama@gmail.com>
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

The connector ID work initializes the peripheral controller and calls
dwc2_hsotg_core_connect() even when no gadget driver has requested a
connection. After a host-to-device role change, this clears SFTDISCON
and lets the host enumerate an unconfigured gadget.

Check enabled in the connection helper. So the device will keep
disconnect until the controller is ready

Fixes: 510ffaa48eac ("usb: dwc2: Initialize the USB core for peripheral mode")
Cc: stable@vger.kernel.org
Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
---
Changed from v2:
- https://lore.kernel.org/linux-usb/20261110070627.217946-1-inochiama@gmail.com
1. Apply Thinh's tag and add Cc stable tag
2. Separate from original series as standalone fix.
---
 drivers/usb/dwc2/gadget.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 6c8a9f05fff0..5c8e85493289 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3664,7 +3664,8 @@ void dwc2_hsotg_core_disconnect(struct dwc2_hsotg *hsotg)
 void dwc2_hsotg_core_connect(struct dwc2_hsotg *hsotg)
 {
 	/* remove the soft-disconnect and let's go */
-	if (!hsotg->role_sw || (dwc2_readl(hsotg, GOTGCTL) & GOTGCTL_BSESVLD))
+	if (hsotg->enabled &&
+	    (!hsotg->role_sw || (dwc2_readl(hsotg, GOTGCTL) & GOTGCTL_BSESVLD)))
 		dwc2_clear_bit(hsotg, DCTL, DCTL_SFTDISCON);
 }

--
2.56.1

