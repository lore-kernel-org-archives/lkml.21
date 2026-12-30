Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596826;
	b=Gz+oeE7JQt7a6JXB8QdN+ED3BhBrDlZqSJsPZ3LmQ+RDbxqx23ZSqgXCFOBWp/InX1SZ
	 jbgJkCFvl2JHGCdknTCt9rDkz5RHUSL563iWq+ewsyZ7ZcxfLMoTrdDXXDrwtxYhMleA5
	 qoEexZjkri1ZHBOOMefmOhZF33gQEs6dVzRrDfa1+ev0TfhKYq7Wb+GoNc0rZf4yD2G09
	 AUtQcxflCwfGNeSDzW+kCrToPzj/7uigtpQihjahNnqS1INJ6nCpvzsqn3UzINoZ/KJRs
	 oNzQOE2mrfeZ644HmT46NP2FBYSOrNqYDhCWU4t4tNcDp352EmxmD+c7dByV6Bd5o3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596826;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=UVHDRUV0f8JdcMmOfUHAqjW0OuCwchZr9F8XJ9z4Clo=;
	b=jABFkkollpwPOzgbQ5h9twLM3EO+i77LuAAEM1dLg5CXE2xp30zj93sNP9pSGVvkjqEb
	 niwVyb4E4b4wrEvKl+iCCGNOfK74Bti0JSo/JwLzpILW9HXgIFq7ieCPbUyNd59nRNo+c
	 MzWl/wlFs6uQgn2R1k3suUESbO1ZSRmIrh9iuxA2v9D4prTPiAOk+0ibamcrHZHLdYcNa
	 hxC+RdpzFRKBYYMlCCPsX8+AfqWk7ctwXgeneF00qM0wWOPKgnfJdSQD59oZATyDONES9
	 XoZvjhpTHRykbzngF02t7AqdpZm8o8k5OI68OStR6aLao+wVNGX4OTYEgIfN5gkeD8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=CxhP1pAF;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C819606A689
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C819606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=CxhP1pAF
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BD629179D4D;
	Wed, 30 Dec 2026 03:13:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798596824; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=UVHDRUV0f8JdcMmOfUHAqjW0OuCwchZr9F8XJ9z4Clo=;
	b=CxhP1pAFxD8JwWpqDaKJByxd3ABqTrJdB3FPorSSkCz/xjcdYwyydyCc5HgUkxzwxjOv9f
	7EdbTZNlGMB1dbF0uS+MgYZk8+WNCA51wxh1GLZg3QsabSpqkV4cszl282bXPtF4afunFt
	yDXpZNVniRhQTehZmYH4vFyN2h3EbZrftdWNs52kbCAdZ50plAcRjsf9q6F3AH8yxzUyOE
	LC5bP5OBQnBxxIgpdIXATeVwnLZtwehj7o2Tj0DDuK3TjM4uIajVSsT5TXS7fLLC7fLMUD
	J3HLrjPpEFMAQ5t8rA0+8+vyynII+lXeOAR+mwOTB4dilL8PvfrXBpqiW136NQ==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: sashiko-bot@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Samuel Holland <samuel@sholland.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/sun4i: dsi: Handle long responses to DCS reads
Date: Wed, 30 Dec 2026 03:13:42 +0100
Message-ID: <20261230021342.2115302-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-292226@kernel.org>
References: <20261230011043.2073398-1-leow149@lucidmail.xyz> <sashiko-outbox-292226@kernel.org>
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
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 30 Dec 2026, sashiko-bot@kernel.org wrote:
> - [Medium] drm/sun4i: unverified RX_FLAG check in sun6i_dsi_dcs_read()
>   risks regression
> - [Low] drm/sun4i: dead multi-byte loops and CRC bound in
>   sun6i_dsi_dcs_read()
> - [Low] drm/sun4i: missing 0x3f Data Type mask in sun6i_dsi_dcs_read()

All three are valid. In v2, I'll drop the RX flag check, since I can't
test the A31 or the A64. I'll also copy only one byte and mask out the
virtual channel.

I'll wait for other comments before sending it.

Leonard
