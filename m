Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798242112;
	b=GJfgGLdk7X+7sId3R9QT6VLNcB1wrp4lV70n05OzQbuxbD4XjVl9BNKBaCugcqtlXHLC
	 B+nnoFHdNDaTvMIfpQ/WfKaRinNz/uSvQ3CkAV56D04PZEwTI52FppaqL2WILeYY+ACf1
	 e8RoSZyPWJp6cJxi30MbirUI0DwbohuOCOWdDR5clcnzgkNL4v2wl6E7N+6WWzUWrGsGw
	 89xhuShfUqB+cgc2ZskBxD52o0ED5X+p30JOSEXy0Miy2IqZiwxoZ3WTp+PV0PpzS+FxX
	 /SKwgpxilRCiYc5isbMLWPZR6k/PT9t/a5GMkOvPFDVT0Oqm9RXaj0IDnykQSkXFWRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798242112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jvLW93WAVItV0sNhFGNjMNy6Kz7l51Kgc12D9NNXvQ8=;
	b=36H9Zy2VXv+H+eg/LRTqTn65K0jqz6TSD1aSKTWAO/Glvv3Uywflubr0K5hfQCjZRawE
	 lsS4mF2dUiVS16M7a4GxQjTRV4Mb1m0wWPG5uWXfwiMfZs7lwnhz2GG5TLL2DdDbCBqsN
	 LIU0UuLPCRLBm6PIWmr/O8Decs7U4u456TQr5Iuwvp4NVWj1FtKN79EgSiQAsNGRIWd3d
	 mcPzik7PCkhjddMRDiDHNmaxYDT5aVMyjJeKTfB5qOdTIijqSzdkRFwsWu/i6CTSehuUP
	 RRy+IK9D+O9VIK4B44setwAr86ebHSciXh0TvIybEVPrPGzJshtkixShKMbODaA511A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=PBwfjQNi;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75628606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75628606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=PBwfjQNi
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9525216ba0bso504842885a.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798242111; x=1798846911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvLW93WAVItV0sNhFGNjMNy6Kz7l51Kgc12D9NNXvQ8=;
        b=PBwfjQNiQBU4cROjliUP0UmUwgzf5wbLoVKBLOmyDv1H9D58WX2rE4s7EW0UAGErif
         LgP5otzQ0C4x4n0O3ggkVOOlB9+XWV4SG0FfS0a3vskCEpoQaKt4SjHCwXl0GKInYRqS
         ahYGnIYnc1HsNI3Z9LJa13qZVbbVEwO8Gl3iiXGb9cEmfmps8xuV9i0ve82oFUFSLw9H
         3h6ItVzEI0i7OP7Q8aqawRMqhAXqhFsuGLXaS/q0ZWKKtyW2QWOnGnx8wG6fnxmOgULg
         P566mODx/mKwv/s9l310N8kMHGg0Mpa7Beb1xfqSgstUoo7+ubHoMCJPIqg7Vqh+MTl/
         XkKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798242111; x=1798846911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvLW93WAVItV0sNhFGNjMNy6Kz7l51Kgc12D9NNXvQ8=;
        b=BmuzHk6NeyjcBcHYkQObwgr31JK4xZI3+kkdBT3Di34C3EWdKyPFutzLMNaHG5wTyx
         lTInXvfiRNfPkK2PceKOaJyAEiHwakLrJH0Ug8E4Rxl9yhHEQSUHVaBNSwQoG7Szxdfw
         NebCuUcLiKUEqewZ1Qopif52FXpFCngxJ2Bgsx6wJUzkEsgPSQuQLd/+yi+J4+ZGMKpH
         YyGdnscZlkbr7WBj6c6dxK961q+jEdQD3kPHaHo4efmV85+YTdniOqxSefT5I30ZZrRt
         sLD3oQGUrGt0kRxXAQsqGFkvPCuUTDpK0hDRRd3wQrLb11/7TJPTD4vAJTvaxI13uDeR
         3R+A==
X-Forwarded-Encrypted: i=1; AL+hErE0HI82s1/UZMR2rJumXaUT743WX72XJPZyqITVaZScC3BlY+Ydv3WzIoGy8Isph88IumOafRzVgmWTFfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+wh8uHBi6/4VXoQwqXHs7ozflGAbdeBMj10BmMt7hxOXTuvKm
	JM7xIDAAfGtlUGDIPoCBXv4lMthpbJnmqZEX+EskQvXpeJmVvtvdgZPhMoD3MSu5aD8=
X-Gm-Gg: AZFdTZc8alONFY2AzDsqEov5MQ2WYR2MRNd1yFu3oziWmVa2rhVRt3O6BPmXPOlOy8p
	NtrCjVtnlJqe2ayuprBLhvGmTXKv/oU7/O9D775fDRFt/KI+LtNWu6SQTgLU9u8uuytHpXLHQ8V
	1TgcD/G+svtgitrvZAQUEZ5F9T7sNQgNdniBN3nRWhqCQoUNO/p5GgU+UApo3Xf2UayhWso3N5j
	K030k/Y4fxeGWPh0pECh6PfbBjcabrp40u4uZjT/tonDsyxXV8gUwSJoYPhTWKC56dPcTxjh/sr
	rtux4LRnA2ODfR6EDfvGKyHFbRuQXsedFZ0QCNjj+hJAqpr8pPjvoUCJGjfOSPj9E/VuRRGBYWg
	Pdc0CPnEPKWNv9EYu+5GxpPRWc/y49Gw68e8hUn9mKT0N67lrQQkDzCAaZaxiIo04vl4fYJvG1P
	/ItlQdjPwaiPfDea/5j3wQtPG37wkd5/2dAZyyADNSDhze5f+ufc8uc3VGtvq9otVDWmSm0JeWy
	QhfIoYZ96tNHkMUY3S2DLPB/BIAi6BcIATHhoJEgHwTyY9BzN0xIjjahix9/UV169DIXJhi/4BT
	EebwzhEqbsulAa22la4oZjU4mZ88D1p5ADjfErNYpVEihlaAD5tGfSudAU5Rx8yu75d2+yA7cEG
	ZqbhWjnpxjR3yjNykQRiICsg=
X-Received: by 2002:a05:620a:3707:b0:954:9c09:1c56 with SMTP id af79cd13be357-955a225819amr2486109685a.24.1798242111495;
        Fri, 25 Dec 2026 15:41:51 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm1595326585a.20.2026.12.25.15.41.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 15:41:51 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] nvmet: support offsets in controller log pages
Date: Fri, 25 Dec 2026 18:41:47 -0500
Message-ID: <20261225234150.77636-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

nvmet advertises log page offset support by setting LPA bit 2, but the
controller log page handlers ignore the offset supplied by the host. Add
offset support to the controller log page handlers.

v2: support the offsets instead of rejecting them, as Christoph asked.
v1: https://lore.kernel.org/r/20261216154339.96508-1-bugs@stellman-greene.com

Tested on nvme-7.5-staging 51eeae9c13d6 in arm64 QEMU with KASAN: offset
reads and short SMART/RMI/Changed NS reads failed before, passed after.
A reproducer is available on request.

Andrew Stellman (3):
  nvmet: support offsets in fixed-size controller log pages
  nvmet: support offsets in Error and ANA log pages
  nvmet: support offsets in the Changed NS log page

 drivers/nvme/target/admin-cmd.c | 157 ++++++++++++++++++--------------
 drivers/nvme/target/nvmet.h     |   2 +
 drivers/nvme/target/pr.c        |   8 +-
 3 files changed, 100 insertions(+), 67 deletions(-)

-- 
2.53.0

