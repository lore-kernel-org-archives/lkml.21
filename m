Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246651;
	b=egwMgIe3xHoX3sdLX/Q2kq8EJYO2MoRe9PX+RWXwfclHy3HJc4Mc92PI/IlIakeM/H+v
	 EmfCau7izlDqKzrWDL0btQJ6Ru3BBx88Qb4kWW+CY+L3AJuBxJNtn8gN38GvfO8SQUiJQ
	 SxWUdL9GAehm5JS3YjOT95fiXRNkBxgUXFE+PlrV46Iqqny/YU04aiu1VquwRKA1JNa/z
	 WZxVjfvIe7cyoy/fT7Am7CCQ4QUkrgsu94CNe8ykxJWwqSL4vMRLrIw6dxZdg4FUhIsXr
	 Et5kmF59ISH21403MkueCUb+t7NMm/7MBoZ0ySEXbzlCuGtcFX0nd+9hZ/PbUL5jWeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eSYEnKV0ji/ITmGmZMb0RrUcfT9rx8urHsaodKt+C0k=;
	b=tg4c+Waj7ExYDzabmq3SB9BDMHQ04OgmDQvH3EVeXgnHS3W7EgVe5QtPhOzcjhvpaf6B
	 MJY0o9y+CcS4jeQ+beajsmqjr/SCpF1Inue4EzFqXcFtD7SjS2AvM71hQZRaIw9TrBAhN
	 WFByC2HaBr1/bY2sXT35E4erE2vyOvthXrAsXRhkrJT0xz0fiKdUbvcsKS0zUSLQM8Ll4
	 6uVQPt1OqpPvrPIqW/2CkCUidGwaHrXwc6D9Tf65dsDuka17OLyy6+0Unv0q0N+KASwnl
	 AJ1KVheIg2ZmzMhaDPAzJDTL82ohbH/lFDPi/HHVKlRXOeKlPxhbuJa8bFOJn7eoH/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oakwQN1b;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540CF606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 540CF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oakwQN1b
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so1719315e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246650; x=1796851450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eSYEnKV0ji/ITmGmZMb0RrUcfT9rx8urHsaodKt+C0k=;
        b=oakwQN1bIxP8Jg6rEbwkGe0fG6jruAuEuBSRGbhUWyIkNbXTfZZuIflBsUVZSM6vXM
         wRZI570YnbV7wF6VRFtx9MuJysCyX2VGTiIo+3fD5LGPbQlA9JOFRfeo2qWw36ljfds3
         YbFx/M7ZoDx6BHjra4yNuqpzywhMIAGhGaILcpE3ccgI00Al36cpg8gU9Axgxl5gggPD
         1kD5ulyP2WQdappZ2nNjJo0nsvscgnNP+r9UYKN9Z1Yw2tUmuOE7+7y3yr+3TBoAo/Ed
         Tw1UQjleMqGFeWmU7aurpbgULrjaOz0nA3oE2VfN4U7WugSFSOuJ4F3XJbtKyuDC8UI8
         KBFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246650; x=1796851450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eSYEnKV0ji/ITmGmZMb0RrUcfT9rx8urHsaodKt+C0k=;
        b=qI6Ny4ihtVIchqfzdm24cCe3aLlObPXAlp0b4usDmykOW8S/42qlITauIaoRGatEgS
         Xa24PSdhQoXelxNIOxJJ4VFIw4gp03pBrMA8yxvi8hEafDtM5V9D6RCEatz89wwUPJXu
         6ljpTNLp4hyqqavO3kySWnZ1VyWc9UEwHP5ZFi3iU63Lcoea1PSprVhphJ2vDO40bdlI
         gp4nmwP1gZCfcsf4GnMGS0RBEteiSJ2nXfpxpaFGm5O352CAC9+FwU/uiGAIi3esudMR
         KrJ5stFAi+V+JqbhlVTuNyp/9heet7jscAcU1VQ4mVfvFPyLm/qRGAk2iLQ4OAZxgbhM
         6Mfw==
