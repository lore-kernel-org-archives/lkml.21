Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942265;
	b=Bdj46RtJQ1qb4EqesQ2JL4uJlTWyPqUJljOtNmjR1ieUT4xGv9uQTYRf9ypToj92/KhJ
	 vYec/CnuecviYsOFgw4gBGksdbTkZsO/XcKsjb8Jbcu0ZXpBjIgqRMTVkEsobwIOI7tHk
	 vttylTqkFC+0amQ4ID/Fcg3MYx3amEOfEO0XK+QTJm6lJRY1zhY+W0hqNm93EEAkiYYjk
	 tSYRSq4aTimtn6DKI2We7vEk/xvuEdikcQutYvUttXR76yOjGiD3oygG33bjiee7YZO81
	 udowCygFdEZoZWzaLvZtu0vx2eBCobQxNeF8S2bilupD2TWSgliYu29FH2p0eq2/uLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=oqNXdhXWXabqSxP173lJm6I6XtMKXIASlI5+PNRngcY=;
	b=CCTojh1JiaI60YVUMwIVAC8lyJj1VrW3lnsoLcopD7wUqLizil9S4d0qzz0yYqjJEDuK
	 xIYQ4ratglvse16sUbcCL1ioZjvCFVJ0ZLa37/BxTS5YNLCGGxbKg8n2Nq1QjHJ5SG4o0
	 7K7tl/oBr7KK0GFTKQWWqFXCTnpjkxlVwdMWotLLM+3Ckrvdf9vnMgNxvAstr9P37MGyQ
	 vtWVp4TYLQvQFYdPivztk5OnUQV7j/1clJjhDUe5EdP53SGX8BufnluAEtclafn149itZ
	 gZO+8yqfnd04t4nVxDEKdPXpi6l1O5m1AAt9sAgdwcDGUatC2mtb6GRFWYRehcEnYtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="dxTqC/2+";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827F860A2602
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827F860A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=dxTqC/2+
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so3358305e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796942264; x=1797547064; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqNXdhXWXabqSxP173lJm6I6XtMKXIASlI5+PNRngcY=;
        b=dxTqC/2+7G4CYVCB9NZ5Wp9JPHFglCVlynWz6EFVHxHc4AiWsJdqqQPfVEEtxATq3t
         npRc6mEYIg1xQPHt7xcI98XVhuHcXm8ecTOMYtxJm/JyVcI3revwTkAnjtFoDGF5QEt/
         nrvzSKyjB/e5HgbKuOoyL0rM+odhk3v3md72JGbO5XpG6d0Ekn0Wfr6AfjkdONLL8zI7
         hzu+Ql+DPTBUtXLssQMFZNy6ofUzueYh1JyHgqRIivp01Wh/Myk4iHv81dJtaUZJaeSe
         EWMEgMzqKpyeggcTfH/jKFPshnMEV9VFkwljI/xZkvPgF2dtUouICHkZAk3EfcC3U45J
         bStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942264; x=1797547064;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqNXdhXWXabqSxP173lJm6I6XtMKXIASlI5+PNRngcY=;
        b=MiGnEBsnlMNZxwQdGTOpuHtwC/AruMDx/wNCxEKPyxOsJ/mMT+gm1XLtIDs+1jFJfP
         k0BCg8/fW63JlO+49V13aw6uv/8pVgRxxQVpbXDFh8R4njWHxUQeXcYDgqpDyWB+a2QP
         vSrZWs3ZacteAklM15eGe3d5qBhzISqHh2qPbRbR5uJjURQMHWEXfIzo3Dojn2V+e7N7
         uiS0CNa+XWmpQy23ltHHgfx4jMiwWxHGCtYEViFfGBmsxmlReE+mE0DKShGtB9jPcFmJ
         P7g85MEVrlLm3rM4Ig9eByMIA4N1khuTqt63mka+cEC80o2b1oWbr9rE6YBu6eUU62Kn
         sB7A==
X-Forwarded-Encrypted: i=1; AL+hErHl7IUfcBqqJHVfcgm3r1d+oFWxMryLfFzlSdWHK4Q7IpQsd9vWNoD97Q5FjzhjF+2QJo9yRqUTK8uc25M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ufqQiwyjY20Y8Us7itkil4SoK0ZFUZ9Ojh951VBvBnm0to5Qe
	3CerFBxWq/kA68vUs1PmSAfQipmDZuWq2c3NRE+i503ZWlC+OdCRCwNnejw3eupfDw==
