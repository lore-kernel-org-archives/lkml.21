Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677956;
	b=mRZisl10Uu1XzmAK/7qLwHNW4zet0YDAp04JgPo1uE8jNYxu9El19xeb31/LXjzWQfYx
	 CzUwTtYYmr7zbHZBRm29EGTrKXnCv72SBrS1/PITNHTKyfWsYWj312y298BjzXwjlDGTv
	 mTVGdU161O0GZyo+GfcEN8XxZQkWR+K5Qzw6fYE53jN6u+g1RWXOn4WMgW1+Pv1VM/uC/
	 EHag0qsm3T1/Q2QeKvrDpWRVWwRRYnIVsXSPr29AoMMaxJA453ydTxlvaz4AePBM7Q3J1
	 gO/+fAn1eik1RZY16nnEieTDuJqCYCJU+gl1lu5dCWe9szAhTLov8pv0YoeP+J2swMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677956;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IN3RIjbG7uNf+jhNqctfYi97zZoE0rWriazcuc0AUU4=;
	b=iLTh4OVrLj3gggp0x7BYVJ/+CNhbjScfCU6K2++FuDz/XwIVIweRWyip32vGFvAuLK/o
	 1kM5M02zJk35nNqG/N3+7zD2jDN/UQHLxgEBnciwEKo77O2I1jBoqpTGtBUGz4uOSvfAX
	 qpjM/8pM0LwsLyV7BZk2Ec+B8kYmjVwXXnQhENS16o5c1qB4ZTwHcMMQPChT6GYzCFwyr
	 3DTCSwPcA5K5BVbE5MONZwSpdDImAnLq/D9KBZKv4JuhKc9LMR8cocNE3IWm8b8JdrMS/
	 FmD5uA+UUKHLeCjVMAvUU+lGg7katZByyPiyqtSj69tciyIv5tsCUIGD2DV8fTrTepQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmpoGcHz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878F4606A334;
	Sat, 19 Dec 2026 10:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmpoGcHz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677956;
	b=uvEaCSZb+1jYB+rWA+IHHgQRAJ+/Gm4Dab87lZLsiNmaD2hvPZ49xSGokrX4YUU4UxLa
	 Jq1sgizeA2bQOm7YNE7MA7RbovxUexSCIhBuOSN4B+zaFxkN7J3gsiObkY7ypfVh6Y33O
	 TmA84HZPvrYLcRqzdjL7iTFRzF0OhVvdI60Oxw639+P4QjxhFOsoO54oGzvx2YdCgRi9V
	 wvD3K41oWFJxx0zWYGBqEh5pONZ1s86P2quDxZSvoKAKzb/VuMnl27911F6aTv+hZK9m2
	 uP+thdSWJiB5vMvrJFtT4L8j47811s30LbSBHvljhpIqXDDWjSH9R1x0JB/ZYUQlmFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677956;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IN3RIjbG7uNf+jhNqctfYi97zZoE0rWriazcuc0AUU4=;
	b=Gb4oZXwxKRBRKNHvA1z9sA1LX19TuspRePru/Mu+06SIHNXFbKjXO/h6q7Gxr3s5nASu
	 hhpgM30GtYWhBaeYd8g/Oj1d87Qbtx3CrP6yMsR54SbuMDd4MUPCVFFCP9dtQwU1lWPhj
	 tk/0+I+5g7fq5lDXaNuCioSQNUXkSuBMbRS3DUjyarT7O6yH17M/VDKAc7v9RgAATgFyv
	 tmtTyOeaadlbm623vS8Aie/oI+ZB/lYtpXEq4Km6Rbo683jb9LWrADiNKsjZcVgm/Vcsb
	 E8mo9GYhh4hKxZkygscRntqHdvkF+qKfDVb8YBczwWaDRcVzb+bYQkCs7M01U5TEweA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1E261F000DC;
	Sat, 19 Dec 2026 10:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677956;
	bh=IN3RIjbG7uNf+jhNqctfYi97zZoE0rWriazcuc0AUU4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZmpoGcHzkW6L07J7Mn6orE7WE9lqSfqFSPACFLVUcNsPjCEQjanaIv7xIn9wEe/Oz
	 HXWNTHL5qpCL1RYphr6N63bOPfJGktATPDtUUbHkkEqNnr4GLj4s4mkkZtsP5ezd5R
	 ZaqFgCdG1Bt5pOQoiPEhHWdZILSc8j/ZYdCU4yPxNtJ9mNwpYvc0uv7QgqZ9K+W9c0
	 q/MgyKJlnn4gR4rRjiYYgg+aenuIdMzj0fK5RJ+5XlQQXwiAKaY7pvRgNJ6FQURh1u
	 ZKrtLlqQrzaZEfOG3LPgul1tI0BkeFAAjPbEQILCX9SgpBFzim38IqJtCnh2lRREeQ
	 1d66aO8hNKFtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F5FA5582A;
	Sat, 19 Dec 2026 10:59:15 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:10 +0000
Subject: [PATCH 2/2] reset: amlogic: Add SC2 reset controller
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
Message-Id: <20261219-sc2-reset-v1-2-74419932c585@gmail.com>
References: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
In-Reply-To: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677955; l=998;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=R3TXDkbVHF5BfVNBaBZS0aXxuP/txnayo9lX5jq29Vs=;
 b=9jywfUpanIlmKbuxen1laklNzrFpc1q8dEBnR86zDAPCHDm4T2OBnXSJ0XP1OBWBqg/153hz9
 kygEWQLqCLHCR+7qh34H7m0kaYtwbpMNSuA5jNxGYxW6FKhC6jfTSzl
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

The Amlogic SC2 (S905X4) reset controller has the S4 register layout.
Match it with the S4 parameters.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 drivers/reset/amlogic/reset-meson.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/reset/amlogic/reset-meson.c b/drivers/reset/amlogic/reset-meson.c
index c303e8590dd6..1243aca35b95 100644
--- a/drivers/reset/amlogic/reset-meson.c
+++ b/drivers/reset/amlogic/reset-meson.c
@@ -55,6 +55,7 @@ static const struct of_device_id meson_reset_dt_ids[] = {
 	 { .compatible = "amlogic,meson-axg-reset",  .data = &meson8b_param},
 	 { .compatible = "amlogic,meson-a1-reset",   .data = &meson_a1_param},
 	 { .compatible = "amlogic,meson-s4-reset",   .data = &meson_s4_param},
+	 { .compatible = "amlogic,meson-sc2-reset",  .data = &meson_s4_param},
 	 { .compatible = "amlogic,c3-reset",   .data = &meson_s4_param},
 	 { .compatible = "amlogic,t7-reset",   .data = &t7_param},
 	 { /* sentinel */ },

-- 
2.43.0


