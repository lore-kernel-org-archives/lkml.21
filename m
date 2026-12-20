Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797772963;
	b=X+DS9QjQH7UjC+2Njpq7YFP90Rae/FmFkY3Edfu7qHZKqL4U8louGoWOCeo7HB3ND7Ip
	 HMCzzF2ScRMCzXmXNu+mRUarv6Nl134OROPaLNsgFt4gZa6G60JjbTMXdQv5ThVDNUCla
	 5P2ZFtCEp2qJWKjr8P3h+oGRQ/jIkgUS4V7fgj8CZrKjPP3TfBJ/qT6znqhhgbUPA7ZNr
	 AEOKkCUI7y22wged3kxNuvxg1hKPOqx9Ct3HxPLIH4khf/Dd4IeQFuaWaSkm+kwGw3WvZ
	 V3oEL+N3FtqGj91YhNlRyJgXH6bK3sisXNIHIChsk6/iv7b5CvJURWdbbwCuyQ17E9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772963;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ier4+oavDIsnHaA5D6zBhpmitC8SDN9Kq45zILV8Teo=;
	b=Sjh8iPeA0uTKR+Plpc0bmFZI2DPnN1CXZhOv5Y8Wu3yXIWPzkyT+oebk4JW5rNlXn0tE
	 PQ2ol2/dHxz83HEvGqb21LX8pZpadOK+eLf2kWteS6MGJ6HjRNbvmRXEgWNkUDqsipIFX
	 XZp1Z0ubbakrIeZvY4gLS1O8wyJ+VaDnzlwfYVi8YVqIHXXeYDocyCD5gLazFRtyooCY4
	 5olCDfyITHJaIb1DQHZFW0eCGvQLLWInQmd3C8PM7DAihoscx8/J82OY7tjRIteM3NEcf
	 uA1r9ZJRR/PrfO5dg1urRwY0IlaJ8ToM4sV0m8zP0tNvJeT8QGylfJcjdIqNZGvjLYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sh/FBg9Z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593B6606A335;
	Sun, 20 Dec 2026 13:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sh/FBg9Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797772962;
	b=ZphK+xk/umfn+uA42Z0mj9mCd9QL+aLFnfwzi423fCZT6+Bp2ZT2CC6ODpw6+2oEjEUp
	 8jnW+YK/23RS68qiPJHpINe9/AoM5YYfM9F0DjEP8TOCCtd9TPDOXecgnOy8Mkrqe09M+
	 rC6BJFaC9QJQEvaytbLg1R/InydnFBKjUmzgYDOR4/qOm3gg6Y7fWew6K4gYDZXNxbymh
	 OEkP9s3qveubRknZhDNm1gbgy/0E/Gzdo+wzRcU1s8W0pGy1TM9kXPVZYKEWp4k/MEFdB
	 ounQoDLkFo3vtqYhwD3iXm+r33keBph8BIuwZslyya1QFPqy0TZkeUtABWZ5ztCmrmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797772962;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ier4+oavDIsnHaA5D6zBhpmitC8SDN9Kq45zILV8Teo=;
	b=n+CxNmVP4rdRjDkk5tY5PEZjOulaXLB/pbKnAhx/0GM2PN7OwsCRJ6opumT9RZpJiu95
	 1uSxyG5+X3zYZMtWOZSGJ5FXSguLPKTzAl8rd3pEXIQrlAqJul1S+iSCDnAtkeD+NiwKM
	 OCf5cpNCPEXoB6P7VHQOCbvnLnm9zE+SO9ogUn+IJlCL9aoLPyd02MoLPYsN9oBGmNmsZ
	 KpWRpMQ3GXbN+ZrOsllRWe732Es5s/Jnz61Ao/0SD5J2bfkRX3C5FmxoMz9XMo9Wlf2wU
	 74zQ9HUnTZk8Z9e4aRizX05Mq6JwBfsG3+w3OHqSqJ1nkiPtcifKv8EEQSPu0nQso+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 679CE1F000DA;
	Sun, 20 Dec 2026 13:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772962;
	bh=ier4+oavDIsnHaA5D6zBhpmitC8SDN9Kq45zILV8Teo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Sh/FBg9ZBmShlHkjtqy3LFofk9TPlJE7oS4eyW7RPuLZYOuDV/PhxkS2KpOFzowx2
	 8KF/tLEdSVnkkzdz3hOEb/V7Qgd0iP0jxP4hvGxgZjdgXMVWQ1YTLNLtE/GhM/hE27
	 i2+HGvzyjw/v8JnyfmNqvtaKgR0jC2b/EX9GhJRMBvCZezPZKqF/xXIiMSgfV+J2kw
	 BY5ouzIlI1Q96N8H32S6Tpb9S7lad/jFz/teyV2o8cJtLxLjHhzLQ0EmkdyJ9fQMzP
	 zuEuJ+IMtj6rH8I7CC8Jxi/mkOPtAUXxIMneHBPc3vkpt+/dmuCl7FX5eJMo00tUHc
	 C47lWrsOZqsFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E749855CC7;
	Sun, 20 Dec 2026 13:22:41 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 13:22:39 +0000
Subject: [PATCH 1/2] soc: amlogic: meson-gx-socinfo: Add SC2 and S905X4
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
Message-Id: <20261220-sc2-soc-v1-1-0aa7688ec65a@gmail.com>
References: <20261220-sc2-soc-v1-0-0aa7688ec65a@gmail.com>
In-Reply-To: <20261220-sc2-soc-v1-0-0aa7688ec65a@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797772960; l=1003;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=bushgg75THjJhrIEXysTPF87zV9h7uLtHZqMGktZpXU=;
 b=xfN1xKl0I8s8HSo8UDU2tvWVoxyJD0pcw7iKD3B25sDwGJW1bg5pcwz5aH7pC3daMylZVAoWR
 7B65gK3kRmcBXEt/paZgygbqfVlJrMUpWapZ9AjIYd95wEHv3WIQPg4
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

Add the SC2 SoC family (major id 0x32) and its S905X4 package
(package id 0x2), as reported by the chip: "Revision 32:d (2:a)".

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 drivers/soc/amlogic/meson-gx-socinfo.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/soc/amlogic/meson-gx-socinfo.c b/drivers/soc/amlogic/meson-gx-socinfo.c
index c20f685e56f9..5e85690c60a6 100644
--- a/drivers/soc/amlogic/meson-gx-socinfo.c
+++ b/drivers/soc/amlogic/meson-gx-socinfo.c
@@ -41,6 +41,7 @@ static const struct meson_gx_soc_id {
 	{ "G12B", 0x29 },
 	{ "SM1", 0x2b },
 	{ "A1", 0x2c },
+	{ "SC2", 0x32 },
 	{ "T7", 0x36 },
 	{ "S4", 0x37 },
 	{ "A5", 0x3c },
@@ -84,6 +85,7 @@ static const struct meson_gx_package_id {
 	{ "S905X3", 0x2b, 0x10, 0x3f },
 	{ "S905D3", 0x2b, 0x30, 0x3f },
 	{ "A113L", 0x2c, 0x0, 0xf8 },
+	{ "S905X4", 0x32, 0x2, 0xf },
 	{ "S805X2", 0x37, 0x2, 0xf },
 	{ "S905Y4", 0x37, 0x3, 0xf },
 	{ "C308L", 0x3d, 0x1, 0xf },

-- 
2.43.0


