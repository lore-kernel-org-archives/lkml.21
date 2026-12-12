Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797059538;
	b=qvfNG+GscdpE2dKi6L2m36FwXj6IDTk7O40J3LIWAt2ilq8nWxzOVovfICGRwVIiSG7q
	 s979OheHAxfmHuWsACDsRGQqUMnuSu/1tr0FtGp0f+iORuYOpdf0Zri4fyO97d+x0fOBZ
	 3ep+BfBqC41Vc24kSKLKoa1/4tsK34leTD6Wh+thte/qpzzG/oNQcXKgMS52aHIOTYIVd
	 pxnHsWwm+ZLcG+l1mSXdbvXSXUw6XyqU00T2poe9L3XMZdxWGZNmb0mC051vJaOlXuoJX
	 DoY3Ou0oqXz8yrCuhlzHoIIA3A7r5Dk/lKgjpi1QPDlHyxWKCU+BUm9Kl1/MmLWHtCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059538;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=z/dqgtosMv0XrjkuIdkBD+g81+62v/g97kQtm8xDDmU=;
	b=Rb3ZLSDBBVRrWz2DmgsPYRjbPnPY1qXuj0pH/0uk8QsnfSowhc9g4Hdk95BfG8kfiZal
	 HIb4QgXjdZW+HSFdRnZm+EFc7gp8bO8UoCE484iTg8ny2wwpXexLePmNtWIyNqniu+KQr
	 aasaFWs4ZoZppwlKmoWHmXr2rFdKvNEZtvauoogtiKT98Bcj4W37ykkrfvIvwjClw8Epz
	 eYiL5PaS+x8KtsONSKuBfHzHwAKQuON/xSChKgZWPiVi7qF9LpmlwGobd9cY/akhPkqo8
	 s+kRHT0cT+aq0jPXAXJC9YpYmkmnBYpxAxJ+as0aMyjHt4XaymsIvOCBJe3qHoq8fBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=UZVhb8Wf;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFB3606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DFB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=UZVhb8Wf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797059535;
	bh=z/dqgtosMv0XrjkuIdkBD+g81+62v/g97kQtm8xDDmU=;
	h=Subject:From:To:Cc:Date;
	b=UZVhb8WfO4VgE3WSo79brZwXgJQJqk/lz/JVjdAceJEY6VxUP/dJclsWKQdmMI70i
	 bH9ZLcLUFAYu+8ejK/0TGooHBfVqy/cjmL+e4horwduxAerg2+wWVixm8cKp+6Nj5f
	 GBkX45diLzyKJWeVVLR8trKiCAXQMn/2RsAatmnXUfp8YC7pk4xLCf73ZHtUaAPEFy
	 /3avkBasM68v3vINYVswuBequsAqwyZuyxexG9tLGzU1dS8//hk2/pk+BPLbjUZPnA
	 Vz8ubEq2OkEGAgcCEoXv8Gl/yQu+bTeWaU7JQRxpH7/ijyUFCu21K3X8ljmBu3Mkp7
	 75qr7VKZVbHFw==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id B2C0160866;
	Sat, 12 Dec 2026 15:12:13 +0800 (AWST)
Message-ID: <ee005aecde9266f9887b5d85c176bef268c42e6f.camel@codeconstruct.com.au>
Subject: [GIT PULL] aspeed: Update MAINTAINERS for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 17:42:12 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello SoC maintainers,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/aspeed=
-7.5-maintainers-0

for you to fetch changes up to 1c1c86e60e6e9fee39cac99f302e5b3f113ef6d3:

  MAINTAINERS: add Tan Siewert as reviewer for ARM/ASPEED (2026-11-11 12:24=
:47 +1030)

----------------------------------------------------------------
aspeed: Update MAINTAINERS for v7.5

Add Tan Siewert as a reviewer for ASPEED patches.

----------------------------------------------------------------
Tan Siewert (1):
      MAINTAINERS: add Tan Siewert as reviewer for ARM/ASPEED

 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)
