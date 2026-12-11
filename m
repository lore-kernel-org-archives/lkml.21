Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011167;
	b=R9N33aJX0oTAkkaGCwS6+0LmIace6I4l/RoI980YHik8EzutbAn8oK3yB3yxYuAAu1kS
	 oJ8UGyJaM5q53GU5912jA2JxihbdTAWRtMo5xhK7p8yX97cqd0c0JEXleAq6ZeV6vKfC+
	 FTLS5kMqO8DjnI5oPsyiiQ9fMslEriKErXqLxLTuib83DecpZqtr1Klkl/3rznY5687Nw
	 LaMbBKFKn5a3ZUqx6cVWJFgb72rHOlcaQjYiWOdZFBCMCFi7VIvQRDY+FcMsYsn2m1ZZa
	 +e6YgSfizVrkRTcMxyKwvl5uS9KfUIOEfDmpC2jgvH0Lqpqmwj0Y0va/J15UMGfcAYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011167;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=9XMAolitSVusuyI2KezouRPGxv/DqywgcswnZ2xQIQM=;
	b=Co2x8oPMXfNrac632RtOqx8pwiBXS3frMEa2CS1Qbtk4qc4KeNoTrs6nO2MmZW4dMmaW
	 b/D0bq/puDgUxWlivaE5dLjErJXfmcH+NEAVKLv55nrFgumAeGxQQ5bQvz6OHsSGbqsst
	 dvOLlTSFxvBb4teY90jOP0FLjc05Py4RoIBxKxYwtNyU/M/z8Lzt+iIf4stcXktBhaYMk
	 b3GYHITMwyBTen6b42ggNYwkEFYvDVvY4iom9M5yjXRu1Ft4Hx0LBGvhaUoGBZr4i1PAu
	 /PxRGiMQXawqs73oEytMC9ZIskFpeqw22WNTyTq+fXCwAFzjnwkC5Jb4H5L+1QPrDsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBZEcIyA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A67606A325;
	Fri, 11 Dec 2026 17:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBZEcIyA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA4E41F01563;
	Fri, 11 Dec 2026 17:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011167;
	bh=9XMAolitSVusuyI2KezouRPGxv/DqywgcswnZ2xQIQM=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=IBZEcIyAMb5AV1EIMdrxfv0yjB8VUolh6sG7D09eNJIYFQKecqfU2M0HvPUGTi3VD
	 hnOQ6HofWVIZlBqFnsFa77xIOOo9dhn18ER0A2RrnQx2/0/poURfmJM6O7h1DeeSVS
	 qTM9AC/1kMAfp4T7TlmKp7to1xwNQis0xpubJg0LjvFOmm+7q7hRjoD1O4hKZXrVZS
	 9vDwe7eClqQBHshBzsWJazpJfxtO241rVAE6U9+e49eAU4LAF8Ioj8QW10R6XdGxfH
	 i+pj0Fx2BqmdJfRmERH81G/3UGm20vhAYTWVL8IjOnOYnX2Q76b1gqjCjnIObhq55l
	 2Kh+T5DKgejAg==
Date: Fri, 11 Dec 2026 11:46:05 -0600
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
Cc: "David S. Miller" <davem@davemloft.net>, 
 Woojung Huh <woojung.huh@microchip.com>, devicetree@vger.kernel.org, 
 Vladimir Oltean <olteanv@gmail.com>, 
 Dipinder Chhabra <dipinder_chhabra@dell.com>, Andrew Lunn <andrew@lunn.ch>, 
 Jakub Kicinski <kuba@kernel.org>, UNGLinuxDriver@microchip.com, 
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
 netdev@vger.kernel.org, Tristram Ha <tristram.ha@microchip.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Tristram.Ha@microchip.com
In-Reply-To: <20261211024928.12686-2-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
 <20261211024928.12686-2-Tristram.Ha@microchip.com>
Message-Id: <179700962551.16511.8722667922117648238.robh@kernel.org>
Subject: Re: [PATCH net-next 01/11] dt-bindings: net: dsa: add Microchip
 KSZ IBA transport


On Thu, 10 Dec 2026 18:49:18 -0800, Tristram.Ha@microchip.com wrote:
> From: Tristram Ha <tristram.ha@microchip.com>
> 
> Describe a KSZ9897 managed through Microchip in-band access frames on
> its DSA CPU-port Ethernet conduit.  Require a single CPU-port phandle and
> document the optional management destination address and security
> constraints.
> 
> Assisted-by: Codex:gpt-5
> Signed-off-by: Dipinder Chhabra <dipinder_chhabra@dell.com>
> Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
> ---
>  .../bindings/net/dsa/microchip,ksz-iba.yaml   | 100 ++++++++++++++++++
>  MAINTAINERS                                   |   1 +
>  2 files changed, 101 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.yaml
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.example.dtb: usb-ethernet (usb424,7801): "reg" is a required property
	from schema $id: http://devicetree.org/schemas/net/microchip,lan7800.yaml
Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.example.dtb: usb-ethernet (usb424,7801): "reg" is a required property
	from schema $id: http://devicetree.org/schemas/net/microchip,lan7800.yaml
Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.example.dtb: usb-ethernet (usb424,7801): $nodename:0: "usb-ethernet" does not match "^ethernet(@.+|-[0-9]+)?$"
	from schema $id: http://devicetree.org/schemas/net/microchip,lan7800.yaml
Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.example.dtb: usb-ethernet (usb424,7801): Unevaluated properties are not allowed ('fixed-link' was unexpected)
	from schema $id: http://devicetree.org/schemas/net/microchip,lan7800.yaml

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261211024928.12686-2-Tristram.Ha@microchip.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

