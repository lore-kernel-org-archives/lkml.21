Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056247;
	b=0ZAnBCyzbzFcVq/dG9UtRFD/ElkFAQT4n57n8+VbX+AB6SBbdGr4OHqkzorcvmfBXc4Z
	 Juw41ftxvEQU7oBiTzxXl0MZXZqNsmbHmG1RqxMbrMjbr+6aS6ZHulcKMDXFAhDo7KHqH
	 Ji0auaFV7uGBK6+uyrs8nQFfLMx4RpmNMAxrlrJ+KL7euy43n6TRJSf3WXqx9ImrgyCr3
	 KoGBAcnxNhHPvTM4fr+HG5H3XHqvsmAsbyGsYsYBLOsX0fktjryy05ctCqI05yaM4h/3a
	 D9UOrgg9IhObIfoY61pz7Tz9bECCaOULM0TUn1C5RnRfpJNC7Oigy6gFSVE2R2MNqpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pDNpfs5Q54IdLyjA8RlT0A6hFYHdgbi95ge4+qxF6Sg=;
	b=iL9xTWHI8T+RW7eTBIiaQKeWg84H96bVSPoFeRpqRkSC9DV9sgsDOAjnM4/qrRWnje77
	 ByV0Ya+IHbkF72hpvYpovaqwsrcsWlYsd8PgG6NoN6rrR0Vkmq8ZrOmZJC5bxAMp10lvQ
	 D1SBK3kedKnewlkDVS1gilKkCXJD6DhRKD5e7UN1ouHpVsLGKJGG5S103fI61ApXc34Vj
	 XNZOn8Ys5W6GCw+cV0THxRaf4pbaF7CVJri4zynQOcKVSqSG6dT4hXv/X2T0WIN2q9hKa
	 +MplxZvDbAF3/j3JM0qbQJURCXTmA09uzxL3Zjz+1nIEwaeJSlSgY8gDpSUiQj/c3Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AE+cmXLB;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC64A606A686
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC64A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AE+cmXLB
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4b467581b98so100174505e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796056245; x=1796661045; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pDNpfs5Q54IdLyjA8RlT0A6hFYHdgbi95ge4+qxF6Sg=;
        b=AE+cmXLB8wtIR1A2X5yL398UHAug3ggXt4cbgpYFDwHmk4wXYu76p/FVps38CBtcAH
         oEwto172ykWwROOqF7fX3ut09NJyD39bZ8tP2hP9Lultza1/okdyPXTUy7ftNlB+6Lih
         yy5PwdGffUuQovDYnH4x5ObcBqiZ6tP7o4kkp6nzGa7BWsqjgp1jj9KiL6sRrkscwFfO
         +ebNEATr53Zh+w/maegK2dmlMe8b7m2JWJcb+iwT6pBMo/ZmYqhl6b4JciC2JsJewWx6
         8x+hmIZHqjeGh+IDAhidCia7o5Z/5OY2zL3e5KQJKoO+F8JshB+HqocLhrCRXdgcxeDD
         wT1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056245; x=1796661045;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pDNpfs5Q54IdLyjA8RlT0A6hFYHdgbi95ge4+qxF6Sg=;
        b=lmy1fR57jJIo7qh+HLP1eKeoqncrDCNCOkr3srzPagZinQYnXHWGWKG8QrOM6VwpLW
         RgheM6Q0v+FtsNIiJccEHf9TXH1+23CKNBZ+ImhZpplAUhh7zcGOZj190pFbgdpIbo1v
         WicQRbA2TgXNPMjR7XxrNIy21678Bl/LA2NHP4RGhS/l5efHH1ojJfrqDx1gtlBMbQGt
         mSnpCz+djtIoe743QEugN7WyRBz3QPSxxTH8C4/e7RYatLAeyuAAeganZeG85pagEmwS
         KUFket2pfEBvDc+0K0CyGpURT6GAIQ4j2fNaSWjZASSBj6OJ5Paz+n6Z5B/s8Z9jr4bw
         jDDQ==
X-Forwarded-Encrypted: i=1; AL+hErEllCET3fsOfFTxOLfryqkCCT6h0Ww1pEUww3MJeNoW/NLWn+Sz2Dbw8OVBdiSG8qq3ZcY/P5tpd2/QK9I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LwFd8BXV7ZsRNHNcrlzlUQnT5XzPANbJMVBiJnss5nIcS6Kiv
	IZP9cW77DVvroU1+VY4xNBxAyrR6s4HVbCL42FKorSEbZFDUGgVwKUI6XT6yWWiN2rQ=
