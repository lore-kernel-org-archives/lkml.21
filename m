Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206268;
	b=vskmNMrUDT3bwZATdb/yt+4guR4wcUevX6UlJ8Y451mhP95eMOUFOmjndn/1T1PGaIPH
	 LAXpVKuiQt8XuozEBGKwZSMuWIoXw2SqSrnRgOT0ls3m3UPau5jAetqgcRa6Q49+TWoQG
	 WKllgktOhY5cXCrXmDnldKy8MHooLo115R09LPKxWE6Jlhj7cy9tTR+8IHf9jzseJzXhc
	 gzG8/wrzuhz2sLncIxK/eRD6sh21+p1OKbUO0+iH4UFyn1wkkVyhCvR0IJ2Xao0tqGIDY
	 JwFQbDbCDuObrmggVeqb/IfQppT+kvXYBFWz0PsYKHFuOkmu/TrIs+HMazwyMoP5MyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hqMSGuBj26UwscbivlLAHNnjUeduQB43CmsZb4rhibM=;
	b=TcogvsMJWRl836wWFDXWwKxSQZO2MuwcBZaDsyHAxCBfMbf3DrZ2vvageY5WjOugGV+q
	 yd798nqaE/k0mOCBiSimXiylch1ZoOD7p+/zOtqBM9Tdf7f3z4vmtGoX+Qgglt3nZJLHj
	 uqD5Qtyus3RcWEdrsrZIxEv7OnY5QF51Rn36ESdklhZnXScNq4wuZyB2oCFOD8IM0owUA
	 Ug2tnpiRJJ374GiVY7omz12uqoq75hC6RvMha0NlK0mzVxoDcUiTdTUNFol+Z987ZEih/
	 0A6H+OYbNcJumO3sgtJQpOVSfXWKKpihgc6PKJNmCsLx5JsmaMtIII+U75RMeADdGpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIER5CrT;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BF660A3832
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32BF660A3832
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIER5CrT
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so65202625e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206266; x=1796811066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hqMSGuBj26UwscbivlLAHNnjUeduQB43CmsZb4rhibM=;
        b=QIER5CrTLcTK7AoOjN9BJdXt9u22/x1ATtijTIYm8OC4iZZlRVn1oEPROjrUvVLF6+
         wfDmbTdkoV1FqUck485E4tD8wv/eA+T+PKMN6ZiRfKoFR46PLEmWvyWMpO3ezdENtFXF
         brYi5grLxC/o30NMkPE0Oas3vmBCa12QGoOjJzi3UR7fLf/Xr+v+q/Ix/ia+zriDoVEP
         ekRUTxHjbWEyOqo/T4ofnYNFTJhaovQd7xScX9cijTwdtxtk/0Aay6sGdjKbAAhYtdtz
         S3DMgClPhrTJUeqOufCmArZS5Ludd6PlQ1ATHzqvZgrWX65ByHB43EwfBChOzje5Ofk7
         wVew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206266; x=1796811066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hqMSGuBj26UwscbivlLAHNnjUeduQB43CmsZb4rhibM=;
        b=KmqvdvvdyrnUSSJI4q2E4kKhEzSifZSUUjU9H7DjJLWLveedUzvfALHphFFGQcYSNZ
         x8MB85BnnBFqwAtRWUgD/t/MAzmaWLJLYc2fHwHybzT7xVufD1KTgcbPzS0tR/XznamW
         NcIz+orFmc41jcJ+kcyLIAw4vXLAcOQU+b09H4ARg/VWPfnHXtkdvmCTtVVyt2e5gfiW
         RDD9eMw032EqsrhGjxo0jLpitrkDaY12SHd/JW+MGlPRD6KNs1Yp6+Zj7AsifiH0DA3h
         m5NBJCEZ8EoeQoqXd8cTtIp8HJUmT4QtvX4gVR+Terles3Sp/RM/9+BJzTWV6bjqHv0b
         5o1g==
X-Forwarded-Encrypted: i=1; AL+hErGoYpvmnQezAeybSaNNTzBxk69us7lBCFKZ/lrH0zvkvqn+FFxsMQAHJ9ZNzvr0F60gWN+8DOz+nyNJ/jw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mdLCubX/Zyq7A4GWtfwWqnmgJhub/W6xrynA5t6pOlahsLSmY
	I3uFQzEpu4AD03skcDpcceENL4e4Ma7CB2DnPmnf3laRQFXF8oSlxP85
X-Gm-Gg: AZFdTZeMIDITmNrQaYSOmhzRhFKYOKmqkqBX/v7Y8CfcwF92y9IjzC2nlo9qnpb6nmy
	Q5BvIIgkfj+58Xn24/sG9SJZSLJ9YPInpNW0T9WGutrfqj9nmmoKE4tRosDx82Fi6RdDK41lpxB
	UfH4u7Ldc//scs8OfT5tAppCz8GgUSQBd3xnj2sIV+1m8GcRT6aRIQpKTpkB4SSNElY4nQcVY6t
	WlGCDIZRkka89QGHmRXRDAadrK7txaAbecwlFCgWtXGmz9NrXoqunoEjh5Jfulkpk8Imtj1K12M
	EnuT8zhoEnPFGnsQDFBW33fv9mgA7/TdBGsDW+JVUdlzxUyUtaoJ0MsPf83JQ+8YFRtCNQ1IsiI
	A23HOs9GmubxBUwekBlQFXo51YZuQ2x77/vZBSVNM8z0fHszLyiPew3P502ujs2cFB/A2qVwNdQ
	KPb3BMZHMY+AtaylL+pxzzIxONyzT+vZwdozGS6UnNS12nyQ8D/sCeE1zFvdoVLvUvnEDMUobZ9
	BM0YD+YDEav8hMmGcm+qA4pvWW65bWOhV1djtCNKDdlhL92tRRVvGxl0tH7GrFosfkMdLSECwKx
	Ktc0w3Px/AkJCzPd7R4xtxZL+NOLJzqmURg3wSc9HdP0AD8Gxy1agEO2GdrpQ3B0zlYX
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr760722505e9.24.1796206266387;
        Wed, 02 Dec 2026 02:11:06 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:05 -0800 (PST)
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
Subject: [PATCH v15 33/35] crypto: amlogic: initialize flow completion before requesting IRQ
Date: Wed,  2 Dec 2026 11:10:34 +0100
Message-ID: <20261202101036.116145-13-jnieto.alaber@gmail.com>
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

meson_allocate_chanlist() installs the per-flow interrupt handler with
devm_request_irq() before init_completion() runs on that flow.  A pending
interrupt reaching meson_irq_handler() in that window calls complete() on
a zero-initialized completion whose wait-list pointers are still NULL,
leading to a NULL pointer dereference.

Initialize the completion before enabling the interrupt.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index a464a8b76211..18c1edad9475 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -125,6 +125,8 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 			goto error_engine;
 		}
 
+		init_completion(&mc->chanlist[i].complete);
+
 		err = devm_request_irq(mc->dev, mc->chanlist[i].irq,
 				       meson_irq_handler, 0, "aml-crypto", mc);
 		if (err < 0) {
@@ -133,8 +135,6 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 			goto error_engine;
 		}
 
-		init_completion(&mc->chanlist[i].complete);
-
 		mc->chanlist[i].engine = crypto_engine_alloc_init(mc->dev, true);
 		if (!mc->chanlist[i].engine) {
 			dev_err(mc->dev, "Cannot allocate engine\n");
-- 
2.47.3

