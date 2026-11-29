Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952221;
	b=o3l6GpncL59uHeugSYYVhMIj0CgGMbLniRFSylFSZSQaALpAde0XlsXFfyZcK1Gfs0Kz
	 SwvuGWsRNjNNtgBZxgt+xrfwSp/YpAiH3+i1ht0H+OxYMmhL8vKxrEoAUT5Zmk0gipwJj
	 qz0pNIUCThcZhzBb3j/JrJj+I3aT5CiDWpm/f52U5WVMxyjbKG8/0+5AS0CEu/NECHc5u
	 R/+7SdYRomieJyxZaTZn8JFkcnZpjdt60d99h2s5rJVfPxbGYQztaTPyr123OCbw0IZkY
	 vSzBFqJjyKPjezgDut2jJ4mYkk8PpVy8Hx+sErkIofjhHn+c7K6S4Wci4Z9VxhQ8yfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
	b=2dogjluEXbfyaM9v7eVvQCfvrk6F0uHLM1StudjbeBM2lIH39HOuhEB5YrTPnI7Y+q16
	 OoMcnZAhan7yECjBxzsNaOkxMLTelM8hI59DxHXAyxl+97Iz5k3pUPQqtQa0qcJu1TRzE
	 N9lJ+E7ic4LlaFE3PWbvWYo9DToRxnFJSGRpnVEcNzXfiBHQQIFfQX3ehgMT7zg5NIUJC
	 lo6hRZMPRjXon6yyk3RNpFxEyjQX3gWYg/BBBchvS7QrcPGRw1QjqmCLBvzMIiBOJ1r+C
	 tyKfN426m0Se4DmDI02SijLYbNi7CgEoTrllygPi4HWBFj3P3FYWCDda2zXxbgxgZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cS3GBw0f;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7231606A680
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7231606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cS3GBw0f
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa5103so5574140f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952219; x=1796557019; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
        b=cS3GBw0fypg2UMxtiMDBFyWqRvpO/EH08GEi/kL7F2NTPmkDOd0T56ZMengB1NWUX7
         gxy0yakPlHUYMJlWDEtiLVNovnI9ZG4H/72TaV9n71ROZKvZYtly6nII02EU0AWca3SJ
         Q3BkmH2ih02997VSQkpZz7ipzaR17fIOKITdtaOyPC4TsTJRjnLow9RScRI/W//Jw1xE
         tBCmTPVwWje26nHnuWbVqcpomYKWDwZvLKvtwPkonYKJQn79KvqvJf3FTxmiEo+PNeGY
         A2DhWgDL+ZSOi7MQMWxvOVTVK3G5I0PIVhsOaZUDgnVNcwSXvWJGI6V7EBvFbK7acLed
         TLCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952219; x=1796557019;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
        b=eJ97kuKfLuB/q4t2V18wJ8nHndGbM9lMjcLNLE/xD+w4i4b9Sk2T27a7PxtzTvm0du
         grKJ8KulvQf/jdBcyExRocSdAv6q73ATbAEm5G84znl1BYrmGdie8dro6jK91/Bb4alh
         XAxoNbTWg6zEPcaJV7gllBo8sdjMJHrmi6BwwPjxLMOheob2sKEcah8QGIPjS/H0qL88
         7QtY4b+UYwVnl2j0AmaHuVSHRmdQTaz5FzdNks8gjECZU9bzlca1HSYWF2TFHUXnB3e/
         VgZramq2WX/SA5iMaoSbMPdrS4iiiyJCmveXlY8wDZQ4kA38bxGr3295p6jboachnGv+
         /mXw==
X-Forwarded-Encrypted: i=1; AL+hErGbrPPRCW8NVP+++N3psJtcaa7azZja6fx6NjcP0dkzUL1G6qkPm7zfYVnXGlUZtNHwQcq+xR0WZu32wps=@vger.kernel.org
X-Gm-Message-State: APuU4Z/U/nKRZUIYgfL+G38dACBdv4jaCzQkuVQuPvHzwmQym8m09k/2
	CE1aoFjMmUrus1iXsGbbKaqewgH7tdUy5hK5RNF4FMGxlRbmyuZHl4fPc8VRcPsbMzE=
X-Gm-Gg: AZFdTZdRKqf+zJEHFOey4LXOV6sUIhBvuk11o99kktu2KViLz+OG5cllYYlzcLv9pxd
	WECJqEVRoXFYOB9mzMru24iydY4+jqtOclj2inmHAMr1ketjmWKcbHOY0JLncV39e0YJDUXOSO7
	fD23zftTXtR57uYoSWKDx0UXN1BogCTf058pxpmQDTkgt2Sp0sdJ3NylbYQRkO7CqhJFa/ZzZnb
	7pNsQsGzs/5MswoBiwtVFwSI14Ue2I2uK/IJCJG3ggZhyiO2hM0sFaN7M9BWdn8jaUBiSyXkUIm
	terY3FMHh2NLfnC028f1YViG+GEkgEmc4JEFtflqYJ+wWN19u1Nf1v/K2DJDPk5jh6ie4TGm/aT
	8+rmuysKmqE7wfHqM/FT3mvhdwyXGX5QgJXUJGOzey3P+Dcn52/ADFTgX5d926okH+2Q9o0LgbP
	jS2EoJNCxNJp4uGgs252JWlaHrbt35eAQontqiZLM2NcWw3keZSkEt1VN3BRyEXCW3wi++yg0vY
	S5vtf9iw9TI7Utw00uIwz5bmTQAJQZQinvhEFkBrLKFastPK8z2a4yYHOG302ACnQ8c1UMk22gT
	WDavlfRmyCATW665OHs6IqLTJ+1/qj7oyT4U/KHWG8lbRuxtx4yQ3I5h2DVE98RugE2W4vbBItP
	ACQaZR+rx/STCVjZ4TnyzjQVbMu+p0VqjglW1wxS7N7cRiIGNTA==
X-Received: by 2002:a05:600c:848d:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bb88940f1bmr599635895e9.34.1795952219141;
        Sun, 29 Nov 2026 03:36:59 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:36:58 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:34 +0100
Subject: [PATCH v4 01/14] dt-bindings: remoteproc: k3-dsp: Add the L2
 auxiliary and DRU regions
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
Message-Id: <20261129-thames-v4-1-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

Besides the existing L2 SRAM region, at least some C7x DSPs in K3 SoCs
have an additional region called in the documentation "AUX L2 SRAM".
This is just some more SRAM that is accessed separately.

Also add the memory region for the control registers of the DRU (Data
Routing Unit), which allow starting DMA transactions and polling for
their completion.

The two entries are optional, so existing device trees still validate,
and are allowed only for the ti,am62a-c7xv-dsp compatible, the C7x
generation that has them.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v3:
- Initial version
---
 Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 8b1ed384ef22..278b88b7f906 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -122,11 +122,17 @@ allOf:
     then:
       properties:
         reg:
+          minItems: 1
           items:
             - description: Address and Size of the L2 SRAM internal memory region
+            - description: Address and Size of the auxiliary L2 SRAM aperture
+            - description: Address and Size of the DRU real-time register page
         reg-names:
+          minItems: 1
           items:
             - const: l2sram
+            - const: l2aux
+            - const: dru
 
   - $ref: /schemas/arm/keystone/ti,k3-sci-common.yaml#
 

-- 
2.54.0

