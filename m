Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086544;
	b=BmqDqCuuUV17pgVxqy1xANya3oEzNPzYj9iYl7XPpR44DX+voaNGPBFRap7zH87D3vEn
	 1uS76lFD2UFkGpi5nZEbV0RVouv8NwxOBWpPWRVkUros36VVyVvq+Div/ZkZiqiHVbtT6
	 IInIQCun5mWw1HrW1BiO3bbpUJM9aIP2pftXcsCYkT28vqnuRkzmSV6NAHCJjDRHW9T9a
	 gWelAaWe6HvOMHrdmPzqZWOV30Qet+ao7BdHehYZec700Bztcope2H3cQ+m2DOaVIopCZ
	 AeGHPJIYRwVCwjq8UxWR9UWEpfYJprMplJbR+E64jz9Agzv3QF/tOzvGFoTKq7ELBKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086544;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=rLJ7QyJLhVaW0lDzF68D45ldqdLp19K+6/9iUm9Tbeo=;
	b=BEgnJQXdjxqBgqjX+Xv5j2gbPrgA8tO/CegmgLJ/vC8GhJBzL/9hDOesHi+wFsHFStb5
	 veMCbfUOfv27NXrZvxqLt7kQabd+mefp8s5B/fTMfnMR0yDjSC1hq66wYYRiNAWGSQ/nA
	 TTk5xLR7Q+AgZRnXFjryAsW+/C2tkaV2UeA2ymPkwtnERJultlm0qvww/Jex5749tntD9
	 AHS6433KD1gUO08JQSI3FFjX4jw2dPb8mVk30SSTRjaMegxn10Jl/wHeV8q2/CqPt5O+j
	 Nh57iFnemnpdET+Pi91phLwyD9U9oDlqNaYHRUc2kW6OExYIROEoLKzxOyj8L159tmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=flL6Gdsk;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=SvBpxP56;
	arc=none smtp.remote-ip=54.240.48.64
Received: from a48-64.smtp-out.amazonses.com (a48-64.smtp-out.amazonses.com [54.240.48.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947C5606A31A;
	Thu, 24 Dec 2026 04:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 947C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=flL6Gdsk;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=SvBpxP56
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1798086542;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=UHvP5meqG1/OrdkVfkt6USNGWWL/zgZAWVtCGoK7u0k=;
	b=flL6GdskfnSWhEB5xg9DyANrWQ2ph02usAOXqjkLHOTRaOefrDLn0GHIDXK8ow1e
	xBN8IHPRGExrqGsj98J02LLikDYMma5xQh8vH3VK2dFcEPZY/jChLtmSqBh/+uZ44ok
	XyIjsFyPJP+Fv/NKXkcJ4hzKfcsxra6n0viMkTc4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798086542;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=UHvP5meqG1/OrdkVfkt6USNGWWL/zgZAWVtCGoK7u0k=;
	b=SvBpxP564YCaCd5+Qp3QiP0FvJ1U5IAg6613frYlKKTNWQmYPZLCTMJHNX4B7TDJ
	BzAahStdFD4w63BxA8xdGPPpiEDdHFKgIdgEKGXEfhuGozYR7DotxG5kN1S6RuiN2L4
	WP/+2R8uRb2+tCFY9Fw2Jb5lOSLGoVtqMEUZfq1Y=
In-Reply-To:
 <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
References:
 <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
From: Arthur Saylor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	shawn.lin@rock-chips.com, andrew@lunn.ch, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a2a64f4437-0375b3a5-9d5a-4c78-87b9-9848ca503c0e-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 24 Dec 2026 04:29:02 +0000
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
X-SES-Outgoing: 2026.12.24-54.240.48.64

Register nlnet for the community-developed XiGuaPi boards. The
project's original firmware used NLnet as the vendor name in its
build system in April 2023, before the V3 was introduced.

The letters NL may be the pinyin initials of "=E5=8A=AA=E5=8A=9B" (Nu Li), =
part
of the organizer's online handle. This derivation is unconfirmed.
Keep the prefix used by downstream firmware to identify the V3.

Link: https://github.com/6ang996/lede/commit/55e5e8244f668e983ece3891b2c6d2=
9aabd02922
Link: https://www.right.com.cn/forum/thread-8302811-1-1.html
Link: https://github.com/immortalwrt/immortalwrt/commit/edf9154f6d2436da3af=
2d66606044c3ed8401639
Signed-off-by: Arthur Saylor <me@asailor.org>
---
Changes in v4:
- Clarify which project uses NLnet and document the name's =
history
  as requested by Conor Dooley.

diff --git =
a/Documentation/devicetree/bindings/vendor-prefixes.yaml =
b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..9f41e283f651 100644
--- a/Documentation/devicetree/bind=
ings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-pr=
efixes.yaml
@@ -1214,6 +1214,8 @@ patternProperties:
     description: Nippon Ceramic Co., Ltd.
   "^nintendo,.*":
     description: Nintendo
+  "^nlnet,.*":
+    description: NLnet (XiGuaPi=
 hardware project)
   "^nlt,.*":
     description: NLT Technologies, Ltd.
   "^nokia,.*":
