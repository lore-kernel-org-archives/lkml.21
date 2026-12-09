Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841865;
	b=HHd7IVVsYy7loO+7a+qdjXAhdwkh+nZA0xD1p/guFfxHgLidNN08KDXJ0eH4vE622qv+
	 EKQIKN3rODMG+Fnk19S45D9bfGI07qQpEU0HgkkSzxJxH6bpmM4FuQBVIWueAZLv9Z7GZ
	 K7FLnlB2twN57MmRRMih3eMdMm6BlIntcDjHQHFu9K/Ynph8LqQ1bBpNBKFdOCKf0Vem0
	 bW7CC48Zkmcml5VqZ4NQ/PPRma0LzTKw+ioYOvJcxidYFZnRSLmyc+ynLuY0I1Rxor3dz
	 nh80V7P6fSAJOnsbmRpHjRDGxBtnhhsn4ToniGJPMBD5VXWcDhwRPpqhP9Kg8wDrNow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841865;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3ldOkplWlhgxMt1OwCM7pL+fZKHKjWrJixmCyWCW3SU=;
	b=rEPxKQvEUQFsqDzj73fFiMHBVHozph5SJzZ6RJOwd9evmSRADWjypRVM5ct1bw16io5O
	 vQ33kg8YDrWH9On6fUj+YkBB1cc6mEYTKsIkisKz+10PJ42luwP+ymMRzAnysAlp+thf7
	 9pKAyzm99g7EsEQyp83i9+ac5vhzV+Q3AKUWOUYRLwZMUQFp5hAmEqaGYPM23xDYugcgS
	 IGi0fNakmjXrBEl6Yh1aYZZRGYFIdWf6N63S1JRKKdIeiLergHBet+issL8QMbjeCGiGK
	 QA6qrdPQvyGj8zUGSWUjiadDg9DXWsqEMUPAEiLIKRK1hP3DVGhJMj2ZYbQPHSt3bJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/yxDotG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8AB3606A69B;
	Wed,  9 Dec 2026 18:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/yxDotG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4674C1F00A2D;
	Wed,  9 Dec 2026 18:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841865;
	bh=3ldOkplWlhgxMt1OwCM7pL+fZKHKjWrJixmCyWCW3SU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=e/yxDotGn5zVXaNbGlIp3wMqqmEF7I4MJ40SqndX3KyDWZ8s5W6z2fhhraBoY2XeM
	 39vjr2vTO40N+bfmm1zam9NpGb5AXb7HPFAhDSlSs+EeLD5mKCxA/CFhxTzq2Zp0AH
	 Lwo4w6MXYuSDQ5oLTjZFsGXXkv6hgxuo3C4V9YPfsgYOtMd5TLtffkgh0v9MWHYLHM
	 pVRXJb8obDrvW0x7r1X+WDna5J7XnP1hqlw198KGDBBNK2jhzWu6I24vovo9WArtMj
	 474+9A8Z6FAZggwgsJLsOeRJMU8Mhs92SSxFAjUurdi8rDg9FgWmowZwKPes2QrDaN
	 UUJoMzeEzfpPg==
Subject: Re: [PATCH net-next 10/13] dt-bindings: net: mediatek,net: add
 ralink,rt2880-eth
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
Date: Wed, 09 Dec 2026 18:44:23 +0000
Message-ID: <179684186380.3148.16168775703565241183@kernel.org>
In-Reply-To: <20261205172152.3142989-11-hjf3108@gmail.com>
References: <20261205172152.3142989-11-hjf3108@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] dt-bindings: net: mediatek,net: omit wed-pcie/sram/infracfg bans
  on rt2880

--

> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> @@ -445,7 +446,9 @@ allOf:
>        properties:
>          compatible:
>            contains:
> -            const: ralink,rt3883-eth
> +            enum:
> +              - ralink,rt2880-eth
> +              - ralink,rt3883-eth
>      then:
>        properties:
>          interrupts:

[Severity: Low]
The commit message says RT2880 has no ethsys syscon and no WED. This
block, which now also covers ralink,rt2880-eth, only disallows
mediatek,ethsys and mediatek,wed. It still allows mediatek,wed-pcie,
sram and mediatek,infracfg.

The MediaTek blocks in the same file reject these properties where
they don't apply. The mt2701/mt7623, mt7621, mt7622 and mt7629 blocks
all set sram: false and mediatek,wed-pcie: false. The SoCs without
MTK_INFRA set mediatek,infracfg: false.

The driver points the same way. In mtk_eth_soc.c, rt2880_data uses
RT3883_CAPS, which has neither MTK_SRAM nor MTK_INFRA, and it sets no
offload_version. So none of these three properties means anything on
RT2880. Leaving mediatek,wed-pcie allowed also contradicts the "no
WED" statement in the commit message.

None of this breaks valid RT2880 nodes. The problem is that
dtbs_check will accept an RT2880 node carrying any of these
MediaTek-only properties without complaint. The later rt3050 patch in
the series doesn't close the gap either.

The gap already exists for ralink,rt3883-eth and ralink,rt5350-eth.
Would you add the three false constraints to this block, either in
this patch or as a separate fix earlier in the series? Or is there a
reason they were left out for the Ralink parts?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205172152.3142989-1-hjf3108%40gmail.com
