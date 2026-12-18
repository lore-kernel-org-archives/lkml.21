Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613673;
	b=aYHDHU+twS+2opia1/3kU3Xli9E2UkmsG+/GVBQz/eUamNrneMFcMzcua8CMWQpML4tB
	 OLlWoxqDEpggI2Vspccvw96Xxkj+YqHRz9mOCr7qjhb+IBnpez3YEjJM2JGacSOBnF65w
	 yjhoQwapiHYbSMG45Er3EgZr/0VPRYDsbHGu9pxHzYPFNKtLv6lojV/un2LTcmkbPSdh9
	 pWEms4XnFCnXjuJ6SMofbLnf3Et27NM3zeShhhoEK5fyH+pDsudGrd+aBRt0Z+Miux7Hk
	 grSiNW7uP55tT9rZ8qTUv6rk32x7zY4O61OXpE98KzZBbKesn3Hy2bFHjEi820LJmZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SmYBKpZnWR54Gfui3C5UxVjra4SIeqjuIIvPAIkxYBM=;
	b=NUO/oErAlx37nMlKrY+GqUvNTR2T9nyM8AiOvN2S2xNMBRnavGnsFgVK9/wywxLTJ3e2
	 73vMwyshvPJt733hjrOf1kktSiqSW8G6Tu2UMwyFtyVXxX9VSfrS1fjGhoLUY7xguC5g1
	 UbylBnkV6pkvzwiVX3LQ+JGHtb+gI9XFTQ8/HS8Ma8idPwlAPXqn0unYAMYsxusXxSKXF
	 s01OhSoghP/m26aW76KgxeOgkfEgVcUhZsZDi6susVzM7I3HuQ7JR2QEc1mhg7ZTyY5FK
	 xzQWZknKsbna1zJBIVO7NIPKhqAbu7d/owL9+6SKKx6QBCgvt5sHd7xo8yC5VOBgVaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0xdkMiz;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BD5606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5BD5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0xdkMiz
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so942904a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613672; x=1798218472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SmYBKpZnWR54Gfui3C5UxVjra4SIeqjuIIvPAIkxYBM=;
        b=e0xdkMizDTGworidcpYDe5TTnbkXfItQ/kMY/8uWsHqhKEGTAvmt8ActaFkkYPssMN
         5SI5xuDqg98GytQNNuJly1fV6fFjynGZQ1Ed9QqE822dUXuGdAIc7x6d1QPCJvrh+s1X
         135fM3WSrpol+TD36pOehJn83s8gwqoA1inlpU/ix8T9UhgQR6vstZMxcWQ+u5Y/+c2Y
         7USms5mB+EcvqvENkZ15gqJZ1a7mPypFzbYuG0QtYeVLnCNz7zrTgzX6DqU9bX+6KxnG
         uagaq4R0B8lqjPGodrHwUryPhA0BKeW1cUm2b0kHcNZhp2fsKLdW9rST+yvBxSKmfdXj
         7GFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613672; x=1798218472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SmYBKpZnWR54Gfui3C5UxVjra4SIeqjuIIvPAIkxYBM=;
        b=fyzrhxNKMHhKhhiF4q/7znbbFUtyXIpWK2VEYGCRW+s4tW2nJs9KJM8xcK2u+vVNMv
         8cZz6h9dTt+ULoLWtJVEEUSlRMdpY8mZQ7sYQblzj0ana8+2uY7kNVbIPJ6EPKWENxKs
         IKUqmpgYMcLgJhdR9/syHmLIsJXM80oAU4GAJms++b5IvUx2KcpJjh+Ca0w5QUwAcUhu
         FvT3uKK0I4wYVLzPt3/nMnmlK9P87/veQlg4feucaoZRX2CGCeLUV6xt2HY/xZYhULqZ
         p/vDvNjt15LU7nTFCWX2iAIOFck+FffZxm+ZKDZXa1csZgYfEM9xd4OU5LcxzKHPSngq
         qmQA==
X-Forwarded-Encrypted: i=1; AL+hErE9b5HyyPgUeE+5gnpRO3DVuH/sloN/8XkmNAIKHFSgncqeB8U/eQ26O4q1yv612JT7qPBzTMMUxUiPzEk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE5+nZgapehhoN3xYPjIz+n0+PC8JCvXHmYvArxegiqqniuOnO
	5ILTfNSQ+azkc9WHkupA9bT/GkeiwrRBSKRSChn51xdo/Q+MnD2Kb4tw
