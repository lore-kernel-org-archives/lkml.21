Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200258;
	b=ymDGZnb5JvPhkLQ/k3pY7ZEkpKZ9FOTgCXHm2ywwjDLr776R0QMvVaeKy52ANiXUmI29
	 rlJYX0hQsK7Z2oDKKAMaG/cF/cRgPS8pAkOKV4QSm+ZAI3ugn+eC4UvY5xuXgP/toQ0lA
	 OUyz4gZp5vpku+PnsHBTIc9JvJvuBS7jr1Xbt9unxBGu2CcfDhu5N+IpuwYqGemNkHXH9
	 +IxD8YSSuRy9FUR5l62l5Sy2N8K3kIm08LbGExB+rViwt3eab/6SE4ybb0qp74cq8Tv9+
	 H2aygdPAs3ZYgLGGrsY4aY1m1/XetAtc1bpLlhq0alMz+UMxQ2E60tSv26gyUmBJdwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=usrIQvQNEIem2rWOCZRadEOJPqrwrs7fJdzurTUTwX0=;
	b=PyppM6oz3NlCXbzHG9EVEFnZdGUaW7Ld3kZvRIupqX+890izu0g87VCKO7DN7mZjTJxO
	 v/WhA3zoYP8lqWrnqLpb1vYfSeS5nETfI7lqpGqrZaBq/VkEwA6V+/MELFFqheaJL6PXn
	 C5Jr0b/MefEXNDsTuno0tAiwM2RXxoNyWpHf4/ynrqGhSJdbHqWtTsYNemnTqnwAujZSe
	 QmaCIO+24Si/UxmOuewrUM6QrPmFXFDfR8wH7IVFBp741JxCO1XhVfKyyXkds53HEkk4V
	 kXwd9+stsUg5F5u8Z0gFmsuvsUxC5ILgg40YpbmySp6ZDCxCuceK59rYxZd5Le9igkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2J98Udg;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C87606A337
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C87606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2J98Udg
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce104b9bc90so589602a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200257; x=1796805057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usrIQvQNEIem2rWOCZRadEOJPqrwrs7fJdzurTUTwX0=;
        b=n2J98UdgLDgzJIGVS9EqnAurtCa+3Nlr9rYJ7z/Cq4PuemRatfCzhT/KivOcvTfqqk
         mXHTRofirPm2avkPjm92ePKbKiKz8bNS9p79qgLwyv4lOXvloOXgaMe+rmb/Hdh1NveX
         +Xrsw399xBWzgdRfhHVdWAck83dq7UFP1vmS3L4w3MFhyaLB1alCvMSypsCZBGYJt9Z8
         b0rIVQccqHg2U/wvwiK8AROatpA916LjT2np9yqB249GUFiPmKSP83hHaQPeuFihqWdT
         7Tv+6ajZA+/WzrUw/7t92p/W6elQNBs5XKCfipErrml15Lr0xNRVRbfyWkJ/3PkD9aBG
         Hj9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200257; x=1796805057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=usrIQvQNEIem2rWOCZRadEOJPqrwrs7fJdzurTUTwX0=;
        b=1dHgv33ePvc55AIQq1sQvuxJQeoySDRC5/iq15GVjbdg+XquWx8tRd+JawQSylM0D2
         I5tgjab6shxAC+mk7jbnerltYhoMvRY3wgsBbTu34AHNWuImfUqL8tqeAywkHuom6EpD
         9anY7XWekecoxL8orLs+qOPc3AEHPr711Vw9QMHgxlHFVdZq9AN2xAIHw3gsuVbqBdXB
         D4kvHZvCj/RlGmTUxd2w6taCZ/VYjWnOiyHrn8fswggQjlMjwBdu7hc5Qw5ALrkOIuGc
         QrWFZX2HDqGBj/EzTvFlXegD2tpzOOu6ttoD4xc1fex6jsvXnmauOSvn3Z08mRcyptY6
         UnHg==
X-Forwarded-Encrypted: i=1; AL+hErE+LEVp0sF9HiEsUI1PIKrIUBKfd8boE1V/jSv7nJt1jzSYZ5H9yh9z5eI78xdIMsm3haGQI7sGR7wi2JE=@vger.kernel.org
X-Gm-Message-State: APuU4Z92IJC/aKyabPrkMakCuB4GaCpipFL02upko1ldrtC+guqCEFfd
	9Hj2wS2NhF1w8WiPO1akRCGAnW/J2RD2eUIxq6TkbrNCVC0oq5G8X5JX
X-Gm-Gg: AZFdTZcbyozmfc5e4YRXJv4uKaHgGfrgjLMVfuurLFDlZWO7Rbc65hbNfCa7c8VoX2t
	Q98PHp57Ei7hAFFVkLQkigP7pkggNGVE5boeJOe83MIZMtNEqSIiyPHCnbUepUf96Q4dFBmP5kk
	hcd1ahItB/wz7p8R2DAmkGabhY5blu9lkNYe6G18bsCQk4ZbfKytuu9e385sUjmTY8Ge6d0HhDl
	6xYGis69y85sPiNsvOvjorsyuMe37JrTyNQgJy/WIDu/AWel7idFxhx8wWWZH9RRpp2ekSLbE11
	T2c2kho1t9B+XpTtLJrYp5q4AsaW+WZspSBHggR09X8IFlYq7K9EuS0T8u2CuaLM1tNn/LizdNk
	RwoAtyxZNb9eg50nwppl1suUtHJIHUoim/FLwtLSu8yhUQoI9REEQ3keCVnDrJTwbZu+gZl5Iik
	93msCtpq6K/Q5vSpl8i52uXsFya3eulkI9+aN5bj+Dapj1I8OFpZ/HrES5+7nDQ/7rqJeWj7jm/
	7GIdTIQpAgY6wi2PlC0foIAknIIfNeK2oIX9GguDgOaSiq1/DlL9o0K75hW3pxiuh2T4X4wqs5j
	dP5bToyS2UDfMyKk6ND1BT4ZRM4t1n5OcZAxwA==
X-Received: by 2002:a17:90b:5546:b0:3b3:c44b:b779 with SMTP id 98e67ed59e1d1-3b41c935639mr43255947a91.46.1796200256870;
        Wed, 02 Dec 2026 00:30:56 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.30.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:30:56 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: add phytium
Date: Wed,  2 Dec 2026 16:30:44 +0800
Message-ID: <20261202083046.13304-2-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202083046.13304-1-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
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

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93..374568acb2 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1331,6 +1331,8 @@ patternProperties:
     description: Phontech
   "^phytec,.*":
     description: PHYTEC Messtechnik GmbH
+  "^phytium,.*":
+    description: Phytium Technology Co., Ltd.
   "^picochip,.*":
     description: Picochip Ltd
   "^pine64,.*":
-- 
2.54.0
