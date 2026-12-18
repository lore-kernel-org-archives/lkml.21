Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608815;
	b=ZS0bGoEbmP8ppmR+FmsBJO+rgV64bm/NsQMTOlXfEnzaln67Ng3HyhHQ4nIatI4+JGrG
	 6UXFftRAeI/YZ8ixe9wbqMeqwNQJxA4DmIINHQ+skrwDvaWQZHawHHhvYeooVhqimaNHO
	 4rYFXCUixZ2eigCHD3u+EcxuiPmnO5EcUxg5pM4hQtX0n9rqYNgn5Xl8w/TYAPWZtZR/c
	 GSlb5EGvQnxc9bMqDuA1f6wut4ZsDc5DoNnbb0I4n5j0hIBSX5RktyB6cfgHucVmxSjs4
	 tGGUkFv7yhpTczwK9UaiexR363RN+sa16bBA8sdqPDz96/t7mEPHHU9hELx9vd4y5HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=bdm8RvKmxKqq1er3xcm4JkN+ycthnW7xGvcq7rNQA2Y=;
	b=ot0gMgA7PHRmGtNbQTk6itP1xoBLePmSZ8iCrLrrRm3lXATZ/7Ow8EWlDG1jrBpyEkHc
	 l9vQuG6N7436lq/wTfFJ0wT/N/wlxyK1GfwjYcJ7WZ24FgwZ7xlCEsbIYhmDxEPASjgNP
	 s+t3vvLN2p7dk0rRT/HH0B6FxwGA7WcJWtV2lRDHMpoEyiq6Z9aqzxYXtgFETW7snCmln
	 KRN8/NhMn4QF02i/ay9htBqKVHFPdahIoY1Y6SK3aSMdmSy/HDVgsXAN2n5hG7t3R8/nd
	 w2Hv6Z8MaHhoADBP6mtjEUj610Qac3Yhrr6Jfoc0oMKUg5EsUVOxAA/zXJSQazL6ayQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aPL9wQYX;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7853D606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7853D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aPL9wQYX
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2373397a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797608813; x=1798213613; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bdm8RvKmxKqq1er3xcm4JkN+ycthnW7xGvcq7rNQA2Y=;
        b=aPL9wQYXzHiXyS47SEug3DYL5bcRxggpTdDq6TqT1syGy4MhfPAII1haVxL0+4IXet
         i8i5/y8vlg7G+j3H3Vx7aQGJjXGq0ofmA7REW+D3N0QNjjN/bQC0uqBabBGEDZyYnwsI
         P1jm4LBb6Fa8SvVE0dg5P9Z4wZqzs0Q/xTkOdy9zSwag590h7JW/Iz6RHSGsaV/+awAC
         NKnj5jMUDXEFu2HYqYtXH4kPdcboHHQsHJqDs+eiwJFPqTgVjfhN4W8xrVwI3ZlIYpQk
         zDO/QhvXV32DYRbe5iyhPA+eEiu5mejIhe2rutkjaQ71kJiPvEoXvPkulYESqniC0yvr
         7gaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608813; x=1798213613;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bdm8RvKmxKqq1er3xcm4JkN+ycthnW7xGvcq7rNQA2Y=;
        b=Yne0jgDeyNk4RjNXzmgu7slQWgn5hV47Fqn2Lu/+RdCT3kN/Hog1MH/hWs9QVEKjCo
         n9cqthnikSZpA0uZDJU3WWbVBR5EK0PwvjVe3LzFb/eLLOetDX1SyIbAFvSL98O7JvQq
         OblnxzGrrXGCvZathS1Ifnifo+9HOCtSIi7jPizZxdiVTJcbulEvJPDCwJkiNPy65gKg
         N23K4RrJBTlCrQ9bLw5Y7nfLb3WNs2PjaK69pbK4nJgbOQBbzTsx2gavV2QWvMyudMqn
         Y38lyLK3MXE+7B74wBP5Sr8m4H0iRRUultJ9l+2TSLF5JKNhuvuGF9JPMgGzEKR3jHCq
         2DdA==
