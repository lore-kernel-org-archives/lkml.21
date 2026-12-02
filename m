Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206163;
	b=ihJjqyUg+b4Fzq0usai/VB0LzHXRl2UmqFMlG9/K3OG2Go4WOBaSoZJoLE242D49CvUO
	 4SfY6X4JBz3KpvALKzkGix5NzQGFVHeiNvaE9GxgCS8OTF6vod8Y8n4O7tEW0A8JvryOq
	 bkJb3l1iw6k+O9lEGaV5G6Y8ehWiV8hhp0h4KAsD6Jh9N5TQHLi0f5mGkosi2EcClFvyH
	 TmJ+/TUxyB/O1Uv7e2+PM80lEMQd9dTIUpx8a/z2mKTbqoYge4nMpibiae4+4K3PVjGvo
	 7TAeeo3VYwZgDakLRG4JwxTAXN3q85q/bIFIMQrkfGZsckYQqwFM2Jgeb2EVT/eAzEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zJqOaaKbzJ36tgo7bXApWTOu4MFK/dN4umE17yZgREU=;
	b=1YHr3MsBB2jwpBlF5hvqnJX+lgFi2iVC17u/+Mk5JBij9NbZOtPyfB8Ch9NdYbLquiXA
	 EmWaZY7ALKZuUhQEXYHO40Ue8h5nXUcks7xuMifX9ilEaUa5t5LNKcthEvbvov4qf3M24
	 c33bltj/0jY9QJfxbibG8hd6jFnifCx2GOAUJGbbmJvxA5mhTD9Zp6Awwr0rTgoAJJkcV
	 +yd+2vu9wyVT2vJmtrjQk/JI+geAkjW91ARm8MTaSKr6wdWpIoyTDZ+S1a7kDa4VUSG1X
	 Bue08yMZCr1a9BtI7fWb9IZtotRh8tv3EInA/jLV8AU6AwHn6V4MTDnJTeFadvbn2IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmkDWBRO;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A45D606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A45D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmkDWBRO
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c336eab8so10428172eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206162; x=1796810962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJqOaaKbzJ36tgo7bXApWTOu4MFK/dN4umE17yZgREU=;
        b=cmkDWBRORrqrj4dgYCLnHTw6+ILdWQctiF+cQHsUfpLmWDPae02JNrZ7nwsLx2/Vjf
         KzQFKunf6w5ejGWXX+K9piUnL1ysmUUybQ+UCq+Y4EuSPqnNVCJj1GuWZOdqAd/hzyW0
         /pkT7g8wx9W2OE8r3WisL01NSWNSbqOZH2/XjjPaxAqNNMz2qBmriyv9JoRie7R97Med
         7qQiknxWQ/6SFcEtvS8wopn8rEt9Gx0+70kgDRbFoastE5B51r8nmsS7url2qC7Ao4VM
         Ts8Ih1karTA5ZbYbZM0NCUmO+VLp0Yg7bSmfU4d3Ul6TXegWUUdljhd7RBbJLpPvcVah
         422Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206162; x=1796810962;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJqOaaKbzJ36tgo7bXApWTOu4MFK/dN4umE17yZgREU=;
        b=NPN2NBD9O1Zji5ISWFbmNo9lsKxgBiXPEYuXZde9hIWGr5d4d3YjEEAWwo2beDM2BH
         MGPUgCxYvzUF36j+I6ePv8PBwsGwwsT0tWJZhhOM/qnW6i6eqJwhNoTZKy5KUWiUEtQC
         3sO7YtYBX1NNPLZhDbpjKGICNPNbwQSeXHiQK5HDlNidWm/NLN/pnu5XRw6e9ZX/Nq11
         tLQmGT6nP8C2egAPga3n4n1gD2/v/Fr7jTa1+N6NXk1olBleP8rTCJvMlR1r9X/zX238
         5lGMco5LAHEpu4ConTqyPPX3pX96wBYJLRWiUcVp8vGxdAZ2rkeFZPImeoQbMduxX9NT
         gXcg==
X-Forwarded-Encrypted: i=1; AL+hErHNS3nyQym+0BdOQcdpaPQYVQGcr+aLBhsVuR4cyBtAYmEiwzq7frvnEHELuV3FceCJDeJBcl6TcbxlHzY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/X9EETgMR84l+y4o8I7h0kY6fDWegmS+hjNTP+a3bqgJkK6W6P
	fUSebYrqnyL2oTauwBFHV75vI+o1hsZjLaJlITb7b1PoBrE4KPuOk6s=
