Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816018;
	b=C+wtuO18zX8/2yqDbNOrzW4SsEhsg5ibPqv71qczTnPk1eCFk/dqkwVROTQi0H5th3Z/
	 OrS2eNDq4U1yxmFyEw+vOJZV4vNGLPCeyrhHqtgoz36LDDLMT7RlvipAIEVbR2RzXKLff
	 e5qp9ByPk8cBFyVH6Yh3TDWrK3j7D4kEug6tlyHoB6cDqkiwbTR9OJnL8i1GCXcXLAWf4
	 GKwj8+aYaKye4haF4nlWBO4HDvHDx0r3deqwJjodiU2hoCNvugbC2rLICHfvx8wI+c6QA
	 Ph4CMrC8aOuRPxRPqOPpb2SkOqg78Kcd8UZibdklK3VdG4VYT1jHS0PbdyRrl7y+Zjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hwgU/hc6y+DmhNOSxd2TrMaOwlhKN/sHojKtl1xTLEw=;
	b=RRzZPPFVI1eIKZ0Hfm/Yo4NexzTDJu4g4Nsg3Ol8H8klHwt/69I+YeY2IT9UH+cVdcf5
	 ZhxjsTx2+IwxVcykKqvpvwCzhsEVeMTRJOoWdrtfowaeFylpRi9zfQJNwoPW66e8lBl/9
	 Zk2D9tJpkY8KGviDKtGn6JtYDiuUDIDF0PzbRKuscRwyEWjdPglP5Y7fahQeEMX99APyU
	 dPvtPalJPgXLiI7VQos9DaCplKAFfjXu8z4sAdx8eemNRXvQ3k06xpAOUgag9dP3rIv0L
	 MbW6R0ENL1efto6xTKEYgw3XskVVLkAmgca3LPCJivDuE5aJskZZO+AtGiLAJyo3SHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=zT38dgVS;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8322F606A6A5
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8322F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=zT38dgVS
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so597246f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816017; x=1797420817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hwgU/hc6y+DmhNOSxd2TrMaOwlhKN/sHojKtl1xTLEw=;
        b=zT38dgVS7KVj0LlTFIDjg0qJp1CT3CDZH8A3919/CQ+HIqFPuNUj4lfmpLO2yE8d+e
         78XQxrED9hdbDDL0cxvItlE9KqKJOPRJGN6l3cfZrbOzUrEXM2nD/pzfzlWqx1lBmIJJ
         3YQVpLCuBzQph/tNF+Mu5kP8ZK67jCiVK+aYsAek4R5JAigX8DspZZX2ByCLgIwOgXc9
         h+e0XbOTDY7tdaTqSa74rjplCmAQB0P45exnjkn56rbUNch+2QH86MFLDpg4+8cm6KwK
         aWJUjQGQE3tmSoJtOeZe7wIFpJdTBJrlmb2JT9bEgDotMieP5cTua/uyA8FNNTPwQAJ2
         aJ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816017; x=1797420817;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hwgU/hc6y+DmhNOSxd2TrMaOwlhKN/sHojKtl1xTLEw=;
        b=Th/4mOMz7HXNHEj1LzxqNT+J9IsvtVLPdxGnXM+sh9TcS8aJDLLHafcWKU5ln3eVOc
         DGzLp5zy+fDfWcjAmxHP+b9gklQGp/d4PHAIwIMOrFLot29EtC8kqx0qCR3ufEw6FjUJ
         9Xv9qbw0VhHqPeq7aeWcl4y5LXL5jCIscOrQQyvikJ5iJc6FK+htM51UHNw+NRnJHOsY
         bVBCM4zVdUh32yM2i5TGbcsfW5KPOOI0+4s8CFEd5lkdh1AifnzqMwrdDeKNxrbbpmRE
         HxOh+Tiw9r8fk25coZr10VsFIvkMf4g0bBp+4qeWO1emhUx4oSxWGoaz6DYB8oCEgqSZ
         dZaA==
