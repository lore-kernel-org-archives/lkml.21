Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921569;
	b=ahm1veMVZtYYAsqhDZm8hEdywiaqn07z1p/rAqe0KSMbKR7DssKfZppSKbju5LoJCZ6P
	 ejqsJ7vZ0XXATY9iOqqEfNgcFpUbCtTwz+u4lgcEOh2q49sMktex+cdCtgb8Q9o8YsMgb
	 xKdyyWf5Sw4+Jd0r5ULVbNXJ3mLBMgpgITbXSnc7FUAkGYWSxetW+h6pAZ1WwNH5oifVl
	 TM1abNMDiH57iqzn3ASQsEJ/u4bJ0LHPIUbDR6ZRR8PHM+j6lUH8fwuf7aS6yX/da6GYZ
	 kFDiSjE5ZmGwZQDxOvinklcvI+B8dl1Hrkp7nglLcbh16AH+iJHfBZDOryC/1Bzi5Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kzoeU5BiGAYWfKv4ijwFLaWj88SF8QmtsAqu22PnyyI=;
	b=gxQD5h50GVVqp8DEqEnIdhsgCxkKwLFzNRAXj+x3y5yqMHjAQPxosmNYRyh8uh7Jw0ib
	 iMoQ/teffi95yOHvXRRsjYKQc1XdVXhTwIfHkz3PhctqHykLapbf5lE4SNWE5Xns+6W49
	 CEUZpAd9eksMDPk1VNuZOLD6eQD6n+QoK2CCNyJF6Fv9+1CFFVl5nHiQHOf96nZpBTvtL
	 qdTL/8jBywAtBVm6yOxl7z6ArrrVL4qcw6C+DbdbVe4p7ukG1GBL6tPDGllr/BcD544C6
	 3ubiKPoSMs13PUHMXx2q7qQrTYuJOj6uA6ER5dE8nIMMLUTkutVLSB9cGL2lT5eNvtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZE8PaQuX;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1132B606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1132B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZE8PaQuX
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso4532815eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796921568; x=1797526368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kzoeU5BiGAYWfKv4ijwFLaWj88SF8QmtsAqu22PnyyI=;
        b=ZE8PaQuXfzUgt0Zs41aAQE+APNw4gfdEc8W6eJBLcydBX7DAmq2gZDHhCseYE/405t
         pf60rsnKzOeeG9RYLcpTRewDIi3crCQfu4ERU/iiFVMhreT1cXVbfScWzI8uUNCwSIno
         7zwoJW0VHaiU6K4BLn3VOdgs0y6jNp42OykMjHI+LfiT+DwJTkWiA8mEH+XHkOE7g113
         WXHyb6+Ge5Ai9qWVAgpgHCPC0hqVZ9KpS+/HA/usH0z1nzfJaDtbDgfRq679etRCHeKl
         CuL+WhkeEoOmjoy0O+P4GI9slZJ9xJfGP/pVnMR60Oh6yvRWmSr39wbAtsbnZQJOmZQi
         7BsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921568; x=1797526368;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kzoeU5BiGAYWfKv4ijwFLaWj88SF8QmtsAqu22PnyyI=;
        b=DJW7gR56wc5H0IHRbgezxPyLEKNomCTFOl89aiexCWmqW9usuU54Y+3RqR4LwEJ3An
         RQS9Y0xkyGBx+NIGGR+2h2BiWDNkGiOqCi0YtRQEJpgdcWu0GF4WLJV21HI3Xnc45HjJ
         cKldLrEAwXlE+t1s5L8aQAZT8UesmSmA0e3bJzvTH9TxdURlxJzggs3bKG+0nUpELKwu
         tbE7ZK2WKAzNl7vGBMUir5iJVf1erT9C5WIkuAp1M3SULbrzsuBSWQOUJ49v4uVCvECc
         x7iQ7BKuWhxaNjR+9/XR5Aq9HYQS7+7yRAI8ZO42fX9fAfIv2A+mJB23tY+24lhNkyfr
         awfg==
X-Forwarded-Encrypted: i=1; AL+hErGYHTei/9dhk2tZrATNFMMT0zbPDXycy/pSG1KYKs+HEvTWBae5fvJzsVZWDbZXQAp/cJkgHr5Y2DPdjnQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkynIt88s45NNGI6I/t17B4GMWhiipQ23kZFeskpJyxOaH4BDR
	GZNAcp34aCj+H9TAsG634tnsttyHdsimRqHENqtGOv4h5JnQGAlnP+/z1lV+o3C+nMo=
