Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179400;
	b=UI4eocQOe1xJkvGwpb5JuHNhStWgZZyiEuNZf2R7g4WTOzyqoWB4POUCLr0Yc0nfOA6o
	 Jq+DxGkR88l44wqIqliSHAd7BU2kV+s00AxN2BEtqjOrDs0EUSHKIeGWiS3fxBuuQJDmP
	 9yrwLcFcG1TX3OjvJBC7tNdrYAZBeSRopHs85KXFE5cI5ywXhZyPIxZTiOMP7EPKgT+RI
	 r+V9dVmqBHkqaTtCLDHEpy5C5LrODy7Gwl8kXgTDWtVqjn6iORPG3Hr50cVIDX2THUfyJ
	 gSS78uWSAN/VJOgV89KnhPpKWbCl8COwvaOoWzDmusZr7Ns8ylnhUDye/ynspB1NTDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VIMKdAo1VVD3UTco4FsuADsJTnAFZ3LOrXc1IhcZAIc=;
	b=rMMMvbxWnGpP38VhG8BCh6QHCba0iblJbavbVoJzaEiJyDK9jRFsV9CVB1C+WULc39Io
	 COMcloEmZnoyykB1gKnCljby7pseF67GgdOg0DbruKb3hUXXfzEBO+MWOqCQ2A6xLHbfB
	 hqAlE/V2nge0rkLR3pAvTIXHfnEWFGd40YPqbTAAZWb0qaeo+b20GWOuiuIMbsvyKgM8m
	 J0s1AVqyW1MKBgYzIqKGEZ246+McyfJhUBJ1nAmw8QtQHKOEu7VunlvIaFSELcax71tv9
	 pdBllBSsRmusBYl/ckiuagXmV8ViC5uZDXKiTShERcnCSfkqWRdK1GSZBoDN/F/JgWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T1020fD1;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C90606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C90606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T1020fD1
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3869f03af6aso11852653eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 18:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796179399; x=1796784199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VIMKdAo1VVD3UTco4FsuADsJTnAFZ3LOrXc1IhcZAIc=;
        b=T1020fD1OgiwzqfsggrV42WpTRV37kz38SFJOT0BcsmAQ+7aKye/mB5wj/WDkYUe+Y
         YfYDPO9X41GkfSKyQ6rYjncJFq4SuMGxvrwigxLa3cxkJCBr6+N2DqwCajyzQs6Disxf
         r3OenNicsdEcQ9WOgO8LcuF5f4A/MnezWjOEAnoky2AOE1fMuNbqNAkmov7f867G5V81
         y0E9LM+BxTD5LWt4ny/Ywjx+/wT410yakQfRiSpMJQCOL76SyzHC2atA0RzzVAw4haDT
         z6WyGothJcWwH5iowG7WYXAtLHY63z3+S1VaJLyMJr3fK1pBqhd+9/8xAhYWq7nS4HDE
         vlKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179399; x=1796784199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VIMKdAo1VVD3UTco4FsuADsJTnAFZ3LOrXc1IhcZAIc=;
        b=JYLyywgpG4ljYCtYzcST9feSyoIF1JEoVaxLJu+wLkcTgKkSWK5j8BUnHww2qYeki9
         by2FpVEi4g9Z6+dvIb0ULfxer3kzIgB/fkd8VpFJZ8zQygIu1V4lXnEo2rcwLmI6DU3d
         WFnMlZ12L6U1s+LSq1/no7ETryzCm2E+97QPntuba5o4RRT3jquVMwf8y0l+M91pdEpo
         zL8wxxzQIdOJMIwnhVl3x3lobC7AtOcEUzPDmK8XMYrLZdSm5ZkVFfxadMI3UISt1gq9
         084EzZ52E0dxw6GNbncdk5SGt1ptR57Z4OKT0Y+LAZ14FSXa21Wnrt15iWn2XOPP2i7p
         8NEA==
X-Forwarded-Encrypted: i=1; AL+hErH+B2PrEzjHPCHE699bhszWX2DF6GacJxs97bsRD9eMDzil69yZWnJImWy28thYF7NLtM8DMbtPHK2kCRg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+O30Lj2j4vJIdYeMb7kJYBAtPjV6aDnelXD2ltc1MoVufiMlWq
	r8Ho01dJCwBHcqb3ZWwEj2Vl6J0UhW3xEFBP9VM5S/7ko7KBiWUERAhpgGIv7D14Ew==
