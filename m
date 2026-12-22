Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939563;
	b=aVtGAHiDjl8yN6p8F50UiQrK5vT1JpeVlS2F9u+O5WLWjtNJV7OapRutSks04jabRVQD
	 ZeZtiy0CTz0Ji1SN0fY2TXKkoOPBiaGyyIu4wFVw4TYEvejo0kgTWU/pTxw5qnPiRS65l
	 Unm0IOBmFEDGrvVagTVv/E6fsFMOcxBrlnBWG4NODU9WunNz74C33X7nZKJVxDCXHBd3g
	 N/y2gVrNTSJAfOtfa1bSowpypN3N3ao8ZN0EmWHO6Rylb9JHLzmgOCyJdVsYsYLzHBM++
	 wuF1vQDGDVZ1YfQS/VibeczBHN0e92gVUlfaEyqtap1VOATBvWaZrvj3pAHLioZTlRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7pUxb1CKZHYDGmgG7agXlZB3uUI7ridU89OefLSCVOM=;
	b=kDZHFmiJwf044f+7OMOFCGUMpH6dxHyuiasl37ryS5FBbcfeCfBVBq0pX12DTV1NoauY
	 zHpW0wQ5SMLJ7tSacZcf2v+pvq2hXSm1S326eeEfhyLmGd58e8qVSUoUVnkzimyEmc9CV
	 NLNyrK4TAqF6u10ntTosU6dh3ST6+cniztF1EudVCbBVjBDiZuvwKkfpTNm0iIux+uxeh
	 nsiORsIfEMHk9ehKUpCnxC26VC+44rcdWys9eoiS7zArhhvPZuFQ6Y7TwRpAs/+OnhaZj
	 Df9cLal1fJF6wcj56SoK1vP/e/mxoohu232Dt4tzhgndTt1n0t5Q3g7bSEYlmEs52Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtrNi009;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2C5606A696
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B2C5606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtrNi009
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso373093a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939561; x=1798544361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7pUxb1CKZHYDGmgG7agXlZB3uUI7ridU89OefLSCVOM=;
        b=QtrNi009Br4SWifqDrNu3e9E8B5hLWCuIf33LWzwptXQr3LZthuszWVjOjHGswEH6t
         RoZSbly1xYYMY1DUezaaIuHHCTFG4wpOJ/vsFcpi9DpUQAvmGAOK+57TQBnkOXOkdxLF
         9xHRQ3VhkxrsUqxHyMs0D49PGGGZ7370xWgY1l4lw0BobloFqomwq0ZqhlFSFD00o/Ce
         g/AR6Sw1ni9zZJdMgal+dYQ1JzJumUL3MNmZGDcVWjsw7yf0Gkeo0E6GVosP7+d+zMsG
         F4Z20GxrbEPo5+y2Q7BOLztgRbqP2SzKgf3uzTVHMzceubZkClD6y55LyG5UaEljIEu4
         GgjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939561; x=1798544361;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7pUxb1CKZHYDGmgG7agXlZB3uUI7ridU89OefLSCVOM=;
        b=FIYKDcX+el+hWzlLTTi445mI9jHj+UKouSGdKzeMpDLwrxF/bE3hx1uGae/qKSt3Fe
         1DR/v80ZN/Id4KqCi1yDIdiKhrRQoomLXv6cXgWMjRrLnWk5Gh5Ms+/ZVqRfXBVBD5Ju
         a1yyLP39NCGesIOzcA3BEisnci/YmwUV5qo9M7hmomzF8Nqaq//m+LyU8krpu3hCt7gK
         hyfRfJRft3Jd7wdQzShIsqcny/8PmuXxsfmBfsFZxmj/yxA7dBHrwzRlQGNVLqHi//v6
         BNwjzTgpWJkxwe1YPtMQ8+XgMKMEC9aAV5ZqMgLNPemaKDLEsEuiqrJ3f/5ZKpEUOSz/
         iNKw==
X-Forwarded-Encrypted: i=1; AL+hErGH7UlLmVcFDfxmvxe4hyDOR01pUz8+iOe8ifhMjpx+Otvp6YatXDQ/Wtfe1sJibR01mBPtv229IeY4DPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKogUabxAqEkTbt40NUjlOEO7OBoXEmuL+JcLTedSjy+LzjT0Q
	35p9l/a5XjNMP2lWq+GAMddQTxsPeeMsjr/VARcLCuQtD7jadOwCEQw=
