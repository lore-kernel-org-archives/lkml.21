Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349389;
	b=f+vtbGYQK9R0O0bV4YdMj4GnblZHHhJpAcmgV6I6xcxgPVxJf+ouWkCMVAZHuhtrqZmG
	 oICAR+IlOc5J737LiHNYxZteeb6FiV+Xsn8YZFTR7aPSC8viFhOMfTkmL4B2ecOYXy0Yv
	 BJDgbhNbLGFLIegnR8njawqyNq2QYKcE2qGKgsR/b9VoUYqAEe/kBIlTggUAT5L5xlIiY
	 WBlau94L0Wyiv1fwyTlRwXA/E+VeDPc8GM3NAacC0vgOeQ9/j2eyqqc+oYONECyrh4fxn
	 /C6+Hj9QJf1b6cGDlCh4x0DuVhzti7P+A9jCd35O11bcgdpZ0IeOTAPLCIilGp6tE8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tbbtNBumGIX0NK3gzmmpWoOXFxRt6t683xpbR6168cA=;
	b=dEacDyUg9zxxi5+PlI9IFPZZrnbgbI7uT9QE3YVvZUoP1GresQkoBI2Oa2UxH9pQN5Dl
	 9gKCCh1Mhqa8BjgPxzrp3JmNuK4KEyFj1xdrMS1Y0/5b0GljL1qQlngc0OAE69jA6+D+t
	 xIsE27rGMVH9dIpL7V4kmxpM8aqIG384EB1W2uJUcPZ9juWHm/zptQcg3LOf/sxBAmsni
	 mjgov2qr7EmS4GeyZPY8BVP/iVWDgNPV5LI6r3cGviFnlaQmKMz+lDYtgp8rqCCkfgzJe
	 lo9mYEd+vQaOaj5tpArheTw0FCR8KL767po/2TwpE64/By7s7lyaafSGYdiMnW9PUog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=jdjewJzU;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158AE606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 158AE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=jdjewJzU
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so1602009eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1797349388; x=1797954188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tbbtNBumGIX0NK3gzmmpWoOXFxRt6t683xpbR6168cA=;
        b=jdjewJzU0j8sBB6nhd96tD0Lwkaz4U8tOd8+RDy6F76XJuXp+ac6/QpAQ7Yf6FmcW2
         BUxBKYqQXIsPd9Z49LMnqtmbgHpjeNqGO5Xf6s9CDaSp96OJoZv6zB+HmeHnI9RANoac
         386TiQH56jWfNjSgHN5XpgQUSsC+IhO+iqogM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349388; x=1797954188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tbbtNBumGIX0NK3gzmmpWoOXFxRt6t683xpbR6168cA=;
        b=qBGbGBMiPgV2KIhibj2wU0MTqWMvdLQRYoGN4rQjQbKEGb8kemI2+mQu+UVTja72rg
         TBEN3pz0yglX9FOR8/F4iWrmsf2+3h6Pr7U7qN4F9wokTZNEyu1vB7GotxKgOAzPTG0Z
         sD51D0I9PK9NrVjjy0+14c7SZVd6KCsasEgGR6B4gfeM3Cj6AxaN77DTAXTkN4XMIUMj
         R8umxsv2zyim1LTvoEPlks8v75DbhXvGHVNJNPwnJGGQeL84xraOe9TE5ZT9HHnh+vcG
         AEGCbW+62qAhqOmcs2u7aOh4Zo/usTVNy+CRKNHJHU+9mdIuiRs6l8KSNazCyioYwqhz
         DXeQ==
X-Forwarded-Encrypted: i=1; AL+hErEMAfENYj8JT41kqEwUj7qCQuv4nAEVd0Hc/6CTpWkUN0rY0rEqhcQ71ukJ5ncST5wpmD8/ON0nrUHpWsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs8XNbYk4wYDYTb+EkUxOlva+3S3IEar+2pOeWdioWmLrc7U4x
	RxxGM2DypsYyqPLN65JH1lakzupVjJ7Mr1CfbPlJM8jPmBiZbS3FiozrM8eH91qMHRnusTh2ccT
	yh9LuPPI=
X-Gm-Gg: AZFdTZcRfLhl5GHqa/TYr2KmJ8YZ7NY0Q28BntGUiBLPBvPxZ1hehRuZrE4tGpjzeMY
	tysn848jF13xiWk4I/ls98ZNJvkvBESwcsRjXsI3sk4NxRmyE6q/mfxOGY1vHidm5FYR8cjoryh
	GGqgJ7NJfQxOE04OMOdtq36kE7X12RvJI7waY0odkVLUks/a111ADboFlZwe2MdifWKJ29scvhP
	iA1rx5f17bbpzUua1ViU5yxrc1FfVQp4u/LMeGimD2/MQQusomWsNApBY25sghNabX8QBBY7d7W
	zs18FTAmi7nhIdJKHxzn4b8725Ot07rVUmdJL50IMZIYKOC0PUQ+tvbdkhW11BUfX0bf7J7DjuZ
	49jU8G6LsX97CkSXeJVVPsgIU36xseJEU/fp27Gtz9AxwyIBVDeGr/fxmyFLveyCE2aYc6wD6Ay
	jnEolqAMgLrebxfS1qESDcZp4A7OWs7hZmuIuMoJbFOFEQoAixEumWUacCDU1NwO7PPulUYM9d6
	B7H+sn0fmeFZzcbvgaM/QT9HdMurHTgYB8PDkK05DMf+AAt7SAkQHpK/w1YqPKJRzOwllAsaPqX
	GqtXHZGa+VFkdTUd5hNOrl4Zq/VwvMbdm+VBCCrx+KK3tZncLMAvaILZ5S0yj7atdWCvqYCIH0+
	z7Qa9uR0Mud0Q
X-Received: by 2002:a05:693c:8858:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-38a44756150mr1750352eec.22.1797349388121;
        Tue, 15 Dec 2026 07:43:08 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1343sm5136988eec.3.2026.12.15.07.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:43:07 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: Count a core only after it is initialized
Date: Wed, 16 Dec 2026 00:42:18 +0900
Message-ID: <20261215154218.1035635-2-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215113615.2018174-2-weihong.guan@gmail.com>
References: <20261206025407.560876-1-sidong.yang@furiosa.ai> <20261215113615.2018174-2-weihong.guan@gmail.com>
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

On Tue, Dec 15, 2026 at 11:36:13AM +0000, Weihong Guan wrote:
> The rocket_drv.c hunk doesn't apply to v7.4-rc6 or linux-next. There,
> rocket_probe() already has these two, which drm-misc-next doesn't have
> yet, so this will conflict with mainline:
>
>   97e48904cbdb ("accel/rocket: number the cores by devicetree position, not bind order")
>   349a91af66d6 ("accel/rocket: release the shared device's devres on teardown")

Thanks for testing. The patch is based on drm-misc-next. On mainline,
git am -3 resolves the conflict to the same change you made by hand.
