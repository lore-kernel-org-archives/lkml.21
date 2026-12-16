Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442647;
	b=Mg3K/JR0zZTkmNJD3K3uUXZlyqgRyNBxXeTlw/SYaUUoCls/TnUDlxgLyk6yqwCwQm4Z
	 qOqoHo8REPoxTZw/9zyXC/YrLty3JwoQTlMo7yVlfmhTdv4xDo5zVRosDL2n4bHmmeFRO
	 w9Yjynd89jLQuR5bJ3yGkQZsTwBT3dEKvJiTaC+fZq1NsLh0qpMI4f2FuUOeS81ldcDQc
	 0W9Q3A5rcTuc0Pnps0wRrusf74M9QUZchVNzkJajBQem8hjH4onVLfUqsPT+iH//THK0c
	 2QPYr3/IMsVgY9Xee7HXqBnoUws4Vk1QMCSzw2EY4P5Qx9o5KVzAAdx/NpYRuapxoEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=;
	b=RymWHh8wLyGW92z+oR44Wf83reoLFOOf13uwGNboxL8UToeXpYuVoen/tZLs0Bw7Lc0N
	 C64YkC9E/zs2vpISZksJ7Zp/gjQhCfnF8B+l2pLXgu/Ga9z0kajrGjl50ZsaEpDUJ3Yt1
	 YPk2rvJeYqJ9vcm+gQxjquVUGUiIU/6sQ2vPqkE/t0/KBVC8ZI4TtnWRyeR5NTbkqF2Df
	 YD482/TC2IOlKA2w9/A1nwN5/HCa/7rNqKlCeyrRVvcDAQD6ikZRhJZLNbUGuS88jkY/c
	 ovySvrBB7eRL3LvETocd66sDaugRvsMmluCNgeYFcqB5u0KBeKfSJ35Z5THhFVJl8RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpIFVmQ8;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729EF606A33F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 729EF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpIFVmQ8
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a456f1491so6175239eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442646; x=1798047446; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=;
        b=HpIFVmQ8BTthpY2YFaCP6G0ExwNCjUs4iy9QtWsYs5LcF261z1gcOV+JT6PBuhmCUe
         mmYrKgNeM0SX1utQmfhWTKM3X4rJ4V5yU44/7j+TX2r/aVlqkFEg3JO78OxfPj26h5cN
         NGOIaY9MbX0JjEomh7nDQsv7JJ2spi3Mf1WmPwP5uk3ZQEHlVXrL7lvIyN6uTce3UnKA
         KQiV/CBTLm8r43h3yFAVSCvX5o+VIvbBkvO4Q0qnA1Z1YPc0udOV27317IXRRw3JkOxd
         O7RUKtiUBHxrB4W4zfo/ii5txew8gDOprz+2V+bSE+gXfEbyj+LVTtRMmlqo/8YEIdel
         +p3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442646; x=1798047446;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=;
        b=jbeOvytIuo9sKftShVPEwyJsOq0cm5zIvACHT4N2gUcaU80NpblTijKWtkiJqG9glb
         hCIMKnsdI74lqMHpulhAveT4Q4z6EcZtf2gJLj0CZ+322hD8oEKgYhVVowiT8KJrPF22
         EpgLbkhj8IocYilU73ikG8haBmLoXt5KYieX6OO81KSs08+DrGLTtouvtekfWEQVL2KB
         XF3wrl0OU40x7pAiMQTiS7YKc6xdBfXdaL2cow0N8O8l4P183QE2Mx/LoV33whYSr+2o
         ilbMt/cKNiovKTbZ6tzeUAYggNJXvy1bjEveablNPMrGMtAfdPsB+jwbSmEoVoWAekCQ
         WhfA==
