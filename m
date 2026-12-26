Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318806;
	b=F/P5iT9lrZ9M0K0cq9Qxh1QzxKY2MORmMZcWnanne7uxRaXpNIvFXK4GhIogr28bmBpt
	 muP70qu0ajUnN6AH4Oo+7AsbmjD0gPvqnOowgei6SxqfVjQ4Up3YEtM8nnXwo83Jbsvln
	 c7naeegeot5izHn5P2NVd6GoA3hvIiKURY8u/KJDYxTwuPYjxVAqCgPcSizYSdsg2sddT
	 jWyu+LUoDN16znyPgf0pnxy3Fq0n1IR7iL+ZvJ+d+w35udQoX0E+ip9pI3T2lY2X+dCb8
	 1gQVO1EZfhZFutWgQ/Ir87GdDCEic7yy6BhXvzk20K4nqR6v6E1SI/pa8PKL+ske2eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=RN0qWJs5RSx8sPFV5wQV/D2ghOqMcdiwfH3S2VMZsnw=;
	b=zJzi+/bnYUZcHPf80nEmuzhdb6W3cHxAcGgk1hicqa5BjjeHds6WYh8sHxsHr7a41Me+
	 xtTsnMrLGG344oJnSvJuETp3RStrlvIUW2lWPyN7qpNJI/qlb/onbQERn4//ZgIsqFFKw
	 p3Qd4UgxmNZQMDbNXccaFwPxG0yaGLc++eoZFnDqZNcvncP1fJDNCQIcZ4mn2l+7ArGQv
	 Cuq7lcvEufT8YRvAqahS+boTXk3rUGdRP/hpgqXB8BCGTkAeYDRonlm/6qIKZxOJEBfD9
	 9d5h9xAWBmu7NOEO0DXC+ELaPaupPXix/n+oKa3b4vXu/c4VJLeJH3L+dHDbAa0oozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzN5ZfL1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD801606A31A;
	Sat, 26 Dec 2026 21:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzN5ZfL1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D8081F000D9;
	Sat, 26 Dec 2026 21:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798318806;
	bh=RN0qWJs5RSx8sPFV5wQV/D2ghOqMcdiwfH3S2VMZsnw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NzN5ZfL1MAdNFIkEEmhkKY/F7mYmlC+Pc9ftP0/AR5/BJKPBuXnuo+5LtjT2wpYTz
	 6ZDlQtLFLKFo/3fepEFfanbfWJpKBLBguNIhU0tutxktTce8SF1Xct2NoVg7Rq95Pj
	 sgXp6hZyUk2J0iNwEL8W6A2wVsiB7tmXCXhWsG4CPY3rc9rgjTAeIJSz3tdp6+3wOV
	 cQbLiqhnaGcN6iZnC/qO4bXif+m/oERQLSShcT3LkAWUzPiJSqDNyNCayJZ7FptrOW
	 FGUlZ3PD3xJIfU0yRRxnA+zzAWGawwj7TEmsZDzfrQxrLV9Pk44B1ClTpKeQyxY3SC
	 n0wAQbyssICrg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D16A392653C;
	Sat, 26 Dec 2026 21:00:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net] dt-bindings: net: qcom,qca807x: fix the
 tx-drive-strength
 type
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179831880489.1033266.17562465436240695138.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 21:00:04 +0000
References: <20261222190355.3200152-1-julius@bairaktaris.de>
In-Reply-To: <20261222190355.3200152-1-julius@bairaktaris.de>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, ansuelsmth@gmail.com, robert.marko@sartura.hr,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 20:03:55 +0100 you wrote:
> dt-schema defines every property with the -milliwatt suffix as a
> uint32-array. The uint32 reference in this binding contradicts that, and
> dtbs_check rejects every PHY package that sets the property, for example
> on the 8devices Jalapeno and the other IPQ4019 boards:
> 
>   ethernet-phy-package@0 (qcom,qca8075-package):
>   qcom,tx-drive-strength-milliwatt: 300 is not of type 'array'
> 
> [...]

Here is the summary with links:
  - [net] dt-bindings: net: qcom,qca807x: fix the tx-drive-strength type
    https://git.kernel.org/netdev/net/c/9a886f7feb76

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


