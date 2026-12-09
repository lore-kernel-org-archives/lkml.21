Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818791;
	b=3U3zLOx2wUagImqbFVjQVn1hYN8PKuit33MWPYGSafQLejOO9zto5+x7VO4JFGsPhcvz
	 PA53VXlWM72yqtr2nAzlEdeTW5aC79QTSGOwzMDmQ4JFhf13gTIYFPbnOOOLBVa2azQRS
	 n86zOufllboSrHovAPW3HMXMrIqXheeOtptNRYpmaci29UXr6G/PmdJGG0hpPGzvaMnOL
	 AmdZxy9MhxNSVi5A/h3bmbUZLVJo4eYRsXtSLyd8IJTQSb/49vOw1zd0bb8wLdkaEoxLH
	 T2x80M5qSBEmAHlOcUVBZmPhOqo2pOtO5ETy1x1xnPaO/i1tfJ2T5UZfzbhe4N7yuiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7NKyTfB+SE+DGjGgWfHEJYeQMhiBxXn6CAqINKLX0fg=;
	b=ZLnoIEabgIoqhI0YKAPB+eJHcLSW/j/esfxvkNMFZiqCY5rRl9QQfmRC1XdUVt92BEYN
	 /qobxjw+ZYjU6HbafhkbR+l9APhpVP9hCAdEhRwheS9CnOiNn/RPUCWyq8YUZuHOywnwJ
	 Dl97ab/r37j3yhblnpgMCPqLMExniu1RF+BuLSwkW8QfChG07VHwuRXU1K5nFL0IO7i4M
	 xaeS7ICOqTm79q/ZhcCaVlsX5cNZL8YQVrUyit26hpftdG1FrmkeWS2eVD9DlKMd8ZMrb
	 3qoiACo/dYCaa0zpZSxitf8ZZvRurjUZAtkz3x9AEtfm937z09Z/h+HoXn0EQYSCGcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=mhFJgpI8;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF58606A6AA
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF58606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=mhFJgpI8
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so6245115e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818789; x=1797423589; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7NKyTfB+SE+DGjGgWfHEJYeQMhiBxXn6CAqINKLX0fg=;
        b=mhFJgpI8jHGZkEsxiHJAXieIF+/FuXx0Pe6a5lREn/RvY3cERyOY+3c1R2NqSUt8SQ
         l93B6eGDoCw2dBpDIqPEDkP18HZoNoJomjH4YhbBDPeKa7XcquttbZpDdt1TPNyrb0PW
         JfU9m5J5hpiBsJkFaZkv6yPsHNGMGAopCo7BO0F4hdTEiy4WFCGj0FPOMHcJeq7OGLxN
         3O+yHtiXtdRmhftgG/rjxSA+2e/KOH95dXYTMkxZOVwbW01KNBPHzhwFmmqYqxGK598r
         LYu4usMgHcN1u2tc7kZIJ7Qhlgtnnn3Fo55Q9+zC5YbzpBYhaTneRBGiAWhrx52kMTfP
         uIoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818789; x=1797423589;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7NKyTfB+SE+DGjGgWfHEJYeQMhiBxXn6CAqINKLX0fg=;
        b=NybbMR+eH8evP5eMEt7IQ1TdN6gPwdMrNy/6AYIMRkAqxXN41ue++nIIqCAx5P1Gwl
         cXlVi1n20zkELLAievAJxMqPJou2YXOorVMX3M98r/JceXOL8sS7sDALYlovO3mDgI6O
         EgV9NK+Y9N0IKvg86Iha+OWVrcxRuDQx6HrlfSclK+VH/GmpmK3Z9+GgBj7ZmlcjUkAg
         KpMvyPUdlDwF+EvN73Y9Z02CxtIuzKN9upRWu9n/nkzffRPPd0POZKBkzUXWmUDOMsT2
         +Az7hAHcjXQ7SEn/ZGI9kmrYPNcdY34yYMfc7IaUDC+U1+cRssatQfJvh+dBfLT9RkCA
         b5zA==
X-Forwarded-Encrypted: i=1; AL+hErE5EdEzuuUHy1Ni10YTXmW2DqiQor97FXqAvJQ//8mnM53aLrpKFu3L5whp95xHZrNx5Mc43ITa/kYZY6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8K4g3fqZqAJdfqaIuhtuTV1P5Kdqr/2eSCQSBDXBJ+WwXtbWs/
	dQ4/sujhY95/++jifjh5jqkFHBMIDLPF13mptv/4kZZnomR5sTR/MnCkxr9p3+FCMqkorSyBb77
	/to3+PNU=