X-Forwarded-Encrypted: i=1; AL+hErFHTNNrPwFEqhU6TqjrdbTvO3CboXMdmXfwnFiNnFMvWcRBcZIby5FrXTanrgtDpiH+t3qwZK78/e+Ao/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnxsZJM06C6qQgS4Z/0vj2vjlwLoXfrst6mjPPohx73WZ2k8lz
	8sfNQUlnCGCSgit9PUzvEj4gib1lfMo9CzqA2JBKn/uGd8mHfg5H4Mhm/an1BMTH9jDw9tfsyXj
	CMHoYvBU=
X-Gm-Gg: AZFdTZdJxIV3LGMFIB/cZwinYFWQbRN7cWVCJjY/65eEkWua9IESQCP5tD9S0jFaGH0
	OucAwb28sxXYi/U6s8lm76EJdKCEht05shal7gwVDJus0i/jkwQNUiw2N6GL3TC3pfaACYS6SVC
	2x03PVAGxGQGm6KpSP15UO8BWzwA00Lf2RnMqAGuCBHetxCUCftMkhKx4wZjCMTX6PnYI17VZ2R
	I4We59F57negFmSEGDuo+LrmnwdoNeRYCYlewrLhYXW7lCHE71ZnVaYDbi8Lxip0b5s8YneHMeg
	t4SHRIFL8T3kDt+zI0tRx88226okTfn+NvMFCg8lfcr1keXRwgJhB52wrTs135mqZX8TOIqnURG
	XxYET53t8bCH8VNJBLjUMwokETQNAUDbfqPUK4TIAs/htyQMGQzrZoBNeIBkubGPVzQBmfT9MIf
	sdkZ9Wm0AksYwpI747gRt79p0EhagQfZRTs1jfU8WXgB440skNqypuktCbySxr+NQMag+G60LUt
	gppsOgWJYD3ytF1BE2GLMU9x6Inpw7vLbBpzUY2USTdDWLTMlpEICarMb0QFZNkL8jI0fuyEj5H
	JFmI+RFPnBRr1pSnzOEf0kSAFL0rJyIjzufDU+40f1FYSE5tddJnHfN9Vq25OlvH/2qrCtKf9Pd
	Eaf9o6PORm4up+sh9ycY5M3yzS0yW9bfvweNuNck=
X-Received: by 2002:a05:6402:c50a:20b0:6c2:a9a0:a69d with SMTP id 4fb4d7f45d1cf-6ccaf58f7e4mr1342657a12.19.1797608812822;
        Fri, 18 Dec 2026 07:46:52 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4a3a7e36sm1812766a12.8.2026.12.18.07.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:46:51 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 15:46:45 +0000
Subject: [PATCH] MAINTAINERS: add google-soc mailing list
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
X-B4-Tracking: v=1; b=H4sIAGRVJWsC/yXMQQqDMBBA0avIrDtgQivGq0gXaTLGETGSiSKId
 29sl2/x/wlCiUmgq05ItLNwXArUowI32iUQsi8GXetGadViiDHMhBIdziwZvTcva7Sxz3qAUq2
 JBj5+x/79t2yfiVy+N3BdX0+gZd5zAAAA
X-Change-ID: 20261218-google-soc-list-dd95a929a40f
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Brian Norris <briannorris@chromium.org>, 
 Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, google-soc@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

A dedicated mailing list for Google Tensor SoC development is now
available at google-soc@lists.linux.dev, archived at
https://lore.kernel.org/google-soc.

Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
alongside the existing lists.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 08f70fe7acaa..409e4e1b0fe7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
 M:	Peter Griffin <peter.griffin@linaro.org>
 R:	André Draszik <andre.draszik@linaro.org>
 R:	Tudor Ambarus <tudor.ambarus@linaro.org>
+L:	google-soc@lists.linux.dev
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-google-soc-list-dd95a929a40f

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

