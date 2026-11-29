Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952223;
	b=LnC3U1AX5wlhCcdSEfqR/rjoI3KYrcamPhnBr0cnQATW5PxakRZDinZAJh95DJgylNAn
	 Uc+T6tFKkZp1b70SkikNozlLTB9dD+zKu9eBqWpbOxF705oChPBwGgd5Io0oRJMYrjElG
	 NEngFK1fcN50ZF9Z+hp7Ws+JOusbpMmSB3eUaHSjT+/S8FjERlu3AWdozLL4JXMNXhnHN
	 WRfh9VhbIA/wcwZin2LEf5aYXObh4+heLiidFlwF+87KIBnLG3yS1F5IiLP/3RGDvhyCp
	 coZAYWIY4UilGHxAdjy1sfVigFA8AkQJ6zve6f58zeOeZ9xL7Zp7EMKOtCxDZr3WXxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
	b=Vkg+MELnogPmzH+aEtGft4PX/+QpxESZupw0rHhlHs4mWJKnf6aADVnBBUcgpZVPpORq
	 ZfUSmu6wPA/TN3l5ulGEyKKk47lnUQjXmBpTrpHO3oHInVFGuxa6duHCvM0SCVW7vtdDg
	 4PUNaEX2Wwo/KzfVAoylTB94jYnTfjQDO3ER965W7DHoLotfN0pqAESqabpE9Y+5PHXcA
	 hRj0UAM9tottnRn+qFpM75Fh2kSJ7zOHEyUQAnKJciD4n9Hnai1WnFbEF03wUjY/19wb4
	 0w49p5DjWHfDbHAEzcUNMtFJAHnSf+wMZchBqtO3Vonf/MwAhJoxZB+a72KWhY1jMcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBqXujLN;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8D3606A6A4
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C8D3606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBqXujLN
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so97214665e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952221; x=1796557021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
        b=tBqXujLN5IgsnoMGvTEcZWystbD2AF3bL8wlBlyWukEqHlRhPZ7mkocsgSbkAzd7VD
         BUfojY//sFqWT0TfKXWKSFFC9+DHWVLW+LeYPuNWCE6hD7UscdB/0r0pD5kAkXWxI9A2
         1Y5EwS96ST9fIyai5TAhPyiVlkqG5k71dGTxHIrFe9HYirGPww+V4PUaBflf0oDngdaE
         OThajX+JYiVXbNEz8eIJnAS5h5bcl25i1WiXePnO6GdIu1a1diLQEVgHM7KokgXsE54o
         6KH9wYyUuh1ugxlEbko3fJCKr5cQlP4V8L27b3R/Uy06Y22lqhiVTYwKghilZQ7v3CGD
         bw0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952221; x=1796557021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
        b=d1dtgGIBGLjh+nYN0ypVwmOnRZ8g40aP25hNv8AZAul2S7yiLn56MIhPlCsEIbwVrJ
         uI8K6yA7QdRtutJspFjE9u5jzetqRq8bVifPo8CbrWjK6+prmaZkcj3thaIrD7ny0dv9
         DrHGU1ju8X+E2na1TfvZdB2nqbuBr3B880fJNaEneXlAkTjny28hauzfAQFNEIjjLHWa
         xWSRyOyx38hecQqHUsMkddE8DqrrUQHRLkI5PLVMBSEk2gh4WSbl/3F3XoNcu4J5QhrA
         3jiI+Z8NwcOESYGUdNXBOtPKVq9S41XALJXcaVPbMC7i8DYGYsEvuuL5VvZ0cFfIR2gV
         MJYA==
X-Forwarded-Encrypted: i=1; AL+hErHUlR8qmG99P9Ye6PwVKeuoKEfBXf/8zY4AxaDznFktqSzrTyKSLOTwzWnjSadBOkLrCyFHy4nryPi4G9A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qyZGqtgcc06KENgCve8zdCU7u5IokC7iKljrHoIhGlFQ8qxjK
	iECwK8qocMn3iYV1bXBWcJsSrWx5ArKVFl9aobsphh1irHnjnlf3ZSGsJ0t9QlO1Pfs=
X-Gm-Gg: AZFdTZdvxfIOvjnFnGyZ+ObpybDF5jFY5HhEUbQvszLTK0/lMGwpY1eKuyif88yZuB7
	BA9wb59YmBm/nG4fotN/wxwHj7ILI9LVvgs019q5aG5w+5udevpZH9ofD5dFLpCRw8VMim3zX3X
	oL5th/R16r64FZ7N6nw+EgX/JWK8s4N67+QXTfcI1paZEIWwBreTC/ebfcfuUSEt3LH1IW1SRKN
	n4H10CCTmTqLbyiAF+RPl4DA7n9fj60nqU+VK/m7aBspR10pJimhSm98Plp5uEYO4/nAKnfV0Hj
	Ce+qYAOIcHoSnSL6zHGBWNlyWS8nq2IhquyHWjwTE9vq2BfZpbt84n5L3wFy4xNMIyq8O1Se3bD
	YYw2Rfte6b8aaiVVqC/j5HOIN4ge7DmmAkIiAkMZo5cb3HeTpRl4mutcwOb6r+BHSH64zOtDX3K
	qcpLc+QrB8jCOrndwTf/MaEN8imURdFbyBbzUl2FT+ZlF5H6oQAy2LB9Q7RsanjjNKG9ChlbiJX
	1R3XH484ZVTJz/esmiH3pH6H2zxXK1vycsfRn65e1TCnkt+7Ow55bRrLaBb3BCq2K8iCHSWMGu4
	+yDZMNlTba1xBPcrntQxrkpDfndymZVjry5NjHdxW1R/HXYPwJT1VwosVsZiuySs3nr04R5Jsjx
	4OUJydhmRYjyfvV2tj44kL2iWWzirg5ScbGKTwz7aBpezjA10zQ==
X-Received: by 2002:a05:600c:6744:b0:4bb:afae:150d with SMTP id 5b1f17b1804b1-4bbafae24acmr202647815e9.33.1795952221531;
        Sun, 29 Nov 2026 03:37:01 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:01 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:35 +0100
Subject: [PATCH v4 02/14] dt-bindings: remoteproc: k3-dsp: Allow a second
 sub-mailbox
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
Message-Id: <20261129-thames-v4-2-003b1e3365bf@tomeuvizoso.net>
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

Allow specifying a second sub-mailbox that could be used by the firmware
in addition to the first one, which is taken by remoteproc.

This is required by firmware that doesn't use rpmsg for their
communication with the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- List the two sub-mailboxes as items with a description each,
  minItems 1 (Krzysztof Kozlowski).

v3:
- Initial version
---
 .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml      | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 278b88b7f906..61aa27a6bdb8 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -51,10 +51,14 @@ properties:
 
   mboxes:
     description: |
-      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
-      communication with the remote processor. This property should match
-      with the sub-mailbox node used in the firmware image.
-    maxItems: 1
+      OMAP Mailbox specifiers denoting the sub-mailboxes to be used for
+      communication with the remote processor. These should match the
+      sub-mailbox nodes used in the firmware image.
+    minItems: 1
+    items:
+      - description: sub-mailbox used by the remoteproc core
+      - description: sub-mailbox used by firmware that communicates with the
+          host by other means than RPMsg
 
   memory-region:
     minItems: 2

-- 
2.54.0

