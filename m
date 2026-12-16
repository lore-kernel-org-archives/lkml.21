Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411243;
	b=mllT2s6fddgfwJkNUqaP38yd66vH94azPz+aLq7UjKD55f/MpUQzWADaEsb5rNXurQ/i
	 9+X3DEVULwWkvZPhnh/vHzyZAQ2VVrcTzMTaJCO34gJxCQpoBbIy2mYjkeSTWgwTpxeSv
	 grmFhdl+FYZ0wqzNq2k7ujuMgH1GaB2QeLmAZn635BC+mhQMgIyCR55Cvf/9Mn9a+ko39
	 7OXSTuC9b8Nci79i54E5KIsEGmKx9EMk1jaLddtBRpLk2M3t2AQFG5724V8PRFD3JMr7Q
	 dEJ4VcwE0XekR4QMwWyNwTuK1NuUzbmKJIJOLPm30qgkw+y6uzr53wfC4+jMKtUiHKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411243;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=SutYobSCtq46d5K8EkV4HBLhUepdj8gO/YtdLfTgqfM=;
	b=sE+I4HirWYpXM+ojqy/yIfpD3ZABaWNT6rLcjbbL25XvXftUVOW0+raNsXJ1kDZ0oPRJ
	 NGbiaL4+ChBXuToQ9pBWsRZnEYopyvn7GeUiRgL03TUnioBam3OtaGiqWjkmdEjWoIn8w
	 9U1jNljAbVJo76oBOCw936SGvyXzZfBMTe4/w0sDWKXhoPjzTqmiNNZBOYDupGWuvnUae
	 1wtNb39QaI03a1k+ySCyYMVspA3Nb7hkXhlW4g6qLUGaKVyUPlhLL0ofYLdNLfBdytmMN
	 P8MdKbVOB0hV8BD2eNN0J2jzVJAUB9QH44ZvGsOPC5M5Dp3ftTheZ24W1JeNm5cID7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=jhkEoHlM;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=QDG6ZOwi;
	arc=none smtp.remote-ip=54.240.11.30
Received: from a11-30.smtp-out.amazonses.com (a11-30.smtp-out.amazonses.com [54.240.11.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C7D606A31F;
	Wed, 16 Dec 2026 08:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=jhkEoHlM;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=QDG6ZOwi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1797411241;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=G/Sn3B+NPaUiQZeXzYx/N9kma32dwQPV/xwJuxU9ugc=;
	b=jhkEoHlMGvFp1slXO5+s692EhMLo7KLyf/jRNxTdqMQZtJGE4U8AdL627dogISjo
	o9VWtzpf75BeNbdfucfRNhvaISVjH7YaQCBXGMVr/pQDNbh+dPs8fxY2uhF3aL34nw9
	nSlQEkPCAQJ/Q0CEAT/P/OI6vAC7QGx0OdXnelOQ=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797411241;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=G/Sn3B+NPaUiQZeXzYx/N9kma32dwQPV/xwJuxU9ugc=;
	b=QDG6ZOwifx40GeA0QEB51cNjdsggGO0FJ/+AKQOrZ5y96ukBHw1Ig60DPtcIklg0
	TWfl1uL0ldY40Y/NUAZTJUlqyLvAWMMAVy5wweVTOFXfIY8FC6N1sam0epD48wJyRVp
	3tzsEisNrkjOdm9iAuzIuW6f3dN/UUaizY6s4R+Q=
In-Reply-To:
 <010001a27e0e3481-db7b50b1-4620-4934-834c-39d8da0356c8-000000@email.amazonses.com>
References:
 <010001a27e0e3481-db7b50b1-4620-4934-834c-39d8da0356c8-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1.windows.2
From: Arthur Saylor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	shawn.lin@rock-chips.com, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a27e0efdd3-0af7a4ce-fcf9-4c1d-b38b-863add0dfdd3-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 16 Dec 2026 08:54:01 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.11.30

Register the vendor prefix used by the NLnet XiGuaPi V3 board.

Signed-off-by: Arthur Saylor <me@asailor.org>
---
diff --git =
a/Documentation/devicetree/bindings/vendor-prefixes.yaml =
b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06..de58f84 100644
--- a/Documentation/devicetree/bindings/vendo=
r-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.=
yaml
@@ -1214,6 +1214,8 @@ patternProperties:
     description: Nippon =
Ceramic Co., Ltd.
   "^nintendo,.*":
     description: Nintendo
+  "^nlnet,.*":
+    description: NLnet
   "^nlt,.*":
     description: NLT Technologies, Ltd.
   "^nokia,.*":
