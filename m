Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929117;
	b=JtBFwdJBpPSnt4ugjmJ8nZjSq4i/AfNNq+X73dpCDzWl2hqe+CoLWNgNjPyzGTIVxzZB
	 tNzGw3VJGD5hOV3Eh4uTa40NLo8xLNIAo2mgayWNVCxt9XFUJLLEIA1JEBdKn8ErXbmvv
	 zkRWNOc3WGRoSm38cbZwJjhYXEj9Ye0QV01kpHEOTApqng34aZ82WEmuQeBjsMsxu5OjG
	 MH8713I22bXbWpWla1SwXnNNDvhXP9JQ+iTuDpJzpCnKL5Z/wDnEycCEs+Y/5qjBUivGx
	 oalirlw76CWYE/DZDuQuR6h2OqqmPbDUqZ0o9AF4BS4eVPFgeT4goWbkT/tfajzU4Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P1BxXwDWfbprygrPSaKsBLlEtILAYBXE3O+0NX9rF4Y=;
	b=OP1cme1ubQs9iTSvVb12EOXekSd3Hmw2XYKBrkMvqTOoaS7hiLPoDgiM41DvfmAWsoS9
	 m2HJ7QL6cgwE3PqAzFSJRDgIpIXLibJyYVe6wLQ7RuczR4gOgJ8Sj04ggYhoaW8LsMxEe
	 v7NgexOE+6xioNA0EGY9GvaEOk/TR6ItvTqh+tIsZOfjV1FxGAuCHuAUgeuLTACNUywh5
	 9jLQrnxri4KJEwKvbVRuHyLZvPoMlLFNI9idK1D54l7bppqOd7k4UrAHGcGymCGtQ97Ps
	 3suVmTW7TKGWwIY2RFErjB9niC0I3z9sYNo4cBGDNnt7HfuiIHo5ddZ/7EYcV6cPbrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmL8Zkja;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE03606A324
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADE03606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmL8Zkja
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f048476ab9so65008685ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795929116; x=1796533916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P1BxXwDWfbprygrPSaKsBLlEtILAYBXE3O+0NX9rF4Y=;
        b=cmL8ZkjauUAoTsJwU5TIkqM3K1c2XK07NMNsrmueUuyGK234uzI+Mpzxh8irALtMWK
         n+9WIFFOTvWIQY1gAIcY+mvCOJznnbgRnfmfiSRKrfEZAp7hURC1jAuKLeejCbxNWJTr
         mJZ9V1agd62mVV+HfqYTBYQiqYPQ2X9Al9/6HIC3ylbsYc7J4gH1sXQU82WbiI+j3g3k
         jq3x+kvY0SRYgUpDSIs8FXHQtRD15999QqMBm6K52Q7T+EMbFuEiQMIySWcfKxWr6sJ8
         mQlyvxZHgKAsiB2Y/zqZVNiuC8GQMhk/AiNCqroGrLwOXBuneDOOeO1tBg+bc3hR4GPn
         AIoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929116; x=1796533916;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P1BxXwDWfbprygrPSaKsBLlEtILAYBXE3O+0NX9rF4Y=;
        b=wbw+0sGgJ69yR8V0VSbqdehn0xeNUszUZ8v4Ea7qRQc8Lf/NSi6kFPMJFPCoQfSYxL
         h+bCfN4ca2HEjxWcSNCj34u09wr+VW4igw+ZLfgdgYOD1csIhLp3a4ZmlGo94WPkbrJ8
         IaSZpCC3wNBdUVMOTvfGmH0uboQm7S5/0rr/zJ17cua/xY9yPl7iFObTMt4IM24421vQ
         d0Xht6Rlj8+dIXTzLqa2H21tmjvIhuLJ+tYdfWnOcyIyoGpavrTodmaAQ8ai5CPk+7EB
         buTN6LSIxfFyBqH05u7xPv0VwfmmutOH4XnEEeVz32k/l62zWPtBr8MNbDSPpoLpx3Ib
         dV1A==
X-Forwarded-Encrypted: i=1; AL+hErGWe+4zDvTlY+Wx5rbtRUfQ/QrZNs3hIMDf1OyU78NckqXc+8lofbempAQO/vlqPci7JtDYujTz4qcB4Os=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JOZbvCUs1jyIi6O7ZXbVsGBH0N7JiJHzbJGHLsoqcesZuPEUO
	VB8tF2IsYXzPRsH7x5GxvUxh6BGKPnM5//X6Zh5n8s8shwGTBn4eXpiM