X-Gm-Gg: AZFdTZcyMxKNdI4ZTgX5lSBchPjP+o4o8u0zBfK9RnE9d3hQbw1V5xa09d+Ci/wblWk
	b9/yJ0ZthzN9LHeKsbBR2E1dwQ0byDqWQMst/42Z5DaaMcpOU3WLtUKv9YiwO8FYjwTtYy+t4Ql
	X9WFtVrqYFKqhZZS5j70+nPGIJMUiuodUQoLgy5w7Ko5Wktie2gQ8457s0MV55lfbiuF2pB7+Gu
	JlBZkv4A/RWdXTk6ToBw+oKSGzn6BYBtdruNs15nAPAL0YuqPlMmADzmn+IEKpJojllDB7Hj4R5
	NdISuJMB8/RP7O7U6y3NL9g3CBMBZWaA7XrRnk4+8fQiW9xOHgXHMAlwkUNY3b/T3nupCfP9CZI
	vT90/+ZPE4XNBkOraY+CG/KQX+L6eWUii02qI8xNf7I4MrrTjaRXg7r5aDsj6AYm8DMp30sscnr
	YdaCG2qxdXW8ws/t3bQToS0zW+WG9zRzfSKTQihAP+I4W3A4QnSTpPs+y+9gBSE3/CUbaOGkF6W
	OveWZSwUyULk8OtHuhMzdDXxVYKpTVKzW4kIfG+/wuqK74IxRSweboxa18HItG9kPpL053OsjHL
	gO9AJuaecDTZOEUF7UyCkEgcipoFR+RRuyeSyw8=
X-Received: by 2002:a05:600c:3e0d:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bc27a06bb5mr13419845e9.7.1796942263857;
        Thu, 10 Dec 2026 14:37:43 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm1178027f8f.33.2026.12.10.14.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:37:43 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 10 Dec 2026 23:36:21 +0100
Subject: [PATCH net-next v2 5/5] MAINTAINERS: Add HPE GXP UMAC entry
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
Message-Id: <20261210-umac-v2-5-a046cb62323c@9elements.com>
References: <20261210-umac-v2-0-a046cb62323c@9elements.com>
In-Reply-To: <20261210-umac-v2-0-a046cb62323c@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=860;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=9+h+9u/YBl5/scih2ILXfIFAbHKgUnwxZy2qVbvMt4E=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrGymqHgDj5dLRLxOT2oomC+iQB0eveFgWBlerl
 1940JWFOpWJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxspqgAKCRBimpLMgN6T
 y7RaEACcgi/++FxWw8+Brbm9Y2ZNBEs4qH1ZDn0IurF9SIR+JWByR/3B7N9/q3FwrVN4lfycneT
 1prBuFHqIeNHlhAUHpR1Vr9yaGV5qdJOBRUC8l7bTDpPpRxAB9ClIbPvWfOK2jsLEPpsz4apwSO
 Ob4LkWjqpZeOaVeUpFgR8nY0iYXchyVgPX3ctgjmXDWXFw3o6ncy6BWPZqQMLaHu+bLJoSd69Gm
 cvI5OAVQRr0gq5QO87U2U0F3b53ZmUnagv6Yhyt6aSYiB7uKVW6Kaoh7DHyqGEjOUmDITv39ZN0
 IkHzvveuHsqVqX+CSktmAqWyuTPZ7+TDwl6L6RS07Rk05bSPIJKJfW48JtYg6zFIp+kevR1Wu1r
 89U1d1X5LlB9PdfE7jsb5aLhX6JN1rXZ2fzTGmBCm4lBrgk2be9T4LWNXjyHxrbcabpKFn2TQGS
 EWtrq7glAPazQwsPCDBPgCoteu+ZBhjNOZWC6B9y7XMM/2bR6/m0cebuW0vcfonndEOskOwurOD
 5y7+DK9jWxsFxmXPxPWR1dvYyPpBiKSHfmooep5L4E+UZbGEqkbXExA7L4c47z12eTxx3sItaMn
 LNszaY6ixj6+fJc7ySLmgjI6WyKRnJZ59KgX9WumuqP3rW4Pqt71a8TkBWAZImNMUaHvLdMueZj
 bSUWepcTUJ33GGA==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Create a section for HPE GXP UMAC.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..d471c9193e8b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12279,6 +12279,15 @@ S:	Maintained
 F:	Documentation/hwmon/hp-wmi-sensors.rst
 F:	drivers/hwmon/hp-wmi-sensors.c
 
+HPE GXP UMAC DRIVER
+M:	Michal Gorlas <michal.gorlas@9elements.com>
+M:	Marcello Sylvester Bauer <marcello.bauer@9elements.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
+F:	Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
+F:	drivers/net/ethernet/hpe/
+
 HPET:	High Precision Event Timers driver
 M:	Clemens Ladisch <clemens@ladisch.de>
 S:	Maintained

-- 
2.56.0

