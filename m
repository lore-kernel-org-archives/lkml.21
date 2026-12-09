Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835930;
	b=ynjhWEvU35BZG4KPX6Id1BwfNwE/27QKgml6y5BlaHIjGhiAIb60i6+XuOCmnO4Cyi/a
	 Bm1QZims20YlKhTAPh4cG38UurFJv1iuC8kTsiDS/XQrC6LipGQnhjtBcw/WXTw//XWDC
	 1cuy3MDBEiFNt/7MQQLupa3eaWOmv4b3pMwkM6t1UjFpo+mbF7SqareFHlMC0KzCVpzwj
	 9antwa11hH+Qrf0I9TVc+I77SyU3e9Uq8uHNmHqoaVbIhfYf/UrWFuNw21vFRFyKMXIdS
	 GrhTNXZUmosXauu0DHQ2meV3gw9AyQ/dCOhwGQ3BAj0VTyzZmp06JGnZICz/wNcLv8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DsMcFbk9cp+1R69JHH8dbRmd0okeug1fu9gQH77jccs=;
	b=ar/x75zZ2+YaNqIzC9zT5yNVh0/JesTo5hC0Ba9P8/iZqJAWVRtVVS0tDBZeQw4pGWQi
	 LjIaEIkLvAGWxuuhdr2f0AB/dp80So+jGVNA6X7/wsjYac24Suo7SyJCQwOeMLCq2tuNR
	 omCUBgBD9xQ5Dp66IpmC106ZjNUC9UUKDLw2B+7HgUdjL8gq9Tin6go96W03IYTovfH+J
	 3MycqQK23R/cEAmwNk3mYHjDxlEK8OuTaXavoaDoMRi+c70d+5501hS+bEEKyftZOlVAB
	 eFYvXcMmxhZQMrgHTY8+sYFDDhlbyYpopXc2Nr8mjjoU797dNfDP/4LlCootk5Dz8tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZVjE8Q0;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F094606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F094606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZVjE8Q0
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so10274645e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835929; x=1797440729; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DsMcFbk9cp+1R69JHH8dbRmd0okeug1fu9gQH77jccs=;
        b=CZVjE8Q0CSD0kbVoFPoC/RH5UoRzYnyhcXmvaSRUSQJ50Lm3wXgfyzlIxdhbjQVskZ
         qdAb/a2lFnCoHqSniCXvPTjo5q2DXeXWM4gF38Oz7vknPegsKnQOu+mRtBAw3x3KYGei
         0PB+xE2E1ZJ+vV2+vWbwItEo78P1qZ1is71w2u69XL4yL7chOzzgEbaXzUCbFSC6sehd
         /py/i21PWNbcSn325PoYJyVhHFNCCVORDCUVoE1zWJ44/qb/kxJvssO8jJTQ/CUIJgyt
         5gBR0ScCt5sTPbzrZUV9++tfc93PkSYPskRwl+l2HMF8tRV5Nml8egefqZH7RYxTMSSo
         cIHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835929; x=1797440729;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DsMcFbk9cp+1R69JHH8dbRmd0okeug1fu9gQH77jccs=;
        b=pElPwukODdakQdNhlU/LWiRLmyzUITtT6BQxq9cP4nFcybVnaj7PrU1pDs0IzgZG1/
         CAi7sdjd/zCRpjXwdOp4tMFdVII1c4qC0uCA7bMNgPzJrBOO8Vqj06JHbiyAb4e3sB7v
         0EVm+5ekTgsgLu4nX/mvlQ0Dq6I+Cv7ocfIMk0T3xdh0+JOG9ELcoVki20DUeurJgy9u
         wxfCLPOWjHwlhVCozO8jkKLzCTbbhiHhkYTkvX/3044daZy3/D9lPEyBctFS1wzFYa3z
         bWm1HkjcBtCPLEVI8a2D1HX3qoDbcIDU2LZbIH66Yw9RdS4kPjlbn+vZltlSB9UX/GM6
         MhRw==
X-Forwarded-Encrypted: i=1; AL+hErHs9GJZN4YLfpZ9zLnnbiwyfRxJssNe2+3QrBbQ77A60uLyIG98verQkUCsJ1bWi20NDse59LxVGp5Avss=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Mk0BYovYpHmCuuUXIPvTTssyhC+8VFltMdS575U9Ec5gxfmr6
	CxortydyebViIxJOM1KOJdXZ2QD0x5VwPF4aZKHcdx3Y9MKCAxO2XzQN
