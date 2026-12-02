Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214050;
	b=VBiHpVw5jcpKmrhGN+rQlv+F8LIcmGbEJjV+lc6XgC+ZOczFgjZXbTf61eArvdchT9Eg
	 vLFcOaWATsVLMCvWS0hjsirM+c07sKWmYtePn9QX4ExDG3tMoZlC+vz48AyI4WVbayKBU
	 j5ci7aB6KbnoViFtgUS6beNnu+/Or9gMVwZnCpVB+6YDEYLqWhKYxL2uKKkIPgkyxTcxc
	 YWuT0tfLfu/ntGXVVT8Bsw4mn46FmnWHCks3xktUmtgjfoL6dzDy/akeqvPPpSkwqWWcu
	 p0EXg19KZD1XgnKb20dt1CXCSHKzz+yBMKInBuyZh/pUIlLcqLzGftyjz6ZsiKwmOpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AGJzuvF8kpA1IBM4iGEglUtBht41h5e1UQ+q9m82BY8=;
	b=GsuX7uO7xHVpOk6MWTpn2h1a6ilQgVkebf96R/h6IBl7kVc1x952GQaclfibMmVHMP18
	 igwfztcmcj9mbzXE3ejLYc8z8tuu/Efz1ZoPlsVSJzOCS/Jg+w3+eAPR++NY0DqRtnZk0
	 ynyWQNKf7MrluPH/1tYJLN/SikH6cbMJ3sNzwjcZAsqLcH8/U38aE4nXhJOWHREc7xIh9
	 YN8zCDAVxmAJ/vyO9Wnp4nIxPzVFqMrFQSb8HbJ2cMK2gDqhLKaFM+coXpcsFoDyLt5Vu
	 W9VQRqumcJi0GUPKSTRh/kMbXBE6NtfGaL2p5/3bVDNKavtKrcjz5oGrSYkQValAvdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="YD/85teM";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50A0606A338
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C50A0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=YD/85teM
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so76949125e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796214048; x=1796818848; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AGJzuvF8kpA1IBM4iGEglUtBht41h5e1UQ+q9m82BY8=;
        b=YD/85teMJcY7rh5a5tIgrcIbuOA04z2s/uWiaxDJslYhKCGeHJBqUzDSz18HzVn5rG
         f+mZrB2jIPBSELSrA1qgtrrmd+zc7N37uocIwWZfPgVVxUdvJoxEsrhzOyRm9Ya1FrdV
         QS2uFV4eiyxV2Xm6KeX6bWmI2Oe3ozgNc3zRbq4YPQMIZPIOGDVkLNFTTOXNeFnTG0a2
         ldEW7Oz8YbnmIcUlGFVjaEvIBU9Pew2PbN2vhAZr5+FuKMN5Yd3M/2LNDkkknc/+oTH2
         sWbMbPF0aO76iqrYaiXrAb64//ToFlZAMrwZH9aSiw5hf9aP9PF1IW0IMgIIwPEMcvAX
         31TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214048; x=1796818848;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AGJzuvF8kpA1IBM4iGEglUtBht41h5e1UQ+q9m82BY8=;
        b=ImdjG6KWAQFGpHPRA5dhBiKC123HoctWxSjx2tD1hiYNG319t11CbfkKvllVlDKsRx
         bQyWxTAtiyGrQT0MAd/RL9au1PKtEJetDtteFTq8hGEE78f5gaLYtpWv9WH4g+mnO3nv
         T2dE++Pp/ZINvDdAPGJUQz156auq86XD4VJbBbG4QsSXA/OztLyjJjuCWZCx4WIaAVcn
         P6wz3UP9LXlH+VEw1Iw+PhMIs5wcxtYfeeBxpSK7ZgsbR6CafeagGj6B6crkA9/nBrjY
         9nGTziPdlfkFiNwmjCNIONav4PK5/itLCsyKP9ZK8rOIWP2uYms0YfrZHJPbzVQX0E0c
         fQww==
X-Forwarded-Encrypted: i=1; AL+hErEeXczClCPHzO7guO7qu8Pk/cFVtwKg9+compYx2tjvV0o9aovxDhC9vIvtbowK0Dv2nrwZD4gDlymwi8w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ovbWrk3wexTEg/NAX8HKwhaWiCORHcqt1tI2nWALd5RHvga2B
	4UOoJ64QGvPOmpj5Nf8B4XOUeTuJGiFMF4v3P82924MF0Zs8PDeK6c6fdneO6AtvlPU=
X-Gm-Gg: AZFdTZdE6ox8bd3zhI5Nz35Me0BGY83qCSsOTaNTVaqLHhOh4UM6vmhUMV/h2xthWVX
	7rApf+4MLwG+unveKwDHAV82ZVihvgzM42ISMGAXU7SnVCgbXnUhHkQA9sGHrA/XUdUx0DAtsxY
	blRszHiVBACFs1eEu9V5ifDE4uT0SiqdtIZ+K3WHT2KH8Kg3Ca+RzTF4Go+70OGdYPCVFnRngjc
	YNmxncN5cdNCdSHL04l2q5SYvkYdmub+udz6RCQ1bqpPmXRZ+yGW414E3LLlWpEcTv+yUxQVQ4T
	tId9axZLhcxavAAHv2huJbLBh0pGU7ixNoLU/pQ8PRb7kafFscX6/E0fcopGRJXYKCeOqYSXD00
	MJ6KSSj2uZm80PUhf2nwDZHuF5XGo0dlMI+LGNQry0EbfW0Ay2M6GQGc7NSmqn+dzbhz9jNNMUJ
	eT3ntxjjb0buUb467gxFPeNOKi+JueGXuR9f4zQcsr4yqU9TcZr9iLFZW9gRSjZR9PlO/1p5L/H
	7/2n/3X6yNf/EqIBS2RWncyqShFuW4cE99kAlXoPk9ZkZ1hSIAWn+nw7jZomHpBfHd1RWw0sCUA
	WUh7BZv7Rgt1lmIzsjs=
X-Received: by 2002:a05:600c:1389:b0:4bb:7347:d5c0 with SMTP id 5b1f17b1804b1-4bb88826937mr746867865e9.9.1796214048001;
        Wed, 02 Dec 2026 04:20:48 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm53029376f8f.54.2026.12.02.04.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:20:47 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 15:20:30 +0300
Subject: [PATCH 3/3] lib/digsig: Reject garbage bytes after the signature
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-digsig_send-v1-3-2797f094dac3@pereq.eu>
References: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
In-Reply-To: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 Nicolai Stange <nicstange@gmail.com>, Mimi Zohar <zohar@us.ibm.com>, 
 Dmitry Kasatkin <dmitry.kasatkin@intel.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-kernel@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

The digsig_verify_rsa() function accepts signatures with garbage after
the end.  Reject signatures that aren't the correct length.

evmctl writes the header, the bit count and the RSA output and
nothing else, so no one is affected by this in real life.  It's just a
correctness issue.

Fixes: 051dbb918c7f ("crypto: digital signature verification support")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 lib/digsig.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/digsig.c b/lib/digsig.c
index 4940ce755750..18683e774bbd 100644
--- a/lib/digsig.c
+++ b/lib/digsig.c
@@ -135,6 +135,11 @@ static int digsig_verify_rsa(struct key *key,
 		goto err;
 	}
 
+	if (nret != siglen) {
+		err = -EINVAL;
+		goto err;
+	}
+
 	if (mpi_cmp(in, pkey[0]) >= 0) {
 		err = -EINVAL;
 		goto err;

-- 
2.53.0

