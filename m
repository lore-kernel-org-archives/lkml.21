Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796125014;
	b=l+FRg0+oCjl3/eDTzaSqTn5WMhKUeUDkUQCK+VZJ2G0yTmLyqJY00j4eh9EGoQKjQJsh
	 L9PO7FPiF94bhcZjiGOL9jUhzKH5Fk5b4P9TmQeurJuMUORPddo+A6ASA09vsbakcSx1a
	 da40X9toMhaLKcLEFaMdOnKJQLh15Y//1xbs8MVCTF+COiY6396dL/3hstrk/Skjf/Lyv
	 xDv0raaEE8RvG1yhWCqkB4RlMj94Mex03Bfg6jpKLA+mZdMajzrSezvjQn9rSE7zKsCli
	 M1aYcspAlrQNDUevw3+MWpF9clsSIVgVr0b4qPK2qCu0KsMm8bupLqeHAtdzbjFxYWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125014;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HEGw6vfQTPgYgXZoFunwmM8Rrp81wjdnxGK/9Xdu4oA=;
	b=FIRQx0p0sfKKYcgUERw+VXV/9mtQm9JbbyvM64rqqv/8wRsUz4GzpxUURM6D0/GbemWR
	 69kqlqSBKQCOOPFzo4LRj9a2lBxyWOsygQvWSmJM0mALnROW7fLTgAQop0Ia6E3LDn6Qi
	 gibeIbVvFesmiXUyssnOyI+l5sGY95yELlYNXUPES5Qdd9V9CV/jGJUyMV+4v4g5fk3x0
	 lTtQJzMCRpubHb5l7+DKrH30uMcUlol1zc6+U0WzWf1iBQC8Qd8QqLpBVBGZhASkiXmXL
	 uzsJFLZcmeV8Rkf8tKK85Eg/SORCvhR+TFdM32/FxeSyaU+3qkIj7SQNZf2aXF54wEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSU3jE1D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B31606A69A;
	Tue,  1 Dec 2026 11:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSU3jE1D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796125014;
	b=X6Y1hlBHvNcX4ynD/bAVZKB8RGTgawQxidcwSeaRpdbyw8bmnp9FyKpotNQ+s7onfDx4
	 PWevSWSJxhwRunaYTmb4cFYUDC1AV1lRkCFMFISDsgHKXl9LO61+UliqzGQ20Tp4l1GoL
	 GJSYGhewQXQ74OEZLQ1Jx6wRR2gnVfphgwVT8VHcpft+QJTf4GzmRdpZOVIl6mKQyUdSN
	 w4EJJ1h34bdClN61u/N7VcqJEWsSdSY6vPjZ5B0mll/hrB55JPu8t16NrFwnYQ9tsBwS+
	 ZpQsGSYi5H6l7u/IwlJbxi9uKxDhWOLfFiE7ijbOehVMCvicLuH9y7I+yo5/Gqb9i9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796125014;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HEGw6vfQTPgYgXZoFunwmM8Rrp81wjdnxGK/9Xdu4oA=;
	b=dkbQB2Llwp/dhmeOrzS6yZwWKTd9PACSybAhtSqzYIoK9e4ULNEl9V0zJl90ewSYJkTC
	 qUKiuMhPEC7K+IzHHinx9ERfVIgON1HenBYCvbnc3Rck6nQk2NlsS+fGu0XjFfabMJ4wX
	 9hGgGHfpp4WkljMNp0paaZ5fwu6OjmqiOnKuuj9fD9qbz1wxpt3fFi2NR6rbmt5miGJn0
	 TqeZl1t4JjmJlE/qyDFsr8f+cr+fZ9YReAJdL7+sESKp+4zWRd6DwK/c/eN4qPTD5zl95
	 BwzPagCRg55RFS0YiVuwH9Ss9toEM+0vsNU88bxhto2i3xTZ2rWQwo7X+FoqJ6ulcFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 23AAE1F00898;
	Tue,  1 Dec 2026 11:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125014;
	bh=HEGw6vfQTPgYgXZoFunwmM8Rrp81wjdnxGK/9Xdu4oA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BSU3jE1DM7+Y0LXoxwlzy2beLRHL2QqQ7G1nDWMUfcOFX4/4XXbmEJKumTQmpMwqi
	 WucWCSwZb8x56pZE4zZT82zpWEI+FKJw3ES3zSjog6rDwtKmVkd51HR7kvUZspUbLC
	 bIQsmQDNEViuluawnvO9HKQrJj2vSFMg1R+wH48wVxa39J1uiUgy4kF4DCrOqmWGgB
	 qf096rqGDHaNTessvSzoD5afm1b9v+3xwP7nHOqukQYQqNeyxApPBS68GCTfZsTftm
	 zNeWAhmoGfSeiG1RiQHMAFG8Py8utnl59v83jww0ox8WSeGtSJTVuk+lGh1C833KRe
	 m42ly0yEzdhmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A23504ED7A;
	Tue,  1 Dec 2026 11:36:41 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Date: Tue, 01 Dec 2026 12:36:41 +0100
Subject: [PATCH 1/3] dt-bindings: arm: qcom: Add the Acer Aspire 14 AI and
 16 AI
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
Message-Id: <20261201-qcom-acer-aspire-ai-v1-1-384ff2fe30fe@pm.me>
References: <20261201-qcom-acer-aspire-ai-v1-0-384ff2fe30fe@pm.me>
In-Reply-To: <20261201-qcom-acer-aspire-ai-v1-0-384ff2fe30fe@pm.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796125000; l=811;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=Gr03vmQUyKYIahMTA3JNkpz0QTzSavnZBJ+t9fJWxII=;
 b=Qva00M8ZuVF6WS2Pd88G5Y63TUo9kogkeZ+M0oWspwMWRVH4J9I2XxkMfhVO0kQBq1PVnZ8k3
 Tf/Tlo8F0wSAe5s6kQoK8vhVGRabwPq+/5UyPGTUcAZUEh8Hb1UYi8p
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me
Content-Transfer-Encoding: 7bit

From: Birk Skyum <birk.skyum@pm.me>

Document the Acer Aspire 14 AI (A14-11M) and Aspire 16 AI (A16-11M),
two laptops on the Snapdragon X X1-26-100 (X1P42100).

Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a71577958..894316563 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1350,6 +1350,8 @@ properties:
 
       - items:
           - enum:
+              - acer,aspire-a14-11m
+              - acer,aspire-a16-11m
               - asus,vivobook-s15-x1p4
               - hp,omnibook-x14-fe1
               - lenovo,thinkbook-16

-- 
2.56.0


