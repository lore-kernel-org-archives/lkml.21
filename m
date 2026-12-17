Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495752;
	b=fvyz1Bun9DLF8dHzUISns1joqQ23ZO5GiSJKMFTltS2MqdJFvXvrEeOU6yjvsil1PdwI
	 40+moaMJLv3PR8R+loxWq930O3scMVmwWRNALY2Sb5w1/MxHzYXSbiSXBryVzj1UoPxqj
	 i17JrYDd2yhSj5DKB8cA6J9EoikHtvrJ/PpZ8ge69zwpAPB9EP4spZ+OOjb7Cdsyebabu
	 Ox7DmulEP0kgTQQq1BkftV9iUyxwZScOaPgu8fQK/tYGODj6rkR5FGpe+yY+KfTTlF/7C
	 FVUNgYhP9NSnx/BBdJUYUUQhV/VwZ1vR/4+nR/hoNYSuaKVplZIikyBORPKWskXR5cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RS1WFRJBHMn30Cl/m/Ygwfm8NbN+QjxW8NhD1Qz9OBc=;
	b=v/AAPrAftkWc6x0TPUHMU0mgNJkUGtSWvmYaCpnz2ypojgg++IyG8e3lXIEKeiDsoBI+
	 /z+Ok0kKzHCzBdg2HzJUnyE+uvhM/OT7vpvfPl778g71xrDsfOCTZ8d08NjSNPqDcmmOK
	 XfRyTjBkcUnDhBgSnczNdEEdA9VzEVUVn3DTmjr/7UJNk9xEbRmCpoYjqdFuxVEJ3neG5
	 3zLoS5LKxYUYsh6ocvk9qxIilT0C1/DyXFpeCV+TQ1fNKSnCCa/QcPuihuuf8U2+5WAdE
	 VljLwWhxj/CcYV9uZzuonh5xHbzPj01Lu9rc7PBOL805P7VARX0gMOjTZ7tF/d1BW2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyTVs+IM;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830D9606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830D9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyTVs+IM
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8ef7387257fso25971b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495752; x=1798100552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RS1WFRJBHMn30Cl/m/Ygwfm8NbN+QjxW8NhD1Qz9OBc=;
        b=wyTVs+IMrKmmBxlSyjziRkaiEiRyXpOERmRGSVkpli49cLz6TNhtvKHVxYr4CgQ6qw
         LAQ2QfQLgkJi2iOuWdoB3zcAEu0TcvOsnUzMVHgy+a0DarUrSBH6wJH+45PAeOSmkREc
         1SCC8Afr7WbFSVqzc/fi1gsHMa8SctX9bD4vA9zD3fqlFAEFGHEo4JNDd8PFbqRZMoWO
         1moMGqo/hnUViBReUcjZ+7JlM0UHqprdDZSL9uN7F/VEicIwbHe8Aj4tdCSOdiG0nlNB
         0ZE5/Tx4nvYIvclxnJvFwYvEDSzW570Vdn5kgTp5HOYk3vBEtaMzNlpDhLnENgLziZIX
         in7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495752; x=1798100552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RS1WFRJBHMn30Cl/m/Ygwfm8NbN+QjxW8NhD1Qz9OBc=;
        b=aOdrQNpf90UYWmYYphFL8M1CaxGtcOA9+aCDw5JbdYMHH1+lJKw9Yc3ugo+Va90jep
         vaT+fUloDmISea3dmx19eaBRUaidpj9wH6AUbaelKPKbttvMxXbMa9auUuUrlWNeT6ol
         0Q1Su0/XHDv4ZIqsH2+Mk9UqWOPpALoRkaixInBDMGJFkj9+ndUbeaHjaexZlARPz5ZR
         TSMphyYrUWVeYH9U/YI+d/tok5l+YdelequyTyO4b1yefN/1agJd88SFr7lQ2BlKqJfI
         qfuWYrw31lXBMY4FilLQoDQnRk5EsbRYGqxBB2LPsKCnF8SWIyeuGe5vcbYiSU34ZoIp
         8mWg==
