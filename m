Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420898;
	b=AuJfcA//f8H/aMJ3vNzCuWSerDPJNDIVRdLdiyY11wAz8CVvdqnQsDa50YFs9O0kcM6+
	 RW3iRcD/Sf+tlEKjS2Lvn8u1FMpYz6VSRzpMWxsfYPCFE6eZBZFIzM1EEwzNL79LLYwRB
	 NTLk/9hPw7jLVp38N3gnK0z25MOv5ZOWggYMSAn8+sEuvu6glG3DmkA+i/fmwZA4SO4VO
	 rHgOTtK3c+LqfajSQNWvecFNu41zxqNYb1i/1xcwATr8WL3D+JoXFMPImYwPMNJJRBl3g
	 8MlwEwNbltkAtscV9EjLKLtKD6ywAFcKrwdEj5lidqSXnQl7cKhq6nWVT12Dd9Ek18A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CKtc8mLNg2GmOK9eooar+sHTpLbqspDiwsKM/tUVR40=;
	b=bdye1dqxlyqc/PsnJN/wNW9CDAogSMahipgjD2eflSl443hVtXui0WXKjNN+nQLbMrY+
	 EpyFtGnl8OGIfm3fXD2X6FLoDhCcdLZahAgMf22mMyCTnJgbGJZFCfMUnXPDchgAR1txg
	 AWhgVwijIkSMjuf+FwKVUIngB8jLuPh9Dz71oQmudHcez0Zj5Yc7vJPhMCry8ylfwQyc0
	 Woz1zMgk8a+iyLDIF+KmIpzSxIGAlh46fCr9eGlDKpFYO0cLWem8oipD9HBU5xDGLufKn
	 jiQCn3L9d0REcyN+NgtNPmYoDWItfZ6fd5fojNkeAe3y7Jl1Xg2o9d8XpaNdSAwWKTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPX8jR35;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2040C606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2040C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPX8jR35
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f4f5bf835dso13764695ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420897; x=1798025697; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CKtc8mLNg2GmOK9eooar+sHTpLbqspDiwsKM/tUVR40=;
        b=DPX8jR35RFpo6JiK6u2maa/7Ay6vqj5Zot9p+QqOgvHwF9QPOmlgIzBF+Q2TccDMM5
         Qcfph4JSTfXAAx1zKKk03VtVAzTsh8cGNrt4CYULMfHsj/ojYmraIJ9njDuBVI9dcVrm
         zRzb5m/bh/WC34AqPNhPRO3orIxekFmIZCRBAIYoKWC1PlbZBi2EOAMVM23zyt0B3syA
         XMN6dnCNcM01GDKLdBSeV8xm0s7PBAxKduPNGxd8yGIn3Jf+vqns/jg0wN44M+fEqXzQ
         r7NrGiPxSpFkwFUDS2gGxPdwv1QEI2/3OHraLbvbc+q7mw9eOVuFUNjR5nHzehUkSEwT
         PpSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420897; x=1798025697;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CKtc8mLNg2GmOK9eooar+sHTpLbqspDiwsKM/tUVR40=;
        b=wNtLad+5C2t0LT/FqjI+JVacOzVmMxsvuyaDivZMjN/TYHKwviLCF48T/jiX457paN
         jNsP8sVieDNJGfut+xHMsVNfo156zcJcOI3k+55jkDVBRLk1JgXT1KKxdqvQw7R2Acw1
         hbl3lkafTLrtQ0nth5FZ5nn/OPy3wKXndFLolw9dXv8zchsY0G+bMAg/Da8e4W4FTYHH
         UxBWzrjUhSRHoO6pd9ignvXS3Rz1Es4w498ET5Vy1wYuIdCkEBh1BGcuqTWKtxEgqNXW
         v5y0rxAUaCLkCwKi5EnAjFV5YCPsLi7B2ntH0eRfHpvOavDTQ6i+vh7fHAmjFbPMLdOg
         BIzA==
X-Forwarded-Encrypted: i=1; AL+hErFQveJSGpf52HOVSx6hE9Ec13jTMbHBp6h4/MzNVJTdShOcqprWCdQE51zkQS8i0caaTFHYkANaZEo88gs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoC3TsQZTAx+csEyk6BowBPPFMh0n1dEY6odjYFrEyvdv1Vi2o
	nGMTish1379OH+4kahCnToK1mxhtkPxnBkYFDzpE12MQUqWjHwKMSGLF
