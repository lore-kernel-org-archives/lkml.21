Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755887;
	b=lJ7IUPhrowNxWrY9grFPLoG7lZLWOpNESg3vrDtX/ziNFffjh0rWyWCexCYpVAnS60Uo
	 nd9HvbzE0poF7mlgFy9WHBgWKY09bFep7pnuglUL8uS2kfJsTU5jDCogE0huu2qFwynyU
	 90nofE1wra6M2A1Kb1aTu/exmd0Y0AeDRqGO+Q6hSx6YaPfa9yTcC4aKyEPtZ/AwTNM4y
	 UNE7ukpLbI2cetDZmbVDN6NUsFXnkF0qpUuHRHRNBl08qVHmqGmSnl9vOzZ+X1NRor++3
	 KzwO+NBDrSbZE27e76ztZD6i+l/e3vdvuUUjyeKzHfp7becdC9ltA1b6rx03psPZVyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
	b=5Kz9lv/VcHkqYsbRRicbqYETFRpVREfoaPOwWyN6fJXVYRCQwVOlfhNVzI02KNN9AxFq
	 rq4GoPFvrgiBO/RxH59wWmhqbgqYs3GnHMEQKXO3vTktYi+shRHZ55f832jHe6a4/y6Vh
	 G3GTFe3M6i3UE9HabzHDjPAXCn0hXZ/TQtYoNRHtT7rWTxyEHGTmVTqhC+POJkIN1YW4M
	 MAC5lyaRfcb1NI+7vYXQojuI1BxEdPGFHV5QKq/TMtUTLZsRMvRjMg6zYlTQeNRUmQYNz
	 9Y1yT3ls/jom9mK5b4xlNXpeH7Ls2bSJHxk+h90QEPX690WEgkJU+JuUSuVoL7PgQcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b="vs/1Eg9n";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B45606A338
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B45606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=vs/1Eg9n
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f3f8e00920so9619205ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755887; x=1798360687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
        b=vs/1Eg9nOHiUvLlcHXuVOy27gCRBh0eTKUAPFVr105/GhG1QioWxWbN6HMEMz6x+eD
         IlxB4eqtbg1CN06ZRnGpcQAVHKZB2rhOWXtFbuLUlgl29s5H3n3MFAbRtzvatXAC1UkP
         Nx8wgDaQLqBNj+CWWlPjjw7KkIt1mTWtI4NImfD7sKx2ApqOikQ2vwz3/6ait2xZJ+DO
         X5nM5dvjVZKQadi17xn+29JAeS/FY2/5NHTWXSFkcSn+xfPx3CpD97PFI4m2OJ2lUDQD
         OkWa8b3K0y0uxpgOH7/ffMrbiUV83VESLjDR/LHQUUnBsyz5tZkVcjUlGfYb1skzM51s
         N3gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755887; x=1798360687;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
        b=Pxe55gOxWNQ7y36WaJrH5soM1bBZb9MKejySTwxmaXKxQg5CZLwLC6zzuDZbxiePZa
         NZA6+0PelS48YjMBIsgtdG8XwKiKFH30KT7dPFulE8RMNp+85cwCFgSD418QrmEw4CGr
         8Co9nSvAubQ14ISA8IMa1gQodXzpI9hUWZy537T+DLZTYmeCP9/gbbTHwakSpLQbaL5L
         ZQ4AmbRktRqS83I1WHFv7Ota1SpRYC9lb4VETZ5R3YAzIW918YgrHKp638ssP6b8UA69
         yIWT3NF/EcFXQCYlTf15ocjUHkatztztQfn5tJbo08WkD5oljGlBMrholjNPDhcYyIyg
         CgBg==
X-Forwarded-Encrypted: i=1; AL+hErEb+wkW4xiOs9t4Dz5vzV68Yf03G9h4f1/N16y2LMtp4oRAiNSwq0MIbSXoXPR+gn5yLBrd06zHv7QyLNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uENiQSr40aubirjDZcXmkreEjHuUjaToP2Z0YNC5BdNCv7GVTBk
	3wKslgl18FKyqymAgvsmitNj/ZysfctivmpipYsem5bhNddr5yKOl7tFUo+/R5JSkTI=
X-Gm-Gg: AZFdTZc0JmHBER3zUqXi3VxfO6djIVSPtayueMSPHUyKCqGku/pIrK0FfaQvOvO71bG
	DlMvMKw8dtC9X6ubiSUvzq0l4uO8KWCbp3OO5LVW3Zf0nxt5XfPkr5mch2dcR61iWTrQxJwAEzI
	k8FSlANOnlZgX/q9OdL+l1rWcqeKFbnJCPXrThJ1ik1n9yycH4vogVmbSXK9mHKXBNKO+X//Dd/
	2wjkYOjz5aMQa9ad/aBgKy4U1bQK+YDX0cN89X3E4I3bdNYSOLskrdaNcxt6rIWmZFIe+xyI22J
	MaAvkiRzcHx1VX0uJNOPMot5Auwlb+cRS6Y1wy/3rIlLy10YdE4v8RhZyp1MPPYtLfFttNpuBga
	aPsFzmgBAh2/81YUVVT6fUTY/vCJ3CfFv+pBEtmvA+5zTa2et77aPeQBgzagvCaRGEwTYhybD3K
	eYtyEyS7Ji3nf+b4t3cV2i7sMBDEroFfIPLZSVXm1wBZNUhbNWHfTzxePgOCYR+mZsK4ngknhmd
	e21FkGxzCUhCzG/hCyfc1wsW8NIW1jOuOqxAdIAO+I3cwDCBA+OGsBK0BsK38Awi7vXqqDTiqr7
	+gJFaJCEceli2PvgnkclR9Y8FB0ylhjeDOhyyBLgagqu3Xi7eCYgA7Wy/17MeLWjUtAQLJ/9w1y
	hOvzrOPwQxtfWWvrTJ1iNYMr2KIcwGKEOJ98=
X-Received: by 2002:a17:902:e80c:b0:2f7:1927:6d66 with SMTP id d9443c01a7336-2f719277960mr7116365ad.29.1797755886932;
        Sun, 20 Dec 2026 00:38:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:06 -0800 (PST)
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
Subject: [PATCH net v3 06/11] net: ftgmac100: Count TX stats once per multi-fragment packet
Date: Sun, 20 Dec 2026 08:37:57 +0000
Message-ID: <20261220083800.1-7-william@wkennington.com>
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

ftgmac100_tx_complete_packet() incremented netdev->stats.tx_packets
and added the full skb->len to tx_bytes for every TX descriptor
completed, overcounting packets and bytes by (1 + nr_frags) on
scatter-gather transmissions.

Only update tx_packets and tx_bytes when completing the last segment
(FTGMAC100_TXDES0_LTS).

Fixes: 6db7470445f0 ("ftgmac100: Add support for fragmented tx")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 4619678dac1d5..dde3ebe055627 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -694,8 +694,10 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
 		return false;
 
 	skb = priv->tx_skbs[pointer];
-	netdev->stats.tx_packets++;
-	netdev->stats.tx_bytes += skb->len;
+	if (ctl_stat & FTGMAC100_TXDES0_LTS) {
+		netdev->stats.tx_packets++;
+		netdev->stats.tx_bytes += skb->len;
+	}
 	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat);
 	txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