X-Forwarded-Encrypted: i=1; AL+hErENkz2Jwgni7YDVWIJel6R5CIOaP7sEp8Niv4ltjYmCPaOWl9U5wUY+KP9rmEpFuJ8EcZ8HqHi55IWjoSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgrSHE9/2qUIUK4glEuLuUqC9wljgMJJKT8G+CqEklHQsFMhdZ
	gupGyw7H/j2zmrw3w+asUEWQVwfKvQEaS8O8RFOIz6FkEXQk+nti3G2r
X-Gm-Gg: AZFdTZequUwdmUyKNrpyBoqusfX9ZfSccI5rJ2xky8rtz8nE1mp0gdSAre8yl1g1saj
	Ewjl503mC3VtSnGDCDshqMHEt+zwUEbGS/2KSHXwGAakUjJnbTnCGMbAX+HepjTgWcgWj3KVMHh
	JSEOkPezmDKGdRX0Qm1GVcvG1HyKO4uP/mDd3u5On8M7QMgujLIePt8/VR3krXR+XTEIK+gvaMl
	r/KSB9taVDifMu0emo6ybYvDg0Ta95uyq0U6ZNMnwOcpXBAHo79Dw1l1uoxygzXaqTHGV0R9teM
	4LIHp/XZPk1oIMqaq7fsRctjWrUAAj4lXc2KywXcsbkEVdtNEXq6hRXR3CL9BTNa690t6I6mSmO
	TxlFbMtlaRI7ZM2IhmbtCHK6n6KTUEQ6ZOEkA7i8pt/4h7P8kGUww4cth6/pqaK+9ilJFUGuOp/
	i9dntY933VhiCIMIzX/OsZ8PsRgsuJ7CRQGxJrEmoNi0Ire+psRhbqFwWRfyCvKk16KIJk09ZeX
	3Q65V7ga/h5MUy4lKNG7/M4btXP4YqaxYoS+le4IMGecSZ2jFyIQnQ83pdzO/Fw1gohbNSRFj8b
	ox3kEF8z42WH4bhBG+h1ZhKR6rL42CtOQwIQP2qjd0yZGMFHbGLbLA==
X-Received: by 2002:a05:6a00:c2c2:10b0:8f1:a677:decf with SMTP id d2e1a72fcca58-8f20bd0c28dmr1110751b3a.0.1797495751782;
        Thu, 17 Dec 2026 00:22:31 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b07:b1e0::a60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm7417094b3a.11.2026.12.17.00.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:22:31 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	fshao@chromium.org,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Alexander Sowarka <alexander.sowarka@linaro.org>,
	Alexey Charkov <alchark@flipper.net>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Rudi Heitbaum <rudi@heitbaum.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] usb: support the Xiaomi Elish onboard keyboard MCU
Date: Thu, 17 Dec 2026 16:21:55 +0800
Message-ID: <20261217082218.451648-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The Xiaomi Mi Pad 5 Pro keyboard cover connects through an onboard
Nanosic WN8031F MCU. This series describes the USB device and its
supplies and registers it with onboard_usb_dev. The board DTS will
be posted independently. The functional HID driver is a separate
submission and matches the enumerated device by USB ID.

The duplicate pinctrl ownership reported for the v1 board DTS will
be handled before the board enables the MCU node with pinctrl.

v1: https://lore.kernel.org/r/20261210025628.3190701-1-liujianfeng1994@gmail.com

OpenAI Codex helped revise the binding, USB match and changelog in
response to the v1 review.

Changes in v2:
- Identify the Nanosic WN8031F MCU.
- Use common pinctrl properties, order interrupts after reg, and simplify
  the example.
- Name the USB vendor constant for Nanosic, per Fei Shao.
- Split the board DTS and the functional HID driver from the USB series.

Jianfeng Liu (2):
  dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
  usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support

 .../usb/xiaomi,elish-keyboard-mcu.yaml        | 55 +++++++++++++++++++
 drivers/usb/misc/onboard_usb_dev.c            |  2 +
 drivers/usb/misc/onboard_usb_dev.h            |  6 ++
 3 files changed, 63 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
branch: elish-keyboard-usb-v2-20261216

-- 
2.47.3

