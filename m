Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045321;
	b=k8OgFjzot7BXCAMbEyVfhsCbbe7TfjxcWENMdjYY1U1gVfk1TADjvfqkUEwzXpn4CY9B
	 NOi4F0THSGxL4pMFUrw7yzN4BRj+sUq+alesOkEPhXSZJs3QuA31W8cmJm4I0DaQ70Nj/
	 OKa/XXD1lbYl3OGqBL0RGV73b+yU2W7pBF9aWWwbyEzA/FUrF2JEGnXsF+saa+8Ah+TtS
	 Y/wrxIT6OhX/6032ohsoWIRoBRFlpuTOiTQ7FBGWOaH4BJWUNXm9cSQjnojvHyso579AK
	 JrJkVkxKbTgrVD5CPAGysR6WByPs/jFnIVlB6xI7XlfAhsNGX16k9t14A+V+c6ZSYoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V1EBZAlbZdstKTK5DrZDtphBlG2s82YATsBtU4yjVy0=;
	b=3iQynKDI81Li5Nmf7jKs6GMI7qsTIn+5VeParIfYatBwCfif/Xx5ppVKl/hdswts2BJN
	 l4/JY+n+RX2uGw1RwurnWy6VTAyNfJMddcHBnMjYvAamhuYDPh0qLX2rRBf0R0z+snMuc
	 A05JiNMkStOeHitesfZmkftjq/owSfx5q7rUuCN1YLoLPNcbd/qZQS/kGTBNkJHI5cB7R
	 gicONCp8W9yBo/B5BOijpqwVROYbrPOty8TZr9x9arcW7p33FmdLGSRUylZhpnRRlIvRr
	 d8Nfx6qIFI1cPAtY7QsklhVD8tXRXcsJxrD2NMkhsNaSnJM6a1knvSIy0sfFKQBv/cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FURX7TJS;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BF4606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FURX7TJS
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1475395eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045320; x=1798650120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1EBZAlbZdstKTK5DrZDtphBlG2s82YATsBtU4yjVy0=;
        b=FURX7TJS3/778Hl3CFnpaGcd8JylSH9HXufaJKc6mpPS3rahuZV5A5+wyiZkBm0QcS
         XlYx9BW3TYNSvS3P43Y7wP77XnDTQhhj8QzUJxT765SI7xVrKu9MaPmDOfTap6zl/BN5
         luBO8bnt7Z66LA+t+QlibgQKfilKM2gBpz0ibd+UohpjlJbzYpOpC8Jwz4xHO7vebir1
         XgfzKciVdm/xPmRbsm5IWCo6kNHYwk3TFMjA9PMqGfnRYbQfaEfsm2KEM1R1FshggDNt
         ZhyuZDAWXE4dG2BC/Vf0npj0BAgGif56f9cMdHMe7kuX6dE4El4z80UG49lQlYvrW1wr
         xQNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045320; x=1798650120;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1EBZAlbZdstKTK5DrZDtphBlG2s82YATsBtU4yjVy0=;
        b=2CTNbXiRvfYis+1ftXPbXMwT6DRaVz5pfS0U4K00Wdn+dRTJlawudK1lQsp24mN47Q
         t+y5GgB1639IFg7aTBsZDc/2E8XdwOAasVfmyctlOkVJgRDQpLn4qNNl2jl3MM1Q4Szd
         +MnT+XGiV/VxIYV8cRsfZDmFjCHFVSvu7CKDLFi1jXqlkHOM+OoKSTRopMuo11/ToXBQ
         vfSxaVFZellBClPPm/iLEpiOd73em1g7ATcW2dE5zo7OcrwAtOQTAmaISGPvBJgRQl+I
         mlwqFqHmKkKOEBdNh2J6xYrzTixbofJSWZCxVtwpWWOEpYTHPuy0pKC8HdVl+s4m4FcP
         deOA==
X-Forwarded-Encrypted: i=1; AL+hErFcqXd/IeIMa9Mn6io8NTkaKC4N5/OITTMf1T2nc4pWbTqjuUMwcOFfqUTgsU+XR3FecRlOILmX9eQCozw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0YbJdkn0ke9k1rZeJDpbFIA7kLsv1CUrJJLvvy32CDzZhsX/8
	JiGRCCFAjo6mB2HBA+xCgayy7gVFA+vy5KJuB5ZQru4luGTeWA0cRqmW
