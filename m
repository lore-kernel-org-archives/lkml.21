Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895700;
	b=dc/tStUnRpehlUpWZ/wwyPRE/y829conGTnUH6OikDSJ8xHB1iDfrB5I5OpC1UuwfKH8
	 2ZPvlyETbrWFJdEdXADyeoOy4MvVfahiEfrjNMGxkHie6k26szNiFFMge8yjyX1wxz6fY
	 xAfatP9ML7/vfxA/OWkOCexV9ldpyAFXBKYXPcUFKCJ/3i6u7WxLy4UHZligh9CYa8dCt
	 0UK1wvfSYU2xqAftspKQl9LiUQvgRuASjhf/mU+a+UM/MJ1RMjsFU7EbggWASxBbngOh+
	 EDdZREyhwg/SdBCeOlsyyHDbjfxl6bTgw8hS2wIuCteZjxsKfc/5Q3RlKUMZdqMMuUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=;
	b=nVXq63YNA787qdJQjWI42wOpkvOkE0yn/DySpy7T9RIn43xhm8ILB4TvUEYVEu0NYWEg
	 cqdI34TZ3sKtI4u4BUo1zZ93zhACR4F3FGe+kxJvCZODyb8tvMeZFPS4rnjZthv2qahdq
	 HY0bYA11A1zuAFvxlORP+/w5nxpeEV5aQnJvMlqZcxH7ewjwlsNaIyg35pUurzDeVl2JD
	 it+1yNkiefxOw/T935pctCiAxEJht0RJbj9Uh+zbI0uzzARNd7c5c+4dGEtx5DupxVxqK
	 e80tc+irtPkyMMVWy8YTYqCu3CcUgN28oTMbpeiL2I97wHCMDMKf3yITni4//fIQieg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aOYoCJCV;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6ECC606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6ECC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aOYoCJCV
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so11055525ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796895699; x=1797500499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=;
        b=aOYoCJCVfkhgWoDgX7QxUV1bo93il1c8+4qS7mB1JWq/IcgAboZkK2xnJUjHb0y2Jq
         SB/Kgmr3Z0CjotrgxL/L1fJr0XIwstpifUb/+hywdGO6FFZVT/tw+qUghEieOYUJhzDT
         Z8vWr4u/kYVctml/kgxCE+MetFl3qeeKi3LASmUjK5p6dg1KHxocgyD/hyEQdStg4Y4s
         2NB9uw6e7FBH7PiJHN3AGVGi8IhbTC8TQlpWyiU0MJwg5LaHcORUxZA/CSUSgdKrJknz
         xVwWC698IgIJs6mJEPwWoP4T65b67NHjoEnyf8OoAym2j++NF82tFCkMbevJRsv/Ro70
         ldIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895699; x=1797500499;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=;
        b=W8oMsBxicBhCDP+GZsuEB0LpRio3OVXJJAyVTJNMxbU806zOClNiYNE5qA2NMaV5kC
         5rtp2qmDTuu+KYYNdfL0X+uezc7lr3BsyHj/0Bk/CpivimWTFjhvt/z+gBWyLX41pbeE
         5vhw8T85iktS+PcOM0zpPwzhSBs487+C5qa9aS3NDdRalq8nXa3mlLcx9E+HgY5WTTBF
         0gFWO/+pmi1oHqlBGUYNV7OPbSoQ94DpE3EeE6Kps1LCIyqxKDEG+hAroe2pfOOh1AjA
         EZeyVTgKPnE/gvhDXSHhYNCCSSH/R1Ad8xFmpXdoYJkenKZWnLzDshBsqx8TaKrDSR8O
         x+Kw==
X-Forwarded-Encrypted: i=1; AL+hErE45MhT4I/XX50z3ooJ9S0zeVxD4SpHrxByTD0lqWCRQBYMvreiLdG1pPsCWYTPGdD2zVMudEsCVyiIG+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6CduhiFXnpLg7UhDQila15snhAg/2tDXagpOFyujCJ9ofDNmO
	touVyU4oyVF/E+F9FMx0gcUmtNwS/9aFWU2fECc3ux+KLdjokB0yyu8J19Glx4xDZQ==
X-Gm-Gg: AZFdTZews0fS0ae2U/tcoe6GgAnVfdZkrc2e8sf4BfoWCzqcRIiEfkh68+rtWnB/h3o
	bhLYNyXnVzrsUcnoi8TX+9fm9ISoy+Bdf22gn34besplC58hchIGI0r4ykoW4oyjYu7hi2Br3W5
	xVIk7J6wO7fR8CF9WdnBGf4FAGlkUjYIj3fwz9GKhvel4MQUbnXtHSxx3KzV+oy+8+7+fuiJWpx
	h2iQjK8sUws5jtgDtyscMnb4Fr1dGfaL/nPoox50L3TJvk90IMArW3sGmNqlyR1p4E75BRzRrh8
	gzTJAVpU9gyS7hKUxy1DJxGCPoSda/tYb8hdCTjNdja7/9mJ4Ha2DxzmPmxIpW3t7krQxqKF+sP
	166wEvMVFNcZnhntT8m+XwgkjifexotjnkFCWncPlUigPUdoRP2HGyM2gOWRjWIMDSY0RRZuog6
	PjcmGysDgrocWZ3FDQh3Jnu1s6ITXGSIB6cMQ7Z1uGjkTyaSuIjIgG21wwNjjJ2ZVcqExdYQIdq
	3QMewfh5XndgP7Z901uWc9G2cIlKJXHeYRd2+Q4D+7x+iC7Z3qhJjWPZQUZWfp2wV6gnwtMBfsf
	VyVPWC+Spz6hDSp+ZmmbbBQjXGLcatGdt7Px8NbIuFk3wo76eKpdmCxbWWYnO9MBerEMBspXLOZ
	dIOJw1nrb3rHExeTNCoA=
X-Received: by 2002:a17:903:32c1:b0:2eb:3599:aa2a with SMTP id d9443c01a7336-2f42c53be18mr63404105ad.56.1796895699038;
        Thu, 10 Dec 2026 01:41:39 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331931sm35593065ad.11.2026.12.10.01.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:41:38 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Thu, 10 Dec 2026 16:41:32 +0700
Message-ID: <20261210094132.870763-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com> <axlxU3dL_SMTyOGo@arm.com> <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 17:35:54 +0800, Chen-Yu Tsai wrote:
> The problem with CONFIG_GPIO_SHARED_PROXY=m is that USB when builtin
> scans and enumerates everything, and if say a USB hub has a shared reset
> GPIO, then the onboard device driver is going to request that and get
> deferred probe. The USB core then fails the whole USB port / parent hub
> probe, and retries again (almost instantly). This gives you an USB message
> storm and probably never gets to mounting the rootfs to get the shared
> proxy driver.

Hi ChenYu,

That loop is what happens on the BeagleY-AI, and it is what my
onboard_usb_dev series [1] fixes. Maybe you could test it on your
board?

[1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/

James
