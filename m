Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054209;
	b=ERN8bMAm2NH7aqT+SMgNIG6Zjk7Spd4IraSR2yru1mXGmJgaflOVo4hGjmcMuxVfMO1T
	 x4/Vvw7Mto2dHwK3o/6+DRdE6KfLfAGvBFB0QzlXLjrcCOUPOvc1HOP7IGA0n9T32tVbZ
	 aW+33SNy5hXF/D5HN8jIiBI67NMjw/FW6grbU12E/x0AnYf6jJdiIEZyhaOXeqLkCicmZ
	 M1t0nC7HOzlv7yEWRDS+6X4WkrjMhCYrff5RgtjbpHPLU9xLIi9047XUu5O+xNA1jV13J
	 JzI5EPnnCuhNhPyrOPpus2ogd0doJZogJGioBpn1utse3xIsL4x8P5v2tDihlWHxmHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cQCe9bdz36GDyJRDRJGnPfLu2E70FAO9siwELORQPOo=;
	b=WfcwNPpalxwgQnkKhL6ZQqZEual/sWqyjW955tbH4GAO1s/vB1hV5mBfFcafnKO4tBPZ
	 KftO5T8QcaMNdk+FRe/3H6piz/ah8VuwHXCABUvGKQ34Uw3JfLjO1TnSmJSFQUActSklB
	 /oiNqSBXiKmAp962BiHiVWSQSqQwau2Ler68iUZf/016OBbSnPcbHkiYgQQ9mGwbrdEMz
	 keRUnbT4rRjpDshE80KO1o5nVf+47qOoygXkbeX224F8POyvY+tjfeP+ldQVKnq3tSN8O
	 LAhkrhDx1EyRxuIDOPSY7DsOsfUf1ydoE9Hb0XM+otinTiNA/k3I4xzfTo+e6q/T4ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIFGrefp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A9B606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIFGrefp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54CD81F00929;
	Mon, 30 Nov 2026 15:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054209;
	bh=cQCe9bdz36GDyJRDRJGnPfLu2E70FAO9siwELORQPOo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SIFGrefpD8lDaRqk/BsTsElHImUcrmkU1RsyrJWGLEaxmHXBxOmKl+WmV/a9IZK8l
	 ctpSuuwa1CH9jiKjGCHsgCJVIVLauYoznXVGAnxkyGmZuC7Z7bkvet2X2cAR++0+Ih
	 1FF3sBkwnqYchXWXaXsiuYz71wnSiT4C0vxqQs15Z2UA6a+XNPkamR5L4GNaQEGnmW
	 tARm9FXbtop8m5REQ8EjdyBJbtwvcEQ4/8jtflcyVWiSDXqN1XlkZRQf2KSp/yZJgA
	 jbA6MIItvutjwU43ZP44LniKQl+TbugQgJCyOC2iEpyzWM4xi/Gi1xVamp81JtTCpj
	 ZRUCzPPB3C+YQ==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Liviu Dudau <liviu.dudau@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Yuho Choi <oss.patchbox@gmail.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Nicolas Pitre <nico@fluxnic.net>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: vexpress: Fix device_node reference leak in tc2_pm_init()
Date: Mon, 30 Nov 2026 15:56:38 +0000
Message-ID: <179605414123.2035276.3718832805260947589.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261124153755.338370-2-oss.patchbox@gmail.com>
References: <20261124153755.338370-2-oss.patchbox@gmail.com>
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
Content-Transfer-Encoding: 8bit

On Tue, 24 Nov 2026 15:37:35 +0000, Yuho Choi wrote:
> tc2_pm_init() looks up the SCC node with of_find_compatible_node(),
> which returns the node with its reference count raised, and passes it
> to of_iomap() and irq_of_parse_and_map(). Neither of them keeps the
> node, and none of the function's exits drops the reference.
> tc2_pm_init() runs once as an early initcall, so this leaks a single
> reference at boot.
> 
> [...]

Applied to sudeep.holla/linux (for-next/vexpress/updates), thanks!

[1/1] ARM: vexpress: Fix device_node reference leak in tc2_pm_init()
      https://git.kernel.org/sudeep.holla/c/0cf1a28963b5
-- 
Regards,
Sudeep

