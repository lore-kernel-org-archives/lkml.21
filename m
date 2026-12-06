Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796564726;
	b=Pw+d2vjR8mBagnqopTVl71Us9U8QvwvG+ogR5uvFGQVqOMObtHClfTmmcQMNntIEipUK
	 fw1I0JClRDtQd51n3rHF53QZQNsOYTCAcXNqJZ5TN6AszlqO5FsEGALknstprxnTDaExM
	 Z84ymhvJs+z7H1qjGJSMKWXYq/7eO3sMuVqO4ejsQKWd5c2QVEjMWp2/7evOEJnDtOT/t
	 WdLXCQjCHi9fKeIr1WBVm0v3PWW4a0Ce5E9C2t/wLXilLzi6/tTKv5v36s0iHBxDGESdP
	 Ud6uBZmoiZ9UQq+AMK9UMkBbhaO9iyzPsBRpR/t0gCDtNCfAHjCPfK7Oz3BFg/mj4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+QwkJrhZlcIa62XRxKlCryFxFEHN6KmAq6QCjDE4Ebk=;
	b=1LKmE8I74QPNIwFLwpE5RFL1DlgnIORVN2iECNoPrt9PpITOSfs6WNfIGl75GmuPRy8R
	 bCES3V60X2H1Nh6otWcFbKFrKZTaJFjAextloRwF/fJqR6G1wzPBYb4LdzPu1p8ePW4vX
	 sD5eKesM/oT4h/dsQFe4yfspqJpC5Js7oSmBg9IcxqXyBEkwhqJAFwsdd7inbP9qmdXFg
	 Z+MXvsmcoajDjrdIyIypASz73/+XbaAnw7D7uiG5a6ngSEINUVCinFJjezptnvBX3jWrx
	 b3h6w3V7X7nMZG01vuHbsOAppEqTRrBzC3vphJveW0J1VmEVEShjASwlMMiSO7s8fjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=M3mqTBJd;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8787606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8787606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=M3mqTBJd
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386c71feeeaso3170386eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796564725; x=1797169525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+QwkJrhZlcIa62XRxKlCryFxFEHN6KmAq6QCjDE4Ebk=;
        b=M3mqTBJdcS9B47HMS277i4HfSIkk3+yM/8vLC49G+7CLoxbxNh/s3/J+5K1LizOv6m
         DQkxE7qSP0bgD7er/+WI+jwjylTtHOMRsi5ygfIawoFISV1fJEAr5Po6fagkFkyHtsxO
         OwoBk8sRKtczUrdYp8i4bIvDm9ktpT+dZJtZE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564725; x=1797169525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+QwkJrhZlcIa62XRxKlCryFxFEHN6KmAq6QCjDE4Ebk=;
        b=CPG02BU7bt924K8O9qd42el+m6t1bA5ipq8PPRPqtcKZW4w3DVQ/r+0TzeIEhBAqaX
         2oC0e8N/lgi/6SB/v0VzUU9nmEmgRNnW2tq0X/RXB6LrZD+keBZmBdTOd5VClyvWHthW
         fALvMidSEahwYh3yETvLZk4lay39BAM/7G95nMVmFuc6oZcUxygiW89L8hmxvwVISUyG
         QEBuf/uzjOvzRPktH8OoZXXqRZXd7nVEFuaSnGxURE6xyP4h6KCHLUVYvVlsyAfTEk2c
         UZMHiWoqVUZkDb0BzGhqtV0LAcMPckX8+uSVdfTS+s+zahOJQuuqfBCSgk1UW3R3nmD/
         KOmg==
X-Forwarded-Encrypted: i=1; AL+hErGqcpYQ1U/3FdQyvRJcRDSLFMAwE9BKCp6zthifYdYtmGcbLglhvn5i3ayOBndAIqaA9Py/snkSStfMq3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEz0rtKYNxfT5HF2FJcDA1yEaQ1kHfdfTdv/UxaEfemkuA+rsZG
	6TZ67Cggpe1ek7vKuMnjJ1wvDNLhyhp9p94f53gCY2akkUMPk/np6ZFjxfP230I63OY=
X-Gm-Gg: AZFdTZftvPTO8ZwwI5Zz4UiGLBDlzc+darkpPROVa978L56OgDqds1L4CX/tZv9Va9p
	FRiKO/oUpFG51vb8tcRCxbVHJ4o80jMQhgfb8XIXxiWoi7a1Rm5AmLsiNhgKQSmlXiOfwKFvB3z
	rrdEPdtpiECnu1wsGuP9SfoQn+/aKlGPsKis5ZXDtNfaigkJbvf+CFxGKfQk8hT63FP/kkC+1qv
	+7K38j1gTc++DSR1E+9mAGGN5M0SEIrNqShLmqF5m6oXzVPgAZ9sCs1RSuYHqEpMMQBZ7zM8D1s
	QMGFzH4LEXV1aSmNWaTYDyrBe+hePsQZeBIrudD4nlxfcFLSGP2g2CKKVrauRYbW3ftxFgw+gVA
	ZcikdkRZZLDLKBBMtJ40oxrznr9eLgYzYw/se9UcOsinYmhr0VlamBdctn5oxxI3chT0fERbsFo
	lXAUqrZFX9WuKpzZjKXKnQAkaiEstUahrJuIKvUOnFlrNhiq8VnmoCWPj4ipZW86iw+3kUXG1C6
	m6TEwk78dSwxQ2feYW7R/AyDaSEm9gpwtvmI/IYHjG1TrZtlOqVGnoxlXJT1q3HL/htTx0L5TMt
	uNyEd23EJQ10uJ3mU6G/4e8wpQI8kQphRVSbHf0nlTPe3hOGNl1xqYcsf4+BTeJ5/0USUDO24jL
	Fk6rwy0JwiRbK
X-Received: by 2002:a05:693c:6304:b0:386:c3ad:dc25 with SMTP id 5a478bee46e88-387522038e8mr8427127eec.34.1796564724650;
        Sun, 06 Dec 2026 05:45:24 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm35588623eec.0.2026.12.06.05.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:45:24 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Gyeyoung Baek <gye976@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] accel/rocket: Use the component framework to aggregate the cores
Date: Sun,  6 Dec 2026 22:44:57 +0900
Message-ID: <20261206134457.15009-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-component-v1-1-57d3585c69fd@gmail.com>
References: <20261206-rocket-component-v1-1-57d3585c69fd@gmail.com>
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

Hi Gyeyoung,

Thanks for this. I agree that registering the DRM device at the first
core's probe is the root cause.

I ran it on a ROCK 5B+ (RK3588), backported to 7.2. With open() polled
during module load, no open() saw a core that was still probing, neither
in 20 plain reloads nor with a delay before drm_sched_init(), and
inference on the three cores is fine.

One behaviour change: when the probe of one core fails there is no DRM
device at all. With 97e48904cbdb ("accel/rocket: number the cores by
devicetree position, not bind order") from drm-misc-fixes the remaining
cores work in that case. On top of that commit core->index will also need
rocket_core_hw_index(), as the bind order skips disabled nodes.

Arun's "Serialise core probe and removal" [1] closes the same window with
a mutex over probe, removal and open, and keeps the cores independent.
That patch alone also passed the same test here.

Tomeu, which direction do you prefer? My patch is only the minimal change
for [2], I can drop it if one of these goes in.

[1] https://lore.kernel.org/r/20261206-rocket-fixes-v4-4-75a6279bce98@gmail.com
[2] https://lore.kernel.org/r/20261203140128.6813-7-tvrtko.ursulin@igalia.com

Thanks,
Sidong
