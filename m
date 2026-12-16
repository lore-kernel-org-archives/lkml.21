Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433495;
	b=UMRquHtj1RaQsgZIuP2aIOxJVGHsq3slZP+zjb9N34DEzCFrMFCfZC9deL8xc8db09P+
	 1frdm8A6no8Ku5NcJJi3E3Z9c7T7SnyYHUQSWAMz+MtLACVeqa/xd+x9XFnzsXPvMafUf
	 BpiGBngDxpvt0gNJW9rNAke4CG7dUVzDZJDHWy93ZWb4/aHC2Q0naHVja6RFdzWd13G/B
	 unfocfzDIDaw38OZ8UKJidZ7fDd3oRyACDzLO6PW9Hws4qvvJntamUCB2wHLe63xXFCrw
	 MEf9nAYDQRtgsRjmYoLVkdNaQwVoCDjnroIHaSdwqf0EqplMbrXcTdfDkSQRKK6aJdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=FLEhzGhD3+5oZ9JyoDiOeqbpjUZTbVoQrmVmtRojHFk=;
	b=ijEVwbYeoWz+z1sOcJBPwvYw/o35GYQdLJoPxKdtme5aBkU7TfIOd8Xz/qFul775KDUD
	 ajGDttqHM/Dp0cPQwYNfJYcp19IfPwDZvlWkySbx60r7CfINrlY4vcWnWaxb9Oioo1wX+
	 f4y0xi3CIViW+SLx0PCzm+D5snrh10TnzM7GMOLbntv7fbYlYOlKF5ChRw+uO9QeDyxx6
	 /v5puWDB7I+mOJ8l75jRVlODNlnOHBgCbR1Tj6s5nDT/bCinwfpCoJX1+5F5dN5z+JJHd
	 Pe4pmFIY6rggZdomxmLCxeyW7S7x4IRZk7qLrfC8i6fTagKEh6IfCRPCrOyyN5NvJbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="TTcTu+/b";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D0E606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D0E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=TTcTu+/b
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso89787f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797433492; x=1798038292; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FLEhzGhD3+5oZ9JyoDiOeqbpjUZTbVoQrmVmtRojHFk=;
        b=TTcTu+/b0nhyvImLIN7FXcIXMgx6yGI8KY9GhtfgJxYpdCW2kdpY/A9GNnkkUKx2mo
         aSRIzbvxLrq5+xJTjUMeMY7E3BCyJtxPHB+IiRkGAC783otpAt9bje7oIlk/lSK/PQYb
         ok9QfduzVCxTWOxXKLT4c4AUcnBS3aj8fbdWyTrEGQggT647vZ6Mq+GLmrtIvA16mc3P
         SSJmpbn1/KxNhaYZl2xr7nWB/4/IDC5YFz6kmMCwQEIYGNz1WwtVHwGL6kN/GI7DoeF3
         LtWyRSR2kwwOCzWEMZpHAgQvXt/10ra04DDhMgfv+GduFmyj9x8QGN/AX9xAQSX5hEub
         7ufQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433492; x=1798038292;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLEhzGhD3+5oZ9JyoDiOeqbpjUZTbVoQrmVmtRojHFk=;
        b=vo1cRvLFAOvr5HZ++bWR4sLUOgBWcfwk4XxkowIM9M21znmxK0AfI6S4DnjLk5dfYU
         IFwO4rckGaDCFjUNOCrCzuVPh0IoWnnjxhLXzYEYCxKUy2xjuVfV+8r0QcQfgJAE+oHR
         QEBOcES1tVRHf/XTOpUOgz2O5kn5F6hoUVl0AwUXuR2ABBCm0sCBHDDVuBysNQG164nA
         alHQ6dqAfX2rKnxDKCiawLTclKHtfZkECb0ryNe9ViLde294w1wizJ+RLjsoJGpqj9mJ
         yl8oHAzm0bsB5bTB+xevFBStv1ky0lZTGqVUpBq/BHA6EqxjIT2YjlskZce+mgo8mQVZ
         r2hQ==
X-Forwarded-Encrypted: i=1; AL+hErGSRQ1udHCgUUUpSwRUdnC4XfXJj54hDxRpneXiPlXfqwo377GHCI9YWQHd1zlD40UUBwVXgIGPpzDzxiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFefYBnAEZFh2fMu/hEMemXeqhGDS46HaBwTYnxsnFimPuLPBdd
	aE1Xf/YzFIt5ZwikzHhiW8c4bDJ/pyOVLcF2QGYcLOkhe8JITJ/UYFGLH86FuCEqTA==