X-Gm-Gg: AZFdTZd6hThMEQ36LGZVnYKmnI0waYj+KpNfg85uBKBZ41JEAgUqGowy4p1YdL2RE/t
	c4upnKVcWfnNvJfnIag9SlrT9EFDaoitjqnKe025wRsvx6WdeuDjlORD7dXe4Fa0Bl1ukEbvuYU
	SdeD++PbGTFiNfCtwbV18gPa8RjN4ucKAVucCz+n54aze64YN1XnDEWJ3vXUG5s1ZkW1g0HzYBL
	Lt56h8JOU40dA7tPzgrXZADH6B7Dzh+KiG5YdB/9V4tjbL3zaz2vB9IUt7lkB5w9vFZtTdSgbbT
	Lj2m5y/FjjpL4LbZ7rff68Q/6DAHneLd1MpB3aDAXnb0eEIUZloKfyjA4DtETXMJ+rSaZZu8jnV
	TMJRYsukqUBOu2ObWVgIr1SJ74gZwJTR/Dn14HDTO/SSvUogdpB0ee0h1iMG2iwxEW719OhUadt
	7FYCis90+9TitfyiF39fKdcKsbSXyNDBKasquvATIlHxUtuxcdc0+jZmNeYtCIeppDlwkdhcPjJ
	Q4H4uietUSCu4X6fzYYrpmBF9xjmIxOX0MNpxhDy2tnYwlPQk30gTj7d+dHdUcFuAnDNTABRyru
	go3U/eLxTpCB0meobCqaEnRI5stF8xUv2IKDqe/hdudfoam0seAW
X-Received: by 2002:a05:7300:c8c7:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-389bc5da249mr5211318eec.32.1796921567848;
        Thu, 10 Dec 2026 08:52:47 -0800 (PST)
Received: from nagraj.tail8a2ac.ts.net ([2401:4900:894c:e10f:3b44:3f7a:4fad:eddf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b614b11af1sm627888c88.1.2026.12.10.08.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:52:47 -0800 (PST)
From: Sumit Semwal <sumit.semwal@linaro.org>
To: christian.koenig@amd.com
Cc: phasta@kernel.org,
	akpm@linux-foundation.org,
	kuba@kernel.org,
	sumits@kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH 2/2] MAINTAINERS: Update Sumit Semwal's email address and cleanup
Date: Thu, 10 Dec 2026 22:22:27 +0530
Message-ID: <20261210165228.111290-3-sumit.semwal@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210165228.111290-1-sumit.semwal@linaro.org>
References: <20261210165228.111290-1-sumit.semwal@linaro.org>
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

I'm moving into a new role outside Linaro, so update the email
address to sumits@kernel.org

While at it, remove myself from panel drivers where I don't
contribute anymore.

Signed-off-by: Sumit Semwal <sumit.semwal@linaro.org>
---
 MAINTAINERS | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..d8bc03dcbb67 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7865,7 +7865,7 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/teigland/linux-dlm.git
 F:	fs/dlm/
 
 DMA BUFFER SHARING FRAMEWORK
-M:	Sumit Semwal <sumit.semwal@linaro.org>
+M:	Sumit Semwal <sumits@kernel.org>
 M:	Christian König <christian.koenig@amd.com>
 M:	Philipp Stanner <phasta@kernel.org>
 L:	linux-media@vger.kernel.org
@@ -7938,7 +7938,7 @@ F:	rust/kernel/scatterlist.rs
 F:	samples/rust/rust_dma.rs
 
 DMA-BUF HEAPS FRAMEWORK
-M:	Sumit Semwal <sumit.semwal@linaro.org>
+M:	Sumit Semwal <sumits@kernel.org>
 R:	Benjamin Gaignard <benjamin.gaignard@collabora.com>
 R:	Brian Starkey <Brian.Starkey@arm.com>
 R:	John Stultz <jstultz@google.com>
@@ -8409,7 +8409,6 @@ F:	Documentation/devicetree/bindings/display/panel/jadard,jd9365da-h3.yaml
 F:	drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
 
 DRM DRIVER FOR LG SW43408 PANELS
-M:	Sumit Semwal <sumit.semwal@linaro.org>
 M:	Casey Connolly <casey.connolly@linaro.org>
 S:	Maintained
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
@@ -8542,8 +8541,7 @@ F:	Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
 F:	drivers/gpu/drm/panel/panel-novatek-nt36532.c
 
 DRM DRIVER FOR NOVATEK NT36672A PANELS
-M:	Sumit Semwal <sumit.semwal@linaro.org>
-S:	Maintained
+S:	Orphan
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
 F:	Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
 F:	drivers/gpu/drm/panel/panel-novatek-nt36672a.c
-- 
2.53.0