X-Gm-Gg: AZFdTZdzH7ukG0nHhI4N/gNZfJNPSruMmJxoJIeAEPDtbWR1LN7mRFdwGegOAJKZzEV
	wm38MQhMNZOUWXt40KPKW/WSYRnyQPL/FprRDAT/2HbLFMoeaT7PuFoXgeT10Ug25erMEJ3j2rZ
	Wq06BTnArYjQPCqlSZ1jqx3xHSWP+9ChVRUyN7szP5nSkarG2tAbqv+up42DEDKIiONTDhjKyvQ
	SQJBEbGUTZrt4rqpEaOhysGT1hAZ7k58P3Snig08T+g51JQK9BZUIfi1nWosjPTghlKtd+2Cx+o
	DZqWqhryI0wPMHdvaU5N1ShxHrQh4mIPtgiw3t13FVNtf6nKcxPrRAdW3/CnxxtY91G3OXeub24
	YlPxXScCsOFND+d36ccKfwRMz03NsZdUPSFLvMmmX5igXxDcKE5dIcNRypbK0k8J5PJboaClsW8
	S9rsSZgjiZ4bGqbXSFUHh7vZ108kNUL80ETBIoKTftW+qUxy/n2TATy9A8Rbd+h5OVnYjn0lupp
	t2d9dlVgomOl1wj9i/Cfl9ZTHxj1lCWkhS6GOwzYrNv6pQACXJpik1JKSNDEyOlV7r9Ny/GZQh7
	LX0zCfjL0sl/k+vYgV9DprKd1IS7P3r5+mrJJN0LPbazPF4F0Yw=
X-Received: by 2002:a05:600c:1389:b0:4bb:7347:d5c0 with SMTP id 5b1f17b1804b1-4bb88826937mr634034325e9.9.1796056245088;
        Mon, 30 Nov 2026 08:30:45 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm900147645e9.15.2026.11.30.08.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:30:44 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Mon, 30 Nov 2026 17:30:37 +0100
Subject: [PATCH v8 3/5] units: Add MICROOHM_PER_MILLIOHM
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
Message-Id: <20261130-topic-sm8x50-iio-max34417-adc-v8-3-6efef2782816@linaro.org>
References: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
In-Reply-To: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux@analog.com, 
 linux-doc@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=752;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=cnsE6Rty2kHjp5UHfqBxfMJnIeP4xl6QvSVOiuFliMw=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDaSv53dmZh1c9YksEUkjHjcVVIerLXEytuJ7fgSN
 D3zkeoGJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw2krwAKCRB33NvayMhJ0fyDD/
 98EVWyYIRaULr6/U3FxFPwFYT+EN0Kzg7TbaKuPjteQNRSdBa4FgUOkEfhUZ9bH03gcXbv6jHe8Two
 5TFVF3JbnieR6A2fFSWir0KKFal/Wuc5OFANL46YBUkSdvGBJAtJmkG2sifQbpZLaVyPUUVbuTXM2h
 AkxW3Vq44tdgRnBUoKe05EDvCNX1AXHOd/nf7ghXURUfs0L350mv9paZgGhVarA40vluk5+eS3LQAH
 HOflfHG2G5RGX9x+1YtCDKIqhiBWqSfYnz+zXJaHYJ9ALdcmFWjJB1DWvULrkNFesICy8jrt2yhXh1
 fJKHNd6uYheWlDzz3t/RlwuX/5OYj7OHUGpm7ooaAwAy0cpofism4FpFW3jj7OaVYvx931kQGBVecj
 efKr/8NXM5uD5oeQGa0Bs0KPH5t8gRXP5evPRBD/PHQrRiq77l1fo7M3zYv8LFrDkYDEpSgTqAt93Z
 IlbsKPn/f9x82Hz/HBoY7MVNoTlhwHP8cj1HNMVOSByzEG9Yev/dQGmwTcBQP2gEUesH0ahRXp0Mby
 vZvHRMNR2bPlLK5L4RgXZy76AA4cijatO+klmB+LpjFN2JCVVJPAPQrrAVsnEifGLHw07hF/mtkVU/
 32rPNBjM1FSR4Vtc/Di68AfULjtax4TayhfwLq0dyOjoEdrRAIus8AuqrNdQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the MICROOHM_PER_MILLIOHM macro to units.h to support resistance
unit conversions.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 include/linux/units.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/units.h b/include/linux/units.h
index c6d78988613a..784a2b6f57d9 100644
--- a/include/linux/units.h
+++ b/include/linux/units.h
@@ -60,6 +60,8 @@
 #define MICROJOULE_PER_JOULE	1000000UL
 #define NANOJOULE_PER_JOULE	1000000000UL
 
+#define MICROOHM_PER_MILLIOHM	1000UL
+
 #define BYTES_PER_KBIT		(KILO / BITS_PER_BYTE)
 #define BYTES_PER_MBIT		(MEGA / BITS_PER_BYTE)
 #define BYTES_PER_GBIT		(GIGA / BITS_PER_BYTE)

-- 
2.34.1

