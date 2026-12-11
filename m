Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967581;
	b=H6KHjMb/UlWVMQBFdy1C6rdzemK1e0B3rJs/dDYs9RGXgAHkQZLYVGkRYgwJJmHJTKCt
	 qKn6VCeptwWl4OmxwwL9OfgeOX4B3TjmjO6MnyZxAb6kd6DztPSEgm551ZekzIo0uUC52
	 Cg7jbw8rXU/CiXbkk+uB5orRVnuGv9g9HyhsOOwOX17KKK678yAW6p/FQ3gBfy0NjYNle
	 x/TRkuhmPr8Sc9l2TGpzF1snh+Iswu0tHzkIsd8vzAtTMjc6cWHLTphpwhjn07WfrhBJr
	 MhE9/1Ku3fBuJ4QHVEaWP14iCv9LonrlvZB2a8Y+Ilm1MJ1XF3ZdLgAELYUAoF176NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967581;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=L7JBtvUUVN+RqJl0+RUNSjC1+4wATxANPQfqAMkRUmc=;
	b=efNvJMCIiiuKwuikxWlMXZk8odmgP65OhXIJAvd8pUwgBuxskM1uc8OklBJPZoQ9RAhd
	 eneDlZFKBWNpFI3HYnHRmNhP9gb/CmxCLDuPZ1Ao0KfJeu6WzaZ6s2bygQkLCbvMQtSr4
	 3ZTFCuSDtPk91BNFBtcIh00BzdeNyYkCwEPM2rHNDFe1c/3adpjwpp5fdE3KzD0/7/Rjr
	 tw0zcNh3UwhoY+5ro9n1L9q9uVqxv+h9YcYad0hliKiswBuBgj6y3aj9QbxSsIW0LD/TR
	 VVxbSgXbCjosIwvUiFE/xAa0loim1nAJGHXL1wHlx2gKlCD42IEf/YFpe3ltsa+lghg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b="QLRXOJ/g";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=BLRhUiRS;
	arc=none smtp.remote-ip=54.240.48.52
Received: from a48-52.smtp-out.amazonses.com (a48-52.smtp-out.amazonses.com [54.240.48.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC86606A31D;
	Fri, 11 Dec 2026 05:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=QLRXOJ/g;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=BLRhUiRS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1796967579;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=xvAi4ArKVRJLBIOJ1P5FLUQnY3t0RbNEdhqZj8xPzXQ=;
	b=QLRXOJ/gUnRUfAddCU3DXUOeiRgsPdWBFWpIlZeW70XV8PXPTWvEIJFUB1cSW59e
	QbCaFWhHDyNi5RAv1sTX+UCcI7p1MgdbKA7F4FzGT0dF0FvB2ozHQuzVrdxx/nj0lIy
	SHlAoz0pkMmr0ZvAEDGnuq+UeNQtDSGdYUwHLBuY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796967579;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=xvAi4ArKVRJLBIOJ1P5FLUQnY3t0RbNEdhqZj8xPzXQ=;
	b=BLRhUiRS5UfExldN97KnhHhOzD2jqTnmLn8A4WGPd49XDpIELwqwyFPh/RiAwWc9
	GUb8wXT+CE2eRCXLvR5fpXvGNPL0DwA+1vDAi6Zei9FasRyIRZ0BN/xQib9nYfl+sax
	Ip7vZYk9w6bMwNb0OYRA/JOZXkwniIR21b1+FCV4=
In-Reply-To:
 <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
References:
 <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1.windows.2
From: Aethersailor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a2639d3f60-47c7b7c3-5ea6-4f72-9c42-17811dd2e7c8-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 05:39:39 +0000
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
X-SES-Outgoing: 2026.12.11-54.240.48.52

Register the vendor prefix used by the NLnet XiGuaPi V3 board.

Signed-off-by: Aethersailor <me@asailor.org>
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