X-Forwarded-Encrypted: i=1; AL+hErHdPJ+tqWiFe56K4K/W1r0uN8xsAsinRuasAy2PvfY+zSc/ka704JZ9TtNGLac/H7oulOikwVrtKBoRlwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqnKDJy+y1cFgLm2IkBmo3hHt5l4ucxX9vWBSjITvefe6+VDLi
	62OoYb2kbTO2/LiOl8/+V1QltoDQKma7bU2Fd1EoKrjrUyzjXosEv/bsxkd3UmJARg4=
X-Gm-Gg: AZFdTZfL648Zc7f0/JBCDV4VXmboIT7bz5/9CkNj1ZLuVFVxavd1tIjIU9Ii8WBtjkX
	vFBJzJgkj3ITaoc3CMLYcWuv5TlUBhfhtcZlpj8TWgxfrfYCeRDEOGixm/CKqAnFqhwvwS8bGC1
	0C3fdKpYTUg8lBHdWdQ/LheXEj+WdD758DQwlHvcE77VAHNHp1rMAWrIIufEP4+0yJn4lVzkzm3
	cBRjcvV3tK2s7JbkkihfNMeRa/kmUgjpUnSDzGQiCZsuiOPIctLsyCKOnUIRhfk248alNZZBcuZ
	9ozs2CmdZeb3LtLpLG2KA+KIOBdGx88Qq6aYdFCPPqu7N+1kWNNbNh3GMdo6/gowTWsyiyvj5G1
	TBBz7B49ASjYI/8qTgK+JohhImVQV2s8iwB5hWyi+CLKRFzd7Z99XXDNsGUZDBfceMvGwEQyj0x
	BL9L4BJ1XXFhF06+4M7SF/W+WtPwpBnG9NG+iGgkENNrbfBZ002MQxO2AdhqMJ4v7TaFTggWvhm
	YtTpAQs0RxziAgq5U5GoRsF1CR6f6or/q1+r1gP5skofB4T/5hc/NgOAHBGpuxq230F44lB1e5B
	CrJob20n10Fc/8zcGz6/e+3Q9FnNMzT+X0RYcwv1gUHb/vHXw29YThVrVVu/Ic3bI59riw4Omw=
	=
X-Received: by 2002:a05:6000:45c7:b0:4a4:d03b:ef34 with SMTP id ffacd0b85a97d-4e048798790mr2853289f8f.17.1796816016874;
        Wed, 09 Dec 2026 03:33:36 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:36 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH 3/4] drbd: don't truncate the divisor in the c-fill-target 0 controller
Date: Wed,  9 Dec 2026 12:33:30 +0100
Message-ID: <20261209113331.1837009-4-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
References: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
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

do_div() takes a 32-bit divisor. duration_ns is capped at
10 * RS_MAKE_REQS_INTV_NS (1s), so duration_ns * 10 reaches 1e10 and
is truncated once a controller cycle lasts longer than ~430ms. The
controller then computes a wrong fill target.

Fix this by using div64_u64().

Fixes: 7ed52b81a220 ("drbd: rework sender for DRBD 9 multi-peer")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261209114023.KgaWKG5L-lkp@intel.com/
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_sender.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/block/drbd/drbd_sender.c b/drivers/block/drbd/drbd_sender.c
index 4c1f53e116e7..23d8a9c05040 100644
--- a/drivers/block/drbd/drbd_sender.c
+++ b/drivers/block/drbd/drbd_sender.c
@@ -946,7 +946,8 @@ static int drbd_rs_controller(struct drbd_peer_device *peer_device, u64 sect_in,
 		} else {
 			u64 tmp = sect_in * pdc->c_delay_target * NSEC_PER_SEC;
 
-			do_div(tmp, (duration_ns * 10));
+			/* duration_ns * 10 can exceed 32 bits: no do_div() */
+			tmp = div64_u64(tmp, duration_ns * 10);
 			want = tmp;
 		}
 	}
-- 
2.56.0

