Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996319;
	b=5af3mlJFnZDTU8uAhI3/33DsZmHlbrpey7a2ejkMqsG2PLEZ/HyM828ZA1dbIK3HIgMH
	 JAgZFx5r0ausWfebIumEOwl7hS6QXxBM1t3XiGTTdpH5piIRzM7geiP7TM6rKOIasGO5t
	 3yl5gNH+l1ex4b5wEXN5lynXCVoWbiyxarUL9gdwSSvdGbVgUJQg3H17nC8fyGmItzg35
	 jN+OTS9gqUuhsbDnAcPJimpXS3Nl1HfKZrKVtO4a4TMR3sA8aK+gTYhkM14+pXVM7aA8O
	 /1lmdFFnFulCOOVV7NSQyeQwviQDKkf7dactiR26w33ysptDEZLhXqI5ccLMajApDjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=;
	b=WsSsCQUcxnQ6JoETLsmZ1klivlhJ4/9ItMs0eqysmIwrM3/u6Ut1MDGz+jKLhL8Pu925
	 JvIchQQhWIZ30/+75X9tqOzOLI1667uDaia92p3zA8yfCJ3xGN+AB5stquEATXqaHTQFO
	 qU35zX4gerVDF0/AiTuBqBPlN7+VGKIkzAItDVErVb54SSW0XLs9baSTVQNGtqJzriDJD
	 2L0ubfQxJCUpSxsRb3etafSQ6fD82jYJRRg7wrjVrOS2lodtSp83+x7yFXiKM41bOMVep
	 jPH0aq5OVw29Gv6j/5xwYzARwl57EHgYVzVYotFeBpIPGeIN8JXM72OvVjDeIh/9LGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX29iVgI;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45547606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45547606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX29iVgI
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so629850a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996318; x=1797601118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=;
        b=PX29iVgIzGP8QAHJ+EARwVUlnDCMpM+sKcYOEgSTXOX8E1lio1Ggvbha2VbB0LpEG2
         MV9f5UZOih00PMdux4V+jiG8TQFs4je7kb9LiJsFOQH8kWuITNBfC2ZsLJsP4Joh5tUU
         ewcUNxerYjhemM/atR9dj3JJG5JIl0JD7kc2JNwc2ISimrFZj5EWHXbTZ+JPBD3VDLm+
         zqEI/7vtAjmUi0nyTBilbRS/aGuxtoMFpwIPVF+8Pk9fazYaRcxyhYKkzcradLSOFqY7
         ZbMJsDb5iu/pKZFtGNK85rbtlJfuxymiPbIOYVtcnhXstj+9aNuRPd2JF/ghlictdUKU
         VE/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996318; x=1797601118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=;
        b=aarvJzAjVvTNuPrlwsEu0wiStJeuKBtA8O9Yf0IAPtpIunXk/BUbaYzyY3CykiT0PM
         guEoQbqxDRdwIl9hOpENdStB+tlTrSrxBWXiWDa/VPtv1PLXkstTBDI3WTK9K38ZnCG0
         tfhT21QAT5sxzurpqt2mDhAe4TJI7qGbc6qJtW7AqLc7vnljLTRXmcTGtc4yTj5MLGz6
         uPjWei8QMWCAOGZ/yqY6+M/yjij3QpUT/aFBl2PLOcTQhNfxm+Rrp9mpsvVPGWLEWD3C
         N2k5lfnFOZqiNW7vKISCdfh58De+UclXDLRsO8iz/e0w/pIVMnddz8kHUZY99/0AFa8u
         x/Rg==
X-Forwarded-Encrypted: i=1; AL+hErFml/l1cxb7gHGGg3VdTaCb9zwwPkmLQ0pyv2RcM5j959XHGHBoEf8+YmNKqjb0lHZ9u1Lqw+uFI3wZyQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1ePqUohJxyXmN2Au1KNyaYOZmBl9PiuAOWO3/k+Qi5629D6cz
	fHKx9M2GEET7IFCYKc1EsWLbsab8uRvmQhhxtd6aHXEJNO0yMP7524hD
X-Gm-Gg: AZFdTZfHQ31f65rkYbxqVfFIs5GSUmMY+o4Crj5pCFzDv4EvxiUqD/n2xVMq93A48vV
	22fUmvYJr3pYTVRZmnVo9GWqz2vpP1cokYWfPkmo1R8H1AeMPMNhDeYh0ITPt7ZdsG+TA3JV8j+
	jGGMcZkBahgvNK5HJbAKFhI2IlwtI7vva3SZVRDGYT0fYgc9LFTQ0t2fAxet4OQVTYGPx+H7f+4
	kauHa1zNsqcgNdOMieb9e1UtrWMhWt+BbhVbaa+XYJ6PEYMELH/QsiOULlX9YA9slusH8hR977V
	ZGs5P72ZP37TBs6wfThTJMIKAqRG6optVg9x21B9yGsGh9dAfdXXTzxEkVgxthr0JRQB5hfB5xZ
	vFbHOWy+PZVbQDbbGyGTnuUXNF7G+fZmbc+JIH74FpX8VNuZs8/4tX7VSxFgDH1POpGKROn67Zv
	SD1Em4IP4T1WAY/ONjRgKlJ2OdZMnt+gyk4XlctAM84JOtaGxsYYejR5DbQLihMmuwg/O/e90GP
	jxi0ik58shQlmwTD5QSgYd32Qp5uNmXRjf945nVnpf2ueOb1WR0PqT3oMK18L/DzCcXnYb76U/I
	gBUDgTTW6oLSRVIalR8oe+9I0aYMvTW/kq+bkaMtyJxcr/96v+im9jin5Gib3yMQBLKCJ3Numfn
	K2TkXjTaPWUfJ90JR7EE9JH9vL18d
X-Received: by 2002:a17:90b:270e:b0:3b4:fd89:5f54 with SMTP id 98e67ed59e1d1-3b8ba811a64mr2301947a91.44.1796996318584;
        Fri, 11 Dec 2026 05:38:38 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:38 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: arm: mediatek: Add Google Tarkin
Date: Fri, 11 Dec 2026 19:07:41 +0530
Message-ID: <20261211133756.18950-2-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261211133756.18950-1-sinha.aryan03@gmail.com>
References: <20261211133756.18950-1-sinha.aryan03@gmail.com>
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

Asus Tarkin is chromebook based on google skywalker platform (mt8189), model no. CM1405/1406

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 5a4779d9b..700dc4293 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -390,6 +390,10 @@ properties:
           - enum:
               - mediatek,mt8188-evb
           - const: mediatek,mt8188
+      - description: Google Tarkin (ASUS Chromebook CM1405, CM1406)
+        items:
+          - const: google,tarkin
+          - const: mediatek,mt8189
       - description: Google Hayato
         items:
           - const: google,hayato-rev1
-- 
2.46.0

