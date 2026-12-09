Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835288;
	b=TTR6He5OCF7RofzaeINDsw/wkmcKtslI5pVv2VxJ6rO3kklQlKNOpnVni9bcLd2SO81v
	 f7zXvteoluvLCXjzoYEuQVQug9mQ1q9O/xcEkw49OaGeo8lQCSbqNU2Dv+lFdBSgJ9xoI
	 vdkVo+mgOjHBLxZZ5MtguhrwN0qy3/RM31iDNHGZvoJPdjtCQpvN2hmlPkoeAsRv3q4H/
	 fEb17DLkzlIQ5iLmV3iZHKRZVqTUG/OBaAQh/b7di+ktFG9ETLIgiG/EQHCZX70pYmVgk
	 p+93hP8k+//UFXyq+fvxgDvvRHjNZHry49a67q62HM6Qp3SijvR5GWCX4pud9e7FIEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wZihU5E//lao2Nif8fYL5es7VUSu94hyebAZmRmmYkY=;
	b=NdFZJyzcOLOPXf+8+OY3/Rc4E3D1N5KWkYwaNhHC8b0ttbt/Mgqj93sge2rYE4sS9WWM
	 j8S6hbAIUsZU7SXhJSFqqFppu7HUlN1gKLwjMJTn7LJ4z1blXTjUVDXf1Rh6PfnKUzOm8
	 eOg0m0cABhikm9bEJeMDVDHhUz4f7YzL4NgcvnIEkK1yOg/Pnu2dHXRNJ2xuA/Wspu7ZM
	 VtO1OD+zY+ssxbFmQAe1vFLL32VmenEGt4qY83gDGwqLzpKH+ySAEbBEOfJIsrVN1OAH/
	 FzrTr4c8aQlaV+jE6V71BXIa2aNy1zz2lCWyRcrCMqcmJG/4XqzdTU9ovqgsfHtMmxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DMStGynb;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB64606A680
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB64606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DMStGynb
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a32576da88so676755f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796835286; x=1797440086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wZihU5E//lao2Nif8fYL5es7VUSu94hyebAZmRmmYkY=;
        b=DMStGynbUnPMBtm1PzHvoQKRPUpYL6iNNWv3vaZrNGqt+yyS/ZLJw55XCxxuToulqs
         ZoNF7QS1GPyrijfXqyaddbyd1OgFiLEWX9mcdM2L+VIWUi//RjBVtFKc7UibOUO10szC
         Grp7ZbFrnUi2ljAKNNngJm+mmZsy5pIdGVPCN3Tk2d7nN5wc3hPz1JGmWXD8Nc9eaIE8
         vaPvdb4JsKb5QE70dnmZgUgwbdTeltByc3XDuPX1tIz0HNOBqGO+dIihCgKJQvsr9M0W
         yB+G7p9eYVzuPxdIh7cda/Hev1O6FrmybVQGfIHO9If+mqt62dyPXTYlJUznnXkFCqdw
         dulA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835286; x=1797440086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wZihU5E//lao2Nif8fYL5es7VUSu94hyebAZmRmmYkY=;
        b=QaO1Twe52alny5NIvRGpf0pPtaUWPiv6nI/ZrnyAR1bvSM8NmKdiWqUFlowC7Bdv5V
         fiSgsujEgod7thrY1c9UAoz66+nlQtzB7KT/ykD82CkzjZtobeyvoEgUfhS9vT61mNeS
         W5DCk0wfvPG/0R1JU0QVtfEIi5JPr3Ua5VUc30sISC9V4kFnNC43Mmea9nazL8lD6yr7
         QLUJJPVjUJCeTVYW9ISCnn8LMC30J3bfBL1D9s6HvXc5ebJYdQGjOwvVFYEVkoVy5HhS
         ykLy8t3xhnlTqqiAZg4mkQ3W9S2vRSlY+tQk41zY+2Bg3gkCWpMjsYC0miSZluBdK62N
         HPDQ==
X-Forwarded-Encrypted: i=1; AL+hErHLytI8TyjAZrumVt/9WL7GvpmIqp5fTFE/3r9WeQgWqDdjU0lXkAQlMuQLkw+5C+/nZzuBn9oXXXpVixs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1hBqiJJAvzGnDYlKXlxEP4t9+MXlgSyEQRfGEV2UikUwtL3zs
	b+ppcnQipkCpNkrCFmH0BwNglcyu3cccTTsEdk3bfLBmEgW7VbFhfkU2P6a8CnhJXvw=
X-Gm-Gg: AZFdTZcsE+p813pqrF7cXnpK2VlqynTDt2TV1FLvICxUMOrap8D+Tx1nbeNDqxAmsEP
	tmpC4bsE04EJWrYd0iJQNHzU723G1nnykB7syaeRzkegpqVDa/nM9aAyuH9Yxd64rYWfCOTGqzB
	JZZc9KProl6NthmJM/N56mMlm3eXz3f5UY1QCV5IvQL0KmkR1tkk6v5XVASWnlBFlL9pKu6s5VX
	tCXs4UeudESpqBhN4/UTKagWC0cU0AEB+73b0frRNQAbebO0ZQN8REvxtLvc6HIY+fo+o8txbVl
	zsg4g/yIGXePYi+h+9aCnga5+KsRPgaiT2CxQeiYj5a0MVJP+4un05nrpvurXvycCdpGTpvgfSh
	aJZefb2AxTaxzCWBrKx6VTeViv+IV5Y7TRr3ecR8bvYg3JofGlDekOPP43RyC/Domfr42PPwDn/
	ZirlCnpsuda9xwCoGPhzHyuV2cgx69IM/0aZ+s8WU0vyVrDuNOJ6Zz/68LMVWU3J3sPO/i22fH/
	vwayF4Zch71oYtVciyVbV7i7ALgnLvrJA2IE3hE9WvokbD8PPHQnNd0GDckVDJGdOvua2t/rWMj
	JXn1id/8yAHgUQnS/7wjdyHqxoGQ4XhettmG6GfUJbXhvZo=
X-Received: by 2002:a5d:528b:0:b0:4dd:66fb:a17f with SMTP id ffacd0b85a97d-4e04793aebbmr5082017f8f.23.1796835285881;
        Wed, 09 Dec 2026 08:54:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73ffsm7326509f8f.7.2026.12.09.08.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:54:45 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] crypto: engine - finalize a request that do_one_request() failed
Date: Wed,  9 Dec 2026 17:54:46 +0100
Message-ID: <20261209165444.627291-5-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209165444.627291-4-jmhautbois@baylibre.com>
References: <20261209165444.627291-4-jmhautbois@baylibre.com>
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

Since commit 6a89f492f8e5 ("crypto: engine - support for parallel
requests based on retry mechanism"), a failed do_one_request() completes
the request with crypto_request_complete() instead of finalizing it. On
an engine without retry support, cur_req then keeps pointing at it and
nothing kicks the pump: the engine never starts another request. The
completion also runs with BH enabled, outside the softirq context that
callbacks expect.

Finalize it again, as the error path did before that commit, with BH
disabled, which crypto_finalize_request() asserts since
commit 4058cf08945c ("crypto: engine - check if BH is disabled during
completion"). On an engine with retry support, the pump goes on to the
next request anyway, so the work that crypto_finalize_request() queues
only adds one pass of the pump, the same one every request completed
by the driver adds.

Reproduced on an Amlogic S905X with amlogic-gxl failing every fifth
do_one_request(): without this, 10 of 20 requests never complete; with
it, all 20 do, 4 with -EIO.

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

