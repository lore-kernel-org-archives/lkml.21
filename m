Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776542;
	b=p3yTnC4hObbbdP5mR2Di/c8nKEGvEk01/tZcxvtvwboyTCTcDTuGNQ2bJpUOlb1iYqDx
	 L0xJp4X7v29dNsdm8wAo3EQDD+wVTWlC54uM7Y5rI+cJqwANwkSSAY7y8vZMNIsF/FH0k
	 G07USS5IoCC/5xhPDX53PtoWpXjVBlKpyOJqy077rm0IHzAwOwdkdyeyRmZwOHSvPWvQR
	 xMxqnGj6VbQDeoXuPw6y8REJV0/e97gru0895amd7BCEN6ixTsfOcMEwzktu7bk8YiWzx
	 AolkTaT9I8iu3L7wMZ/WXpbaWLNKH1Hj+eXHHyZa27c12ty4lmKI8MpBJM93nnMO6xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SVzdb5h4iQG2E6ITgnBniSNLa/gvmeFUhTyUOu+IInU=;
	b=IkYFyKWvbmDJYTepvSTgZCOTPixApEGMyPfH5LzBVM6IJE4sfQ/0svF1YrIWh2pv3SJ6
	 dCSOCGBgcPOb48J4rR7LM7pzBiAN4VeeuDGWH/jDMO42WBCXH/WkZdImOwjLBZR1dB9hm
	 dHdOOOI1oqtxgFkzI+IDQAfjNyO1zPpQGDmYnu4j0/REPdTbnZAWb5Sed7qRP0SjlO9dV
	 o9pnT+/WqXCz2zeAK4CtmGEvQrmcAOR8iPt7k2yy2zdKPTgq378BCd/gFlxp7r81alEWD
	 xsS9wP9qVlF0T8AIDbsCdcpihgvONOG4aRPNLakE/8W//QYU+6luAjpEVhR8fDBbiBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FWBbMjsY;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F81606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F81606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FWBbMjsY
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-952643d2dffso137050985a.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797776541; x=1798381341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SVzdb5h4iQG2E6ITgnBniSNLa/gvmeFUhTyUOu+IInU=;
        b=FWBbMjsY4wxb51/OPqLKUoJ5Uoc6VPcTAADLN9ljhNCoQ7m3x15gNkXPd07iCpgFGw
         dZjL9TlE7F9fL34RcstHBJgfYhWlPrZelh+5MwqbUpi8pTCVQUUv/dnmlE4/M2Lpc71B
         bdLrmM+e6l/2Xt1NmzvQ9ioiJ5odEtpq0mq/WQxcunvJVoRu6PA2cYCYrpFzIKCYRUtY
         0vXFKvNpax2HaP1xZLOfcvpP8NaH1zBIq6mZGmqzeplQ6XoShAxigHthq/xdfIz0KMms
         tVUBAKxylN1xFx1mMehb8cQtZViQ8hljbEhAEfoAIbKnhe9yhaz5gP02IAeD/CM+yVdI
         7uLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776541; x=1798381341;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVzdb5h4iQG2E6ITgnBniSNLa/gvmeFUhTyUOu+IInU=;
        b=uLYXVR/YjePSzuoO1w5Wg8wUurO1yO5dt74MXtZbj3Thi5RbrymyJdQNTy5B373BWP
         hG5uccaCeaoLufLhHzCT1c0n+Bh4jYrgDJP+E5bCny7sPudLETwu2cB9kmcXdhXAnvYV
         dOS6YnJHP+F3OQb2vNjdrsDUkBLuFzCI4W1MuwyugscmQs3LQSAXUxMiADJxHmHdppIe
         FrPjJ/iSroSJmAnbgBQmAVHSAgaR4HCRGR/geavHWq0ZjGwZkG3pvGCyebhwZJIxbBYL
         mt9aYC/uCJu8NFrFP8M+LTr2sNjRXyej4EciyWrp6Nke2VT57kZzAdXOsN15/W3cLYcL
         1+SA==
