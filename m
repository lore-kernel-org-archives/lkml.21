Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533746;
	b=r6i8CuebizfO8SryNjrisn6wrBW+3czn9XjK6rkuKzG8dB5w7rwBqiOuehNGRXPx5fAM
	 PTRPIRGVcczNg4sMWPhtIXQsJgOjMXkcW2yJevQwaqT+JavdEDRpT5TsoWqnRKawHSgCN
	 5Xuah/G8g1NUZ4Qqc7wT0CiYkagkqSk4q1vd8Dr8rVoS+QiFQo8CUzVc+CzAdKahGH7AP
	 qBwscQtWpzcSlVIutqI/dH/CDVECwXveKaN/o5a+wC9gGG/HuqD5Qt90le6cOpwQiSZEW
	 /pjILRNrE9OUBh7+EruFfgvPfY1AbY3nH2ovcAuqVMkps/brj68E95LG/eF812LCVyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uhFBUWrXClhjD3F+IHR/R3SSU4migT1L6Uj0ErKjv0A=;
	b=ObFyZc+u5ncxsNHQXkRkl1pKYCRY7XmR97qm44l3hAEkMcm7KnBzo65l/Ahqp40cJNBS
	 O/S0GYoQbBQRD88hzIPGRDWFncOlEkTNTtqV6cdHOWtDCICvGsSE5zKr8tTK49a9FPTUX
	 tjTMJZ5hXVs2VIhbfY8SyKQqg59tCAFpI3Ct4+XwJ548riJYNpvqO9Fv3/LW7cPacp7ou
	 BNSzDXFdVhwPx8uh6K6qeAcbQUxq03ELAjIBaalsAgoYCwduNqvjTv6cj5XdD+2OULFRB
	 xptmxzVBfy0ZUGYLhxWYEpnTLsQjzurqrNCeg1AE1z0OLvQpSXYqbp+uwOXouMqopLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aUJE42YF;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BBE606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51BBE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aUJE42YF
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso4414230f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798533745; x=1799138545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uhFBUWrXClhjD3F+IHR/R3SSU4migT1L6Uj0ErKjv0A=;
        b=aUJE42YFg4EFS8Kx2Ulwg408q/UIb81k7njF8nUTn4SJnDtWkY723IM+ZkEZ2gpLw9
         ZlkqbRuMX3k9FpKFR7pRycK1j9JtklrK/Vz+dN22rPiMlI738fmaAOX+eoEdM37CpEkz
         N+qldkGZr0JLkJFnP6cZqo6Wzirjvzwb8ulWRD1HBaEMDdYcqWwK3Je93OPQcFRjvsRh
         yduEiOfmJCUGe2pl4vlhedRwEgFjv9STIlI0EC3Nr0uvmiAX8oHhy3LlsuzsWdfmTT+B
         JQ2SrNeGxGgE+cyu03Nat2V51bED12CJIJKpADUwNgM0zI/19I3bErAaBjBFH2LCtV5s
         wdqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533745; x=1799138545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uhFBUWrXClhjD3F+IHR/R3SSU4migT1L6Uj0ErKjv0A=;
        b=jeWKQywjkdjgiHi9o7MxwNHkUK/PWFGOaXgfpe/ETriuR34RFSt2NsXAvVamD1sKbH
         cQECj/vJRnB40uERRxQWIXVecD5Z2ZQRd7GWc53UU9dgM61qjgV8kxa/aa8InqbABcnq
         YQwCnE4b/Tw30tJXHVZxl28bq4fAF/Ckj9l4zi+ejt1NFhDJYoOcc9kkcCryh1opn4hg
         LfVtUgc3gw245Qx3XMV4AtHbDOJhZ/+ba3HvRkQdp2Q3CAzVFIUEmfziR6bIgEdEFuru
         5vteKIHsBnatDx1DBf1yH38rJ5zzh8/anvJA5TM3UdcXAC39dcXbr7gyzhJP6ihURHDX
         aJHw==
