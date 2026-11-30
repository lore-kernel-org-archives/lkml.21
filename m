Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069464;
	b=bBfYg11gpzGO4MHbXhatE2lwLjR5EmG7Zb88WwcUhgiO61SuNggKxEcMj7pShG67NMgv
	 rudGeJ3iPpJDlBQsT/U6NQndnrKffP3otWeiiiIjMUWb0XdcC1+na4lIpEYL7KuC9zjVA
	 aJ74xOMk6ZCkqBcM1RbWdeqmK96EZPv8MZo7JZPvqBZcIPZovGaNI+v+oq7JbG8fyPYZb
	 kofqXJVxHC3uLFolaartMzcj134TyVEAD+DrZ/aS3odZh0AMxtYZXgWNPkSBDGvaK3yv2
	 ORd+MZK4sC/vvlRBY14yeULkH9Xd0tdj9uIaRSxj0UT4qikd+ujJYDzPzc82JPDwE9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069464;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=F56WQrgPobbqIOR2NvO9d77pb5lyXi+/+KgtqxYBOAA=;
	b=swa2034TZzfmDvtesxx9kO7VWx8NFRoPOKtbx0LrIBhjXPSgJAlcNfeFjNo0y3M8ROBP
	 9ajTBLWhehlv+Pu3HmE3/XD/9KKHNu4NGg1I8s3oasdnzU+Kl44unBiezhvWGlJqiH59J
	 1dSReGbMr0fEUZUnCiHy8LENUZpAbc1ui7z3xoWiovOwgUoF7ROAYAazQtWRH7tNPURdQ
	 aN7i1k6SyhoNCrfz1t79w1MO8R8D1Hm0cbvgFUrc1Ep0YImzvbYblagXguk88qG0KCSu+
	 ZbJO2fFnfmmV+Yfx9ut9KnbCpUpLdFsKOV0a/ARPthARVZ1x8PVbkwVnhQODi39dDSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dVS+/ZRI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97576606A32F;
	Mon, 30 Nov 2026 20:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVS+/ZRI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A421F000C1;
	Mon, 30 Nov 2026 20:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069464;
	bh=F56WQrgPobbqIOR2NvO9d77pb5lyXi+/+KgtqxYBOAA=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=dVS+/ZRIiDCprrmTaJ5tGfmzdCPYBjbTJtc4EStse0h5orcsudyh9wha75EYtzaHc
	 /OfQekoBKOTAOd5w7fVnj+xFUSxoyIOsAinAi4WOYU4oKD8mrP8TSzNOkBJL91rZvE
	 doO5RsHKQncuFbqUAdfEtJYIda9gNoH/YwuK5eIFJrqyKL76AdLc7Sfboy44Q6YGp3
	 q2k07BkodqM4GkZed7Tp6ofvUbTZ7j5yM8X87HQiZOImFR2HmHl7xVhF2JY9n8YAFt
	 2SBGgUM2IU002Dxh/0PDoZ7AB90mVxF8N/RgNOX006/QXcRcLf6N131xSzgwMWTHEu
	 wV50hjE05QyCA==
Date: Mon, 30 Nov 2026 14:11:02 -0600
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
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Eric Dumazet <edumazet@google.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, netdev@vger.kernel.org, 
 Russell King <linux@armlinux.org.uk>, Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Heiner Kallweit <hkallweit1@gmail.com>, linux-kernel@vger.kernel.org, 
 Jakub Kicinski <kuba@kernel.org>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 "David S . Miller" <davem@davemloft.net>, 
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
 Paolo Abeni <pabeni@redhat.com>
To: Jisheng Zhang <jszhang@kernel.org>
In-Reply-To: <20261130165639.12839-2-jszhang@kernel.org>
References: <20261130165639.12839-1-jszhang@kernel.org>
 <20261130165639.12839-2-jszhang@kernel.org>
Message-Id: <179606915917.2018397.10496358739035902308.robh@kernel.org>
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC


On Tue, 01 Dec 2026 00:56:38 +0800, Jisheng Zhang wrote:
> Describe the Synaptics SL2610 integration of DWMAC 5.20. The PHY
> interface mode and the routing of the shared MDC/MDIO signals are
> controlled through system-controller registers.
> 
> Add the compatible to the common DWMAC schema and show a PHY connected
> to MAC1's MDIO bus in the example.
> 
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> ---
>  .../devicetree/bindings/net/snps,dwmac.yaml   |   1 +
>  .../bindings/net/syna,sl2610-dwmac.yaml       | 128 ++++++++++++++++++
>  2 files changed, 129 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/net/syna,sl2610-dwmac.example.dts:24:18: fatal error: dt-bindings/clock/syna,sl2610.h: No such file or directory
   24 |         #include <dt-bindings/clock/syna,sl2610.h>
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [scripts/Makefile.dtbs:140: Documentation/devicetree/bindings/net/syna,sl2610-dwmac.example.dtb] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/builds/robherring/linux-dt-review/Makefile:1726: dt_binding_check] Error 2
make: *** [Makefile:248: __sub-make] Error 2

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261130165639.12839-2-jszhang@kernel.org

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

