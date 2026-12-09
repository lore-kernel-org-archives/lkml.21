Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846239;
	b=voloE/3TF1qxWTxRw7PPUEC2C3ku19Cug5yBRIDhGIs29MiL6frzNpeOOQdLKzlAf5PD
	 GDZLg+Z7KXPSm61+GH++B9MEp4PX8JgZZDoEOnT7WtUlUK/hfoOXBfjlIPs9mor6brj4M
	 M1SSKf9Ep71Q3Z7uTHf0nZKvjkuv9I3nm7D7NcBuXOic7MimLIsffUWo0ziqIvb4TF3mJ
	 u1nP56EiQzz8+UPoJhdubZd7DvBo5yW0A046IRDcJfeGLX9NSDkYkgSsrUH3DJjcNOrZV
	 gpJj6Q3/BP8EltlG7r9eDGFyv1RmLnYaLBUoqJxyAGWCgAzsPzArd0x2ulXfSD9OY8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hNXJbvbMt35BwAA8yh8OmqBij3Wbs+4NzHVzMdj7m8w=;
	b=Q23uSevkhO5xUhj6NYG1cxAXIFCs4guMaP2vy+miamLNzxfJOENRtvPRVwrCLJd2Lghg
	 2n9H4Kcpr3xlciH1IHqQJH/H/KzR3Hzy9fuS8gw+MpsXPQK8QEvop146Rza9eY8wKwvfP
	 r1Xy2cDrtqwe6/Q1gD3sE1ROOGx4mhqdnp33Eg+Np8Cmrg2vmGI0URJobaj52IjqbEzsB
	 qDeN0gGbz399JCAFV2vcrVUqN1rzIc7hw0iU8Y3GVh7gXmWdeAcrogDYEiNbIUP4g+D5x
	 RkSfPnqq0mAx8p1J6iJRWN/P74dgzQmUP7Ov3C2tRUbNofIBR2dH83rHQcQe8sz+P2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=pN4hTS7F;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CE6606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79CE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=pN4hTS7F
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so652936a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796846239; x=1797451039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hNXJbvbMt35BwAA8yh8OmqBij3Wbs+4NzHVzMdj7m8w=;
        b=pN4hTS7FYX5cmoRBMsQ/8kar7hxjA3RiWuH81WxgIUeawHr3yVqwP2Vg57C+3dRI0R
         qFzF7KQn2kcPTyIG9mBPn5nlwIK8Hi6AezzHwCiLrkJwI1QoCT8BQNEiizhZGzJWVZ5f
         G0tirBNNBokojGyBQg5x2H6HnjMwv7xmKPBaO8GisW5f9PewsZzYnHNLIvf0NtNID1Ie
         S4hQGWMsN3vPxDbvSvMtdU4M/t2bdkxZJxhSdukmDlFb0w0LxQ7oxW2DQb8wb8GFUiKN
         7nvfmsDwnICp/NdzEYcZRps3jMLVPaEyTI2KswUyUEZ/y7CnypUaap/YSlPhioJ1qGW7
         h78Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846239; x=1797451039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNXJbvbMt35BwAA8yh8OmqBij3Wbs+4NzHVzMdj7m8w=;
        b=cEhqylkWa/pK/MRcDa69Zx7/n/InZ2GM+xePQ7/Bk/+5lij/PODvpuTY4dxaYOQk2G
         uN2kCtQuG8fcrbeH3Npcv66nBw8N5zzPsV2YmIpHltHq+YjIANdLKD499/icJCcWtc7o
         QY9oFT4w58ig9QSHecjXUdPxBWSz1shI+BrERa1dBx6yCGDPPEcJ26oY7cMJNXmgI9UD
         zTVy1f7Iy6nEJgpnTYRLktJQ2NYWMH7f5YPxcHdaOOjb4NqmTQd/U91WXUVAoX3Gr9h0
         V9HFtp5eKMFceYYn2CEAMUW2cL8dthB0yOarMGanXZMN0z9534R7NE2dVP6uYI93Ri9K
         vZxw==
