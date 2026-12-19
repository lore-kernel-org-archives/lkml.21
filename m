Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663716;
	b=zGT1+9qfyyK4r4svCPD6hkmsBDiSYFlWC+sidKNs0WbVGQgL+7IzCYw1BJ3Zr+ap51JM
	 pqPuM7ZanKIlRFuFhUcURdVX6W3tvdo19qcybFs7896SRWwOjLxjbFjOHQtoBkvI31nxN
	 zKEf4jLhhjW1ke2ZWbJMUBUGfQPFXgjxj1LsOdqpnuflHxL3p0MDY4bcCgYzCiTQXok3v
	 h1e8E+fK339tp9tC/FL2SZDOIKm8vWUM4KKuNXov3nXs2u8pFou2pP1mkFKTY176Rq7r1
	 TTILp+KkmKPI0EZc5exnieNNO45ukTvpqJGkgn4MM7Yhq24kv/XssVb3WsWTLpYq3LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
	b=eck9UUUOR7aqbj5j4/jBkdurtQXJueoXv7GVa9TWeihCJi8qN2kmEA9CeNLCoxuTTlRg
	 M5cG+nmsyuz/hSsFtWP3dlj6HqdN6FcjZE2FpFPZ3GzQoBn0CcqhuyUdL0ajuOMrvztyx
	 Y5T67yHUSRp5EOGgEtugnQKB9uhggAESa78Do11w8t9eWynDZG59rPG3paC0w8ynspqZN
	 jPFufxZXQj/xHw28BgpDIn+VY2k8DsdPtTZ+oYexC683L0TdvL3WDsiu9jLobyrJecJ/0
	 Q+ewIaYacu7YnpxVtFz+cZKcqyqxMJ8mvT9xnhWPdWGMC7ah0qMAV1VsZp5sTARsMOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b="sb3l/uP/";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA5560A263B
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FA5560A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=sb3l/uP/
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f052ae3c86so14385885ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663715; x=1798268515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
        b=sb3l/uP/nPu0pxYVUNWsJV2VzIuNigSWhwAlQzh3gae2jy+i7qk2cXAHka2ZkYENJs
         Tz158rf5HyPjJLhFY5MdRvGT0tVmqWayQOwg74gqmJyhWHAP7Sl1nPlfFiRGlai12+VY
         XtKO5VP85PiPeQ4LU6J1JFGqiwIpXjbk2vTkxox2BbgqH4OTCqemlmF5ihSNlVpx9kPA
         FlR+nWPcYL1Y1AYjlRTBR+BHiAqcl2oPPbyR9gJIXJgJL5rtdD4nFB3AudQCUNeTt6jp
         mvpf2yvbSI7KaeoejgiZcM0ipXkNUojOTy30102MIgzF3/Y0moRWJgVNrx60ZlI/TbPk
         FpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663715; x=1798268515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
        b=i4MvertyYVs+XYSgi+Mt28+ov3NvdK7ug1t+rcIQl+H/0NHbeds+4sfOgKRI0XQHFd
         5HmktgpckgfvJZph00BROUSjbzsOmHAN+B7Y7ybhoOtblLxSwsv+LARbXprOGYGcdplI
         Kx0iOhPwd4rqH+53ZYA2FlDY6RHhUqF0vd7RxZELKXs5cW4Z6DmGkLoiBQapLg2qksDe
         Wt1ni5d6tbKeCs5djB1s93chl70fOA9nfcwMdQllNOuewCLUoyJ0YPBYq0k1m4soxGtM
         okG701eG5WM/9gVlILu7aLNYtpT9nBNTmpxH9MD+J/0WJ//VL2WD6OpcBS7g3KUu3Zhj
         Grug==
