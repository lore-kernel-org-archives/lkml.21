Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203378;
	b=PMOwpAjHBxi6KkETPxDVMu3Bo+4kVm7JZsPzlWJPzVa8EkKBDsIXtedu6I+zEBnr0CDR
	 ZXbRv3sC4L9g3quvieYpeMaxvEpnGXfFmwTKp236k0Mj4yjllbP2C/WHtMSNT+jPpkXCn
	 OshfkXf0FSRs+p/WxQsksM2fdLrWGQ5Iuzp2uTm0j879r2BxPESc42PGNi1I0Yci03cMc
	 p794Egk5V3OzHNmqLh6ObO0VW4xJQ72jUr1iEq/WmLF4O4y1XBxYxEpUihAai2CkOZeaQ
	 +KtibvZuUH5pWhKIWzV1OP+DcCwa+yF/6NqAGjjgKW4jnmv4ge+kSf/JWWi7qrxO1ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203378;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=HLf7RV7mDVc1JWBMfLsSI3UPudsIB5Lv0syztn5uNbs=;
	b=ANBw8bOnz1r05ZTosWgQYFoL1RC9/tNC7Thjc+tKdSQmasJl2bvqnKUCYeJh/2+MZH1w
	 nAxGiFbBQN9jDzMcs8rZk+zraX0D5J++S5j9w6jMqouCr5F3PsBK/Fw6ixHPPBEYGVm38
	 V1GGsIiTVy8k2l76jFnBI4njgOTw81PneyohLXuLXLklUcJgFrjP2BKo200Cj3tZsb5XN
	 2rHM7lyY0S1U/Jtxas7RTtu5Ru9JQcD8rW4ElyIu5ZeUlZQfuRxi9uS/W1TGMGEGKEfC/
	 rFOUTT4qjKq02U1/d03zJPHWXBjAh+gHhedD/f9bX6ussYCwmINX49WuyGBLVPbO8RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eEoEDdfY;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8308E606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8308E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eEoEDdfY
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3DF7A1A18DA;
	Wed,  2 Dec 2026 09:22:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0F50C6075F;
	Wed,  2 Dec 2026 09:22:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 637E811EA147E;
	Wed, 02 Dec 2026 10:22:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796203374; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=HLf7RV7mDVc1JWBMfLsSI3UPudsIB5Lv0syztn5uNbs=;
	b=eEoEDdfYO3VfgGLFG7p/jT3pHrqtca5inUEi4HXU2fR4jB6J+hz7V2F7+IxXKCGbzb0q3X
	hREvb56EhQ7BpOmiy1/TECcpfS5HDKNeU4qsQaZTWWe0Zyx0M5FRfVd7VP3xK/143EZKu/
	Ix4g9jehOHNpz2rVIcrky4UyBJm93/UE8GQVhThMQtqSrUzIhc8P4+INaqaMW8/4PuZUVS
	SigX7miIw2f1yEsZDZ6QHefWYGBkGCe9256gGE5ncpu0SuiC2QToIsI6ucx0+tjeMuaMBM
	Y/dHMaWgALhfsi+8c4KwJYkumSpq51V/v7Mb/2l0UWpWxnX4HESL0QA0AhzMDA==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sam Ravnborg <sam@ravnborg.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261125-b4-lt9611uxc-fw-verify-v1-0-7aed8dec8018@oss.qualcomm.com>
References: <20261125-b4-lt9611uxc-fw-verify-v1-0-7aed8dec8018@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] drm/bridge: lt9611uxc: fix firmware update
 verification
Message-Id: <179620337126.894022.6149319486797127716.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:22:51 +0100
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
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3


On Wed, 25 Nov 2026 01:13:14 +0200, Dmitry Baryshkov wrote:
> The firmware update verifies the flash backwards: it reports a failure
> when the read-back matches the image and success when it does not. The
> read-back itself is also broken, as it never switches the flash into
> read mode. Updating an SM8350-HDK bridge from firmware 0x41 to 0x43
> printed "updates successfully" even though the comparison had failed.
> 
> Fix both.
> 
> [...]

Applied, thanks!

[1/2] drm/bridge: lt9611uxc: read the flash back in read mode
      commit: 4b11f7eec892cbe1cf8cf45df3cfa6f16cd163e1
[2/2] drm/bridge: lt9611uxc: report a failed firmware update as a failure
      commit: c8b47ff592436c2dabd8001c6a5e653f80a40e64

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


