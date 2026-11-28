Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795898901;
	b=PVJ7DrJWvvRn6bJTOUE/758VVh8reB1Vs6i0X8SZXkYoyY/w0TX5kd4R9ZTidLJ7OhW3
	 7fwNOb4cTJdCAAJTUZpvWIH6A1P3uhBJGGjj11C3VJqeNW6aeb39CoIeq/eSoynR1wwgk
	 Nc8LITbLwTbZ9gtIqKL5WMRVetFt//5HTXxuO5gS0AVJh295xwlemnEVB5kcXnm8iauFg
	 RY+t65LWBnj5vmDmyANxRi2s9/BTDuAyD6X8tWH3bEa9Nl7qaXdicZF9kVzn9Lvz4CrT6
	 KuoYaBpHabHh7+QaxVwMwlpz2bMjpGuBd/ZpzhSQZz1t6ov5qT+I37ar24dEai7gcBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795898901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q47aRM2QNGqkFqQBA85EIO0RPyTAnys38T1MItbpufI=;
	b=eRAbAza4zbGb05FdAwBOxvNbpJLOTuuj5XUchm3mMOEtFDlpQqiTkqlZu9eDJPrg9ElB
	 ApMbmA2rhx8SEromvyMnKdb9HLf6BpTQ1VbnyAyUX9t0aN5KJtjvP/iIUqXRCV1jYA8yo
	 pNxR8Jg+uc9A3kECBFtJqKWA7RhXBrhvFvQDS8p2ayA3ZeHoFkakxb1KYFZ1eYeQSWPnN
	 2XkW9vUGFENe3zGJzQia+safo1t79/FZJ0eSEGdRjJviG91LUs8lhmfHNsD22LsXRSvjW
	 dnPUY/mv9ck6EN2hH+x5sI0HIhRqRoq1CwLcKaV33I7kAtbjygIu4QmoG780HQPqmNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=quiUjWOU;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE29D606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE29D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=quiUjWOU
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9496317b730so1060043585a.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 12:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795898900; x=1796503700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q47aRM2QNGqkFqQBA85EIO0RPyTAnys38T1MItbpufI=;
        b=quiUjWOUVEpSmnpb6MJH33eacZrC/M95sTRIi/t8X5wrjS4kmKsbybBxMvwS524LUC
         uw5cA697/kLpldtgIC3NUlq2A5oGFQibb5VhgUR1efgcZGMwzOQDocbF9NAKKY4HSAes
         Fz2mbRY7jTeEGWQ9yAA1WX2dGQ3WnFmUq61+IrZaO7wQPG7XOxbAyKpXo6x7ISTQz+qP
         LCOfHIZDkmzryudoPmIJnp2eMTYJB9o+LkXuy/GkLMmxSZd97SprQM4HiLywc15/Nuat
         ILpKgFV0eb1M2udkc51MQHYcHZxsgqaQkYngaoMtUswwhhB9u+6ZuJnEsGBEedET7HJL
         NdxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795898900; x=1796503700;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q47aRM2QNGqkFqQBA85EIO0RPyTAnys38T1MItbpufI=;
        b=xnMbhA6AdVubFEnM2vwKPeNspOCJT5SFt/UTQeajbPqy6DIfRO9H3HEpnBgUXvBCnv
         0iWnxcW+sW2Eqre7zzDSrQZUz1l2Z14EMUY545BQPEJsJGQTKo8XVnoo9zzmkk5gQVBu
         rrfM7sSPAInR4iKT9opwX6KgyizpiOSx6BUEbdKjh0rDckQmA4sAw/0rZ4BJaHiM/YSs
         1MtcSM52mAYDv+BAs8c78Cc3Rj8+blAwIY6DbadE8bulseHMu3CRaa7u6Ujum30K1aif
         dmoi0tvH/w3mAkbgvRUGUgVmSj1pHyYB34of2P3Tnmh2y9iIQrkx+wpZFbmslaI06Vk3
         JHwQ==
