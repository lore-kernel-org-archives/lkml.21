Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408709;
	b=WIgXY4s0dnlNn4LEZytIVgdkISWzNfilczQQw70gsf8TdErcN4RyGAjRuuGch8jmBIT3
	 nIOE4eeWi5MjueaOQ7rDP8Ak1I1XdR9c6xcVDdBD2QC2xS0M33i7Kng5L39StUqzAg9d6
	 nqlY+AcWv2wsi4KrXDNCHzNGtNDv1i1lnpy/4E2ur4hmTp3ObzQW6upvtg7cxvrx0mTUe
	 PTq+4DAjOW8WYFZWlcDNOaTYp1gtRSuaQCbSKtH7MNcuu2qnr3HW5PTRsl0NJ9PLSvIwh
	 MWKgR+/UpH5SC3aDvfMjDGKRhSVFVcMillWZgC0y1YtHLSFI7alBXeaKodOG0MOth2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LgvDFXNotNwR8xMZLmaQlgGmmWcCKizwzx1EBgGun2E=;
	b=eKM4aIddSShZxXdbnYEmnAuTo9G0HgLhCynUx56YckxdfbkanUXt8pOWBGiv2A2EeQwm
	 ZpxPSv16EgwQpbp73rJ+9A/a0cGDhcPDFh5KlEMi7WWPnKFjwF6OiS0IuBAstYJ3e9b42
	 kb4hyhekBSKW+VUsQy7pQKBm8bSP5lr05Csb+/HsZIKdyZyh9sdjV+Dz+dxzUroF4JImo
	 SNiY1BWDbDu2d+/ya5K/XoVP9gTGKEW9ZTNeCGLPSrX1y6mF6B/izxfDpDoTbwJ2iZ+SL
	 Bon4xEjPFT41rY6eWB9loghvluq6UVxn1S19TVj4iBx6swV5X4S6VCWsENOoOefbEkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODWU9NWl;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EAF606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19EAF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODWU9NWl
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso850433f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408706; x=1798013506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgvDFXNotNwR8xMZLmaQlgGmmWcCKizwzx1EBgGun2E=;
        b=ODWU9NWlRe8W+WSKtiA/a4a8LSI9geordQSR956m42qSG8m8Ul4K41E/Wctz+IJ/nx
         K9Lak74t/+Egs0yIsgv8ACSxBw3GHLVV03YzHo8K5tR3IU3Uay6CFuX0RDpY4sTgwLFz
         zqf5r7VihjLX2quF03z9iln0cMrZ+FG7ljU2t2wh4ss/qZx6XwBZgDmex7x69Qcz/p+e
         s/SgRUkFPaPOfrMR/13nOAEiVaau2/KcqW/tHxvEARJ/hRicM8j/61YxX0ZCUfcBpjzb
         X2GmrkNVIjNp7+qX2PRqN0ONP8KKAIfxqeivR2JC+urPvzpVUuVzB+Fm4UQFMPKXoJF/
         d32g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408706; x=1798013506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LgvDFXNotNwR8xMZLmaQlgGmmWcCKizwzx1EBgGun2E=;
        b=W/mPXYZzWnuYhUQM+ybAFIud1FOOsJECtdNgxAfrkLF7jSukVnNjZgtVHCzV//d76q
         rfpsKErA0t7sHxU28u5l5qLHgWPZ8L/HJkiE6M5YG/aYq+BeQuu1PKg5SadLVbs/8svJ
         XpYMI0MK6+HDTLqWXsRqfMsmLw4W8pHxbdsHcnyL/nF2V9hgXighKLUDFFXa8jBVEU4s
         YMrTGWi3ZV/u2G/iCnE+bbMhF2+DdH8rHevTysQ2HxdS+v4Xe5Ew8ukrnKwVk9gvVTMz
         6G6G6xWxPTI7xh7FvVOg4jj7LWyTRK0LVHyQOMsoPmLUuqLdYMD/Fvd75N3P1NN5XqtP
         avbA==
X-Gm-Message-State: AB4q+uHf5qFluoWUxCpg+YwV7J3tL9jukPLCaXCMvX/c7ade3pu7QvGV
	t7YsZtX8d9F/Ur1/VG5QO/smlVmf0gX3o5UrMwQbMHlLgMYk0dcfljhbV0++lg9s
X-Gm-Gg: AZFdTZdstdNufoQgydrIXEDq7wcl/E2rPjYlO/pGZIBFGOnM9ofnuVRKqPa4Ki82pyb
	Il9Mg7QgB796Rm9+8XQP4Sf83J0of2fdcjTpiYihUs37s13lxmv7v5IvUEYC5Duw2izNb1rEP6L
	B8+raNAeV28Xt6vaOQy7G8Iwt61UO9qKVrEhFVOM8YWwTAykZqZl5/YXEgtLSK/mpQgbv8aHEgF
	Yb5H7JCCSeRW1oTfV1jwNp6T9Klu4A+4k8xtfHkKFWMKIU2YTY6gEZcLHp3ovKJsV123B2BgbAw
	dQ4rNqiQz4dCylXAdF37Iz7hhWuQaLt0qyiHPDQec8StssYmvI5GTnMLhkP8SVmXYtelOfYa4Fs
	qyzg7gEpXwE/yhOrxdUj3gGWlYOhRW5Yq/R3H7nuT6q/ECO9mcQ/vQMmdRZeL+QPHpxo1P3XhWx
	izE6nMbQeuj2J49Z9Z8Ltr/N0UYdOD87VzQhm9SR5zruCW1vteIwiXK7zk5iv1KGsCsCdFcpgkS
	NoVGU6Gy5a24QFJ/5g4l7yz1HJmSxdv4+0w+RDDIG/oH4hSOvGSHZ0ZqJV4s52vD5VyflG27JEb
	t2Gdr2qYdlxdSZ/F82NrXiIRGA3jf9wwyo9ruumZtA0xeIEW8YNxV/aakrbzjrcKqLiiNG7Zxva
	jNyy3BvWHdONrgYCGRmVf
X-Received: by 2002:a05:6000:184e:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4ea5ccbf6bamr3149408f8f.13.1797408706186;
        Wed, 16 Dec 2026 00:11:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:45 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Wed, 16 Dec 2026 09:11:31 +0100
Message-Id: <20261216081143.2332759-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../npu/rockchip,rk3588-rknn-core.yaml        | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..a0207b76a 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,25 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3568-rknn-core
+    then:
+      not:
+        required:
+          - sram-supply
 
 additionalProperties: false
 
-- 
2.39.5

