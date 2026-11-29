Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916498;
	b=d7mfqncj7gUelD/IEA43ZKCrFuLfgrA+6DGvvTJiOX9go4LsHI1YqfdGkY+CYz5BPpeo
	 sWC18ylVWvChSepMwFuQ8F9m0osyo+k9yIt/QwsK+9+4fXpbmT/qPGqgPPldhRjWEp/+f
	 NmIK7VeGHuz7xPmddE+abfRnvmTxhEHmqk74uxpzYw2mVzhVflYLAyts9wmH8lgymWZ1t
	 f7LSDwck5pKbHT+urfKiNyURRA49jZlrVB9yq9yDv7HB+xYMnwsd0MgEgOKlOoZIbcPg4
	 Fp2sW7/VXY91C9S3DOUU2brmBj0ZcV35UpUGc0GddT/pySIrP7/D7ASzF1EkWRQM60A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gJZoOyZQQDaXi+aITbIiw5GOpx5Gw45BIilXGzqk4wI=;
	b=Ws0Wycw3MpxmPHzCNSN4/aURp04zr5diBwBLpSPwl5lNYf5wfii6KGzZiYuI49b7SvGW
	 U8TKxw5I6LILhLWx9JU433/LipU+vm4W+JuvpcaH5+7sD8Uz+i5K/Lxo2Wo0wMj1Hgn+Z
	 PYVKP7hGgv/ZFsuOhhi9H6hIO5aiGA4KH9OZIPhwqA+cgTjRP6p9d72KyhwD3of8Dc2/V
	 lnh/G/pkq8UHysQTYJA1W1pxMa2RP2QM8KF5ZqYjXWDEsOMvPSD6bdLOD3457tlXFF2E+
	 GOMj2oUmCuIv247h/p/06VvgP8EIxRozpZb84f6aj3MAvsQ1thC7zD+rKteb7/RfKWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="icT+lEM/";
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE07606A333
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CE07606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icT+lEM/
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5569551d19dso106261001cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916497; x=1796521297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gJZoOyZQQDaXi+aITbIiw5GOpx5Gw45BIilXGzqk4wI=;
        b=icT+lEM/fYz0OFBuBL74alvimWmzgdZG2wrSZj1k6GKKAaYKLFr78tQaVneOu7/d01
         FCCaLsxO3zdOV1FmnbCpLsurNMzCXEbkJGz2b/x5iL+Ak58UkKZMYlvSP7fQt7Xlvek7
         TH7AOVW73LOUOSE6nMVnoopvyZt9VBMQAzXH1r1PSa2d7IxbpQT+dV8HuF2G6lP6IDF/
         PqnvpmsWk7vknMS7kKNgqnptKRjr5JUPQx0LqYpm9/2ia86sBw0r0TDFClgR3I4N+63n
         5Yk5zBZnLUgG/wK82BMkE+jMOIss9cdRTg46TeErPQq2qBYrd76hNR8un8JiZwhAVSyR
         Bbww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916497; x=1796521297;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gJZoOyZQQDaXi+aITbIiw5GOpx5Gw45BIilXGzqk4wI=;
        b=sh1JerSNmV58FtlHU92CEJZaorXNmAPWjnXeGEvVt02agfYE/gizHh6C2LZVEr7A1n
         cSwoDWTCEAdv8zGcRSGvuBIUMxe6XXLIqmSkgDVJ3fdmTvr1QXiqS3xoZIXn4sDjo4l4
         iZxUnVm7Ws9T42H3gYghz5ExkFAuJNZlu0hstUFX8vd73bRkdCGRLptSMw3ozSuKR2oh
         oeKJpcmdvGtQNqrfzm6F8/+cgeHTdwVf3XWz0MbnsM9FSTg5Xy2bsELiuhiEXdIT/AdD
         i58KV/oSaMcbvH4XvEBRDabUTq+G+bc8L8461j98cc8pSk3svOISGQFtripJC8XSK6xT
         pDgQ==
X-Gm-Message-State: APuU4Z8cxnhlmHJ/X8WZSPgkDIo4nsebiDmm1nhJWYj0vWYALlglc3Q0
	7soD362X9dDMzkA5z6bh/PE7W0a6099xQhBn5z++vMokzv8I3xbJ9IXi
X-Gm-Gg: AZFdTZfgsCfOY9ybmFDBeh4Pr8JfzKz+TAQNmKnLl+KUOwmvqPchlyGzktKfq3Azwky
	8I1c5OGui1cQPknBivkyuG1ldIo05Mhxh6JxmLNeKX/nhbrfDXm3lRnXNcVo8NxWvCkpjul+r1g
	rBzvG5ScdmquncNWD13Iw9i0vs7QYNnjBhqyXg5WtCMaqeGFuD73g8m/3Hgaq42zfImOz7fwMTG
	KjY9ASCYIdgbC7MwYgJRW5KQ8lvENRxiYIOiTg885SYb71qjNXitWOO39ZtQQ4QUtnYzwEeXcIT
	3NvD6TInfLXpM6UaKT/1egzlhm3f9LyeOlWU5kgQfag04G8YLXbW3VXxquBjcJlfIkHnMeCz2Wh
	fjee/SD9qv1KL2eP17jBRspPomc/gerIzemmxeWztdIv2cCgcR/+vHPeeZx/45UmfCIKkqn4gHO
	hhjea4jyWErVNO1146iHg0s5iae+NsSxAQLBU7dWw0AmS1zjbve5h8kYjNjLd6s4jzFoLFyPjDi
	PY2ie2Y7VjYS68aUtQfOfTuIq6bNrRGarIghGMTFXWIqVCEAm4HChV1SgXF/mlVClErA5o3SvE+
	13gw5f1KWukHK5PDNkGrrJPLdYdIbNNCLfJJkutWlT74ifSWIRTzhywFfup8kVTkonITjimS7YS
	4aGZ7
X-Received: by 2002:ac8:59d6:0:b0:536:18c0:ab9c with SMTP id d75a77b69052e-55d6fd48c19mr554975661cf.43.1795916497415;
        Sat, 28 Nov 2026 17:41:37 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm251417586d6.45.2026.11.28.17.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:37 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Machek <pavel@ucw.cz>,
	Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] leds: fix the parameter name in the led_set_flash_duration doc
Date: Sun, 29 Nov 2026 04:41:34 +0300
Message-ID: <20261129014135.57416-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The parameter is duration, the kernel-doc calls it timeout.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/led-class-flash.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/led-class-flash.h b/include/linux/led-class-flash.h
index 775a96217518..f85857720687 100644
--- a/include/linux/led-class-flash.h
+++ b/include/linux/led-class-flash.h
@@ -217,7 +217,7 @@ int led_get_flash_fault(struct led_classdev_flash *fled_cdev, u32 *fault);
 /**
  * led_set_flash_duration - set flash LED duration
  * @fled_cdev: the flash LED to set
- * @timeout: the flash duration to set it to
+ * @duration: the flash duration to set it to
  *
  * Set the flash strobe duration.
  *
-- 
2.43.0