X-Gm-Gg: AZFdTZf256zHAtVmlf65tNR648ah1j5W3r4d9l8gGXwpQD6mXvu5B+s3uPDDQ3++KhS
	yZPbf12Vo9LmzlBEmgb++M+DWSw06BjUTtmGFu6cNperUALjwhEOoMWNtTAsUKOvFIBNVabnXT+
	Ef+KsILYBPQqXIQuYJfF/Qhp+VEBNAMTO5Z+TEIJTWAYMjZA3hE/sp08AvYcP94VKdpjK73fuFZ
	yl1xcOxJYabTMIobV1wryrvTRjhHXVLzkSTJyGh6YUi8IruY42jLkKET6ZqOMXSq/yvdfGq15s8
	/qi0ZyraWtZjYch6f8yQJI5aZfE/nbs2nY8xE7Ttliw4p9W3mNO6oq+VZOvoSlSIw0UqvnsFY/j
	QtwZ/Pp5OUehJ9Vs3xHX+3tZszmEGuudTvE2ajw1GiNE0QgUH09QJiG9tlR2gRfyVTQiQAUhcUD
	0SyIjX0s2RHnyTzHKzH9mn+pmNsSWt5rwhXblmL+rP89VZIn4pL9qLc0XUA2WNaxaMJRcgk8NOu
	nzs1UVlV3NdJQA46mO7NEpLDPmxAWPWLDexzEycxEN5WF3BuEwa+YpD5Man6VbLHRQt4fC/q2/s
	IfV5cCaY+6zlBZ37KoS8kinvMeSnQLPbooBJXKIo8jZvPcG5CscWzvW0YIKG7WefNVuvoRRQbWE
	7Eom2I+abuLplLfQnYLIZke4mgwI4dYA2lg==
X-Received: by 2002:a17:90b:578f:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b98f695d87mr2544250a91.29.1797613672070;
        Fri, 18 Dec 2026 09:07:52 -0800 (PST)
Received: from DESKTOP-GS8NDGJ.tail1c3199.ts.net ([150.117.25.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6aa88ccsm367299a91.14.2026.12.18.09.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:07:51 -0800 (PST)
From: Tommy Hsu <toy26zq@gmail.com>
To: linux-media@vger.kernel.org
Cc: Michael Riesch <michael.riesch@collabora.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Tommy Hsu <toy26zq@gmail.com>
Subject: [PATCH 2/2] media: synopsys: dw-mipi-csi2rx: Translate source streams to sink streams
Date: Sat, 19 Dec 2026 01:07:40 +0800
Message-ID: <20261218170740.14325-3-toy26zq@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218170740.14325-1-toy26zq@gmail.com>
References: <20261218170740.14325-1-toy26zq@gmail.com>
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

The enable_streams and disable_streams operations are called on the
source pad with a mask of source pad streams. Both functions pass this
mask to v4l2_subdev_state_xlate_streams() with the sink pad as pad0 and
the source pad as pad1, which treats it as a mask of sink pad streams.

With non-identity routing, the wrong streams, or none at all, are then
enabled and disabled on the remote subdevice.

Swap the pad arguments so that the source pad streams are translated to
the sink pad streams that are passed to the remote subdevice.

The bug was found and this fix was written with the help of an AI
assistant (Claude, by Anthropic). I reviewed the change and
compile-tested it; it was not tested on hardware.

Fixes: 355a11004066 ("media: synopsys: add driver for the designware mipi csi-2 receiver")
Signed-off-by: Tommy Hsu <toy26zq@gmail.com>
---
 drivers/media/platform/synopsys/dw-mipi-csi2rx.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
index 62a1f1759..d272e86cc 100644
--- a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
+++ b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
@@ -569,8 +569,8 @@ static int dw_mipi_csi2rx_enable_streams(struct v4l2_subdev *sd,
 	remote_pad = media_pad_remote_pad_first(sink_pad);
 	remote_sd = media_entity_to_v4l2_subdev(remote_pad->entity);
 
-	mask = v4l2_subdev_state_xlate_streams(state, DW_MIPI_CSI2RX_PAD_SINK,
-					       DW_MIPI_CSI2RX_PAD_SRC,
+	mask = v4l2_subdev_state_xlate_streams(state, DW_MIPI_CSI2RX_PAD_SRC,
+					       DW_MIPI_CSI2RX_PAD_SINK,
 					       &streams_mask);
 
 	if (!csi2->enabled_streams) {
@@ -628,8 +628,8 @@ static int dw_mipi_csi2rx_disable_streams(struct v4l2_subdev *sd,
 	remote_pad = media_pad_remote_pad_first(sink_pad);
 	remote_sd = media_entity_to_v4l2_subdev(remote_pad->entity);
 
-	mask = v4l2_subdev_state_xlate_streams(state, DW_MIPI_CSI2RX_PAD_SINK,
-					       DW_MIPI_CSI2RX_PAD_SRC,
+	mask = v4l2_subdev_state_xlate_streams(state, DW_MIPI_CSI2RX_PAD_SRC,
+					       DW_MIPI_CSI2RX_PAD_SINK,
 					       &streams_mask);
 
 	ret = v4l2_subdev_disable_streams(remote_sd, remote_pad->index, mask);
-- 
2.53.0

