Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666033;
	b=MCplBvSY3Qj/R5Pf4mL+WgOtjBPFIjfQ/Nf5tW6+PCWlBPXombUA5h1fFDDFTHI4XBCe
	 0g2XD/bTB0+xQiU2RXE9f/+H8QEHc6sAkAWWkW3yCb48im391moAjFATq/gwumJYweaFa
	 Q/A1pyRZsFNcLr9d098iayZ/feNNKqhbVfHuSK6aX7zQjl2q8f0dHqT8vVVSyx8y+572H
	 AQcfo7rhVU/RxjWDaHSiMIJhMhVqxf8riKVKPYRuuH1nWBBaWZT3vnUhzd0evHhxr/+fq
	 9VJ8j7Tyvw9FLhZFFqhNocC1m8qq5Hp1AEpHGHScNjjQFRCAYgZqEVKNKB1wPfcKM/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666033;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=PjnApLxzCVezrc0VuBF9L7QJsHtt1/RyvJVugdlJQyI=;
	b=2xd8f43pUz1BPgRrNpXObkU2VgSUnv8UdhsaeHWzeLeXmf4P7h+yu2HDML8rH9MS7oAl
	 80HH8NRzxjMIzr0OdrocXwkSYAOjx3KMIcOs39Cm47A1GJHodC7rzWxvxXizMjsgXrxt9
	 e7x0mjO1MlbLmGq6v2CEGH/JvL4Nw5q+xSK/jVtzaZTLTQm0ewjERvNv3S1+rieOMxCrP
	 dBE46sgy8oZoi2BUTr51MKUcswLaMqpMkDgmcHL2ueAurlOUibNdzH0Tp9rUON567O96Y
	 OGxj/bzrifMHV1y/5t7s/3xqYiwF4ZSbejuxRjnnBsl0CtB+oqw800CSQDBS40p2YIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjzLUFq7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84B360A2619
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjzLUFq7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64AFF1F000DB;
	Wed, 30 Dec 2026 21:27:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666033;
	bh=PjnApLxzCVezrc0VuBF9L7QJsHtt1/RyvJVugdlJQyI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hjzLUFq7Kg+UBzsXy/zWpWDF52tf6lTzhTiO+wU0AZeP0fcoovH+xlqSF2DrJKLbe
	 ch07d2dhgHk6gW4qt+beFuC+KKMO8t+8KXixBVwR2jzp3FYVUtIKBtVyDUopJofVga
	 UYDsjHrwjuy/RKfVYJ0MeREifucIjzVmHno6iMxyytJeJYKuBI0c4u+bSaXDp1ZQR7
	 qkjWCWUoX4T2YKHinr++i8MCZb8fYvIu3exDrx+YiBigQFkJdRlWqcI+yCYXFPHNLC
	 MuTuIxOVtbH0U3zR8YaonhhGVLZfhGmBbVHb08LydFhY3RJwUUiCI5DLiPO7R+2juE
	 Vxd437Z0IN0JQ==
From: "Rob Herring (Arm)" <robh@kernel.org>
Date: Wed, 30 Dec 2026 15:26:27 -0600
Subject: [PATCH v6 16/20] accel: ethosu: Ensure cmd stream is multiple of 4
 bytes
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-ethosu-fixes-v6-16-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
In-Reply-To: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

The command-stream validator consumes 32-bit words, so reject empty or
unaligned streams at that boundary. This also prevents QSIZE from
receiving an unvalidated trailing byte.

Check that the second word of a CMD1 command is within the declared
stream before reading it from userspace. A word-aligned stream can still
end with the first word of a two-word command. The old ordering read
beyond the supplied size and could return -EFAULT instead of rejecting
the truncated command with -EINVAL.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
v5:
 - Also check length before get_user() access

v4:
 - New patch
---
 drivers/accel/ethosu/ethosu_gem.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/ethosu_gem.c
index 7b9eee4de6cf..1946c9724457 100644
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -985,6 +985,8 @@ static int ethosu_gem_cmdstream_copy_and_validate(struct drm_device *ddev,
 
 	if (!info)
 		return -ENOMEM;
+	if (!size || size & 3)
+		return -EINVAL;
 	info->cmd_size = size;
 
 	cmd_state_init(&st);
@@ -1005,12 +1007,11 @@ static int ethosu_gem_cmdstream_copy_and_validate(struct drm_device *ddev,
 		param = cmds[0] >> 16;
 
 		if (cmd & NPU_CMD_CTRL_CMD1) {
+			if (++i >= size / 4)
+				return -EINVAL;
 			if (get_user(cmds[1], ucmds++))
 				return -EFAULT;
 
-			i++;
-			if (i >= size / 4)
-				return -EINVAL;
 			bocmds[i] = cmds[1];
 			addr = cmd_to_addr(cmds);
 		}

-- 
2.53.0

