Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011575;
	b=cA144+ubMgcdKgVmuFm/cK6w9ui3NR/MeUpcSCyyo4emQKXctPGmnF5VGCdN+LyyAlsS
	 dtnRQo+c0Ba122cttkKjm6PfT8SWXcXejZUIv0MszYMFwybOvyrGCrox+o9mJK2I44+vO
	 1QGAEJhCl3ReJtVmptTvTiBXdCQ0u7N9v1PqP5825H/pUIdpNSgby5l1krFKpFujOF0kN
	 k4pJxQin+ice53HoaBqVXs7b6qhbITZARRSJGt5HqSpYZ3EsjhikPWs0gp1sc/kgL+KDi
	 GCYjgy7fwuXTeXczFqPELEXA2EAIfv5p9pxqsfl+TZNAiIbxrffqGimYhHyz6yTUTEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BQDrGH13IfVyz6T0vaOx9NO2k+byth4hvjen5eDnJ5o=;
	b=LpWS6nUxGPDIAeloC7thGmiJtEqyd/+wKkU3Ko5thhwJlAf1tOIBLs4OpQZco/8r+UtX
	 c/Nth9VLwFT4+GQDan11Y8+eZfTw5ZG3d3ixdgh41j7X0zcHEEQwZUCIljcHgB+f90RQs
	 WfgW9vqvc0+TQrm5LG+1CV6KUVzs395lImXMr9nc0eDWc3kFXA+wIsUK7bMgYRT6I6Sol
	 oF/X5DwrSMJfXfd/KqE/e0ld9Hn/w52LDWe4XTGHxJL5SuVf2CUKDFDoAPoYcHpaG7228
	 AoLVm0FIWmmFJjjgF8R7LOQGlRFU3m3/buuv4nOo5iHPNhM7DwnsFdT4AEk+0HPv5Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=RFuFizfc;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD74260A262D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD74260A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=RFuFizfc
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc31b98c91so138575e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797011573; x=1797616373; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BQDrGH13IfVyz6T0vaOx9NO2k+byth4hvjen5eDnJ5o=;
        b=RFuFizfc6C8uS74IcnZYxNA6wATwES+pUPVBXchp1D7Xt/vJ5ylX06JoE5vyNI5Tz0
         4AphNkNoapQ5NOqh9ldL7B5svBWMk+PX4du6lhQiC1M3F8jaUU1bfWxfonuGFH2Ongla
         phkeYfaYn5dT5rpHDNkrw2G4M0P2P0k0fL47xUp88nDwmDEBHtMKBTPDU4izQjdk6GMg
         Ea9L1xBKhcX0Q6Ku4WG2K4JFcxH5o6sC9L7h9hkgOmJuhEplSbOWazxfiroxUu/vS+Wd
         HQptmBqyQkQ6x1oWxabIGZNBL1yNsp/fOsSS3WPHqoiSFsqYKkh9aEB25LWG8gXoai1o
         hJ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011573; x=1797616373;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQDrGH13IfVyz6T0vaOx9NO2k+byth4hvjen5eDnJ5o=;
        b=s9aKtPCvS674gILalglAGgqVFSgYpYAyFIyYt0tpoy2pxVxVFeJ6EHUvmSr/Qq/10I
         NbVGMG6Xx5GbILU4FNfh7bzGp3N6QlPZ1J8jpM1g4ANReFP3T4wiBdehDPHu1gRS8HIu
         lKxI08sxXoBj0TX0Vgkt+wH2vPIu+/qvYJ5E/ump79C0/6CHZ6EaZ1pAlzE5IYVypDC1
         93gHQEa1D4LXPh5t6HdItDkHainHB1Kf00FYz5EI2MBQPCpwJcslVYRHanbH14VJRxtI
         gjHEG2ymLGmG14gg3u48cP9mB1tB/xN2eOxxsuIZk0h0kZnkb5iUKlfUf9i4M9Uo3Lxv
         NzPA==
X-Forwarded-Encrypted: i=1; AL+hErGuTIBW40qtQbgVzd3JqC/8qnmSuTFDtkYvXX5RIy8yNC0btfC3lexLqkqDdr/gDzqCbdGXQkUylQC7cdc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SnOG/9WUDKfmdwq1OboZ3zvyFs1d34jgus3F43ym/aCiEiQad
	QPc5HIZ0jncvTdZSsnWgE4Cfc8YL7EAOo2gydS3JmVBG41ie6xJi+SHkuRxMdga64hg=
X-Gm-Gg: AZFdTZeYRxFgoRlc53/H+taivhSm8hXWBU0ptuK0vA+0GfOQ/1btGGs7qd9OpZke4L1
	yWf8SvXRJLFeaFHqSJUaljvfxLg+ygn1f3kLIZJyFJljC8JCAPit9KuBs43coRIE42ZB6E0e5AZ
	MlJcCSuHBw9Vx/vX1kyZYZFOzdiHFzSEaMyxBdgxGulQ+TBrwZrvO+eTZ5zEork/YojIBYQ2o7c
	0Q9ORvNqC6LuBUaKJqJa1SCLkuo9U5Rmzx3hptDfDSEE/GCckl2O4KPGjt/wi/UKQfQeHfxrMnc
	6n4FJ+z6NTCvtxmJL7Uix7GvYw2Hq5Ajkg4aJiANH1PS/f77kGIOscrvZgTPoUkmW03MTgm4a56
	2SIjLSFIgfQzmMBPQ8lgIGq2bp7/hhMbCQ5o2gl8hiyam8QMD8XDi7jummT9xMs9rz/HgaAz7er
	1xSaQtDoy5/wr1UPI7Qlt10n007AbdJOY5kZUFTbVb6Y2P6K3j3AmPVDaKgkKS3XOXR9nopegJo
	VzgK+YQCZW9mU0M/8FQBAU74mjEo9jyHXhYqbQpq4TYDDn2/pBUHmkvcWgOosh0y6FjqWTERazL
	/QEqM9BwOX+uAi5bb2/k1ztNwaSqYQnPOC3P9nF5iK4eIR0XRufK400NGGDRI1TbCj+lr3Nq6hr
	5Zf1gqnLaGq1f/rppjQc=
X-Received: by 2002:a05:600c:674f:b0:4bc:1d21:f1cc with SMTP id 5b1f17b1804b1-4bc27a11910mr77198145e9.19.1797011573254;
        Fri, 11 Dec 2026 09:52:53 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm64871345e9.6.2026.12.11.09.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:52:52 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH v6 21/21] drbd: remove BROKEN for DRBD
Date: Fri, 11 Dec 2026 18:51:46 +0100
Message-ID: <20261211175147.688458-22-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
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

Remove the BROKEN dependency now that the DRBD 9 rework is complete
and the driver compiles cleanly again.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Link: https://patch.msgid.link/20261206233942.344522-22-christoph.boehmwalder@linbit.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/block/drbd/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/block/drbd/Kconfig b/drivers/block/drbd/Kconfig
index 713ac6c9f9f1..058a30efd6d0 100644
--- a/drivers/block/drbd/Kconfig
+++ b/drivers/block/drbd/Kconfig
@@ -8,7 +8,6 @@ comment "DRBD disabled because PROC_FS or INET not selected"
 
 config BLK_DEV_DRBD
 	tristate "DRBD Distributed Replicated Block Device support"
-	depends on BROKEN
 	depends on PROC_FS && INET
 	select LRU_CACHE
 	select CRC32
-- 
2.56.0

