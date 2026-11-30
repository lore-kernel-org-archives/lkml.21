Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036662;
	b=DF6OMeDKe0QqxfQSiibHN2+xXpcxp0FYDXcUHPKpMYjkkMSWU5Wc3oGdNe2nUdOl3dh7
	 TZ048lDj4Y+9WlONSmA9Rbou0zy7eoufj57V+hutA3DfAkiYvq34bBBoQgBjy92JDqQPO
	 SyVz+hROUD46aNTSGrK0IHGdfkr5dtgXBasISCicrZ2E1JsYSF6/vA9hubr5JkKnCTbdL
	 Ug+pFxNOo+sIbrYXnHmLniX+AdHF9FsxPaxch7DvstFiFKWZEpm5TOqZ5gykBo+MuoAJo
	 n6lqpiJ/HvfUfbJWgcL98k8o8ZWWy9O+OK0WDGwnFT1sIwFCxtU03zXjU1PhEcFy/rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=f/EdAbcovZAHsCrqyuKiSb0YfxIwWB1KNkoUUhyXsPM=;
	b=V6SDFBr87XVcooPo90fdv3EvKT5NULMTBoSv7OOUhRuXZQoYM2HDmE+5A6B61gCzjOSH
	 FVWO0y97dDa9Ggsi7Xl/qhSs2c34DNN9N76dmioaJVTJJhXWuoyPXY0EBbmK3mTgMz+xX
	 r9OmG43PGsHlE7zEe5lkINgiQ80eKxDtgrZ2JRRKATWnqAiVtO0RRDHMvjpZhawDWyOjf
	 fekOn3WNJ1VofsoinFwN9EbKxY3+zzjNi+Cvg0UgItSWxqydrS2XtbcTT3KFA4veIs/CH
	 bO2kW8aDN2bjVOwyYYvco2Rk4K8XZRfrPTLhNAQJeBxSsER61TfUK+eBeajHQRixe2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIYXDkYN;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FCCB606A339
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FCCB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIYXDkYN
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5eaf169fe3dso3532634e0c.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036661; x=1796641461; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/EdAbcovZAHsCrqyuKiSb0YfxIwWB1KNkoUUhyXsPM=;
        b=aIYXDkYNiKQCfAQoW/eeQZatXbp/FdEZCVyHdk4I7sxELSS9Lr4t2Ficq1xriZfL3w
         S2XWEuQt/nzq8X6oV2sv8wb272BLD6yt41caPQ8W0ytokocXxfZ7ynaI44S+e36lRr5F
         qgjKNyO7fct6CCs7LMTy+CQPK4E7ca6W+Lb+n3cIFLQpG3wtF26oCucUgNZjWvWbGAv1
         1P5zkl6me5EvrHv1igjjC8lELBXBQ9X8UFc96aSmawt3aGxKMxfCZEcV/eKTipmY+laz
         HxQQ7FTbxeg/0rUGCfzKmqeLD5evWyBLeNHlXxo43X/I3XSnL1okTp1jkv2WnsetLVdr
         HtNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036661; x=1796641461;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/EdAbcovZAHsCrqyuKiSb0YfxIwWB1KNkoUUhyXsPM=;
        b=Tb7IEhJVMNcC8a81WfRT8Q1Gax59MxUXpdurUaRqBmnPRoIiGscf4qsMfmFbYxrgnz
         tYQy2vOUYtXI2ZgSM5ShSvDYk2eL2RsSkTgL3+xxOQnYwLedAclpPwY5ZLpaB91wS3V3
         LddOK6ZYFyR3+cJM62f4DgBvfpKDEZR7PdUopilnvPdH8Qr73dUEwpdJFAt3dqwVYyOw
         NI1gMpSSvlS4wQY3uPm5WkO8cgJSaEMPsyMBqxwPXlA8/t1YgoqixNgzLIZpEX/68vvf
         nU7SgkVdtdpYapjMEgmCqswcQYjvT//JwbYPD8/CnCcoKZSFvMhjb9ruxLcSBNGtv21h
         6+UQ==
X-Forwarded-Encrypted: i=1; AL+hErEo07TVRtdn4Auisnm66GSnZyZ76tRnnNnOIuGMy4EFGl7LZIEMvwjTtsD4qMYZoeBqwVETLNvg9YTbg0o=@vger.kernel.org
X-Gm-Message-State: APuU4Z89j5qfJnTmhP9PXUnk62Pfbc3Rlt8TLWsmfwq0xKknA9kyD07h
	hfxcQujDRK/ufgH72lUX3uIPkKVh6Gb4IF1QMKEO3eDNgkiq1oyXadi6