X-Gm-Gg: AZFdTZdP7UBV8tSKPZR7DigK4X9aoXZ/DHxfNFHbMJWKxJVJRwKMAMAT2A4Z5EKvSqU
	Tiue9g4ZoGCvWbiZOPFvKs0V3KVUo5ZT+T1tzX3h3wmD2MVwS4SVohNF6ejOjHpvDvP0H9wlwij
	Ivxc3mJ5J5C08dCWAnHTIt9cKzmh7armf5N7MD1d7exIFPb5WjFXce17A/zsDNVu6j+ivUlAvjp
	gHBXP6n87AmIBy1VCkehZIjktpdAkTWM+NNhLgcpIKom27uRw4jHUBAkZ0qbJUamefLr60o8n9X
	IDSr5mCEDLOI88Bkz5IY4aiPUB+yQ06u7SoqOv9U76425ujOhOXQYZOMWylaGgB8Niw0d4BRfca
	KWsm75wc1dc1G8Bktwz7Irm+k7fook1TX7gSJmHM4ilNQZjrTjX5hUlncMvSwJxP6pG3V1GA5YW
	1DSRNQBA2yJYWv/5/wm+9Xnxy240mdaDXB4tOmLUP0ibFBysX/ii1GCRQ2RzRPba8KPGgQoc8B6
	WddhwWmASyc07Xsm4vSYPU63g+ZAdNfb/BYEhNOeJ57SvjF7A1yZ2Y3RFXLaXuNioUINploGh7o
	W/VHCdDeHFU72bq1O6NkJ0jcJ7ebMMJ0lWe7kUgG1z0fXO++j7CBQiuklqNZ0g==
X-Received: by 2002:a17:902:da83:b0:2ef:e5b9:5841 with SMTP id d9443c01a7336-2f050c1d8cemr299905505ad.35.1795929115954;
        Sat, 28 Nov 2026 21:11:55 -0800 (PST)
Received: from [21.0.7.175] ([47.57.232.232])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08164dacbsm113944425ad.68.2026.11.28.21.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:11:55 -0800 (PST)
From: Vaskar Kafle <vaskkaphle@gmail.com>
To: Rui Miguel Silva <rmfrfs@gmail.com>, Johan Hovold <johan@kernel.org>,
 Alex Elder <elder@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: [PATCH] staging: greybus: light: use sysfs_emit() in show callbacks
Date: Sun, 29 Nov 2026 05:11:52 -0000
Message-ID: <179592911275.2222.17091269596651467903@gmail.com>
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
Content-Transfer-Encoding: quoted-printable

The sysfs show() callbacks in the greybus lights driver format their
output into the page buffer with sprintf(). Use sysfs_emit() instead,
which is the preferred helper for sysfs show() callbacks as it checks
the buffer bounds.

This aligns the lights driver with the other greybus staging drivers
(gbphy.c, loopback.c, audio_manager_module.c) that already use
sysfs_emit(). No functional change intended.

Signed-off-by: Vaskar Kafle <vaskkaphle@gmail.com>
---
 drivers/staging/greybus/light.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/greybus/light.c b/drivers/staging/greybus/light.c
index cab02b5d..2689f9a7 100644
--- a/drivers/staging/greybus/light.c
+++ b/drivers/staging/greybus/light.c
@@ -173,7 +173,7 @@ static ssize_t fade_##__dir##_show(struct device *dev,			\
 	struct led_classdev *cdev =3D dev_get_drvdata(dev);		\
 	struct gb_channel *channel =3D get_channel_from_cdev(cdev);	\
 									\
-	return sprintf(buf, "%u\n", channel->fade_##__dir);		\
+	return sysfs_emit(buf, "%u\n", channel->fade_##__dir);		\
 }									\
 									\
 static ssize_t fade_##__dir##_store(struct device *dev,			\
@@ -220,7 +220,7 @@ static ssize_t color_show(struct device *dev, struct devi=
ce_attribute *attr,
 	struct led_classdev *cdev =3D dev_get_drvdata(dev);
 	struct gb_channel *channel =3D get_channel_from_cdev(cdev);
=20
-	return sprintf(buf, "0x%08x\n", channel->color);
+	return sysfs_emit(buf, "0x%08x\n", channel->color);
 }
=20
 static ssize_t color_store(struct device *dev, struct device_attribute *attr,
--=20
2.47.3