X-Gm-Gg: AZFdTZeh/dmYEO7LhotCOHKspLq2cY/NHBki9xQzn8MPNvY7gHc6kwSE+Py/8Q38opX
	cGF987lYbD/wU/6ud1dip8ZqQinTCliWbHMm3HOrU2x1bbZrFlNdw01H1u5gavsqmeH+kvdWDXS
	3s+w92/UezIFowC0bZg0Ms13HrxcOTozL/G+d+Bn01x45IurpYwvLodR3T4Cq1vgF+V776SaCOi
	2FlJsK1agxf//R3hEzjMB6BDMiY2OUiI+d98p3CrdW5m5aYf8YSMXM36eyB2yxt5z/pzUaIZ5Ow
	IaCIsy2XEumj/0QhKfvgrdH5SmomdbClZ4vBQQJYijZMsCwI8Qo2THYmF5Hy6brbe1d8BY/QX7k
	hY5s1eXs4gRs5NaT0bCt6ReXzKdYi1hKlCNwhyhYRAbEYWEIF+bzKNY4KQgvzTbc3erNhOANVCb
	Vh7ecc4I1z12+jsK5C4y+ANSXIchq99zmJlI0uG8SVJJIjGGKvoPsO0GBoifMkZ1zDk3eH4DrPZ
	5X6z1yFt4naMb+fXOOwPJw8HxoBd+yxoNYH3BrseNvidvvLX515SHsdAiQaaDa4gVnf1eakUPuR
	kiLlL5vO+6ZmFDT3OBtE6ImrFplSusAWLuqJcOlUhixQpKD9jajgv1OB9yT272xyaAyuc40tmGa
	ZzigtlvePpvXMsFXzD6HBd5YCF20mhMFz+YdqqGWfpObxHzB8DUIcgulwPPEzvc/E3d9SABXZV7
	vd1ECuH/HOpriCWA==
X-Received: by 2002:a05:600c:3b07:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bc0ed1901emr51095245e9.15.1796818789221;
        Wed, 09 Dec 2026 04:19:49 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:48 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:08 +0000
Subject: [PATCH net-next 3/8] net: stmmac: refuse to reinit queues when
 taprio is offloaded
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
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-3-f3b1ba984b65@riscstar.com>
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
In-Reply-To: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniel Thompson <daniel@riscstar.com>, Alex Elder <elder@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1326; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=YcpBB9+gh3PAW5Z6daE0f2bcW6cPp+0vumpQ009C3Zo=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUch32PUUFH9aqgtJzXHuedoL51LjCgszMCb5
 hkebS8oj+uJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHIQAKCRB84yVdOfeI
 oVU3EACki/cwENydhkEAajRjDQLayMXLina0U5OMxqDrPD49VgwowC/qMh58fgEc8cyIA8J395A
 GPzaNPLAah0E7Ix7ujTQBZdJ0t+D60CBD9tsudfU6yv6nIwoSDKofmZp0mKdo1mMH6hbKBNbsrq
 Z5vDbRVvwCalPDOjeSuEDisDCWAmsRBZUiutwwTcVpIeyOS8WCKTVGnHCQfwx0jp00iidBVKTjR
 b0Wa2GKHIxqdQAhdc/8gETjbf3dq73cJka+EwNovN0363fucMvmcPANAbwwruRKhesMOn7fq1n2
 nI4OZ6E8jXUKZXdCziadFj95ThRP8J2SyrgsSRvzAazGSva0tZnmfJP1v8BPPZGwxbdnZMZHQBr
 hAydQZpVd0uHepA5B+S7NLp6eSUAh7rQNpPOzIJEl7NH8IJAn108lLbsHE69gt44/DWJGPx0Ruw
 5aktmW886ehFPZob54se612/DkMD21bepgXKLgVr9YQS8vAXzClVOkBv3ITkV8NMaMeJwx3mOSG
 7VpVuZvKVWOcFZcR44Hos/mTzZYswsSwyr5u0gKypGtpADvmvdqjsc6hp2VWmbi14OsYGScW9HQ
 4xuSPTVRVIdUNcK9T+nTQUVHR/lZ+afAjOwmIR1g4fTOT9fm22m4sAs+iOH372LFUWfagcC3Vm2
 Jq070k212laXcGA==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE

Currently it is possible to use `ethtool -L` to change the number of
queues even when a taprio qdisc is offloaded to the hardware. Changing
queue configuration make running from a bad gate-control list very likely
(or at least it would if the driver reinstated the GCL during the imminent
link down/up... and that's about the change).

Block channel count changes for as long as the offload is active.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 41cfcbed3ebf793a5f9c9f23f773e34dd16b2b3d..7b5f393c0e7948f9c803fe35a74d8f0e39ce65d2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -7916,6 +7916,12 @@ int stmmac_reinit_queues(struct net_device *dev, u8 rx_cnt, u8 tx_cnt)
 	    tx_cnt < priv->xmit_qdisc.num_tx_queues)
 		return -EINVAL;
 
+	/* When taprio is offloaded then changing the queue count risks
+	 * orphaning the GCL entries gating the removed queues.
+	 */
+	if (priv->est && priv->est->enable)
+		return -EBUSY;
+
 	if (netif_running(dev))
 		stmmac_release(dev);
 

-- 
2.47.3