X-Gm-Gg: AZFdTZdYO2dq++rMyz1hSxngcdZE9hBmq7pxzshZPKmOde7H41Io+4ud+3U/LR68/o7
	J3yYq4llAHUIjjOy+d9s0mag/sYhfrgJ7F5huuT+sAHdAXEmCZhZmFsVbRW2vmRFpHMUtkDT2nO
	YBn5yCurX5hfMyLo8tjCoInxaHSavosszVVx3V/FFUUfYoRrehRiZ/pbqLZ/OGSRb6MZeFXRMdj
	fYzF8+jaOumeWIRphwDhFN6DI2fBltYrqmIlal0f89PVxpri2pQ+p6nceWYZABpYfs7bgHv2+6G
	kuXPfYwp6CVseE1keHT0A7zQsExtuuxXm2kW/jm6HsVBiI5WrsozszRsqCE/SFMaKBE8V0u+dCA
	3ZeHa9TkxWjrdx6TsuIJ4bJp1mhd/q7khGzK+H1VS8hR6XVdVlUIjipxqUi7iJcQhR59RAguACL
	7qGhEZGyBcbFpfuadQkmCwO2xks0tnAHbZQDJ+BGQ5ChjUaYpOQ9nqJ1ZUAnbataSFNJydJtF+Q
	gaH8P4vYoFfJoTqZbWlVDRPC/ncrq3HZZG02umRDJh+8f68F+49Xxq48d6c9lX7mDno7qj6SSkE
	B9oCnKLUOubgnmA0cADE0n2rEi2/V1lFnWU=
X-Received: by 2002:a05:6122:1d4a:b0:5bd:aba5:3830 with SMTP id 71dfb90a1353d-5ee8ad0f5dfmr19007610e0c.0.1796036661089;
        Mon, 30 Nov 2026 03:04:21 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:20 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Mon, 30 Nov 2026 08:02:44 -0300
Subject: [PATCH net-next 2/5] net: ethernet: ti: am65-cpsw: advertise
 asymmetric pause support
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-2-d2a3ca4f284f@toradex.com>
References: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
In-Reply-To: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
To: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Chintan Vankar <c-vankar@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Matheus Barbosa <matheus.barbosa@toradex.com>, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=2117;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=VKG32AqVvspbkFZxoE5OW/EkQ38f46ZwWbaUf4Sdwks=;
 b=ZASMJnNfnX5vctDpUS1Fce+OhhL9TQzgKCEYyJJLtA3zvy5btXWK9menj1Pq5Qgnx0vqBkU8c
 hPU0EKGcGkyBzolef7SifUVpf4HhjpEK8/xMk6ONCncWJgN5Ujm/0ss
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=

From: Matheus Barbosa <matheus.barbosa@toradex.com>

The CPSW MAC enables RX and TX flow control independently, but only
MAC_SYM_PAUSE is declared. phylink allows pause-based rate matching only
when the MAC supports both symmetric and asymmetric pause, so a 10G
copper SFP+ module on a 10GBASE-R port does not link with a lower-speed
partner. Add MAC_ASYM_PAUSE for all CPSW ports.

Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---

This was tested with a 10G copper SFP+ module (SFP-10G-T) plugged into
the SFP+ cage on the Lotus Carrier Board (which connects to the J784S4
CPSW9G port 2, on SERDES2 lane 3). The module was connected to a 1G link
partner. With this patch left out of the series, no link comes up. With
the patch, a link comes up and communication works successfully.

I also tested the Ethernet port of a Verdin AM62 (CPSW3G port 1) after
the patch to check for regressions. Connecting it to a PC and testing
asymmetric flow control (RX off and TX on), the link comes up, and
throughput is the same as in symmetric mode. However, I could not
produce a situation where pause frames are sent or received (either in
the symmetric or asymmetric case).
---
 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index 0ad6145822445..30e054dc57985 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -2809,7 +2809,8 @@ am65_cpsw_nuss_init_port_ndev(struct am65_cpsw_common *common, u32 port_idx)
 	/* Configuring Phylink */
 	port->slave.phylink_config.dev = &port->ndev->dev;
 	port->slave.phylink_config.type = PHYLINK_NETDEV;
-	port->slave.phylink_config.mac_capabilities = MAC_SYM_PAUSE | MAC_10 | MAC_100 |
+	port->slave.phylink_config.mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE |
+						      MAC_10 | MAC_100 |
 						      MAC_1000FD | MAC_5000FD;
 	port->slave.phylink_config.mac_managed_pm = true; /* MAC does PM */
 

-- 
2.43.0