X-Gm-Gg: AZFdTZeZXRGxpBxthHE6KUi0lvt2C4K1KNtQxq8bqUUFj8it5EZft4QFwCYC+jrkKxo
	l0LFInMVLcXyaIjfkCiSMkbMNFlJevOLtsV3GHLSvWoGNf1pDrsooAFnfUgwj1mChR5mNBBUoC5
	5/DVvvyO6euDce1j+P07GWf25oOxu0TpEmZbZsKpE6gu+QY4px69QlCLTYlujJ+dRye8HWaoqy1
	F8E3bJ22bQX8OY6PY+QB5HkFgVZLsj00+uYkFyzzNSDpkztQ4U/FQIPaYezLLV7Snq+n03uODtc
	MqzGg03H5Ts1S4zSB2rcbyF3D6k8lvozCBW9D+vpHMQmFXWbwitPF6as+SuTj1nQ7f4QUrJcplA
	LfQyhejaAUqO/oXdPwZX0IH4Zet/cnztb58+z2pHWQXhIg2iopTpLQQXOjaGywegC4o78UkNQ83
	eTZBnLB+M73BTjWWug34g3G5OIBeDDz247mrk0u6h9tjYB8ZsTqXU/BrjehgsHlA+HfsL1Hdr73
	N3tQpqf74l228W3tzACgEPSIdWPYINhGS/fbYQJ5UGHb2d/1e29V23SPzBWeCZQCinnlSHA9V5Y
	MqSanrD2qdGTqsXdMSoXt/ukW+px2KK8LwSM04NLGvhroY7aK5Oixqw=
X-Received: by 2002:a17:903:1b6b:b0:2f0:25ea:8fb7 with SMTP id d9443c01a7336-2f51f1b1a89mr18571335ad.3.1797420897357;
        Wed, 16 Dec 2026 03:34:57 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:34:56 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Subject: [PATCH 0/4] crypto: sun8i-ce - add hmac(sha1) and hmac(sha256)
 support on H6/H616
Date: Wed, 16 Dec 2026 18:34:24 +0700
Message-Id: <20261216-hmac-v1-0-c8228105579b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3YzcxGRdS2PzlOQ0wzRjsyRjJaDSgqLUtMwKsDHRsbW1APkBF9x
 WAAAA
X-Change-ID: 20261216-hmac-937dcf1f36b3
To: Corentin Labbe <clabbe.montjoie@gmail.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=2212;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=/2eJ33zQB1P1FanpFo+eKQsijbCBW3oM0ZvES0BKpyI=;
 b=8X+o6BlGzSeRn4Gba1vhNURaKOg8SQlEosmQ8WvMjZpdcVFfWPrVhjkaicvoZ61y8ZdB72JLa
 Y9PKnRt3gT6CwrBmjw38fa8JnwWIFpQT4udZ5WKljyve/1+xzy8DhKd
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=

This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.

The Allwinner H6/H616 user manual only notes that t_ctr holds the "HMAC
K1 address" without documenting the full descriptor layout or padding
requirements. The exact descriptor layout was determined empirically
on al Allwinner H618 board.

The Allwinner H6/H616 CE evaluates HMAC using the following hardware
pipeline:

        SHA(key || SHA(data))

where:
  - key is the block sized key, hashed with SHA if longer than block size
    or padded with zero if shorter. The hardware does the outer 0x5C XOR
    internally, so the block sized key is passed directly via t_ctr.
  - data = ipad || msg, where ipad is the block sized key XOR with 0x36.

With hardware padding enabled, the trailing SG is no longer reserved for
padding, allowing ipad to be placed in sg[0] and the data in sg[1] to
sg[7].

Patch 1 enable hardware padding for hash, it is the prerequisite for HMAC.
Patch 2 keep the document sync.
Patch 3 and patch 4 enable hamc(sha1) and hmac(sha256) resectively.

Tested on Allwinner H618 board using CONFIG_CRYPTO_SELFTESTS_FULL and
CONFIG_CRYPTO_SELFTESTS.

H6 and H616/H618 variants share the same driver path, but this series
was tested on H618 harware so far.
Testing and Tested-by tags from anyone with Allwinner H6 board would be
appreciated.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
Woradorn Laodhanadhaworn (4):
      crypto: sun8i-ce - enable hardware hash padding on H6/H616
      crypto: sun8i-ce - fix comments for struct ce_variant
      crypto: sun8i-ce - enable hmac(sha1) on H6/H616
      crypto: sun8i-ce - enable hmac(sha256) on H6/H616

 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c |  92 +++++++++-
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 199 ++++++++++++++++++----
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h      |  51 +++++-
 3 files changed, 298 insertions(+), 44 deletions(-)
---
base-commit: 4ea3d6cc1be2fcc91a3531626bec0a4d01dc85f2
change-id: 20261216-hmac-937dcf1f36b3

Best regards,
-- 
Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>