X-Gm-Gg: AZFdTZe8HaMS4u+zbkRxgaz9gakK4fRCZmIOpZd5/uzR4RNAiZd1kyxuTsvIcUqH793
	FkTSIk0ypM2gsSp+/LAzircts1+j/OJgslUyR4vvTg5WmUpsWN8gYwcfd1Sby8XqHsmJEhXhGKZ
	bLcaVg62sSbnrGjbDaR/Clqt7FtNvxPiHx4yb7EBLpUXY3KL77gXWxQhZ0v+VygW+UdQLT3Wgej
	ouR5P6ogvyJ+FgJ4ajPGJcaT76KUiQjbroJFNbEZ47khgnyecIPbzh5FDGkYbe0Q7bnRFg6nu7h
	tEwvP6RzpJpc+03D+o0CR0uzc9O8DxBk5OZ2ioEuutH/EZvAJst3DFj3p4oBHY6seCazI7Ff/Ru
	BGsVM50mj5zj1kr1xL2iEYu7Ru6RgAjnykxdFBJ0gM4vCVHIbhHXd07e2xD9kKkjEpRiHOFc32H
	QPrzWAUJJWuVUXZ91y2dDgdIntTOR3zla2bAzLfq8o9+ngxk+YlOdfPV1Ay6/1fY9+EcIDbtNqh
	eYfKSHpL1M1X02/3ps0G/Dbb4SIATyuuh4cRQulYJ1yV+QBuKUp0IMgldFY7Ty7mqtJK41k2f45
	n7wVdpmhbp05H9djrsxQPzytcqWGLpYMplh5XybTn7YlPgBwjIW+18jvKL9H91oUDNlBZvnx7Ej
	2zDgfX5gVEPSu6w==
X-Received: by 2002:a17:90a:da8f:b0:3bb:7744:67d2 with SMTP id 98e67ed59e1d1-3bbbb7e0de7mr1630414a91.54.1797939560459;
        Tue, 22 Dec 2026 03:39:20 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm11583277a91.17.2026.12.22.03.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:39:20 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: David Airlie <airlied@redhat.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	Ville Syrjala <ville.syrjala@linux.intel.com>,
	dri-devel@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] agp/intel: Only call intel_gmch_remove() if probe took a reference
Date: Tue, 22 Dec 2026 19:39:15 +0800
Message-ID: <rc-900-20261210-vc-476-0b09c02ea4af@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Since commit ebb7c78d358b ("agp/intel-gtt: Only register fake agp
driver for gen1"), intel_gmch_probe() returns 0 to agp_intel_probe()
for gen2 and later graphics before it takes a reference on the shared
intel_private state, and agp_intel_probe() falls back to the native
AGP driver, which matches the 830M/845G/854/855GM/865G host bridges.
agp_intel_remove() still calls intel_gmch_remove() unconditionally. If
root unbinds agpgart-intel while i915 drives the IGD, this drops
i915's reference and tears the GTT state down under it: the scratch
page that cleared GTT entries point to is freed, and
intel_private.driver is set to NULL, which the next i915 GTT update
dereferences. If the unbind comes before i915 probes, the count drops
to -1 and i915's intel_gmch_probe() call returns 1 without running
intel_gtt_init().

Only call intel_gmch_remove() when intel_gmch_probe() returned 1 and
kept its reference. That is the only case in which agp_intel_probe()
leaves bridge->dev_private_data pointing at intel_private; the native
path sets it to NULL.

Fixes: ebb7c78d358b ("agp/intel-gtt: Only register fake agp driver for gen1")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: x86_64, GCC 14.2, W=1, CONFIG_AGP=y CONFIG_AGP_INTEL=y (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinds agpgart-intel via sysfs on an 830M/845G/854/855GM/865G system while i915 drives the IGD.
Found by our LLM-integrated static analysis tool under development.

 drivers/char/agp/intel-agp.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/char/agp/intel-agp.c b/drivers/char/agp/intel-agp.c
index 4c9a79a0bcc5..ddf133798578 100644
--- a/drivers/char/agp/intel-agp.c
+++ b/drivers/char/agp/intel-agp.c
@@ -811,7 +811,9 @@ static void agp_intel_remove(struct pci_dev *pdev)
 
 	agp_remove_bridge(bridge);
 
-	intel_gmch_remove();
+	/* intel_gmch_probe() only takes a reference for the fake AGP driver */
+	if (bridge->dev_private_data)
+		intel_gmch_remove();
 
 	agp_put_bridge(bridge);
 }

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