X-Gm-Gg: AZFdTZeUGBVjVcTD2ZlJbj4HigUqBZPEogCp/QGEN9HEQgouFtEAxYFM/mwD7usNHv4
	2xFYuhRnE1eOzLsJu82JWfD2T0WHZFzGcvC3cCRNNUW6TQhRMAOaIcqEjj67eLirkWAeBRa9lSl
	/i3n3I/kDHr5KdbB83VH3YoQqHAB2cEHe01Gz2KmgaDpXv92kKI8VL+z0hzjffgy7FNaz31SuFm
	kVaFNwL42pyP8NJ1J0NfseQyQ5N33IediuKtC5PyR5TNZnbGKJ1QHd4dh5s9kNOyKypXMdDtn3h
	lChDK/FNvC55eir6/oiLhmRtf5yi4loh8erbdWwwCs8Z2muDwp1Ovhm0paNkjvD7tpEj2w7JPeQ
	ae0jBd0t5Q0W86dSl5zBd8JX6t88Mpzo9IXdRHgJ+dYVreMTYjtCRcJgIZ/21FUiDiQhVE/4ddY
	u+SJX8BqNaGnI3bEfqb57ZFPoExmYZnH4kkztPhjwPFHkZSNXVjjtShvpQTqdJwD0WqKPwFPMsh
	hg/j+NqEF75aDx9rPbWBLpbj0Lxpgq+Ix36GxDAnKxmYsH82Isl9QdZpsKQyOpMYJzDBKnNfpTN
	O0VtEa930tKopB3Ahyaa42GdNL6FNJ5Y7XKlRg5WXdp1N/xszwIw3CxVJn0PL3xminF7JJ5mkkK
	a2cSAniNjd70YJA==
X-Received: by 2002:a05:7301:5098:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-3856c6b010amr39485767eec.1.1796206162416;
        Wed, 02 Dec 2026 02:09:22 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cd04:33e8:ca6f:ad5e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm134764015eec.5.2026.12.02.02.09.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 02:09:21 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Leo Yan <leo.yan@arm.com>,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] coresight: Fix fwnode reference leaks on probe failure
Date: Wed,  2 Dec 2026 18:09:17 +0800
Message-ID: <20261202-coresight-fwnode-v3-0-0a96d911fa55@gmail.com>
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

The CoreSight core releases the destination fwnode references acquired
during platform data lookup when registration fails or the device is
unregistered. Move the lookups in TPDM, TNOC and TPDA after the other
probe steps that can fail. TNOC and TPDA also return the trace IDs they
allocated if lookup or registration fails.

Changes in v3:
- Group the three patches in one thread following James Clark's feedback.
  No code changes from v2.
- Review: https://lore.kernel.org/r/b83bfb3d-d654-4b99-8ed5-ddbbf90fa6e1@linaro.org
- v2 was posted as three separate threads:
  https://lore.kernel.org/r/20261126-coresight-v2-58e559131f2f@gmail.com
  https://lore.kernel.org/r/20261126-coresight-v2-9e483a5f35a7@gmail.com
  https://lore.kernel.org/r/20261126-coresight-v2-e1077abdea61@gmail.com

Changes in v2:
- Rebase the TPDM fix on the CoreSight next tree.
- Add separate TNOC and TPDA fixes following the review of v1.
- v1: https://lore.kernel.org/all/rc-b1-20261110-vc-178-2d9055f946c8@gmail.com/

Testing on the v2 code: the baseline and patched TPDM, TNOC and TPDA
objects built on arm64 with GCC 14.2.0 and W=1, without warnings.
No hardware or runtime tests were performed.

Yige Jiang (3):
  coresight: tpdm: Fix fwnode reference leak on probe failure
  coresight: tnoc: Fix fwnode reference leak on probe failure
  coresight: tpda: Fix fwnode reference leak on probe failure

 drivers/hwtracing/coresight/coresight-tnoc.c | 22 +++++++++++++--------
 drivers/hwtracing/coresight/coresight-tpda.c | 29 ++++++++++++++++++----------
 drivers/hwtracing/coresight/coresight-tpdm.c | 11 ++++++-----
 3 files changed, 39 insertions(+), 23 deletions(-)

base-commit: b7d7462c7f973b65de511db6bebb99fb29946ed8
