Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843939;
	b=ZqdhbeIN7kS9N7CMhtOvpK5gyPgDoVjpysi0uRkOko0gzfontUDGQ/hNexvsnEH55cem
	 SI7BRUEYbhYLxraYep6gvnQQaYPB+YIw9ZXDQvKtlLhVpnRcN617f1nATdYaOOSj/RbLy
	 4soqrHwHf7UbPCSaetXLETSkeioh/CCQxt2liFL4dC9Y9yM4w1U/aQgxT6rf72lu7PXTs
	 MJnjF0WvAGrAJR2C0I0bbENv6YbRWX1ya8eVBtaku3G0fUV2sK7OBJ4ikP3j/OQK7spID
	 Jj2suXXN1wU5tXq8c1po4X1+5XkGKoM47suAcaQUQmrKQLxPdLfL8zfktIa8VYquTIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7E8e6gCr4OMx9XWopO24lntNl30QQR6Npu4a2I4fPSg=;
	b=XPP+ZJBgm+PzRbzeITSISf9xvkQo9d698rt/r/L0V+bRf03YXnJcBEuN1/hSSOcdF6/A
	 jNbJDoWKCjyRPBGRVf6BFKmi/9IG6Vk4xNvTXZwu1S0MYs5LXdsp8vLgSmmWl4Oi5iaMw
	 Ta7341XBYYSH0JlKQhx0ypujcZquGu4NYOC5SCox6WkC0mV9BhJcRln9+M3PhBJZ7yDyP
	 1O4flKtBMqqQ8g9XSDCSdt8ey/YUvDqSC0h3EqdJdebDqXOmVSvWiv4PufMEyGY+bTITF
	 XPq6ITvRZ3y7Q20R+D9Bs25t9Ijp2nLqa8biJaq2h4B8jgenZ9vVyW9M6Z94+rihEGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTEK01Iy;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45ADE606A6B7
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45ADE606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTEK01Iy
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b049886bb1so7769611fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843937; x=1797448737; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7E8e6gCr4OMx9XWopO24lntNl30QQR6Npu4a2I4fPSg=;
        b=wTEK01IySOtN2D1yd2fqAKzIevJpPgVbGA/oZtmKE9S6F/NNI9NoM3RjiXj/Lr8zMI
         Uj5mVapAHZSzVBG1/YIWDKW79ACzsOiaB0cJoDpYvr0zDjmhy1Za45y3or/VRkndisc8
         AnA/mvfOi0BS+iHrhPQsAcl2ZTPEIFe3c8IjOuVPtf3Iw50K3+t3d9n3PhnpZZsw90hR
         S+MnlZDMViCE9DVXDcVNa6Wwlz6vB6/3joamMjREZjjgLDf6mNtVFRS5JoavHNNOgstV
         NXBg6Y+T6Y/46EgLnpnDECjrqGNTh4DKu5EkKY8NH/MFlK0pM2JeQ189GesBU/rE4F1V
         vLEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843937; x=1797448737;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7E8e6gCr4OMx9XWopO24lntNl30QQR6Npu4a2I4fPSg=;
        b=WIjURYmDlhVpyqrb/U8H3iZBz9e600p54XfiRWE5CB1uCZUVRfn3J/yvy90uxFZeM3
         quhZ+8o3q/PseCxEgnj32GqsidZSzcjOlDF+EiQUo8w7776KU0rbp9s7jWh+vq3UaxZy
         v6+AwEJLcvSNLqPtldVyl/TUrFdWkOxHh7n2V7U/qSsRraOHZ8tSVD6EfMv7zyCB+HxS
         GuyaUiIGIPLjEX+VVjpzsiwHzdV6nx/zv7+OlBJDFuRwhuuZmwJpy35CwK3XL4s23E4D
         kTwC+UGa8vExCyf93vSitXnFrXXm7YXkeYis4wG9Fc8VhPTCM/lqRsTgR4wbqAOz6Hxx
         jVKg==