X-Forwarded-Encrypted: i=1; AL+hErFPmq+Wp6JfvxU5YfOu8qTGSRP//TYSJpzIqsvJdQyPrE2FwNljWXNnlfEqW9cyJTR25fc5ZMOAK4pWE5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOsSgqr65j42oRaqvd28ZXE7y+w3quPeuLtq4P9PH8eUgdWhXD
	GtlE4wi/vRCLw6jSI2Krz8RXlobHRR2N0XAIShLluTDJRkLLhk7bPcMdVKjG3tG+SME=
X-Gm-Gg: AZFdTZf8LwtwZK51gPYDZdj6zbxmh5iRVCUPNdt7NLBlgTDcCBeI3AWsIKKSWqGLVAD
	BYhRw5A1kJhjZI78N5qcVMWtu5PeXZ7bQicBtzBPW78EtuKGq05KYBgCaQa10/im/eXs2dSibKX
	ODZdeYJYyOaOPXOv+Fb9bG3nK1w4sdDSZp7TUO0usfvk3weartjF5il6OJcZnmvWyzDNbjbJhR2
	KFJP3hMbblLzD4YngLq4Zh165aW43crnZ61TeaaYdbJaZ15GiD+sDxKcmJonNOQhQjbjM8JgYXY
	fZNde7s/BRI1KlSMiX4KvVOng2vERvRkeW/tiOHEtmGmJR3EQS90m2O8P3jG5CZ2N/Tj0fDzHxE
	8iBFU69PJn9khwRiOyONxLPImy/ux052UNEDx7ak9/+r93sN5PynK0JNV25hsneE9fI5dyWk2kx
	Ype+d6c1/JfpkBAx6QPxOih7WoU7i+fCsuk8Xu6FPhDJ5po+rgicQarmrGUG97cTLLeAGMj9Sne
	eai10PkiHRUv+sp5FCwl6fJK6Vuo3HtZ6RxPXC5P42KHxYs6QgW+N4b66g6r07jzr/OFo9pezr8
	UxVssYsCnb+7MdnKJU/6d7HY2rnGOVGWtS6DyLZHXKBFvhFO/o5zGkNKpExmLrXatBKxRtv5+Zw
	wfZCOmpOMBjYrJLFhoEFc7Wdz5oSzcNeqqtMk8FjZzPD4
X-Received: by 2002:a05:620a:284b:b0:94a:d45a:4fa4 with SMTP id af79cd13be357-9520c323784mr731331385a.75.1797776540863;
        Sun, 20 Dec 2026 06:22:20 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:ec24:7c0c:7828:2fe9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5bc8sm33804436d6.6.2026.12.20.06.22.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 06:22:20 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-fabrics: don't let nqn= clear the discovery option
Date: Sun, 20 Dec 2026 09:22:19 -0500
Message-ID: <20261220142219.17800-1-bugs@stellman-greene.com>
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

nvmf_parse_options() clears discovery_nqn when it parses an nqn= option
that doesn't specify the well-known discovery NQN. This makes the order
of the options significant: specifying discovery before a unique
discovery NQN fails with -EINVAL, while specifying it afterward works.
Set discovery_nqn when nqn= specifies the well-known discovery NQN
without clearing it for other NQNs.

The issue was found by OpenAI GPT-6 (Codex) running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with Claude Sonnet 5.5; I wrote this changelog.

Fixes: 20e8b689c908 ("nvme: Add connect option 'discovery'")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 741be8d29b7e in arm64 QEMU with KASAN over nvmet-tcp
loopback: "discovery,nqn=<unique NQN>" failed with -EINVAL before the
patch and connected after.
A reproducer is available on request.

 drivers/nvme/host/fabrics.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 5aaf8fd13d8f..d533c6450a67 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -778,9 +778,8 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 				ret = -EINVAL;
 				goto out;
 			}
-			opts->discovery_nqn =
-				!(strcmp(opts->subsysnqn,
-					 NVME_DISC_SUBSYS_NAME));
+			if (!strcmp(opts->subsysnqn, NVME_DISC_SUBSYS_NAME))
+				opts->discovery_nqn = true;
 			break;
 		case NVMF_OPT_TRADDR:
 			p = match_strdup(args);
-- 
2.53.0