X-Forwarded-Encrypted: i=1; AL+hErGVHaf0A14kJWVwLup4kKusX1zktavSQFqdlJmTw+gMN2F5pK1luX3RKqatlD2IsSmV2b6cifLRXg9ks/E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YbEHvlnSH3srFIgqpeN4LMgbW8u8bqobqoFzjR/4uOyh0uRgx
	AgQ7qRczNJt95ThSr5sTZJ0d9Re7GVBzWSYFDuYRGo30AzW+8SCKfqj1F5SB0GT+fXo=
X-Gm-Gg: AZFdTZdQ4ypM/CUZQLwBgfaiGo29b/w/AsNHPb1ijHNzpEb7TRw3Rg1Vbf7MoFOD7NP
	QPo7OKZ5DLuKXRlexfadrnI1BfPAg8b2RTeb84vxG1Mwxth57DFc2Jzi1R/MCcRDLvc+QpFyDKj
	tLyao10dffGsN40Qs4iVURe3oOIp8QnB04hNA13DnA8fxQi7vq3Ec26tH910xtjqo2Rsth5I6Pw
	oHAGmPHqfZE9CtxG2mKYC1XM0F1lsDczIqJx4+hM/Kr4rlavqNBqna2oRht8rkjoEaaFU2fX/n6
	9bMFAaQQSSh9HtdBqstKxtGLDZF+DOxXcGgmJ66A5FghXCnwsWAVIVrRKAAGABvH3sd9SB/8LLd
	ptv9MYNqJTuZAolbm+C7NDfrQuOKoDHuHCHXUncLYXvgQ2Cmeelk53MGYX/39UsRWfMCMespUZ5
	mzOQimXq9rm3B6MLFiVDQLqp5VujeD5fcWFT8skITwlLJsC3hlx8HuHaCHPpuvBfGcQghVbUhuN
	wWmgGTb1mx/9G6vn7cp4VOwo2WGCcPfFkEFwOq2LnzLmg4RisOFdj4I/WkzwOqQ9vHRRCAOfWT+
	TO57x4h/jJIs4JzR4TkJNsWszYAWCY3Fef5OtnzBkIQ48gYF49AKk8BnOjl1XLgW8FoiJBlnxGp
	IAxDPNqrkdYjWT6FAcoXg/ThEbPhAOd4Cx1yv
X-Received: by 2002:a05:620a:5411:20b0:94a:a39:6fb7 with SMTP id af79cd13be357-94a0a397806mr1734117685a.46.1795898899958;
        Sat, 28 Nov 2026 12:48:19 -0800 (PST)
Received: from BOOST-MACHINE.localdomain ([163.252.152.153])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb349db3sm2129739885a.7.2026.11.28.12.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:48:19 -0800 (PST)
From: Timur Kussainov <kusainov.timur@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Corentin Labbe <clabbe@baylibre.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-crypto@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Timur Kussainov <kusainov.timur@gmail.com>
Subject: [PATCH 0/2] crypto: rockchip - fix hash timeouts and debugfs leak
Date: Sat, 28 Nov 2026 15:47:43 -0500
Message-ID: <20261128204745.1044083-1-kusainov.timur@gmail.com>
X-Mailer: git-send-email 2.47.3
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

On RK3288 (tested on an ASUS Tinker Board) all hardware hashes of the
rockchip crypto driver currently fail with "HASH idle timeout" and the
rk-md5/rk-sha1/rk-sha256 self-tests fail. Patch 1 fixes the inverted
completion poll that causes this.

Patch 2 fixes a debugfs directory leak with
CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG=n, which leads to an oops when the
stale stats file is read after the module is removed (found while
testing patch 1 by reloading the module).

Timur Kussainov (2):
  crypto: rockchip - fix inverted hash completion poll
  crypto: rockchip - fix debugfs leak when stats are disabled

 drivers/crypto/rockchip/rk3288_crypto.c       | 19 +++++++------------
 drivers/crypto/rockchip/rk3288_crypto_ahash.c |  2 +-
 2 files changed, 8 insertions(+), 13 deletions(-)

-- 
2.47.3

