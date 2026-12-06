Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585740;
	b=0zROcPLYHeYARaqc76K+3UgNep1sFNql/8BehOyFtPeHo2n2bL3ihay0G2XG7z7ibAjB
	 Ccuz9muI+LwpuTS+VN+bMYWINSXRS8UxSz0MwWlalSd9TM2gUsGDtaw2+PZu+siY0Dmpo
	 BYSqDjR+B5Iu/NAKJ/UnYb/gBAZV4AO9kI+g+hiAyUFUPETS0VJ1LBDPkQmPbHd1kE0tp
	 9IX9vJVeXALX9EetBbuecfv13ZKqZRo+dIWvf/kQeYriykd9TeQVKbEH3zNIiNFh585Rs
	 aT6GYLMhl7FYzhqakUjnXpptAhtEYSHZBs/hU9KAOWI0v798LGCx30lDxJFghcShsww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xtuNWb5hPGJirwpOzC5/jJMIRjIixxz84I9DTUyGKj0=;
	b=U5oSUkwHu9nHykhSs1bDTuN6SxXEDPkolzYaMIZId1GfbE7wA7PMrOuMFH6NhpxrNb7y
	 gu1sq1ieah+yVphDKBMST8sExzl8ZQ0mm22stsvLWhlCIXA3VaXJJ3Fdyv3dwBN+xcwX4
	 k7FZ3YyUpO7aLFpDgjXs3p6p6/Lp68Ru3L8T+vXByv4xQEgu0zd/qNygsftKcqAY/ya3U
	 /vZNXOl7+iGkm/hS5BGvLHhWpFuMTkS8FP52/kZRyZteypO0SBawKnVkv5WEBvKC9tscw
	 69m55xH5jZ+9ZSex0OR/PvkoqstrPYzrl8d4LoS5DfcwOM0uyYln0uE3NwG1oLawnrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkppRDqF;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219E7606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 219E7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkppRDqF
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1071469f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585738; x=1797190538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xtuNWb5hPGJirwpOzC5/jJMIRjIixxz84I9DTUyGKj0=;
        b=wkppRDqFlbpbcNzmT5phS4N6ktXr8v70FFYbbr1IOwGnIcGy2/rJcUiQbvMDtmmmjg
         U6REhhIzy2bm3HhhgfoZL618Zwv3LYH5yWnyh/aWOmRbuhokFmF8y4otbjJwTiDbJveg
         qBLbZl4ZF51HGPXMQrD9S2BKGcq8xerLkhcf6qucNdTM4b2sIdW7/zVjTCLPM3uxRn/P
         9/6+11ZEUmqCeLZApiG1HXapYCz9Zm9GKpzJ12amOD78YRjjlgUUtI48NpYmVi8Ee9Ak
         EVMKB9K6Vdv+CBLDTkIW4eO/PEyqcRDPVD1pvnuF7fzJm0tqFXMC0bo+NqtF6GXNZIt2
         u+eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585738; x=1797190538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xtuNWb5hPGJirwpOzC5/jJMIRjIixxz84I9DTUyGKj0=;
        b=NsXYOPxJ18v/9ZR4wT9og2spclRyQXVZVxZyoLZLzt3VR3v9II0/RwJinre9484Zg4
         Uis0hGoyI6cjRa3NJBAFNfk8panE0SGqT13dE0Qnd7IVrqsrfJLpsnc8zr2pkLMyFA9l
         UCMUAdVsIcc6MmG6q1C4B9IYgt91f34gD/Cbxh1vi924nJnobsC8eer2tovPnEpAutM3
         djM0qh4KQU92gw7YWBiAWbYd/XMc+O9svb9Xlb0BIjLPgx5fxuNc/JQiBOO0m6A95Qww
         A/MB+DIqFuAGLp9jX5mgoUc5ZjCPWNawAZqWrez/wSfBtoabqHsWStB/zoZzm/fPsBD/
         Z0Ng==
X-Forwarded-Encrypted: i=1; AL+hErGfrrcU3xKCPM0I1mpGWOu43NTPeJccOLjPP5blmDaOWSucIPOIo9Oux0c+BbdogkeA70MAntmdi+LxaEM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTT8ASZMUwDuLpArUIgNmvMw6uwR9iV+/mO7ZuPZGvGrs2qdN0
	qt4ZJTHYcF88TsHzvtgGGXHN5xRt6dUTwDvjnBVxgsjIue1T7tAgYBXk
X-Gm-Gg: AZFdTZdSW5Q9cPNpDuvcDTIYa7rvanpEpLGfLc0aOdO90SbySyWvWhyk2bfMy+livxC
	fLqR3sTata5FyR5wY/yQodTiQMQEnRk7xBz+TQXtCY6LWi5NuO+EFR2732fm4IfEtb9WRo7f9CT
	E8DkOu9RsOkzhJIwU2vk7ZVHRTgMC5draWMvFtj12dvWKLmbdNDbF3Do44nJznlUsGqqXIvXvGy
	LnROVliIDx/qph6CoMStJZ3ejRZGcfAXzrq+CliEczIwAbvlYsloeVmG6a5bsjES+Mb2jdmw0s9
	/VkIj1XiZYcMcYko3eW7FsuimF2eUb9+lqTHX/XYXHmDfvgIy6e5Ca7mx5Py7crrNPfll5XS4jj
	hFjEONkTDJfs/dof12UyGgKx+otX024dRrDMjRcx9pFAxe+3w3/ZqWPvs/3DvLVnhBdlZnz07qK
	uVNqMAdPaWsHqXQX2Q8xBR9cCLtsrwyRLYuUQKlAhbyU6IaTswztkoAqv5yEuvOO0MzPbQTwC1G
	rU9bU6GeYCHK2XhPwFaFhw5Fbu2MYmrCGhIxU780GaT2MsURlWg//xKuXKE22I12x8EzmeHM0AA
	rBeCO1328J3OFgG27sHEeBHkng==
X-Received: by 2002:a05:6000:3102:b0:4a3:7954:ac75 with SMTP id ffacd0b85a97d-4d1ea4b2cb1mr17755450f8f.37.1796585738457;
        Sun, 06 Dec 2026 11:35:38 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm19730078f8f.53.2026.12.06.11.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:38 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Sun,  6 Dec 2026 20:35:27 +0100
Message-ID: <20261206193528.136838-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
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

RT-AX56U is based on BCM6755 from the BCM47622 family.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/arm/bcm/brcm,bcmbca.yaml          | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..10635b056610 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -98,6 +98,14 @@ properties:
           - const: brcm,bcm63178
           - const: brcm,bcmbca
 
+      - description: BCM6755 based boards
+        items:
+          - enum:
+              - asus,rt-ax56u
+          - const: brcm,bcm6755
+          - const: brcm,bcm47622
+          - const: brcm,bcmbca
+
       - description: BCM6756 based boards
         items:
           - enum:
-- 
2.56.1

