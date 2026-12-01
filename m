Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155825;
	b=2ALJM66JIPvyy+dN54X7YhUZP4jrwKX7bSyCpNQp5b9nVVGNHFQvhlWNg4zNw5WxFhXc
	 attBvLCNmibfM/ldOQkny1ADTyKjI8AkeBTJ7EkvLQz6eO9ayJDbYmkM1BaTH+EHjWw9q
	 SPgDv483B8zif70tMJERfUtGYox+0Jmemneh3e3xAHkWO57k/Z3t3+DJsYxJqV39UkIFC
	 T0xIPheKL1u8hnkgvfB6FGB6u5lykUV8Dv5q1q9OwAbVznoUyYrzFxHW2KpHXBMHb4Rah
	 xuyQ6sW7At1XDRwsfkoIo9TmQlVRXDlqdEWykyf+QIcju4voZDsInpPczjwyWeYsJxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
	b=HFIvxeMEhNDM6AYJiJe75wmW0FauaODCzCuYYPzjJNqLCie1v77vTQhvp6zOj8aRXfi4
	 qU6fythGwkAYJDyqJGb+kfC4Lef/t3kJ1NngdYeUsXS8KHpGZkkE2tiCD8iYOse7pJzkx
	 /YRrBsEa0Zz9QHBmGM1NX3my1haCQOT0FO6hV7XC8eAi26U2n59Pc+NHc32L0OVnSFpi3
	 hVMYgwDyhXeVxvrtb6WzC++GkR6fEu55sAV5BQZK7Yv1H3zi9EYi0vargzhPJpUTpAzVj
	 xDRmDrmjcV7kznzGm6ZX/WApYGoYZ5ZZywyzFzgh2MDh234nB3QFFYdlmpTFra4o+zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U42KpPsX;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1FA606A33D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D1FA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U42KpPsX
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a1623d0so1565371266b.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155823; x=1796760623; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
        b=U42KpPsXB/XwhZKNw92wX4X0MSYZNA2lVwmnAuXoLXqEmRXC11MNXrdxSmpCTakcvi
         qw2zpLqA6RrDkEUyvnkFYW6KpMFi+jpr2ixYD5B+xfCmFevIoWi7uOupOyUL5TzPeSaY
         Npc5x2a9qprVmCMyRugaDBykb7UMG5WhfZG6HiVg7qDjwoafnkVSFPZ0/4+Zfa3beRf9
         +swbZTdSR2KqZ4XLyHbzXct1NKPLzWUJZDtEjZZ6IgJVJTfkWKMFAKbOctlg6ZPQWAxs
         5IwQt5m38xtIQ1PPW1Qiip585etZ2vlnEl4ohcklSG1IfKNtNJCMR3saT+fB5Tm9yKHB
         eD3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155823; x=1796760623;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
        b=bAtnSp+BRmAenrkE6Ekv0EqC2lint5FI5KryE8BTlXp/lpmHk7LQdik23Wmm7FNOi2
         Z/jkP0+pmDlTLvCRCOeRMaMdPtSeDN1/SdesVYU0WlndxfKxUkZpErw+qRje5Q0yhZH2
         7THmyYst7cYBiTQRaqsJHCGQ9tvIo8+E49gyfUUPK+kR1Z70A614VDP1LwHGQZ30NWwi
         6v4Hb9koNKz2fDkcldt7oU7jvvT0oCGfo6pRwRQJiX+xt37c4YmWtaRR7/a/3UMCn/js
         eGiiOwSx88SF3/PRecfKU2FBt27srmHB9jI20po0nPJV3t8jnJ3T1DNxHFNkmH/5Y0BJ
         FJmQ==
X-Forwarded-Encrypted: i=1; AL+hErEcQ8lt7CAYB/jiBPUSyi4RAnpjAdcgi/9lQ92eZu2IUe1qHfOJ5/O6Dhr0UW9xQGaKjwsU5e1vDmuOaGE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zUKTaDQTnqKLEjXsqjJ0ZQWYKIouNT1T1rSA6l6pCFvsNWFSf
	s7Jss9B9MaXwczG/obbbBFIo+5vo9jSs9brIFSTq0kN0dDdkFpe6hfi5
X-Gm-Gg: AZFdTZfA6ZSA47owxeZeUARGWylFYROjrKqBmFncPrFC0Vv4b9hOqDGidq/UQFKyXmm
	PgiqJ5y5IRzf7GYpH5iiELiuE2mRNwSWV595kUAvD5RnoF48WX19WJ1d5gTjjd0d1z6CbD2dguE
	1eFsaA5X7y5NYKv3nLQf3cv7fKNSK1EKCVes/TflppdykQRNJVD9ndwiWH6SbOvYEJEucFkgRvt
	izAxRG3cqESNrx2dWL9PffDXYV11czfoEESmXrFhFijUuuidajt/ssi3QjszMudBjjFj6bzaw6g
	Bp9Fuj49rEbcTolc98TO8111f9dmFO6y4mJ9TJTb/Do9mijOm3fWqIMLnhA8bwItMuaFE3nuFGa
	JSNDmrhDtuv1lk0Yqn0hq5m0Hxv9+VcZzGke++d4mfN3T94r2otnmVi9RNQ7Tfp/wS2UD9qn5gP
	vzUJFVP26Oba6t2BFzotMevVCqEsVtLybYqy5IubVCsmF44r0CdwUAlPStJNc+QBnXq47AtxQJb
	G3FPhecUwn0hl+HzMstzxCPXsnka4Z9xFQZyaQhUm1q9Rw+uuWX3O3+jcOgot0jqBb8BS/BWUyQ
	eKKhtcBkOfmz+P6Inv1IGguVq5uztQE/YtIIHWBNf+WBG6ttHJ/bC2P4ahvbWWIM
X-Received: by 2002:a17:906:eb56:b0:c40:36ca:9d1b with SMTP id a640c23a62f3a-c513aab5575mr2417289366b.40.1796155823390;
        Tue, 01 Dec 2026 12:10:23 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:23 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:06 +0300
Subject: [PATCH v4 3/6] dt-bindings: timer: mediatek,timer: Add compatible
 for MT6895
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
Message-Id: <20261201-initial-mt6895-v4-3-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Add a compatible string for the system timer (SYST) of the MediaTek
MT6895 (Dimensity 8000/8100) SoC. It works with the existing driver
through the mediatek,mt6765-timer fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
index 337580dc77d8..ee4af54c29b5 100644
--- a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
+++ b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
@@ -40,6 +40,7 @@ properties:
       # SYST Timers
       - items:
           - enum:
+              - mediatek,mt6895-timer
               - mediatek,mt7629-timer
               - mediatek,mt8183-timer
               - mediatek,mt8186-timer

-- 
2.56.0

