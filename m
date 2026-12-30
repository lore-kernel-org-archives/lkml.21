Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635057;
	b=qU3DZ4NK9e3RNaoY2+BbGwOUY6aHgZAPwEc8Ep5btEks6jjNfyNM86vCk6R9zg0NdQ4Y
	 zMPUsVytDSofDwmWy9vrWtK/ha3wYRUjXTiR/8mTM6YsjhMlsfmGZ7Oxxwv9/OhEPVx7k
	 9lzA/5h8tfOQ9osvwkwYbhrbRx/iDUvtL4Cyy9mG/JJH5/2b6aKnI9eCP6zgeBweQTxZB
	 kqvWobFF2y9/oZgG2T4a5Z0Rg90GNHqNeW0yXqBHA0eI6WuZJiQgafEuXi/KIBSgwhiGr
	 wi5mRhhc7GgKyCd6Gt2MdzoDAntrhlbfcYVBw0MSGfss2vRUdPcWjtRqZ6rkt5yHmeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=n8L0fqevLXRUVQ4wrk++bIhXzlIRWv9HUDhJmRWrOAI=;
	b=icIcunUL0lzU4pivnCDaB8FHxQ1/mgKnbq1E2qdoXbjGR3Oi0FZBRWpszRVREHf70dQi
	 8JCblH9vTATPWb09lx+6nNIleiwO1tMK4iaDfof0lAGQ4Y8kI3IqhH9qD06HDlqICW2e9
	 j5zkJ/ViwNBbMVNCBtreMYQMGQi3Yn0XKH6mdk2dFCebKOGdhN6YL7j0vN+w3gh/F4HFp
	 rPcEUKmueCpIQokJ4Yy5648zDs4ihCJpY/lUgNWA8BqgwyjUSN5oYioZNtAZzxuHvjYyr
	 gfnJC9XAZa8ZJq87dEKL/Q12Nc2pD3d3GfnKv/64jrXtjhdnpUEEhG7r6Cyi8K3nowg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GphRW8hb;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC457606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC457606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GphRW8hb
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so57651105e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798635055; x=1799239855; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n8L0fqevLXRUVQ4wrk++bIhXzlIRWv9HUDhJmRWrOAI=;
        b=GphRW8hbm8Ncy9LE4lpwIpBtp+JMzJH6R5R4vAF2U395ygFyRXXjswsPlx9zdS5L4d
         iNjF7y4mxB0g5WStb+wajlTgco9wrKCLxZPz10cUBJUyb0U8YzpTTfYPf6ds8Bs8ZZgN
         s0GeNg91TkChoc1Gz/rr04nqrDkIWjkN9hDBRrB1gv+bMDJ+mX34cE1vhcoBwI8vIbac
         1FRL5kz6jY77qZQfNRcZhSWqc1/yyCyYUkTI3k9QnF05SCpx/jCv8Z1Jk0/1vMfnY2d1
         V/U744vQ0nNDvTVj5YhhkhrynqRPVHdHXELWIJOL6WafJNlwLzsY54SukDYQ8K2tbzhh
         jyMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635055; x=1799239855;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8L0fqevLXRUVQ4wrk++bIhXzlIRWv9HUDhJmRWrOAI=;
        b=eUvnARoedp2XPyLr+HS83Svya2h9QXYcuA6fO5PGoweYxZO4ovl/n0VA5FDLuuP32P
         yR36CPY0Mzb+49/D7IRiiIjXR4EgwukSZlQ7Kcj+GtQilG+3XhQAc8wJzWKYw4I2QacG
         fVJs5KNzeNl2xHWxI43DiFsUnAozJsGtgK22jwlhhaP3IaQE1GeMGe3TulyLjZM3uL/a
         fysY1m90yC7A1N918pLoIP+MOMVVeb4Eebyj4n8VOdyv2yEtycdokIOZUyG8lg5qpjnl
         /x5DXSo3ukXc6leypBGSAicxBaaSOMZcU9m6WA7dwOwy2NUD8tV4gp+it6DwlQp36KhK
         z/fA==
