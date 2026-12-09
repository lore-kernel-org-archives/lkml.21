Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816016;
	b=vSmvWc4mZhQOaq2MVV0dK+ZByciRVOMQz5zTRGFIbWfIEaqtaJBv6h/UJO5MkaSwW+wX
	 /vtdpRAKXkH06AqEjBJAkW3UrFHo5Jd0x4wCaU7UREaz+1GixwJwuz6Zb7UvBR74tXn1+
	 ZY1TN2qwqKcCBa6Zk9dRlv20QfsLUDYA2pcj/DBOxMRMnPf3Uu549YPdMEBowex++gK5c
	 hZgrFGVr39RHonS2p57rTOS+dPZb+Xmu9PDpvLsZxF1fsqqVDYbj5BPUF9QyAZ+wrdx05
	 fY5XnZjMA6D/K//V//2/oOp8465DdVxBCSO+WbpqVt7iBWtKQldXHMMDt34+MF0O5Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EqwHRzFQRF803bMoBjgwJaF7cwl/sd6u4BoUVx5Omzs=;
	b=VJzFsgho9f6TegKXnqm9eHqd/ju6vS1Tgk4zqFdceh7aoBM3tFagwpk7k2TZtX92hYaT
	 XPAU3z+3H76/18Bz+UKWsWjg87VMm+Bsz4+NRHO9Kt0QAiN0YQGiuKxDKAEagGU/HIlXf
	 SkDkqlVhLBX5f9n/I9CozrXRG75/ie8L70AGgquVe7vkEjUBtqDpnpOyTjZwKHI7f48K3
	 0VJF5G1u4HWbYQUbrZOpS08hw1geSuaDfDu1L0AAgK0HgC5WmG4T1XdHJl5rBww5MXEPE
	 RF+xdKtAbUnUG+lqGAPJSYP32lm/OxiTqW9Am+AGhPJrzEJoAXW4QVvqpgUE29nTbqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Wh0fPN9X;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53F5606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B53F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Wh0fPN9X
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so6818255e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816014; x=1797420814; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EqwHRzFQRF803bMoBjgwJaF7cwl/sd6u4BoUVx5Omzs=;
        b=Wh0fPN9XqJB90cGs9mLCH5sh9wvCgjMkigVFIA4oaw/LZHBo1sYifVQ5d/D7/thC7a
         uUHH1DuQDnFbMQFDKNEA93Qr5RLiweIv0elT/jj1fwV811zFC19UFXTMoK+OKUh670bG
         9e84wHhH03J0rNp8s67gD2sEtHpj9pqe7ACZK8CnRq4RWH70oOXGoXUJggbdLtqjzW70
         EUtzfTTTwN1pGL+4SXclaHakWQs0F4Jv6ii0HHupLJhdj5upDqSHfGciQYZ7vAljr7lJ
         zHoxmDt6ynidMPQsWRT2Zg9h8+kyKaRYJYhoJiIec05s9gnFMkEYX/Y50HYbVQ7iPdrX
         2ZUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816014; x=1797420814;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EqwHRzFQRF803bMoBjgwJaF7cwl/sd6u4BoUVx5Omzs=;
        b=R2hyvoePkHTD75RPphmIG+ckRD+ATRey0XeE0nIUP1JGkiTUU8nuPb7tjucHchaoPF
         oKJuT25Qb3LEZ4NO1dXsmQxSITU19CES4G8L7TydTQeRL3G0QcWdoAboW4hyDjO2iSeg
         fTuj3u+scgz+1XwLEDnmwNfntzKe4mW+KATln2R5fnZ2FatVhWe2tBk8VUdWiUNjDGf8
         uqpGm8pOQYGFFetnkx151Md5sBj1wYZJuy0h6Rejg1cMuEZ2euoJR5f9o8ISO7vddTjC
         67izx1pS88+SXFacK9CeQ3pUUf6yww7EtjkGRj0dMjKUl4W+5Xhfv1oj3hrqdHqpi77h
         GRmg==
X-Forwarded-Encrypted: i=1; AL+hErG40qWznmpoetvBpzHWcGLa517x8idZZktUNCV97EiAL414VmF23OZ1N1TC98iI3mkguhcF10+5QJGve6E=@vger.kernel.org
X-Gm-Message-State: APuU4Z89a3y092NXxJXxwlb92UkOGwgMNLWyniZAY7W2quWHm9PF9kxc
	lSsKvVpillcR6uf+YSQj5kSPU86Sb+5wQ4Zt3ZtV9rpK6bdm2l9cStEyXxrzV6pwsBk=
X-Gm-Gg: AZFdTZekwuHNensKVED1uGpELK2qZMyxrz3L1nNdLaddKkFmrnMC5UsHDmgmRkmOb1Y
	lUKzXDiI6aN0WbldHeqMFAXGLIb88KcApTt34EJRX/3UQQWO3L9SsOd5kx1q+MJ2h7OMHquZcH6
	zHWvY0JQgqm5Mvg/wTKx1Ts8stUofJeQ5Mdw9ibDM792cV3yOOR110uJ58tCs0vl7VpQYMnFoA3
	6wahDkOu5nEr/4KwIwx+TXgLALW2PJz5i0qKxFEn1QGHlWR+526UbEPbmBjoruyC6xtcXcLP5Yx
	OKH5XMvsLmJHSv+vHy23ILdKcbPhDznN6p1P/78QYOBVdlcPIaw6hErHCkHTpQAZuYSr93NiDb1
	FHYuhzQezKDynw5Vw1zkjtHYdC6EKG3t/17FWj1Z+iOwpSboruAMH4/kNv0fwetE8beItT1bw79
	a4cAaK3rMYezrA1lF9WmrbULJG5N52znwl43ByvvVeWlLGvORCKAg6ywkTKvYkKXAxSzlDh+IjA
	aZSH6zRiHbn+INYGBf3RICHayQNRE/BN8JhPS5vQ/4QHnQuDomMsBh+L0tzNk/B5eCpTcnBqWBV
	1yQfFYFFCOskk9l2nf8isK3y4Ko5+8oR27a5Z/hHvNFyNr4z/Pt1QVS66EN2i50ZeWff7Hnq7Q=
	=
X-Received: by 2002:a05:600c:698d:b0:4bc:5e8:80e6 with SMTP id 5b1f17b1804b1-4bc0ed3a0d8mr45875655e9.29.1796816014054;
        Wed, 09 Dec 2026 03:33:34 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:33 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH 0/4] drbd: fixes for the DRBD 9 series in for-next
Date: Wed,  9 Dec 2026 12:33:27 +0100
Message-ID: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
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

Hi Jens,

four fixes on top of the DRBD 9 series in your for-next branch, for
problems found since it was applied.

Christoph Böhmwalder (4):
  drbd: remove the unused page chain helpers
  drbd: allocate the connection's digests after its net_conf is set
  drbd: don't truncate the divisor in the c-fill-target 0 controller
  drbd: pack the trailing union of struct p_twopc_request

 drivers/block/drbd/drbd_nl.c        | 26 +++++++---
 drivers/block/drbd/drbd_protocol.h  |  2 +-
 drivers/block/drbd/drbd_sender.c    |  3 +-
 drivers/block/drbd/drbd_transport.h | 79 -----------------------------
 4 files changed, 21 insertions(+), 89 deletions(-)


base-commit: 0f9f9b83b2f99c9db645485f40ea0a56301a379a
-- 
2.56.0