X-Gm-Message-State: AB4q+uEQvAEsLVTpXcs0SOw7RHK+sWEh9NriFHye089izT4DKKME5W8g
	gOqrN5li03P21AuFNMhEQu9xMcCYW48f+p/c1IuoF1CmXp4ojLrwduJHgQyNE9HDL1U=
X-Gm-Gg: AZFdTZfPq3NbN3miMqJPTMmqpo4dF6N5+lgs2PoDAe0ZQBzaucL8AiYLHnel8sZ42i9
	WxU7p4yIhkGd3JBfEBkSiF1KfyX9Yel87WXe1I0xOYAto/1N8io2FLif4ZdKFTohwZrdOOfuwpD
	9ppQjAc/TTH04jrGUmgwBsJokXpf/jXNsFyUHiCroMrCKqOhuRuhwSInM9GB8cFxRUpOALKAOqQ
	K+jLX8RdkNtq921+eiGbZEKEGkWm60e434z8Z1kWwqgcMnMs0cZ+XqUOEILgKz8hPM+CWV9VxHO
	0ny40iFRIrR7FwwufeBg3q+3Ecc66UGhKByf8/uKSpa6vp0K8ETrbaZK0Sjc1UaJ5SDCOjuCDAN
	W/2+cuWOCoo3leraH3z4KLWqLIIRUMjhIMO/JfgOMvEHmItykp5/RW2tBvZM8rBqBCbYTC7Lz5U
	X8+qmEtfF/8tpWZqKHRXXvknYD3jV+VZnH1hSbrtUDLoEsTdvdoR1CYcpSFHm5ZGw+b8/8O7dpK
	484JFyBUEySvkRmQFvyQRfyHPEAqPuCrRfCHxNgsGuqE6vRB6lYRF3xPCtV8PCWOegSgUTeVjDH
	0UdoPE0tJymAr1b+vi+Mo/6donfJlNIXggq/tn71WGI=
X-Received: by 2002:a17:90b:37c7:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b86f596c8amr3390750a91.17.1796846238745;
        Wed, 09 Dec 2026 11:57:18 -0800 (PST)
Received: from F7R9GP321C ([50.175.102.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f94e957sm80482a91.4.2026.12.09.11.57.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 11:57:18 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH] erofs: remove dead device tag fallback
Date: Wed,  9 Dec 2026 11:57:15 -0800
Message-ID: <20261209195715.23969-1-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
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

Since the fscache backend was removed, mounts without `device=` always
use flat-device mode.  Mounts with device= already have a path for each
extra device.  Neither case can reach the on-disk tag fallback.

Remove this misleading logic, which still suggests that EROFS can use
on-disk tags as device paths.  Device tags should be interpreted
exclusively in userspace.

Fixes: c37460cd9b2f ("erofs: remove fscache backend entirely")
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 fs/erofs/super.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index e550d00bce0b..a55f553b24c5 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -145,16 +145,6 @@ static int erofs_init_device(struct erofs_buf *buf, struct super_block *sb,
 	if (IS_ERR(dis))
 		return PTR_ERR(dis);
 
-	if (!sbi->devs->flatdev && !dif->path) {
-		if (!dis->tag[0]) {
-			erofs_err(sb, "empty device tag @ pos %llu", *pos);
-			return -EINVAL;
-		}
-		dif->path = kmemdup_nul(dis->tag, sizeof(dis->tag), GFP_KERNEL);
-		if (!dif->path)
-			return -ENOMEM;
-	}
-
 	if (!sbi->devs->flatdev) {
 		file = erofs_is_fileio_mode(sbi) ?
 				filp_open(dif->path, O_RDONLY | O_LARGEFILE, 0) :
-- 
2.54.0 (Apple Git-157)

