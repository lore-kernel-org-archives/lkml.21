Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781108;
	b=gyg5y1K89nYlwE8Nflme+NAx6mZrQla62sXqjNJRR8D6bAwlNa3HsuCxeRAeI+zDXqiS
	 gwFe7dwhcHdp4DCX04uA7KJEDO7+cSkR5t0zp5QQc+djvFOveCbrYURTycVCtpVKZKC/G
	 KuWPKdRTuEYhxxznnoyYwec7IzBpDCowPeZXHbJzOvd67ip6FTbbtdIWpxI+Kk7J6b8j7
	 SjMBqzieWRKsBHV2UgADmLiQFvhUsMo+Q3Dwj0wwrHyzUBJFbezYe1Al1ZmprCK2q5kRq
	 nOfGvnPvp3fjGkzf1MevmnnVR4wxT4aKtvbBAVs6DZGOOxq57iOs8lpGubNk/BToRYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=u4AK+znKvwX1tLK5t3nKD399mv2DeCKlaAntx3Neumk=;
	b=QsYDEoE8kTcyZlZhZBFXn1a19uWFc05J5oN9/KZZy8nxMvRu4rzWAwbT/dI1m8cMMmOu
	 y9sxm4bn3BgamHvJpT3zXiXzGl6px6LZyQ5FAtJhKGQHVXJLHnh417IPz97Zd9hFDWIRk
	 E9dLawRlGkd8vwJFGKrxjXDJGEpXpCfr6bXUHh1V0ZVDJS+UO3z10PaNkZIGw3ZJNniCP
	 5KR5fiO30ATYl6lRbVPMyfdYOZxtOVUaxWz0PSyeS+DbsQ+34aNbILx2jBQyBEbgkgwwn
	 CiHfYCmuB+PJOI7XQpMxIED0va7s92qR0/aX+O4gyT8p8BTFApI686SPU4lHF6HNtRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fcFrpqV0;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2460606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2460606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fcFrpqV0
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f0389a4086so2176085e0c.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781107; x=1798385907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u4AK+znKvwX1tLK5t3nKD399mv2DeCKlaAntx3Neumk=;
        b=fcFrpqV0UV9a3zJc5ihbuQCxhIOs9YUqhcWoLEAjko24Gy8y4H6jkPqcPEuOf7nMq/
         Lpz8Z/s3QcNymcsKiMG/B88U4S7EGSliopyRwEFzrmqanHFlxHDMdKOZnNFTS+ZdGory
         /Unczb5n7D8YpG/dVlVxo5kcK7RyyBeyjWMVRqRPfM8W3auLxo6a6P4rGcBT+eqxhEvJ
         OVqS5qDQ6O6pgaW3ys+mFMKqIfoGN8CXXIVL2fxRf6/vrPPT548qw9oBcS6U0ou0ACjj
         zcsxZzgGRdmpaMPUnjc0lnhlgxsym20q0QVs+ePq0o12CR4OxNL3FcvX27H+JNNX7oTq
         /FhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781107; x=1798385907;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4AK+znKvwX1tLK5t3nKD399mv2DeCKlaAntx3Neumk=;
        b=Tc0PY233aDT84qpGojBKjmmHuWc77h3lJ1OP2r/Cf3G7OQareju70BMVRD+D1IBsaA
         VIjwA2MFvf8yrJdjz7MOdY1XrFCgm05qBovruOUllG785NOLD4hbdhXEnYIwk/QeSPg2
         TYOp5w0cyPCsMgy20ZOtvyQVHTaEnfu8LtuHHvw6K2XqnuNDG55q+9v6OVvD0836OShY
         DuUlz9rNA54LNFgDe15THTen4WfXzYuP5PXkOv3J3hz+1FOMX2WISVtnBCU5fJ3pWWof
         ErXiJDr5QvQhKBgt8tLjr3eK+n/bFq2B6JYout+rKfilQg9z3/hAKGtbI9GnVPnuHCBk
         XHtQ==
X-Gm-Message-State: AB4q+uHB8u/imn30Y1uZ8b7G2tq5OJbajoB+ucclJB1apae7M3rRKAH8
	NdwEJ/8oQN2nXkGZfgdJEmv6pK7OuWSaJroZNjInxWhjgKuKa13MhFiY
X-Gm-Gg: AZFdTZfz3CQxREQqqxKnlNQOuTbeXB42HQf1Ik/npifxYRrVoYbTb2RxVpRY++Uw2Cm
	h3SuJ+6aTMCiS8/LDNNCzj7o+V9rzswZ2jZrtM90EWtxFXc6IVJ+D5AgrwWlpWUIaM5ZSdauLMj
	2yGixDXEBzoPVGkV/qlfJiSQaVnHNW4Fj+qpJb1//eKVu8SzLTk2j2+UP1Of00bTUE5JQ/+xcnd
	THsJLDPChaFdK2SPPdtBm8XhFouSHXX4MZPPXzj2qmSY785KhpXlZ0uSh9dGYt5atbgsg58mjiK
	oeV+MMwZl3MjQx88au/AOhKNny0MOCrxCRDmTdnJ8023FvDF7qHxv/zArT9e44iE4ENiVk9fTVo
	jL7cUJ6f9OVrxAkvLnmV6ao7MyWAyHWXXvS3k/JxKxbihxX+q7WxAsPmfgQPNkL012T4VTv3ckN
	gZeTlLO5cvMrjlnfboAn8dtnMTkbmWxKoVH1wFJQSIXKxQ8Aqs0QTN+D1HNiJsoMK8/D9XRp0/g
	GfaCTjgrAls1AwkXIK9nAXBhpjV3oiM7jp+rpIDLnaUzddDRwzYzu10H8uk+7qrYF0vgjGsYpgg
	/ROGXN90eWNR63Gq8TUBn5goCYHJvL7fuG0kFJQn0LpdYY7V/miiPuT96IHiOqFrb+yAzE8g14P
	K7KqbCbw/s97czGBcLMqhMNDNNPfb2LFYic6MMxCG13lrq0/OEryhtrw/ZBjmTcRRfjgEyr1YQw
	xmRliieMsWftmUObDRfkHnEg==
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr1397085e0c.15.1797781106633;
        Sun, 20 Dec 2026 07:38:26 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9029133sm1207866e0c.9.2026.12.20.07.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:38:26 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] ARM: mediatek: check ioremap() return value before writel()
Date: Sun, 20 Dec 2026 15:38:03 +0000
Message-ID: <20261220153805.26011-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In mediatek_timer_init(), if ioremap() fails and returns NULL,
writel(GPT_ENABLE, gpt_base) dereferences a NULL pointer.

Warn and skip enabling GPT6 if ioremap() fails.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-mediatek/mediatek.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/mach-mediatek/mediatek.c b/arch/arm/mach-mediatek/mediatek.c
index fd3a8834f..b3d22eb3b 100644
--- a/arch/arm/mach-mediatek/mediatek.c
+++ b/arch/arm/mach-mediatek/mediatek.c
@@ -26,12 +26,15 @@ static void __init mediatek_timer_init(void)
 	    of_machine_is_compatible("mediatek,mt8127")) {
 		/* turn on GPT6 which ungates arch timer clocks */
 		gpt_base = ioremap(GPT6_CON_MT65xx, 0x04);
+		if (WARN_ON(!gpt_base))
+			goto out;
 
 		/* enable clock and set to free-run */
 		writel(GPT_ENABLE, gpt_base);
 		iounmap(gpt_base);
 	}
 
+out:
 	of_clk_init(NULL);
 	timer_probe();
 };
-- 
2.43.0