X-Forwarded-Encrypted: i=1; AL+hErF3wxU2gi0XeCozkv16pZXtwbsnfEzoUjGRUjwouMQoSUuwrDFkcEk/FNHUpBrFYU39lInNZe2Yp9w0FsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2TIjfcjED4N21f1b6iLYE6yvjQQPgveGU2vQDv2wINMSnt/lI
	dZIiZrHnRiYAhMUtz3iqQ2lFjkqoEkVco0E51mdap1XnSif28Q4i5T+2
X-Gm-Gg: AZFdTZfeDFBz4r2DXa4mbGq9EBDZKCSf3MA5LNJ7xm00eMGI/Yol+TBgll2egRyEmbG
	pBnp2FqpioMiXWZeXjaZ9nyh0Tx9ljJFOgtnBF4nnq1rouDIkuZ8DOMrzHWAasGRe8BD31mSgqa
	7W6m2arnrHgeumnCTnWNi3F7nGS1/4zRrcWL5IKuXt6rc4TNnBckU0GePffx04eio5bDdNK3nG8
	zsS3sH43fYIC5pv6tXk5RqVBHrvrGWB23qrHCk68COq4ab5+AgDeJDwIbQ83ALmt5bCpm7XNsMM
	9hHqtTrM3aoiGgP5tbJSy3ZaZ7vw62y3Ahh3WuxjJFoEmV35l9NZNfPzmwM/cmteRDrdqAxrhiW
	oxu8CAhCcyZ3Mo9SGfdYmTWNdSSCfQKq2tbt2JjUJ1/7zhZg9t97l71wJoxrFUoylqPo0LWMMS/
	R3fdjQNdKpUcRQ7TmraXoFkub5ZSqEdV4LW7jGzs4utcpNrfqWNmntuT45+b4KybJQcrtNq/Elk
	ZvnAYoUTgNym0IM7dfxncmPwYDNe9PcGqUc2b6gZgen2+a0Axs567VM8ip1rw9PeL32qU6k1Uc7
	mMpEtnLRlemy7u1tt2gNZ9J4vtvKHHbdv1WH+uYmhbtbgT1hKAq0ea6G
X-Received: by 2002:a05:6512:6ca:b0:5bf:f5a3:9a1d with SMTP id 2adb3069b0e04-5c3b4a208b3mr942417e87.7.1796843937401;
        Wed, 09 Dec 2026 11:18:57 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583a0a5sm6765541fa.12.2026.12.09.11.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:57 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v3 0/3] hwrng: Add Cortina Systems CS7542 TRNG support
Message-ID: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The CS7542 A1 has an Elliptic random number generator that returns four
words per request. This series describes the block in DT and registers a
polling driver with the hwrng core.

Since v2 the driver acknowledges DONE only after observing it. If a
blocking read times out, the next caller can complete the outstanding
request. A read that already copied a block returns that byte count. The
binding is unchanged and carries Rob Herring's Reviewed-by.

A register model exercised blocking and nonblocking reads, a completion
arriving immediately after the final poll, and a partial read. The
driver compiled for ARM in the Linux and OpenWrt 6.18.66 environments.
The timing tests used a model of status and write-one-to-clear behavior.
Codex assisted with the review, fix and tests.

Based on Linux v7.4-rc4. The series applies independently of the CS75xx
platform and clock patches.

Previous revision: https://lore.kernel.org/all/20261124-b4-cs7542-trng-v2-0-0192937b44be@gmail.com/

---
Fil Dunsky (3):
      dt-bindings: rng: Add Cortina Systems CS7542 TRNG
      hwrng: Add Cortina Systems CS7542 TRNG driver
      MAINTAINERS: Add Cortina Systems CS7542 TRNG support

 .../bindings/rng/cortina,cs7542-trng.yaml          |  43 +++++
 MAINTAINERS                                        |   7 +
 drivers/char/hw_random/Kconfig                     |  11 ++
 drivers/char/hw_random/Makefile                    |   1 +
 drivers/char/hw_random/cs75xx-trng.c               | 188 +++++++++++++++++++++
 5 files changed, 250 insertions(+)

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261123-b4-cs7542-trng-1a1b9f1cd392
