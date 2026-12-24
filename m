Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109120;
	b=X/N9f8259ZquHk86QMNZ6h+vfKFcSGjF2loNTSU13skP7pa6DiyNmSRqfkObpnsseaO9
	 Ax/7WRXPyIt23Px6uVt1HY1L1CzndxN1OLn35QCn8EnlMVbtXwnWq9BUQVVl58B7LlAYG
	 L9J0mpqeNm4nRy9A8i6hVaEBFPUIJZKvQcV9lM5R36ejrIEwvle5MPnJ4T7yN22kv5F6U
	 Q2clI+OP26bx7Gbcr6ymSa1Z1DO5dEm6Tw7iS1jm2NgFGhTkTC/Bh58yHojEvcKfzIjpG
	 NbD/ExVNinqNhu8a65EOAPJHaMdeRoDl3NwbgFlKXiFM/1I5Pni9fVvHCxXwN+ZcmTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UIysCdthm0/b3Rbnl2SWsWYmXyiSv0C9w1/a/22desw=;
	b=KaxzfTuEBhzVWak6ZCeZvflT7lNC93XE7fGw9h3caLZTibo8PCLZvBZ2abBMSa5kZOxh
	 f3xS/vnTi7f4CoNzjFFtdeBMxsSepcCoYGOs/jfisMzCmQQbxUaPTXygvDAY8HPLr6+3X
	 y+OV5knPyI0IraGeD+ZzAYUD3HMeEqoiQ5dvKA4Jqv3VPyuARhkSNN78IMlD33iNuCTal
	 ns8dRTVeGmANjjUVdceN/AODX5Q/jKNtZqfGn5qtSfiyaDnuz6hsGSzsq0Z+QkNcwnv31
	 TA28VE4TUPXLY+OmpytpATVdfu3NLbTyYGOCQP/jWlKhPbGnzyoKGtBc7ru0wBE7/ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NozEkh78;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 193D9606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 193D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NozEkh78
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5300432eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109119; x=1798713919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UIysCdthm0/b3Rbnl2SWsWYmXyiSv0C9w1/a/22desw=;
        b=NozEkh78nZU6mVN+iq+udlVtMuybKHetHKDWwmX2++BAFbApLgSu1hwgzTbqGghVfD
         dcSjayNX1y0Q61IZByGe9LlgceG13fxsI/dPocaBGsAv1kY/qokbvD1SM9FXM4ZqCkyc
         Pf6ctbo7np6nR/lvk3qxA40nG46g+d7uZsRKzI7/ssK4gNMYpxAW75G0a/7FI0WYbDWL
         Hiwv/cn7NulfdTGr3fIq6XutrMg6kYWUtVvOCnIZe+KoYzhemUG4t7+XytkPAY78oXwe
         JsKPmJSj2IUA2bUO1VutlBWQpUnSGbyX5zZUmbvBkNtAEzwvBj099iRoOvhgmLB20HG4
         VW2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109119; x=1798713919;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UIysCdthm0/b3Rbnl2SWsWYmXyiSv0C9w1/a/22desw=;
        b=lXOskF5XU7MOXU9SSsRE/sjdpoaOhO0MRlZGgNK9oRZ+wOilG33ASw9dmvptIDAfaB
         /zAak50isRK7q0+ZwoeoCb2Wv4pwrD/M3kvUzPwRVUgvMh++qEgNUG86TrKNIyHqd4za
         aX5BrjG01etYNE8H1gBbTPOSnIW6IEtqO8I0S7FnFgHrOJR1m49+CFo7rBTEPp3/MubO
         sF8FxIanQQuP91H4FlJroPnpmT3+Z0Iw8uh2wRP/FtubJeL7fD5CdHhJv6P5wXzABRcu
         vG7/faoqwGge31NU28RtzBGjmXVLDgQxYTjYzqCxnjX6mO3Vbm4gIvBF9evJQRpMSS8m
         RqMQ==
