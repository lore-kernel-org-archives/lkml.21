Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755885;
	b=VfAqDBdc6FD1HJe0rajRlBJyKW0sGFyWSzmI+mROgzeb8F0gRH6+jFPBkfms51JEcHxf
	 oqlvw4r4Pp87KpQUeQWL0BnmeEH3ulUGoGvywNhfsB3Ihog7haNcts9IPt1ZxgES+6u/O
	 /kELvO6xFx4PGPe3IBEcwQ6fECUTQgOJJydiHoysci8Dv2bdqhvTu/DB15/MZUhorc7vW
	 KPF3zJV5O7nMAYYhRJgwbk9um9S6ZB5wS3kjIzi5OPMXPlVmra53v9CMvZQrZhbRsDNH8
	 uYBOjfGTrlKUE4NvdIo5X8H9XNzPwk4XrfyNxgt039I+sCzGXsSo1W8lbszO+rMNjFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
	b=pbAN/oKfR+Bg4hVnlWPtzxYTS///FYXEfH4m5G3WiHZHvjd73mSOpclSbK0uU9+TkfAE
	 CYUZzLXvAwen81SdGlegdeRqxBm77AQPjdeU/5BgQQ+eIGrpwrKCW0CyH1RRhrcIC5KRc
	 PwR4UDK6xq5ejQVcZ/BQcr04WU9O47ey9WMq1nBYspkmlLNp0XiR1Mnl5AbUBaZLAuZ9C
	 OMWFCI3kvz5Nxx+JXoXszCp9UH8/5XDMP/JajTnX38drAVIqrHgFkfjuhvPoa9HeV4iZW
	 FswR9yW9QHP/Gi1EmfgaYMEQ+nySaUQXcVqunttM6m/NrtG3GQe4JxlXqA9juz0699w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NNYN7zHH;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ACC606A337
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21ACC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NNYN7zHH
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04bea9a93so26445315ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755884; x=1798360684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
        b=NNYN7zHHydFSELkoSVIy1SvtbGL79ArXfV76qxxiA2txAYsAutudNXu0yQ9h08zSn0
         XCPVyccT3ebF2r3AQToJu3GHZW+gI8plUDr9V0ZBV3i6uhuvRD1AIpHDoJ8ge0ZYNV4j
         toxxtni9C81ipu0nDLUTyyGcybPK2esUq9IvOEpL7slZ4oBd7QryAMEdPPIRHWDg+E3q
         BsLIcahRqeI06ovV9/W3HRPk/Mp0tzyia9yA1MdjIPb0xkzmdjvrxNNABGFVegJHuNEd
         k/YrnWFL0Kbtg0B1bGOGfXCeTLOZh07mwOBI+qVtpsSzgYccpIEGpCx8iCcbrd+69Sa3
         xT4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755884; x=1798360684;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
        b=gTlMQL3HGodEccarHQCMa+Z+UmjAx6vzfL95SHGVjKpc4+jzR0BaQE9s/tjZlSS1Q3
         10v3XVogHgDtt0dtUKgtrc36dh5EfRq2B3tA8VYgS13TyysfO3aGiGGdocto0D+65fz/
         AH6HUov5sR+SPR73TO3H+G+ijWR+XR6ZvMZVaCSdn46DjtNEtGOizUAYEEWljLeCbzOm
         2kFUEl33zWXMstJbf5tegoSpV1T4X2S11hKQWynttvRLGenWoC8s2fE8g4N4R3azeh6t
         WYAiX2EMH26jBnMR8TdCv9al+yfodmqCSeHM57FLZA2kUzPZyRIT+po1TWKuk4fhJBH1
         dJpA==
X-Forwarded-Encrypted: i=1; AL+hErGnJu+Htk9cJvnpwjlLTmbBhUwBH2WbBEcUNzxjKYmPB0cQgyVWzO4MSF6oKSDdi9Q+itTOErU3NK6mMrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/NkHFKwokbn7V0w91bNJRig7MshJcy8m/yaYOQDqvKE7dAhhN
	7j2JfQgA+fCFBX82Qx27Vmj+iAXBmChAkorXlORh7OKu2jauzDkY6Fi9AdThTG+tsZA=
X-Gm-Gg: AZFdTZcKF3tyObsqZKlQTOx2lpo2l0ZFDvsWG7GZKIuRjeXO3/dnIp2hXqOx+dfyH+z
	Z8XHKB5D1uQBW3MOBP4vKHVreuOoWXVybI0BD5TxY1abp5YaZh9mW3R/Hnq/AQmGi2d1K8tq6J5
	cO54m+yrpPmJKe0a9xd7c8jymNx6QYK4AlRXjrd+4v7iu8aWvMbA9GXzbh+SY3LRvYJcR6j1yoX
	hsqCAMUAdxbahCIDWEaMNqUi+nUX5mrHB5XtlN0nGGBbIPoYiIfeagpWlICAXFbWX1im+1lkCfW
	w19l84rKrsPMZ6bEZF3mbf+LuVXqvi3EO5pKARicA7nbrHDdLOfCQNWRCHjP2d5eLKQ6Tdsmeqi
	EeMPQbcdsZTAGoQlLrG6bPL+OohmbYZnQjz8uuJ8bw5cXAR63fyCq2+Uy4bgT9mf31e3LS7EYV9
	Q+Da2U1CV5rNGStfctbGnJKzO2efh/hqx0MihbEQ1ncZpOzbPodXrhazwBVkc6MFPViWLup+O8+
	xrTw6jg40QvOIhW3kk9SL5cnm1Z8mjJq76Dg57FoRLHJrlO3S+rpkwpnVgw0Yk8hfLwnAig39eq
	ldslqupw39q44BfwRlZ6aIzLi15wUlwi2Xo9Z4maIgqPBj9tc+I4hxHkll0eQAGw4/P4rTSKj95
	oTXoiqhK6xPL0Gm4MUv59Pt0al98/cSdgMLQ=
X-Received: by 2002:a17:903:13cf:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f58cff8a3dmr31212585ad.36.1797755884601;
        Sun, 20 Dec 2026 00:38:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 02/11] net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
Date: Sun, 20 Dec 2026 08:37:53 +0000
Message-ID: <20261220083800.1-3-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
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

ftgmac100_alloc_rx_buf() takes a gfp_t parameter so callers in process
context (ftgmac100_alloc_rx_buffers() during open and reset) can pass
GFP_KERNEL while NAPI RX replenishment passes GFP_ATOMIC. However, it
calls netdev_alloc_skb_ip_align(), which hardcodes GFP_ATOMIC and
ignores gfp.

Use __netdev_alloc_skb_ip_align() so process-context callers can
reclaim memory instead of failing under memory pressure.

Fixes: 7b49cd1c9eca ("ftgmac100: Directly receive into sk_buffs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 3bda9eac81530..b1e850abab660 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -440,7 +440,7 @@ static int ftgmac100_alloc_rx_buf(struct ftgmac100 *priv, unsigned int entry,
 	dma_addr_t map;
 	int err = 0;
 
-	skb = netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE);
+	skb = __netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE, gfp);
 	if (unlikely(!skb)) {
 		if (net_ratelimit())
 			netdev_warn(netdev, "failed to allocate rx skb\n");
-- 
2.98.0.rc2.307.g244b56dba8-goog