X-Forwarded-Encrypted: i=1; AL+hErELNZJEZlgLZPmkE+uJojM206Tn7cYKGcwVF4u42sDhIHoP64DURisp96qyUkbz5OAco5Z/0tjCEu9WxQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH0iobdRUZs+k80EB7Fih1nxyL1Mb9GloZqIcIpknYzuoKkyWl
	C5ALHx2pfGNqM7oh8AkNQnVAWPptHo6Zp49mSrjm1fZnkNRe2eDrZChb8auniWtgJV8=
X-Gm-Gg: AZFdTZemPEybv4QicBVlpfZv11+ZfCdyTq5z4vs/zRd7EEpyPnDDF3mDYmu2I8PPsJU
	g82c7t8hdjWkOdwGrxvtZd77rSmQVE3Vc9e7rAUscEu7FD4b+hSFev7ZbZCQFKhj+9Qr+/Uv9ud
	Xm9atwHmHlb4leAfWVIgiah7E0EzOybH5cukj/ufT39X+CKDDkPLkjOWLBAqf7V/iiK0Wd+UBPe
	OK2E7DX9ubcdaL6pz2TQqvtuaDeli2zIvHUt49Px/ca3RZsmfpBilcov2nb3zZftSUUTiENrQ14
	mnrcFV7gyHXhfk5EOdQyLGIUi2Q/S767gD+Rg7dR9oyERUGIbzQ0UDh3DGaUBPpzHbvb1f2mlv5
	YHqQRjOc0+kebaiTXisvOFjHJVUSH4XXCOHRAmepxivDvfrJaMBco8Z8DE8Ut/oTw41we286FlH
	bzhZNAy+cMuUOIRy4Ix2NSyD1KY9WCrcWCSPY1wwY2l+LHNBE7n+pWfNB9vEQqs9GuK100tmWDo
	Ac9Xav0s8ASSyWq2egfZ/BUPI3lf70y+dAFZpNa5cyk63pYQxz8caEUNJsztKLJI33zcFEUYq1N
	iFI0OLjQsgf7MxHUiBQIDWq7luFgEXrizm/WBUgQfESB3jT5CwxaMFW6I1WxbJURnWXiLznzxsX
	ifRYxut14nKOv2kp1beFC7ftppYSvfW+nub4=
X-Received: by 2002:a17:902:c950:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f590d45354mr6738105ad.11.1797663715462;
        Fri, 18 Dec 2026 23:01:55 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:55 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 07/13] net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
Date: Sat, 19 Dec 2026 07:01:41 +0000
Message-ID: <20261219070147.2228631-8-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

ftgmac100_tx_buf_avail() reserves one sentinel slot, so an empty TX
ring has at most (tx_q_entries - 1) available descriptors. Both
ftgmac100_hard_start_xmit() and ftgmac100_tx_complete() require at
least TX_THRESHOLD (MAX_SKB_FRAGS + 1) available descriptors to keep
or wake the TX queue.

When CONFIG_MAX_SKB_FRAGS is configured to 31..45 (TX_THRESHOLD =
32..46), setting tx_pending to MIN_TX_QUEUE_ENTRIES (32) via ethtool -G
leaves TX_THRESHOLD >= tx_pending, so the first transmit stops the TX
queue and ftgmac100_tx_complete() can never wake it again.

Reject ering->tx_pending <= TX_THRESHOLD with -EINVAL in
ftgmac100_set_ringparam().

Fixes: 3948b05950fd ("net: introduce a config option to tweak MAX_SKB_FRAGS")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index dde3ebe055627..0801fade5ec29 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1194,6 +1194,7 @@ ftgmac100_set_ringparam(struct net_device *netdev,
 	    ering->tx_pending > MAX_TX_QUEUE_ENTRIES ||
 	    ering->rx_pending < MIN_RX_QUEUE_ENTRIES ||
 	    ering->tx_pending < MIN_TX_QUEUE_ENTRIES ||
+	    ering->tx_pending <= TX_THRESHOLD ||
 	    !is_power_of_2(ering->rx_pending) ||
 	    !is_power_of_2(ering->tx_pending))
 		return -EINVAL;
-- 
2.98.0.rc2.307.g244b56dba8-goog