X-Forwarded-Encrypted: i=1; AL+hErE0Lj6fCJP0rtzjsymV7sIeuuAht/TZI2t8GS+yeR/mAqgC2AcFoMK6EsynjYjGpw4NnTu500SAHcB2DE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJBNC5qTzyQDvxFdOr1R/bfKrlZaUlkhhiALqjg2Yi+74VOsoR
	Zx51tjxH6zzNT66IfICEN3SGpv/VxBb0WS5U2OupVKxNSour3qRq7xA=
X-Gm-Gg: AZFdTZc0U3KOWSZOtVIrpDt3yIuBfQpBH7omIv4yXPoXtzv9xpZaQCq5EXFaGd1qgnu
	JbPq3RZlAKTGO9+X4K2+WkXczoUak1IxmOrGWQV2uZDUPTVCq88jgFkiuJl2EhPEf8ar+FaePy2
	qLdPaAj2a7dfHfBVQNTTRezmGM2aNq9N1800UleZHmEktN2TBXV2nn4BWbyOserxfigaFD2JuaV
	4m/jHaHK0F3gvV53viFsitKlQfg1OF+400BzL16P7Y5XmPnyqcU/Mid91x9UlvmOaqXs6fxsIUS
	W+QK8r6FOqUwOY2eUyElPkKQ+KpPFibLG868kREzDnZ+PirRTClXxZK4giC5ZP5Yh3F+TKMWB7q
	q7afWM3Qg+XQGAnKLyicscm1joqtINLAfTObFrUeiSNHRpQIwdt5bvJ10hI8mxmL0h8lcO3pMDt
	/dvHEwi5+164O7HV16e5XAN24raA0WCot11j45iR+qTGxAf0lZ5s7iW2mrVY+ZZXl41Sx0J5e7s
	pWa7fIplJwx3gbVwoXyiRWJG5sbbQIWDBqrdDWzNPclna1/qU7w4EePvJlwr0OODQNRZnuJGPGS
	+NMMYfzlodq+E4NINGHUsaZ7Nqi+2D0gowMoh6wW5hPBpWUnEr3tD7ZoFOipZabUg6/Xu6qRxcg
	+aNtoMCUoS6Tt
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38b278aff55mr11257980eec.12.1798109119044;
        Thu, 24 Dec 2026 02:45:19 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm13241397eec.28.2026.12.24.02.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:45:18 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: David Ahern <dsahern@kernel.org>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] net: vrf: make the IPv4 header writable before rewriting the source
Date: Thu, 24 Dec 2026 19:45:14 +0900
Message-ID: <20261224104514.868586-1-malhyuk97@gmail.com>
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

vrf_process_v4_outbound() sets ip4h->saddr when the packet has no source
address. The skb here can be a clone (for example a tc mirred egress
redirect into the vrf device), so its head is shared and writing
ip4h->saddr corrupts the data another reference still points at. Cow the
head first, as ipvlan did in commit a45dbf182137 ("ipvlan: make outbound
skb headers writable").

Reproduced on v6.12.123 (plain and KASAN) by redirecting a cloned frame
into a vrf device behind a delaying qdisc. Reachable without privilege on
kernels with unprivileged user namespaces, admin only otherwise. I only
observed a crash.
Fixes: 193125dbd8eb ("net: Introduce VRF device driver")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 drivers/net/vrf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/vrf.c b/drivers/net/vrf.c
index 79d433f49f803..dcad1b921dfaf 100644
--- a/drivers/net/vrf.c
+++ b/drivers/net/vrf.c
@@ -499,6 +499,9 @@ static netdev_tx_t vrf_process_v4_outbound(struct sk_buff *skb,
 	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)))
 		goto err;
 
+	if (skb_cow_head(skb, 0))
+		goto err;
+
 	ip4h = ip_hdr(skb);
 
 	memset(&fl4, 0, sizeof(fl4));
-- 
2.43.0

