Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569116;
	b=y45WecuHeCt+xV9Vh8/Pi0pMxKI3t4qsT12E5ZCWdVwLXcGGGo7V6VP4jwNGhwKhe+c8
	 wH6W2T8t9/4HpbRVZFNdNbc8iOItzJFdUDgr4/3JxvZafosQdEPCtxlKE/1X5inUcXphK
	 fAuo+AfDRCdWUFbzAjtkyUdBBCESyeLVUehOYt2boD0MlEiPHrhfH+0SX4qmI6A3JlpNA
	 +Uh/X+DrBbeTOp4yZljZWjH/BIwFuLmnjGLeDAUzVU7lAzJBIjVCzWRGfVo9z+z1JSlJ+
	 dUXEM5ViuisL/6dckaErl1TZxK1qHwGLVCUYnu62S2paMsPyrFFh8bn5pSO1MomvltA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GHRxitgvd8HcGQR/ouIePPmxzSay10h8JHwS/E6Vb00=;
	b=w9FlAA9GR41Ah+dtb62XmUTApmjaMspQUp1fZTSrPLDaHVp3mvVvSzNJYA+aTlp75Y1r
	 6heWEs6M/IceH7MxKb4ubrbqYp7DrfNODWs4QC1T+fSptCJvs9sM0k5Fovtx4yxu/ACmP
	 qdpKCNrla3dOx2UVFdYA5FKY7Z800/3ltACdP76aBxp21Enf1aM9Cp4tLHBpwPxSzVKTV
	 nqotLVBixpVKMkIaakiQ1kDiWpPUVGj/8FK64NF60nmNaZMhNF1MQyKMqwLETfME8VCt7
	 1W/1wsrbfMCFOk2ngGKBIwlS+Liet7YxfBzUMj2Pha993hpRO6vr34ocI8wRUK6LYEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5ksiuZm;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C6E606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5ksiuZm
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so20538565e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569114; x=1797173914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GHRxitgvd8HcGQR/ouIePPmxzSay10h8JHwS/E6Vb00=;
        b=E5ksiuZmN6AUiL9w0ZOJa8EyRjgcqwBLtpjBxHohfQcQxqLhr4/XoV0gIb39LJEOnn
         7rruDcpXU77XflHSnyA365cefEmHrC/DCZ96E4cdnzzcx4994adyPxHG/jFlBZ9nKzfx
         KVHGpYYtdEMsmW2+l1Npf7eseowkNOZP6TfUZone/Upcy0WJyOrEvHQrGzRweJOmjgg1
         IzV8F2af+4jfws0A4aLQ6l+AVYQ/HSlYzvtsPxAl3opic6/Og6DIqhRHvPow2Uazbmie
         8DMPWQCo5TKOTxIRxm47vS0mz1NXEHDmpdos8yBiTZgYIQquYGGwa6zY6PwopFrboFgU
         nPtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569114; x=1797173914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GHRxitgvd8HcGQR/ouIePPmxzSay10h8JHwS/E6Vb00=;
        b=WW4i099u2DjhYPEEh1uOMKr0+R3OQgmAFOY5H3IutpcEP7z+iKK+rwa5qHErwbfFnz
         px3gNdSj4JL0fKB2AEq4jA61B34Ewh3CKMgel3JG7C+pkHELsKY+NBj2jzR9mGI+iZ0W
         8HQxuA0nvQpVSzKUJTcWFq8sTZEOIT3rJYFSSLQiPAbqomOV6rJ5Qs9cZEPE4TTcUy94
         nM0XXPfDbhjX1Pm6g6H5qT4O7Npi3hTMa0mv+GI83glxvb9FKUgAN7aY+G2ayHP7ucwE
         vm8kxPTWx1a9gf4wGryjl9uOwFTYkC7ObgNST7IWx48qN2K2fJbAwfK19qdYxN3hioYA
         yD9g==
X-Forwarded-Encrypted: i=1; AL+hErFn4HMs/t/4YNOQmQGPLqH9de1/vMb85her/LFw9D4WaQDyDdZ4qtz5gxjE4dHSUK3cIMvJvm9GlxpbbyI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+j96r3INipLvxYIxnvcVmxi2B4ffbuMncbjO+/+O+8Ta38/s0Y
	VZTzigwoSOfdNDtNGt76m3UC67SzJH1N+FARwaVtsigcrXWp0f40E0mZ
X-Gm-Gg: AZFdTZeI6d1HxReJrPVyYzJ3bgBdkgbedhJoERtvUqMl5co9ETkSmKc8pOcQv3rDjxH
	HZRA69kRYBMd3efi3kiMrUTYwv0Os7NR417WbKOUBXlow102i31NHXA9yrU8SixrodWCXCJVBqG
	v/CSaVzjhJ++SX6udjQ0tuZ2hyAuX/UVH5QSg4IfWsBvEAQKUfpNDNWEfbJQ3qcty9CMeLHIpy6
	ON19oYHB3URsLGFjFicD6G4JjXk8u3p1XCyiggLf2nN4WGztOeJMqMbW5kT9B1LQhBleYHmCBH1
	+jtYc0DpvEKpPoMkNwwx51zZzOjiNfR6SlaiPOKVX5V6ThDYzEE0ekxxI716xeyzTTPE/sEivaZ
	kiVYC1v9rEI3hKYLUi5XIEXw7lKFLBVCyhGqM0hlGixZY/W6QJhUzk8NW0vO3rEXb8lwcTz5wgu
	e8fWbCTUM2NgDSi//OUf76YzfqM3nTEGthMvIp98YIO/lWCePS41EYPw2ESHqh5QUz3qEk0K9YE
	zdUo/CF1a9Ql56oGKE+tbEWdCm/yoxhptvXZsY3Lp/2773EDE+qedrXer6OgvF5XzPg5X/vBOYV
	l8kOFg+hr0hRoBqnDrKSrwQdv7SiOskL1s4UK45oRb0=
X-Received: by 2002:a05:600c:1d15:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bbeb8cf8c3mr168178335e9.12.1796569113979;
        Sun, 06 Dec 2026 06:58:33 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:33 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	sparclinux@vger.kernel.org
Subject: [PATCH 8/8] serial: sunzilog: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:45 +0300
Message-ID: <20261206145751.25751-9-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206145751.25751-1-bramwelbarack89@gmail.com>
References: <20261206145751.25751-1-bramwelbarack89@gmail.com>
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

Commit 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
converted the driver from struct circ_buf to kfifo, leaving the
<linux/circ_buf.h> inclusion unused. Remove it.

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/sunzilog.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/sunzilog.c b/drivers/tty/serial/sunzilog.c
index 0551c24c06f5..8807b2864f41 100644
--- a/drivers/tty/serial/sunzilog.c
+++ b/drivers/tty/serial/sunzilog.c
@@ -24,7 +24,6 @@
 #include <linux/ptrace.h>
 #include <linux/ioport.h>
 #include <linux/slab.h>
-#include <linux/circ_buf.h>
 #include <linux/serial.h>
 #include <linux/sysrq.h>
 #include <linux/console.h>
-- 
2.56.1

