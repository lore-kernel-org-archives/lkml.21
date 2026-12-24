Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121161;
	b=Ktl/mXyhA8RRIaCLGkvbKsR7TxlS6Fg2DVBE47CcqVXCbc8llLxPyfWS8eeHKvoi9cxl
	 eMr13TqwF/GJ4HgrLg+WDPhua0cMrY1QoiHnYyUB8GNB4YjmIGWfBlmQecR5jIJlC3lCV
	 bDNfmcdlD3sgy8jAMdX2eHYCI6Ly04DPeifghNctYfNo6UmOKGwoAQXTNj3LUS0Fui/K1
	 ADyyHJ9pxbRfSQYJ777H4/yrnq1u66PozohqdNSUeNWZkqQnIf53YtEAbZqaxTaCg1Y8I
	 g7pUVQtqC2Ij3vqth3Tkp3vW28xIOsEcOpzcUdq/wWAZD+OR3hNtYno5T7nW/fKMkGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N1vVx5RcZfFMeSyZRRVKGA/dCz8BYT9Y4PgVHuYz3s4=;
	b=OKX35pPWL5GxSfWiMGEx3pfkpIXt5QxjMQHh5S5M3GINOQAxm+vRsMj9iUmXL32oEyKT
	 5q8dB895dFoHo3DK6HYdhG1/nPRoYHRG7stRlKnO54GC4cjuM1zugX50gRQQvHnK158Co
	 CwpJPzYcD6l8swyQ7ODF0Sw+1IqcXRT7szMNY5F86nmVJWSpzJjOw44obmj9L9C95lX1s
	 Me4qn6aW952be1s7q73/emAIxTsIxdQbHcCOOz16/+cu0qo1tzjUoAMJVHDxb2em8pRdC
	 KHnz6kwQaiQ/5Ja/rYCIGPQbi4/1iqHgaJngZaz8S+pFTIh5scVYQgv4+ur9g90AEGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5wnkn+L;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C901F606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C901F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5wnkn+L
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4002523c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798121160; x=1798725960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1vVx5RcZfFMeSyZRRVKGA/dCz8BYT9Y4PgVHuYz3s4=;
        b=u5wnkn+Lm8N24BSCBkGekraIdKLRNDKp7gOlSbx4RzD0YVwSgJ2VxiKpf6EhmFU1z7
         7lkK8Jfheo5EHjF0skLd9FD+UQjCfHDt/7HzR96ubfyLu6x3GISbOVFKS5LRPrfZrJss
         vFOUJIMz67mSN7OgrVVoA2UZVd1s3hO7CM/aGDWu4ni1I68jnB/qKjBj3VlpFDx0LxM6
         eG894EfQQLYpyZwWqO+JgnfJ40VVOkfp34d6Z1wqchf+0C74iXFaLDABj4pCudq9h69Q
         rA3Hk9k72B3jYcWrwMHirLqn4ioJJFwKGbpXWsEv1K+3YxdK47z9qg/n2HLG2z8lM+Va
         cGLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121160; x=1798725960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N1vVx5RcZfFMeSyZRRVKGA/dCz8BYT9Y4PgVHuYz3s4=;
        b=Jh3hmWYItJoXnH7W8EJLbhzeopyQGJ29Z8y2GN6tT3WwXijp7oE+xXyVJ7FXcw5G/a
         uB7GLxspP3HY7ozMTOvyKog+E/H4USaXdo83NaqNGPeAX0JJpLLQDwVI431sO/rTH5lx
         8+LQmdB4LkUHi0RSdvq7JVCMylpHyJJTpoYAu4bCPAI/Pprhj7pCzySTCKWHoaW2GIgn
         p0S/ix2QgGFB++TPnoUW5Ax+b+WwfGZUcd7QLcMBhXQ5ETVc4fISgEkHrFDbCKN33vhj
         7CEIE8YDfD1/UHhtQTWmFRipzdpUN3z3BsIrU5fRs07nSCqoTq1Zu3pnTCiTu1uPW6Dj
         eUZQ==
