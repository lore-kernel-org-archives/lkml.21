Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858345;
	b=uaeapWhtbFhNYu/9YFXYbL/9zi7EQl139ja2XXSLDXy19SITvr0SRfWH/qEdNp4M3VBU
	 fJchW/F1wP4vpi7TvpU+grCM9ZuvzZsJXfn6/1qAauvxQ+w1gyRj0Mq5SkOJ6CxlPa7jR
	 2zyXr2k++15WxYqSx8ufErhG3Jp4dBwv1TGy+8Pi1a1j2aDO7wek8BTv2QuJ2B0OesfdG
	 vPF2fZAq+Av8VNvj81f5qD+aDumXgAqPI6k0l8npEa/uuqB/KNW6ERHLcECASLDTDLeub
	 oxgTsY3IGbNqtFoBKP05HBevR288XfAKUJ0XtRsJFJxsN4f6ZmiY0jmKPH5toFJugTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858345;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=zdrW1SD2WnDt6fX4sjhhOU6botgM3XXvYscOvpQOKyE=;
	b=ezQBbSgUUqRWd38cYNvOCbGG6iItgreKV0ZghfrE7zksIGFXXOlkFGkjewkLlkS0+HOm
	 KjAksSN9QDrSRkZ3wkqtkdfFG7azy79GM3MsG70m0A1mTiu8UQdClJlJXC3VnARVrAym9
	 rtP0D1nWHZM9BgbyZT8v6RqiK6K2jHDJJlqVofAsRNGdq9qAx1Z+0JtaQGZQbgNqbLFun
	 TJNv2FXNAYQ5SGClEoHIhseCg4IdeurQ1PgjWc+eS/gqUvyR6OQydQZIfEKLTSaX4P4zQ
	 /rjVua5AZkUZdJeIK6JAT7moNXJ3qLY926cgLEHmEJTA9+4g7k4ELyaAfVvg4LIzpcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=AGYybFof;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435C3606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 435C3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=AGYybFof
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 261ED1A1B7F;
	Mon, 21 Dec 2026 13:05:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id ED11C60360;
	Mon, 21 Dec 2026 13:05:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5F013103C10BC;
	Mon, 21 Dec 2026 14:05:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797858342; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zdrW1SD2WnDt6fX4sjhhOU6botgM3XXvYscOvpQOKyE=;
	b=AGYybFofAKlbaCMXmJZ7DK10yyesDPiL83ffW977LJdKLPVfU9CWvt0cMGvLiZkFNr8hKs
	8Jjy8r6f3bJPi4qUJU4Y9AwhfOKFXOgLb6mBTDmgFMUuOeL40P/MZ8W67B6eKxj9gVSG40
	UAU2mIgsea3aOKxMORbWIdTzmc/H+koNK+p8yN8tHdUtgspCNqGpF4d5MDWDdNJV8mcuXv
	NSU/wZdr++0kp+A89n6k9jhaxoR7U6NcB3XiGwKEkVh7hSIesySTULU2MuiCzmF4zymYfc
	5GcHx4IgmSC9ntgKRfGBTUHa35gxcNczl6cyeo31KA21Qe5GTs6AUL8iqjghSw==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Archit More <architmore303@gmail.com>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261211064810.26387-1-architmore303@gmail.com>
References: <20261211064810.26387-1-architmore303@gmail.com>
Subject: Re: [PATCH] drm/bridge: ti-tdp158: stop using deprecated
 devm_drm_of_get_bridge()
Message-Id: <179785833791.209239.7171464894740135361.b4-ty@b4>
Date: Mon, 21 Dec 2026 14:05:37 +0100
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


On Fri, 11 Dec 2026 12:18:09 +0530, Archit More wrote:
> Switch from devm_drm_of_get_bridge() to of_drm_get_bridge_by_endpoint()
> as deprecated
> 
> Since of_drm_get_bridge_by_endpoint() returns a refcounted bridge,
> store it in bridge.next_bridge instead of next in tdp158 struct,
> so the bridge reference is automatically put.
> 
> [...]

Applied, thanks!

[1/1] drm/bridge: ti-tdp158: stop using deprecated devm_drm_of_get_bridge()
      commit: f05233fa66468635cbc88fcd024bedab199f7e96

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