X-Gm-Gg: AZFdTZcjcZsdZN4cxr4hJ/j3a+W8f5VB66ypnTBsdVi0RjwliPuOqBfL4/mQOPqsvXX
	1yulp+3lwQvRKkcMALCGVZqfSPGt8qKQU1iIu9rSSyhU+GTv5SLeA1+Mmhbp1zP10LXoa2cqklm
	aGRNarJh+Ckzovy8FP+L8eFwaMugFVX1ED7VZOcQ3CnRmx4u+/SzNWOs8y5fm+Gkv2oJeQUVjxj
	q+sRywg3qVZHAltbx0wosrtikc22U7QvF9/JJRAnBBMqgoc5Su+R4GfGxGiCeC7gw1O1qHv+cQx
	ntNA3qZ8/bpCD8Id4JNeD/S72zneWT/NNvZWpT0f4iFt6gDCmJbXPO+eznh/nBe6DKqbdXJgxz6
	plP9QsZlipnLGhaX7+e66/aXAlBHWHqk1sPsL8HNIqcq1JKibaO2rOVFXiYdxC4MLGV8P0D1lVI
	xQrXuSl5RcQhSVRGqMgIb1ev1P23EK7wR/jT3VDvwqks/nBLERg2JABmAWb/l8xCrcMS0aSwRA4
	nXrmAeXhZeQ6G8YmR18H7qkAXNfddUC3Ta3ycRHNYUMu0+YuGDt37R5eftHcLI4ACqBT7cLnvlp
	XuggqCzzUftIz8SsJlm9ebqO9cmN/YKEBR2itBUrePKCXjfAGRZkA/G95z4wom5Oernwizc7M8o
	XzfYsgnhUdBtHKGwOvKuR7rgqH7UPZZOqUyRr0PHWvTH+lVCcOIo3wdz+158iBHiyR0JpyhiCJ+
	LOby+uqw==
X-Received: by 2002:a05:600c:1384:b0:4b1:2026:6b41 with SMTP id 5b1f17b1804b1-4bc0ed3a289mr69780405e9.30.1796835928839;
        Wed, 09 Dec 2026 09:05:28 -0800 (PST)
Received: from [127.0.1.1] ([2001:4bb8:139:e73d:a170:4d18:e357:1e45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e19604d2e6sm866513f8f.23.2026.12.09.09.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:05:28 -0800 (PST)
From: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Subject: [PATCH 0/2] Update email address in MAINTAINERS and one DT binding
Date: Wed, 09 Dec 2026 18:05:24 +0100
Message-Id: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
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
 vPSU3UzU4B8JSMDIzNDIwNL3dKClMSS1PjU3MTMHN1kE1MDS4tUAzPzpFQloJaCotS0zAqwcdG
 xtbUAd+StnV4AAAA=
X-Change-ID: 20261209-update_email-c45098e067be
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Javier Carrasco <javier.carrasco.cruz@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=705;
 i=javier.carrasco.cruz@gmail.com; s=default; h=from:subject:message-id;
 bh=d86q6Afqinw++cI3bhXkMOJuLMFRv8kb7/sLkP6EFiM=;
 b=owGbwMvMwCVm0N/85L2KVTvjabUkhmzJrrClwgEP5++NX9dYaiBmvdT3+O/SLLlruxbXVgfn9
 NrOUNjZUcrCIMbFICumyFJ/V+pB5LFzT7/5HF0IM4eVCWQIAxenAEykazXD/6IkFtvH4ltkWbIE
 urQZvL9u3ZDLHeQXdVbkZ0ixqv1HTob/tc+s9iyu+Hxj8epK1VnGUxcFbdMQ3rJsuuydr53eca9
 uswIA
X-Developer-Key: i=javier.carrasco.cruz@gmail.com; a=openpgp;
 fpr=7FDD1AE059C6CEE5F64CC5A1308F83E4EF243A87

The listed address does not exist anymore, but I still maintain
touch-overlay and the affected DT binding.

Signed-off-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
---
Javier Carrasco (2):
      ASoC: dt-bindings: xmos,xvf3500: update maintainer's email address
      MAINTAINERS: update my email address for touch-overlay

 Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml | 2 +-
 MAINTAINERS                                               | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261209-update_email-c45098e067be

Best regards,
-- 
Javier Carrasco <javier.carrasco.cruz@gmail.com>