X-Gm-Gg: AZFdTZfJph1Rks/i4ZII+kZ7sAxizRWchSvEtG8doa1T9aAYWExfeFsDPfQiCg+AQ9V
	a+7+CD8M4Bo0kPlJif5do/qtxuuoNEEnpO0sPD2Qdu/rjkWSFAJnlxvKWWygSyjS1K9TXX2AZDA
	D1pgLByqoYX197weHdCbWICAfMF4ntUU8+RP3C8JKYmBQxDTsQ9TXnmhMzO6Q77NN3UEoerwij7
	AxiLygd+2oLhUiCuM9aRpoBlOT6iAjCmzkr44l5H0an6+2s+pie9ElmAKcOtqlviWP6NiIePJVE
	UwF5/AUYx9eVykA18g0Vp8hxqr7dv0ZStbYhkMIvSi6NOoNZ6i4ftaEYIapeY+wcPJi6NITzl+Q
	BVM2SIy1SfpTVZ3hmyu8zoUbPgn+fWdLDphNmyCpkHZKA6WJXWYVo07BFlXeNqNz2CdkeBKaTcI
	pTyzFhe2BMBl/LBQFDOg4Mme2GZ/2geXFhjGD9KEF4q75wAi9DevZnOR/TiNbid80zjTHXkU0cB
	S3gXk4lvSDvqIFed3LXWqnDQaNEkbbHe5fehc/4EQNxFBiHTWHBzzp76xmGpsaq5Q7ODR8IDjpb
	kzDpRe9wv/S7GvBlJpK1OSmckP9SnvhDhq0m1J8X8Al0iu09F1q5W7eU5ebouXQbkW1SMRLkcxC
	n1HgFhmMBJ4oRxw14IQ==
X-Received: by 2002:a05:7300:7b26:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-3856f25f8f2mr42512170eec.3.1796179398799;
        Tue, 01 Dec 2026 18:43:18 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm100925531eec.8.2026.12.01.18.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:43:18 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Rahul Sharma <r-sharma3@ti.com>,
	Robert Nelson <robertcnelson@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v3 2/3] net: ethernet: ti: am65-cpts: wait after each event FIFO pop
Date: Wed,  2 Dec 2026 09:42:57 +0700
Message-ID: <11860c23c6bf9e54dfb10715615641aab8415ee1.1796179313.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796179313.git.jjc@jclark.com>
References: <cover.1796179313.git.jjc@jclark.com>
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

The TRM's procedure for reading the CPTS event FIFO says that after a
write to EVENT_POP, TS_PEND is not valid until four CPTS_RFT_CLK periods
plus four CPPI_ICLK periods have passed. am65_cpts_fifo_pop_event() does
not wait, so the next read of TS_PEND in __am65_cpts_fifo_read() can
come before it is valid.

After each pop, read a register so that the pop has reached the CPTS,
then wait 100 ns, which is enough for clocks of 80 MHz or more. This
adds about 300 ns per event, with cpts->lock held.

Signed-off-by: James Clark <jjc@jclark.com>
---
 drivers/net/ethernet/ti/am65-cpts.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/ethernet/ti/am65-cpts.c b/drivers/net/ethernet/ti/am65-cpts.c
index 3ce3b2245efb..d5c0a6a07965 100644
--- a/drivers/net/ethernet/ti/am65-cpts.c
+++ b/drivers/net/ethernet/ti/am65-cpts.c
@@ -7,6 +7,7 @@
 
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
+#include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/if_vlan.h>
 #include <linux/interrupt.h>
@@ -285,6 +286,14 @@ static bool am65_cpts_fifo_pop_event(struct am65_cpts *cpts,
 		event->event2 = am65_cpts_read32(cpts, event_2);
 		event->timestamp |= (u64)am65_cpts_read32(cpts, event_3) << 32;
 		am65_cpts_write32(cpts, AM65_CPTS_EVENT_POP, event_pop);
+		/*
+		 * TS_PEND is valid only once four CPTS_RFT_CLK periods plus
+		 * four CPPI_ICLK periods have passed since a pop. Read a
+		 * register so that the pop has reached the CPTS, then wait.
+		 * 100 ns is enough for clocks of 80 MHz or more.
+		 */
+		am65_cpts_read32(cpts, intstat_raw);
+		ndelay(100);
 		return false;
 	}
 	return true;
-- 
2.56.1