X-Forwarded-Encrypted: i=1; AL+hErEuW1Nh7eM8fRfR7mWLVzp4Bx6K1NPgV6gYW/i8R9ngb807YkocxWT0Phrkm9k6ugLdckgYti4bO4AxSHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiTyQNbluDKHEKVm1kur9rBAofb8GD9SirCy1gBr8vbWhPzP56
	baN4+NQek3R7YPSwOBRRuuJIGtNQwfC/Sykxnonen9Yuubw1/rOUdTvq
X-Gm-Gg: AZFdTZc6SPCpeFfQzv2hUWufA/xu7kMYKY8fIpqaKjfISuyh3h2UFNDqx/kzX2jMxUl
	AY5sMS7Z0OsvOplFYDBINnOtJJnso4jY4raD0m/jvzrGyXS4VwcHRp8Zv2Cc0EZQvJTWrCGwZgR
	q4jwsO9OJ2m/YqPCLe728vQVSKSfmGJDf8QsmxJ0bFhZOfTQvQUnh4RglzIqnJ6kiHJRoY+rcaa
	JS1lv79b0gmVBlXfOyLWlQKK1qUbOxNzo/dlPEeTRo5QbHsHGAuFodkSz2H/Htmt3hQQCVc3L7w
	uMfVCJyKX6EmAGKCIj24a0PbVfPKuaefUJHc7ew02QWVCs08od1CnZxjePg1HvdufOig3csJVXl
	yqnZsyghasvMsKvYLtdMM5tJISvdEuwVeIwEXC5uybaHrl27rRIw9VIVZ5XyOxBj1UtxxRSui19
	/6Bnu5P/dQzyokhZkUQB1OcSWfr89H4ONxFPS2QUkIwgFJ84zIfhtY2JoHkzWDVHuahSvr+J6K4
	FPhF8wO2j0Z+VIYBu9C3ulF7vM+r+gjP9OXmCM1FVlGYT+VT+ufuu/ju7POARlvp183nz+LuPGZ
	YaJG7prJIE5ODbBAUCU2f/YkinCmdtNBMzG1FpJ0xFWMPQ==
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr13562024eec.4.1798121159757;
        Thu, 24 Dec 2026 06:05:59 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm40435283c88.2.2026.12.24.06.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:05:59 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/2] nfc: llcp: free the SDRES TLV list if the SNL skb allocation fails
Date: Thu, 24 Dec 2026 21:05:50 +0700
Message-Id: <20261224140550.1456835-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224140550.1456835-1-congnt264@gmail.com>
References: <20261224140550.1456835-1-congnt264@gmail.com>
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

nfc_llcp_send_snl_sdres() consumes the TLV list it is given: it copies
each entry into the SNL PDU, unlinks it and frees it. The exception is
the nfc_llcp_allocate_snl() failure path, which returns the error with
the list untouched.

Its only caller, nfc_llcp_recv_snl(), ignores the return value and
passes an on-stack list, so every entry built while parsing the received
SNL PDU is leaked, together with its ->tlv buffer.

Free the list on that path as well, matching nfc_genl_llc_send_sdres().
nfc_llcp_send_snl_sdreq() is left alone: on success it moves its entries
to local->pending_sdreqs, so the list stays owned by its caller.

Fixes: e0ae7bac06cc ("NFC: llcp: Service Name Lookup SDRES aggregation")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/llcp_commands.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/nfc/llcp_commands.c b/net/nfc/llcp_commands.c
index 80a00938c869..972deef4515b 100644
--- a/net/nfc/llcp_commands.c
+++ b/net/nfc/llcp_commands.c
@@ -574,8 +574,10 @@ int nfc_llcp_send_snl_sdres(struct nfc_llcp_local *local,
 	struct sk_buff *skb;
 
 	skb = nfc_llcp_allocate_snl(local, tlvs_len);
-	if (IS_ERR(skb))
+	if (IS_ERR(skb)) {
+		nfc_llcp_free_sdp_tlv_list(tlv_list);
 		return PTR_ERR(skb);
+	}
 
 	hlist_for_each_entry_safe(sdp, n, tlv_list, node) {
 		skb_put_data(skb, sdp->tlv, sdp->tlv_len);
-- 
2.25.1

