Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914823;
	b=MIeFQX4aPoXSwszmzQb1a2t7BNp5xVYTqy1yRs834Bwn4jfSl8LS4TdpEe0F9aFawJIj
	 n+qC1f6gJch9zDpzOUCZMdzyAPtBPgjjJajuYH5VWLeHF6xpxh8qcUT3+nNOvEKaEzXdX
	 5e8Cq+N0FpXZ6rEic6AF/mteF2dSjIWlS88TTTgNbIDsIMAg+LpYtS15mQ5alPMa+Ob0C
	 hnjHH+dqYXT/DgR/d+10dWwcsLqdw7aHapMmODm8qM4y6BArhJnUngjVI+09svf0fqO7L
	 AFXMMRm6xVLESbssht53VKQP/+jYz1/EJRUJYEkg09FrymBTiWKfzHqj4B97hoL90qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eF72eubuUu4XCLpYrbK0Ad6HdnFZIgELRMxUzbeuaCI=;
	b=WIq1+zMU349S3KsdIVs7SO77a9luusCL25frtg35ZLa2WEDAP/Onq8Ao+DanUu/PTCwn
	 Wmsyo4l+1Zmcdib64BDHZQuERSfwmXhscxCVk6OmTGIMXzOdFwCHtRbYiA202qXEWVuOF
	 DiJLOdZSIETczQIUN5VrwrsZdtQXN5V9x7qodY5KrN11RUKi3TM6OVw/NJ7Twgn/YC0nJ
	 hnroU17TJKZwe9+kzq/1SKy8UjNRVtVfMQmpxXG5O/Kv149a2vTOD+q96HhDiif7FoO2f
	 6i0K5FTtsdii48v7c8nXoJm11ZVALot52qKy/hxsYQG6AoU+HGGRLipg4CTZepCL+kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S88CSSkU;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BCE606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11BCE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S88CSSkU
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so433928a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914822; x=1797519622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eF72eubuUu4XCLpYrbK0Ad6HdnFZIgELRMxUzbeuaCI=;
        b=S88CSSkUvOvCx7yCnu9wy0pVW607G3crbLlOoi9MeuC2Pp1i7ecxXkvjwSMW91zUvQ
         /VciLfvyqs/ftzk5WWWLfIqMzCH1sJEYERJNaZLlzdv70KptD8pfIGLrFCVnTBWG7Qtm
         b2DxLwvawtYKWqorkSDx7NcLs2TFcVqG6Rd7pFXGfM1wZzC3JERDjfeqtu2Lxhm7qPZM
         Eqy6Qlfe9rK75TkRY2zIy43hJVU0xOgnA6bHOpOAVF+AJEVjZ1NL2PJRm0VGkH489bYL
         KkInS4NrKHs/c3+u+e80CKq40VJ624/sqClzXElijZ7qj9TudZoiGYW0wrQfvXlAiYad
         zL2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914822; x=1797519622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eF72eubuUu4XCLpYrbK0Ad6HdnFZIgELRMxUzbeuaCI=;
        b=IyIQbdNtYr7iVc4yYJPO/1xrE9Z3sEIQtTzLWsm146e5O7qenGMHcTXyDq3Zv1N/2z
         hmIYmVEnj9g6mLttyZgQSrI/TWzJGnNDF//5GSaYwnn93kp0XoufW2R1MMydX2/oXYW2
         A0JPsjJJlM506JJELoLX7mJMZP2Klqa+qPjbrCSQ2d0d1upkFXVu61WRra7I0TQ4J698
         rzoouFXNzD+V83HK6FIYVBjsto+V/nK+eWlYnFiOM+ZOWBwuPPm4uRF+o+BHo26GCx0D
         vU3LZ50emBX1Kf+c81Z8PhW/iFwzyXPbhgrBm7lbpLscIUtYn+Gww5GHZGiWU0RiOKIN
         ntdQ==
X-Forwarded-Encrypted: i=1; AL+hErH7avWsYzVNC/oFI/vBHlGw9NaItHXdNF8YTXeAxDs79pFhy11HS0ZHh+MPuduHXYcnI3zI3KCrhxfqvn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF14vaZhX5f796+h4KOBVywa/9g0srw4uuIkyjqRJfACRH33m84
	TfhxIxZduQ7kZjDBU9ThvYn/lRfiacQf7XIGxZ0utfazrYuR/yhpf5PT
X-Gm-Gg: AZFdTZeeq3JL8gD6nwDmV0wCHVHmpQeR9+iOn+uHpQnnmwwJuZM/H3KcXhtgOkZIMLY
	xOp86BqBfTAV2oJLjy3dcZfyBp0RTcpzLpO0+WiyPVil5myv5jhyxAfbZZJhkSxgBASWKIESJfN
	FDVPuSz7J3cevCjR2MXVQx1wbyUERgwax74D9Yb6LNGqMByC1sjHhdpCm2VTxc/fGKazE96QxPj
	7d3VsMsERt+AsmPP2P5YXEA80cgGNUBwOZazTDPVtcbXIEJaXme8n4KCLnYWhxaSbjOXadjW+/p
	QAjmU/1WYJ2o9NUwWs1tRIq4cRKlarqadnnqAd5arpMKs2FqYZicDy8y9OQSAe3OEm1COCZbmSq
	jyXqxbhqrg8m4/S/gAH+xVP7z8BSe/Bn/3J12hV3GcHuNhnkFmSbzYqzdAprT+0Ks9XblvqOlCY
	+2dINoUmiXhwtiZeOqTHW+CoraoO4nlSQ33wpiBbk95/b+5z91F2ZBUmxyTTftUA0QCcCHnghdp
	Iu+jb1+GfuvbnIUn5yol1RnPRF6nBz1XzNq5SX/DVhjhmdHE3/Aa1wFAHc351e65p3HxYHp5OdL
	iT5/AN3p7uj6bpDVrOuIBkOrYWR9Y7Vfme7MrEnUKM0MEExT7xPTtz20MSbt576GbVGP2Om7s7U
	SQT+vxIc010L0fuTASOFMLv+gvV+xwY3I5tK3Vclz
X-Received: by 2002:a17:90b:2d4f:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b86f73e64dmr6988424a91.45.1796914821610;
        Thu, 10 Dec 2026 07:00:21 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:21 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Thu, 10 Dec 2026 22:59:56 +0800
Message-ID: <20261210150003.853955-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

Southchip Semiconductor Technology (Shanghai) Co., Ltd. designs analog
and power management integrated circuits, such as battery chargers and
DC-DC converters (https://www.southchip.com/en).

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..a0193e01486b 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1617,6 +1617,8 @@ patternProperties:
     description: Sophos Ltd.
   "^sourceparts,.*":
     description: Source Parts Inc.
+  "^southchip,.*":
+    description: Southchip Semiconductor Technology (Shanghai) Co., Ltd.
   "^spacemit,.*":
     description: SpacemiT (Hangzhou) Technology Co. Ltd
   "^spansion,.*":