X-Forwarded-Encrypted: i=1; AL+hErGoKHqSWJBZT/sAiEd9HBwqWShgyOWHwF9Ip1NXVP/d5OvjLSAuOCvpoi+0Y6Dryt77UkTjAMD/UCyePNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKg1h9QtZKzQqrP0n6hKvPYxBy7pIgUVj+UsnlcTpys+DcI9IP
	FVRs+YYgdVljOyrmzTcd7OyLN9jh6YHErfHR3Y4jMuX0JBGj5K1YaCtN59gnl+seQnx4Jh9rMsD
	h6mFo/kQ=
X-Gm-Gg: AZFdTZeWKdd17SPkwys44OBz+Qc/7ePfPaQm81uugHTiTTfDCb3sNvFUpLh6F+6pWVd
	pML2yKhoZ3evi98CCRSmkHaJycc7EXi2CnekiS7L988fRZNhSKL7CYIUxd9J6QoDY11VswZGa7R
	Z3aBlVbpT4vzX8rPr+DEZE1jzqOJDA8WhYu6pWuNbDs7BkaQjEK5NOmBc/1hT5X7daYSre+RWPI
	sKr4jF3NI5xOUTZr2fTn3UJvVVUi6Ls7yLHIOrvi16GdCf3w2BNdIIKyk9Fbbnb55fa9kO9Z+Yj
	8k2/gQVPGJr0qNbJWE2iA/B2PKkSEbj7HCN5BqiBGnsPcCjPxlN52dhe38vQ8dAbnyQbtuBLHZR
	zBw2p13ISesEDnejaI4TPIzH/SOfo6J1po5Wc6TwxtzIk+8Ex3N+ecoB/YWeYi2XrEG7pEQYvlf
	g/savD/HnBzZRrxf7x3wOG6V2Fs0n23IANiA+izQKEgLBeSijSab9JzjvOCxI0wFFEwnVfyEzZE
	I/eDldQgZcNKo8k3K3KdOgGcuYI6KY5qjK8kgjM2zhxYjn8E27s0UhzdTBE/9cNy2WSpyqg3Bqg
	USx0ntV2uaN5cYLGpe2pActo9s+kkzyuFLMaq+ai
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr400709095e9.15.1798635055002;
        Wed, 30 Dec 2026 04:50:55 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm735177665e9.11.2026.12.30.04.50.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:50:54 -0800 (PST)
Date: Wed, 30 Dec 2026 15:50:51 +0300
From: Dan Carpenter <dan@pereq.eu>
To: David Howells <dhowells@redhat.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	"Christian A. Ehrhardt" <lk@c--e.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>,
	linux-kernel@vger.kernel.org, Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH] iov_iter: kunit: check for allocation failure before using
 the xarray
Message-ID: <azT-K40L2sPA8LvA@stanley.mountain>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The xa_init() is called before the check for whether the allocation
failed, so it would dereference a NULL pointer.  Check for failure
first.

Fixes: 2d71340ff1d4 ("iov_iter: Kunit tests for copying to/from an iterator")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 lib/tests/kunit_iov_iter.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/tests/kunit_iov_iter.c b/lib/tests/kunit_iov_iter.c
index 82531b454ab4a..60a0e4bdc6751 100644
--- a/lib/tests/kunit_iov_iter.c
+++ b/lib/tests/kunit_iov_iter.c
@@ -589,8 +589,8 @@ static struct xarray *iov_kunit_create_xarray(struct kunit *test)
 	struct xarray *xarray;
 
 	xarray = kzalloc_obj(struct xarray);
-	xa_init(xarray);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, xarray);
+	xa_init(xarray);
 	kunit_add_action_or_reset(test, iov_kunit_destroy_xarray, xarray);
 	return xarray;
 }
-- 
2.55.0

