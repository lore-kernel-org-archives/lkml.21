Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446721;
	b=t/QMLWtwUWTelCbrT6CvpVuM2TEERAWBSsxKPesRsiKz6pdGXrQK4wSMbxJN8jiSM/hV
	 gTeDobA3M1nj3xbJA1zss2t/T+UQ34aRb/IAFDQuI18Rfeg7LqIZGj5dD74ilwvrHAbgZ
	 z3juUHdpWl+8rdUcnEzmwp/4zmTIPSOICVSmjYYr9oIzMF9aZCM2E3VbGCJ3mYetIuQZH
	 NH5yaF9lJkVsq3AEybtV8lS5IE/+03b+8ZYYgnY5+aI5Y6j2Q0zQs8hPkdoAF2HNY5njX
	 pQgaTjZw9p0xDZ8ekpSF4METZP6pvtiXJBQINdEolzZX9HUbR9ynMMRhrZkdMKBmtag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446721;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YX4b32AjoZn0OvXQlKu8rRoACnohNU9QiNTpBbeYNnQ=;
	b=1Tz73okFba20w1uoFIVtV3ihKqK/H0sr9fiqUd6ATIBhwmxAYU2qWTKcGpRpy4U2qFJ1
	 f96DnaHnNzIGo67HmFx506COsVcUEv/y76iE16yVfSNb55KS1l9psn0syyWa8y9J2W7Sw
	 Q5H3ghIfXi79Y/1pGL/45kjvPkm9MdLGuKGy76rDpVJc9ycXN1mc1WjF0cjt96xZS9ZYu
	 GhtamQr9hU6MBUbAPPdD2C2ZQnNBDg53sxeKB2uBCsDGXqqmJORuvtEEqdTGi1Tkw6LvN
	 iqCbcvSLlQ4reNw7fhC1PTVHMAQgNmLFIrloqwjZU6egCErH4ZNmJLZ+U0SpASSaTPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiVJNl+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50A9606A31D;
	Wed, 16 Dec 2026 18:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiVJNl+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A6B21F00936;
	Wed, 16 Dec 2026 18:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446721;
	bh=YX4b32AjoZn0OvXQlKu8rRoACnohNU9QiNTpBbeYNnQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MiVJNl+Qh1A+2EY/QZcX5zQQIF4PNtwpTn6iFkSZ5HfQVtiW9o4+KteUDTa9S39v9
	 orWcLrBW1KRBFYlaw47w7psds4quHgexJYjo713R7t3svLPDQrYAGPUJRVKLXkMArc
	 y++pN4r699uITF2Yn5Qhw+SybQTRVYEt71XkoNjTkNLis/ja8o2OlQgtvxT1r3/zk6
	 YPGNOKUTTOmCy2DCyEEnpDGEjLpalfIwl1XBrSWNOdX7x3ceOuTrzMpAEiVwPjuwWD
	 taNspmvvuo8G/AhcV/mPWVBBFPee0RAJx0CXORxnLtmArx4JwH5Owe7n8f34qQJM2E
	 IjoJmYrRE2riw==
Subject:
 Re: [PATCH net-next v4 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 florian.fainelli@broadcom.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hjf3108@gmail.com, william.zhang@broadcom.com,
 anand.gore@broadcom.com, kursad.oney@broadcom.com, rafal@milecki.pl,
 linux@armlinux.org.uk, bcm-kernel-feedback-list@broadcom.com,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 18:45:19 +0000
Message-ID: <179744671951.3136.14138641871457980357@kernel.org>
In-Reply-To: <20261213104515.2030408-2-wafgo01@gmail.com>
References: <20261213104515.2030408-2-wafgo01@gmail.com>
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

- [Low] The new binding
  Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml…

--

dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT

This adds a new binding for the SYSTEMPORT Ethernet controller in the
BCM47622 SoC, which is also used in BCM6755. The block uses the same UniMAC
as brcm,systemport, but its DMA engine is different, so the binding is
separate from brcm,systemport.

> diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> new file mode 100644
> index 0000000000000..e42f324454502
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

[ ... ]

> +description:
> +  SYSTEMPORT Ethernet controller in the BCM47622 SoC. BCM6755 is a
> +  variant of BCM47622 with the same block and uses the same compatible.
> +  Not compatible with brcm,systemport, the DMA engine is different.
> +
> +allOf:
> +  - $ref: ethernet-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: brcm,bcm47622-systemport

[Severity: Low]
Should BCM6755 get its own SoC-specific compatible with a fallback to
brcm,bcm47622-systemport, rather than using the BCM47622 string directly?

Documentation/devicetree/bindings/writing-bindings.rst says:

  - DO use a SoC-specific compatible for all SoC devices, followed by a
    fallback if appropriate. SoC-specific compatibles are also preferred for
    the fallbacks.

Because compatible is a single const, the schema rejects this form:

  compatible = "brcm,bcm6755-systemport", "brcm,bcm47622-systemport";

That means a valid BCM6755 DTB can only carry the BCM47622 string. The
driver's of_match table also lists only "brcm,bcm47622-systemport", so it
cannot tell the two SoCs apart.

If a BCM6755-only erratum or integration difference turns up later, there
would be no compatible to attach a quirk to in DTBs that have already
shipped.

The description itself calls BCM6755 a variant. The top-level family
binding, arm/bcm/brcm,bcmbca.yaml, already uses the fallback pattern for
variants: brcm,bcm4906 and brcm,bcm49408 each fall back to brcm,bcm4908.

Could something like this work instead?

  compatible:
    oneOf:
      - const: brcm,bcm47622-systemport
      - items:
          - const: brcm,bcm6755-systemport
          - const: brcm,bcm47622-systemport

No BCM6755 DT is in the tree yet, so this could be added now without an ABI
change. If the two parts really are the same die and the exception is
intended, could the commit message say so?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213104515.2030408-1-wafgo01%40gmail.com
