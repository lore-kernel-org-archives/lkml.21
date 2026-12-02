Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206264;
	b=3z3JvhCTT2IIIdrhbC6YGrZnLTjv2f025nQ8FFsjH3+jmTj+MV90Cxo31v+YJoiD2p3I
	 izWAnOz8D2TpEMsIxRqSFfkXbP3CpuxMbVcHySJSzSXkgtDFUDqmnQCUdROkkJ4jrF9bx
	 jPY6yEU/QX3ggSCnbzYCesosVd/a1wTIRv712Fc3aAoFP8dIV1UmvOupOy+8mYcbyJlbN
	 1imgUkgeT3kjCpw+8dmVav0QEvnEXm0QT96EN3OQRvttNUuz+PvQvXA6T280WxGWFV0YM
	 ye21A3iBwpVizlH44GplSsP4I/aYDDOl36CxkWRmcL4ymR1FJ4Xae20G7PklWW3xcLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8mNQsxGkniVmVWT5MIeySYxaKfmo9T0IkQ2SZa3JGp8=;
	b=LPVB52/2gT0Qp6GHjeTi3HO1WaMSvotYs07S1uteZTYuK6YzGO5Vb4oybItFsRz6Ai9k
	 KuiJHJHZHu1lcs/+I0OEX4lBtGdyds2Y1pXsF0a7GYq6UgwVzzmvlblm/Ly2ymEdsFTG6
	 DB8//ONvW25osQC1kj1IIJOW2ldKY+9cmeDikqyujd7Xd62TPeCqAkf2fdYQdQ4i2pKbe
	 mZNhRdCokR6+iPqYkGbMIqzTfubfD/ajxIDNH2EEPjlpR+GnT1C5UhcL25FSy83Lzed6U
	 2/1FSes3tUWPY1f72NA9900bq/m2t9zcVk+spSh7+nf7njdgWohTMCwETLTrCi3PsQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpbd3QTu;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D7C60A3814
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48D7C60A3814
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpbd3QTu
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so122600215e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206263; x=1796811063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mNQsxGkniVmVWT5MIeySYxaKfmo9T0IkQ2SZa3JGp8=;
        b=Rpbd3QTuJBr9Zeofq6wyMZ4PE9KDslQHqgNX/cKRSGjV3gvKouTaKjyspzl/T3jwSX
         3OXJ6SfCyrQXXMTNcdS1SETGHZXZqjfO6b/ULcLAh6cFzKQKXoDfy825YIKGzI7PZbM6
         f8T0qXrfhF76DtVOFLjXLpYPw9QeMpJMJmMlE9lFNrXNNYiDd5PS6ne+feu/ExVdWFbw
         zRl2FRw7GyWyomJahLwd7VBwKQ95fkoqLP0YbRPOwqteF767qskWIEIZHEZJHWPgR9o4
         ZoZuztH80P/bgsE349NDftwsRoodwp1VvwPALAzscVQa6Q+WhzPgoG4RvUyvojOxh9YY
         r1DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206263; x=1796811063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8mNQsxGkniVmVWT5MIeySYxaKfmo9T0IkQ2SZa3JGp8=;
        b=0LwXR+wt6aV5lNsFfhxHCTZFfHst6lFakhN8ozsen4OhHEoPNv3ZT+gXh+2YjwazZb
         /DB6p2spCxM0yLTXI2YiNFUuujh6jUxseOLQzVGbVPw/Y8QJr4AipBUugdOj8I50dlT5
         QGN56XDTIkUqg6VUQTzzXHpALE077KPRstwgAVlyXHGjVcfEPje+86E8cL7tCzmrf9mE
         hX+yLGiUIhXyrpLjjXGpTfAL4IfvH33jtr3iy+7hjFzKPTB3myBf9dcDitqH5Bp2l4vb
         tkP7JWZ1chgyn32Zic13RmESbrFRXA0T+QhS0o44173M4qt7V0wYtgRjsLgdUL0UX19t
         +Kyg==
X-Forwarded-Encrypted: i=1; AL+hErHwRjGnJu8QOjyb3vxtRlK8pRAAxhjglHFp1WSsGdBdTrFaKZ52LRWr79kU1duQdq13j6j8nex0TrahM6Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9swVIf0Pe36RhDXigCcqIZimCpAiaczDwjXjXxbLL4rDyqms8Z
	Kv+vVi/Dlm1DLVR9yJqAdbRmYIb4sXLrd3rRaHxhQ/wLEWTrMFQjSIzY
X-Gm-Gg: AZFdTZeDqbNDjVAdMwd0TJPOnHHOrDiCuE//XA+lw5awwmzNrsbur0Cma9Cjqi1ExYr
	YFGGTw87zXbAAEN4r3FKUY1ctvRmbisQZYmGRsi5RXX69WGNTeQoS7Zm09LugnSW7D0H8gCpLVa
	PXlPuzQzCCUvgS5+/z5N/+JO3hER+HQxsBGjc53hrPy/4t3PnhM/EyyhSPvwAgF7GmoUQw03rau
	DhObKS/bw3krMb6vgCffC3Se/QS05NyCbY/YCF18aogcDuxVs9+UEtWPciYlPxTnbhad/tBiHp2
	PQcd2qH+XVQ5Hu0txMtO6rl8GRmNGd39lEzPINLEsFn7+roan0IyAUOWku5ux5IKC0QTiYhyYVB
	oLcC37hzbYjEvANEWYU4JkjSchCsuNY5/76WOtZeZT1QmfbJ3iUyTjPRi7oX3p9Zyl0X92Jd9tf
	uLTq518+Mr1YjGqzKonLEaOgnMzyykjwkRj+f3h7FWIVM+6efBKf6GxVKDptD1sZ7KnE3q9s+ER
	SmYnCX+3LrlPeWfjz4gqHms7I8Xk5S91wUbB1jWfj8zIv8yPGNVBRZ9V1jwesHCMXZ1bf/qej12
	MzPTPcXiE0O0u2kcRp71NgFE0C7YO48uYIa7/eAJf0aL0w==
X-Received: by 2002:a05:600c:a15:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bb88938a62mr798636615e9.28.1796206262628;
        Wed, 02 Dec 2026 02:11:02 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:01 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 31/35] crypto: amlogic: clear algorithm pointers on unregister
Date: Wed,  2 Dec 2026 11:10:32 +0100
Message-ID: <20261202101036.116145-11-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

meson_unregister_algs() left algs[i].mc set after unregistering.  As the
algorithm templates are static, a later (re-)probe that fails partway
through meson_register_algs() could unregister entries that were never
registered, hitting a WARN_ON() in crypto_unregister_alg().  Clear
algs[i].mc once the algorithm is unregistered.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index d11319425d5f..a464a8b76211 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -212,6 +212,7 @@ void meson_unregister_algs(struct meson_dev *mc, struct meson_alg_template *algs
 			crypto_engine_unregister_ahash(&algs[i].alg.ahash);
 			break;
 		}
+		algs[i].mc = NULL;
 	}
 }
 
-- 
2.47.3