X-Forwarded-Encrypted: i=1; AL+hErHKrX/aVn4Tqp3m+oArP99WDpHeEk47ktPqSYP+ebUnbhgpHEtD+6/NSGs+dVMvhOcYGqNolmQocLmUtwg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQBN4heYb4l+mVHAYDQgRyZjjiJ6iK+05wfwOI2NoezcK41ltv
	rf+rT3vjFaNVHj4UyWM/7yxQyEg+i582pAT6pbszKpP4/LHgXg7NMsBO7+zxPVIS
X-Gm-Gg: AZFdTZdxxs28IxfEHTG7t04q3lADAyDANKY4bCxVXMi71h39F3DGbILlGy9+j0I6xeW
	XLpMBvjI0PDjMLiSZURR9Ui9MWOneeWoBdKSvPp3VeTL1ypAu2016U8gsrG+Trb8J9EEBURVNaO
	yXmUPb7gpp1SGO3SyGst/2wJpNt0sU5ekpdECWVq2Fmf3bg+F9ym11TFw8HVZgjWx0ng9T6Y2uT
	Xms4rDXvZLizQxWmzhFrZ5U32uGf3TSK/qrtBEQLDbQJvFrNJStU03cjxord+Qn3gwaQBlyHp3J
	6ZWuiDo+i6fhUYrnM12YV1U1DXFhO7Iz/Z+clc5lF+oH82Nvpl+rDDqdxuh8RcFCYI3gzntLZ5y
	dHaPp8qfPlZ4ZB28n4BFzvk8MCNOqqyL5dn6cWqSU7myaw360ivVwSwdTbV5++MpOo6yPvMMygJ
	tDjNnbEVwbXDa7Fk45Bp2uGENERSnLAF/yRt6raXs+MoOeLclfrhTHwyKPwXsxuqztjxiBKsEZS
	d3zwm2lFu0zJAfmf1WwV/Bzebxbm6j3POTGOZe7FMh5yx02ilT7Wa09y97qhDY//e4AXQqJiy5M
	RETHtrB2yVVhBEl6HlHUq+yomLR73V1zS6U7kTXjI/rXbdcZrrJgaOT3/wpJIAPbN6QOPujY+Gq
	EG6Yv2TwkGKSz5dkwpAcAp7fA+rzsAQ==
X-Received: by 2002:a05:7300:6da2:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38a5460dfb5mr5061692eec.14.1797442645539;
        Wed, 16 Dec 2026 09:37:25 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:25 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:19 +0900
Subject: [PATCH 1/3] dt-bindings: pinctrl: mediatek,mt7981: Fix names of
 wm_aice groups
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
Message-Id: <20261217-mt7981-wm-aice-v1-1-f98ec6b99943@gmail.com>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
In-Reply-To: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1671;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=l9m2SZ51l3NHQsS/adFjGyo2tS6FZ+paO6Ecl24boiM=;
 b=dw8+EcgsJ70PstIYDkV0NWYIOPSjzbXbD4l5UhhPDi+x7CFAvvZksvQbV9RiM0owufaNX4MSa
 2/amEuD5HX+BMvqwzd4hB4EUqZtrljZX5faZo0a2nbRHp4Jp379J785
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=

The table in the description lists the groups wm_aice1 and wm_aice2, and
the driver registers them under these names. The schema however only
allows wm_aice1_1 and wm_aice1_2, which do not exist.

Use the names from the table. The old names never worked, because the
driver cannot find a group with such a name, and no devicetree in the
kernel uses them.

The driver's function list also contains the same wrong names. That is
fixed by a separate patch in this series, so these groups cannot be
used until both changes are applied.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Tested with dt_binding_check, not on
hardware.

Fixes: d4059de43328 ("dt-bindings: pinctrl: add bindings for MT7981 SoC")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
index 74d52a741..eddbd73f1 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
@@ -176,7 +176,7 @@ patternProperties:
             then:
               properties:
                 groups:
-                  enum: [wa_aice1, wa_aice2, wm_aice1_1, wa_aice3, wm_aice1_2]
+                  enum: [wa_aice1, wa_aice2, wm_aice1, wa_aice3, wm_aice2]
           - if:
               properties:
                 function:

-- 
2.53.0