X-Gm-Gg: AZFdTZf1sYC/QcajvsaNM+S7CMDKMiiHHrnBYqG85YIAhoUcUy7dWav8ONNikNz300q
	tJz5EoVJiM+6rTs+0JOaTMu1YusTYeRr718eSvAetqko9c4z/WEQWGVOcH2sURyd93iGpnoKPjR
	+iiQPC/GRBQuIX8n+ZOnHIGL6eJRG6aWqbY9dgw32B7MscvDbuxiuK3ynb/loI9ghh1hpime7JU
	GnboueheW/qD/24xRzaGGcCmfZ5ebJC7avUQUpv/c0GSVgqHbKDlMguWztdcg7cpjkARUs1gaoR
	JQqtPZxzRJVNoOhcGWw2uWfZsSsJN7mMnHRackBpQVz79CSOufRJVdVc/LsIUJs5oqUqlrZQJR4
	S/Js0jo96Trv3cpw416jsCFfQGJMF6ZXxrOs6y9gvB4eJQRXMSxD7Ilu6mnJiB2hYw6QKkFw+WA
	ZEBg79+bCTiZ56gATANYOsz1v443dvrJy0OnEIJkalMe9W4U4Rtx1wvHqeV38ji4R2cQhJ4MGB2
	KChZHtWA3lFTFhLZ8gWyJ0lhynX8JOU4FLpoyEeOMxF0Kgo8eewrTik1opjDB3zKwdx5+aDqwXZ
	8ZLlql/j9HC/HJBvQ5YFF1ulOIZo8tZHXH2QMwjSmScKrIHj8LMFCo5Mvsv/Ct91qyTHun+siha
	+LtZF/hNYS4gSzHw=
X-Received: by 2002:a05:7300:a947:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38b2785aaaamr9345448eec.5.1798045320101;
        Wed, 23 Dec 2026 09:02:00 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm41477480c88.9.2026.12.23.09.01.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:59 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] crypto: af_alg: reject partial skcipher requests without export state
Date: Thu, 24 Dec 2026 01:01:55 +0800
Message-ID: <20261223170155.75778-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

Partial skcipher recvmsg() requests use crypto_skcipher_export() to
save the tfm state for the next call and set CRYPTO_SKCIPHER_REQ_CONT
on import.  Algorithms such as xts(aes) using the generic lskcipher
path report statesize == 0 and use no-op export/import callbacks, so no
state is preserved while the request IV is advanced.  A subsequent
recvmsg() restarts with the wrong state and silently returns wrong data.

Return -EOPNOTSUPP for non-final requests when the algorithm has no
exportable state, before consuming any data.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 crypto/algif_skcipher.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/crypto/algif_skcipher.c b/crypto/algif_skcipher.c
index cece9cf..dcdf724 100644
--- a/crypto/algif_skcipher.c
+++ b/crypto/algif_skcipher.c
@@ -86,6 +86,9 @@ static int algif_skcipher_export(struct sock *sk, struct skcipher_request *req)
 	tfm = pask->private;
 
 	statesize = crypto_skcipher_statesize(tfm);
+	if (!statesize)
+		return -EOPNOTSUPP;
+
 	ctx->state = sock_kmalloc(sk, statesize, GFP_ATOMIC);
 	if (!ctx->state)
 		return -ENOMEM;
@@ -149,6 +152,12 @@ static int _skcipher_recvmsg(struct socket *sock, struct msghdr *msg,
 		cflags |= CRYPTO_SKCIPHER_REQ_NOTFINAL;
 	}
 
+	if ((cflags & CRYPTO_SKCIPHER_REQ_NOTFINAL) &&
+	    !crypto_skcipher_statesize(tfm)) {
+		err = -EOPNOTSUPP;
+		goto free;
+	}
+
 	/*
 	 * Create a per request TX SGL for this request which tracks the
 	 * SG entries from the global TX SGL.
-- 
2.50.1 (Apple Git-155)