X-Forwarded-Encrypted: i=1; AL+hErEgzRCtbPM9ZKtlLxcp0KB6CrCxtIADM/7NN8o3VwsPp9UPPmaboeT3DOoN3xIZxwpeakepWsyW6DZN6RI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M5jZuJ4ccz/uZZH/PGqML0tReNOGJcAY0S0rajexznJX15N6a
	Qux7Ae06sTQB/XeNXOxv+VmMkZv2gW5muDmRoj/KK7t6sxgfq7DMlixT
X-Gm-Gg: AZFdTZe2Z3frEc8mhCyD43J0tJNn4Ei2KsSkA3TcFFutCWCnxk6ITr/F7l4biBr9Qt2
	jEovOv6nn/OB58CnAB1AQstug/w+8YzN8dARBiPh6rAmSj+2/XmCAlnTf24VZRQSfXvd0Q5ryMt
	eldQl1YFVOKp3/XY9swGrz4oI5OaeD0dArWYj1O+Om2zPCVQTMujKDLo3XoRBU7irzc433WCFY/
	ZfiwXBAvYO/sHq+/ubgymzg6jZyiX5Gi08OOIC3IaCxkKPLGFTWd0QqbPDb8Ako5jK868TI/uiq
	NEUywM3Xn5dhLw+oERYlcouswiDoCa8vCyyWRihpWwHZeOWdkYHkusj2FCWKEA/cpjBfm+/0UIE
	pTQobuYiUiDrtqxAkY8ebVJMC1XTlGZGcL3P5qKyQ7Nvj4YyAItEgaJ77bLpjXAGzGDlWhuDrBv
	HeX8peHXfeY59lz4nVY2T7idLC0Sxo/WA1EIP+851D61YH7trt4ZPQwpn8aWTaTwmL14wjHeeTU
	YV4rYYBs6eoaWhgr706YxkxLUWlUfdZtXN3KPbeG1xWxuyPGuBewv+BGygzBuvJZp6z/1bRKM1+
	U6VdzgmE0aDaTpHREC2IlxPfgqCtPbrCrY9SGgJyCojVttyNqSg97lbBv50mtLFvHjaog/xb5bo
	uFLa3f02VOTN7o8SP8ifDS31W25x1y0ZzM5e/TlUihxSJtVHRPUQ3kQDQ7QIRkT5p68kAhW6l6r
	+8YY5U8w4cbQ9+XQ==
X-Received: by 2002:a05:600c:46d4:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bbe19926c2mr554795e9.16.1796246649761;
        Wed, 02 Dec 2026 13:24:09 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm17200045e9.5.2026.12.02.13.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:24:09 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Icenowy Zheng <uwu@icenowy.me>
Cc: Igor Reznichenko <igor@reznichenko.net>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 1/3] dt-bindings: display: panel: ilitek,ili9488: make the port optional
Date: Wed,  2 Dec 2026 22:23:55 +0100
Message-ID: <20261202212408.3031755-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <5398114b-538c-4e7a-9b36-35029f301630@kernel.org>
References: <20261109160706.2272332-1-romain.tisserand@gmail.com> <20261109160706.2272332-2-romain.tisserand@gmail.com> <20261110-comical-adder-from-saturn-8c8fbb@quoll> <68b5a51d767248a71c050110d5faf6c50c964d50.camel@icenowy.me> <5398114b-538c-4e7a-9b36-35029f301630@kernel.org>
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

On 11/11/2026 11:28, Krzysztof Kozlowski wrote:
> Yes, the same for Qualcomm. So I actually wonder who needs the change here.

Sorry for the late answer. The Allwinner sun6i-a31-mipi-dsi host needs
it, and the PocketGo S30 of patch 3 uses that host (A33). Its binding
has only the input port, no output port for a panel endpoint, and the
driver finds the panel from the DSI child node with
of_drm_find_panel(device->dev.of_node), as Icenowy described. Panels on
this host are described that way upstream today, e.g. the PinePhone
one in sun50i-a64-pinephone.dtsi, without a port.

The S30 board devicetree is not posted yet; it will follow with the
panel as a child of the DSI host in the same way. With the port
required, it could not pass dtbs_check, as there is nothing on this
host for the port to point at.

The Rockchip and Qualcomm hosts keep linking their panel through the
graph; panel-common still allows the port for them.

Thanks,
Romain