X-Forwarded-Encrypted: i=1; AL+hErG4KqNheHbUBjrZZHI/sY9Rykk6yhEqfezHUzM4V2iuiwhhjDmSUmFS5LDXH+tMOGLLXm6GpDtOGieYGKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHvFqFzNH3iFYWvbBCxcP/JehcDP13wBhIyCnKol+IzAzLzhWr
	4KHRCO4raisfxdTd576bIxmD1CDvgtuqJotCmsPwkpx6f1dz+I1vIq/6Ug1uI79R280=
X-Gm-Gg: AZFdTZfRhzyLx3NFxxuv/B685pPpNBMd5ZjXaU3C5UETITtK2157+DSJHwuEBe8USk+
	+IMvU5Bdt8mchcZ1xBS0yaCAZYODMSEW5335KryL31rDql21IntndSd+OUuDq+JjUzL8wjI4hLW
	78O1fZzkylFzqWqaV2eFW08e86HmJVr4pm21njJMhrUwDTOrX929gHvLIg+5uievoHfwF5CxQg0
	9ANTfkbmAuyTnxIp3Jrtvo5CCnAMjgUpmhJZ48I02QTnlGIXMKA1o+5SNMNAKHm/ApAwZaljnlQ
	zDVExzaZTvuMm8GSRJ9Ypx98zai9riopCByu8pwdbFYi3C8ZO7uconMg10pkKSbS1lKgCNqTO9c
	cI5Yp4NhSHbGTU+MBvEj459tfcKXgS5tk2V9OIK1UWleO5jbsuxSEljcOh9r+bIh9w+ELOzHkPS
	ZS+my4Xbz+TVEUWgEWbjJfjezHgOkMMRy820zX1Sj9JWki+JVGjA4RMcD5AkOsf3nAn28sD9M8n
	Tv3PU/cr1yEysVZk8Pkr9L6sTLTjeuySUroU0+W2Nu2ylnXbly7tM9PhRi58ND+IbxNKpdc7qU0
	OnX0LC4EokAMV8q3WbtFgxWKjUcNerGxLTo39g7XyNwr5FOSmMA2EKMZTwVZYZ49h/RI
X-Received: by 2002:a05:6000:41d1:b0:4eb:b895:f01c with SMTP id ffacd0b85a97d-4f00e1d7096mr34238839f8f.53.1798533744853;
        Tue, 29 Dec 2026 00:42:24 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm39350605f8f.36.2026.12.29.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:42:24 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] crypto: engine - finalize a request that do_one_request() failed
Date: Tue, 29 Dec 2026 09:42:25 +0100
Message-ID: <20261229084222.252318-7-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229084222.252318-5-jmhautbois@baylibre.com>
References: <20261229084222.252318-5-jmhautbois@baylibre.com>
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

When do_one_request() fails, the request is completed but not finalized.
Without retry support, cur_req still points at it and the engine never
starts another request.

Finalize it, with BH disabled as crypto_finalize_request() expects.

With amlogic-gxl failing one request in five, 10 of 20 requests never
completed. They all do with this patch.

Fixes: 6a89f492f8e5 ("crypto: engine - support for parallel requests based on retry mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 crypto/crypto_engine.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/crypto/crypto_engine.c b/crypto/crypto_engine.c
index 3d07dd5de4fa..c644e20ef04c 100644
--- a/crypto/crypto_engine.c
+++ b/crypto/crypto_engine.c
@@ -152,7 +152,9 @@ static void crypto_pump_requests(struct crypto_engine *engine,
 	goto retry;
 
 req_err_1:
-	crypto_request_complete(async_req, ret);
+	local_bh_disable();
+	crypto_finalize_request(engine, async_req, ret);
+	local_bh_enable();
 
 retry:
 	if (backlog)
-- 
2.47.3