X-Gm-Gg: AZFdTZef70udTAutKbETA07/NiDXnGIA6eNZCnRSJf80lWT2oP6I83lMWdlTmYA/5Pd
	2bMJKw2GLgsc7zuFF5eoNUWkNBVfC9q/8NyrJ7/WgRV2M7GiBCnogohSon4V+qDttI6Fcj45aDa
	JYac/OblYwIZdxZ/B/XRqvu1BMlYaIUlUhbl+i3GcUZ9jYdPM7/+lEfILhumKkTr4jT7B12UXYT
	VTxjgkAwUN1f7fXGRbMPA8fIX0TFRl1ORuB534RPhJoVNQnFhzOC8pVBVNegPN87FPBtsOK52Da
	1KSDI2ApaRzx/T0grFnCyzxDZJ7EgffjTHkY51KKUVL7dGFYFQw4rRU6ABsTsuFVRGzG930/CAh
	0rdXFtNMdWcqNlLVRcoi0vJmBTECOlNBePRvJp6ifsHLuJOkIIkyKBdBhd/bb93NFsba0D61Dig
	BCuVxmcdDZBICMECEhxFCeamTnXottWiHZjGWT35qdCQeF4u7KXx2kubjw8/bv6JY6ZxRN/IBWk
	P9/ms/qedmhfukwnuq1TMqLj7wAdfsOzAVIBfOdTL2HKsxgU1lKA7Z8fkjYT0hEQR4yf+kc6nIY
	3bLfF5zX0EW+3Rks0uwaQoLHhu0hR5TTzspRK6stM/A7yMnM93wKul6Ij09s56rRH4drc9fW41z
	evQ==
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr601698f8f.10.1797433492146;
        Wed, 16 Dec 2026 07:04:52 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm5950153f8f.54.2026.12.16.07.04.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:04:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 16:04:49 +0100
Message-Id: <DNM8ZTWZXPD7.2C7XZ731TKN6Y@9elements.com>
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <179743125681.3136.18174532911063210337@kernel.org>
In-Reply-To: <179743125681.3136.18174532911063210337@kernel.org>

On Wed Dec 16, 2026 at 3:27 PM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The binding in Documentation/devicetree/bindings/net/hpe,gxp-
>   umac.yaml has no valid way to describe the UMAC that hosts the shared=
=E2=80=A6
>
> --
>
> dt-bindings: net: add HPE GXP UMAC Ethernet controller
>
> This adds a YAML binding for the HPE GXP UMAC Ethernet controller and its
> MDIO bus. One UMAC connects to an external SGMII PHY through an internal
> SGMII PCS, and that PCS sits on the NC-SI UMAC's MDIO bus.
>
>> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/D=
ocumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> new file mode 100644
>> index 0000000000000..9cde099faaea9
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>
> [ ... ]
>
>> +allOf:
>> +  - $ref: ethernet-controller.yaml#
>> +  - if:
>> +      required:
>> +        - use-ncsi
>> +    then:
>> +      properties:
>> +        phy-mode: false
>> +        phy-handle: false
>> +        pcs-handle: false
>> +    else:
>> +      required:
>> +        - phy-mode
>> +        - phy-handle
>> +        - pcs-handle
>
> [Severity: Medium]
> How should a board describe the UMAC that hosts the PCS MDIO bus if
> that UMAC is used for neither NC-SI nor an SGMII PHY?
>
> This block allows only two forms for a UMAC node. Either use-ncsi is
> set, or phy-mode, phy-handle and pcs-handle are all present.
>
> The use-ncsi description says the property "implies that the physical
> connection is present and should be used". The top-level description
> says the PHY/NC-SI split is only "typically" the case. So boards
> without the NC-SI connection seem to be expected.
>
> On such a board, the second UMAC can't truthfully set use-ncsi. It also
> has no PHY to point phy-handle at. The only schema-valid choice left is
> to disable the node.
>
> If that node is disabled, umac_probe() never runs for it, so
> devm_of_mdiobus_register() never registers its MDIO bus. The
> dedicated-PHY UMAC, using the driver added later in this series, would
> then hit this path:
>
> drivers/net/ethernet/hpe/gxp_umac.c:umac_setup_phy() {
>     ...
> 	umac->pcs_phy =3D of_mdio_find_device(pcs_np);
> 	of_node_put(pcs_np);
> 	if (!umac->pcs_phy)
> 		return -EPROBE_DEFER;
>     ...
> }
>
> It would defer probe forever, and dt_binding_check would still accept
> the DT.
>
> I couldn't find an in-tree GXP DTS with UMAC nodes, so I couldn't
> confirm that a board like this exists.

There exists no such board.

>
> Could the binding allow a configuration where the node only hosts the
> PCS/MDIO bus? One option is to relax the else branch when the node has
> no PHY. Another is to model the MDIO/PCS block as a separate node.

Modeling MDIO as a separate block would be worse IMHO, since UMAC block
and the MDIO share the reset line.

>
> The binding text also doesn't say that one MAC's PCS can live on the
> other MAC's MDIO bus. It doesn't say which ethernet-pcs@N address
> belongs to which MAC either.
>
> In the example, ethernet@c0004000 uses pcs-handle =3D <&int_pcs0>, which
> is ethernet@c0005000/mdio/ethernet-pcs@0. Nothing references
> ethernet-pcs@1.
>
> Right now this relationship is only described in the commit message.
> Could it be documented in the binding itself?

Sure.=20

>
> [ ... ]
