Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348864;
	b=Pso439dskH9EODq0IW6jP06E+WZ4DPmgmkUyt0wqYVFT3jQitmK8Y1a3dW5wjT3bHZRr
	 ZJarR+wmnMbRnzA23dKPLcg7TwEbtcgyt8Zlj6GSqXln6dYNYFeJ3iC3StMRsD/21TYrK
	 nEU8mX83WCf2zGpPG+9pT6ViY2Lz13uvqVTwUPgEDhsAh9xg/pTAHle8/juv3OYfKT7GC
	 VH1SPQeTawcc0sy7aNHPGPffmP9DB7tzeCH/fr75qSzWnh/0Sa/yQoC/jQEjo99LIpSru
	 96y7HVyPQWDu6Z//T5MYjudQVaWQ+IDLGJEO9jnLwcK/PtdhOOTjWHkZtZRl5/cT16g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FxadgiZ635fl9N9cZDmDTrXvqbapzxuu33Kqzstys7k=;
	b=CglxoDdScVwDhFDJlrr1z6XG2jYLOe2jpK0+3ZhYWinWLfO8gyKHEPVNVx6fT1+PG/I8
	 nwNE12Ncho0AX/jKNx488zHHr14xqN0XAUKpzIDUHiOc1kZzr/Tboitp0XrbdAFQ1Di19
	 qftSxwLc4zD7kXq63mukjuzMCTP6QIxOg8wO5VqcEnSrOauXkxJ0CcwNttBbTeTJYN185
	 9x6YXClku8JNTE7+93PN1Kq2092k7ty57pyW79m5bPsIfYfZNdChuS2B2CNwG3l8X2BDJ
	 jI84ET7XHWNHwjfBHGFfJuNILZ14NV7AweHF5Q55H+BzZSXvVlbNPj1oPqmsTdCziOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH6X7AYk;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492D6606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 492D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH6X7AYk
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9210357af78so25345986d6.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796348863; x=1796953663; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FxadgiZ635fl9N9cZDmDTrXvqbapzxuu33Kqzstys7k=;
        b=qH6X7AYkzTfK7EOEljvmRCy6qMP6xL9Y4od0x1V5ja1XbH+21JiYvw7O7gbOq5Lif8
         HT9bal/fKvih6ZJX5vUcd5TpIxfyjcr0a6hDmnxNMZByyy6wQcW/SzAuU4dQfqQzEia0
         XENGQRkifGSsvIBFQrwYYWKnQZpfk8GMe4UwOQFumeZvYDbNTYljGcecBHKq70oVhond
         QKhki1NqEqGvmtxW6K25rT8vSAm4dlIoD/0GjUX/7qWACwHq6v345Zpc+lmqkuxQP77k
         1m9FlREkyhpXiPRTtTP7WO3MY4fEjpVGWjF6U0RDXKF2jRBt2N2o6tMik1ojsLbW8EtF
         pomA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796348863; x=1796953663;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxadgiZ635fl9N9cZDmDTrXvqbapzxuu33Kqzstys7k=;
        b=Gk5HzUnHw39zwsY8oS0oweOhycrMaYH96pmDxNva0SMTcgU14EX4F0LQ/J9TyWibQ6
         TNXX5yTQX1lyeOUhPsqXzJMm5gxynYZs21pnkS2YBQnHDO8rPjT2SHa93LBQzF3kJgCy
         fiFcr3xDJQyouCGEoXZaufibAahLcu2wzHlSsSBwKUUjQjy0P4BlsukIEB3Y+nh5A+2n
         Vg7nIjd/MLvd9AxZmYUntGr2F2YgUYKg2aAlsfayhye4u2k3flGvWlmUDgCy1ACdLXl7
         vXb+JJKsZtqOUKChD6bHdSrWGRIKB7v7IYqTgzbP1jyERNLNY8Rx8EcNxLWzE+ZPgLnU
         tJtA==
X-Forwarded-Encrypted: i=1; AL+hErF6Htz+3kN1G/7duKVOfHz/tE9kR5sYNr3IidrO307em5fIzABwOt44Cpco4veJSmzYSHmh5frVNnzW55I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cgrKWWiocdDFyKEGfiuMK2vQKlWdH0Pcmag6nt4x27pGN0gu+
	rDX+aRulzLnzZ+wguXOIzZNyacR6PLp9Y5Mm2k0Q/6PHYfXMAQOF7WcChuM47atyUYI1tyCrDxX
	TcucS0SAMow==
X-Received: from qtcpa22-n1.prod.google.com ([2002:a05:622a:e2d6:10b0:536:52e6:fd86])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1e18:b0:55b:8787:dc2e
 with SMTP id d75a77b69052e-55e38d7e896mr7068521cf.33.1796348862944; Thu, 03
 Dec 2026 17:47:42 -0800 (PST)
Date: Thu, 03 Dec 2026 20:47:42 -0500
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
Message-ID: <willemb.116a9b9179e16@google.com>
Subject: Re: [PATCH net-next v2 0/3] net: ipa: add Qualcomm SC8180X (IPA v4.1) support
From: willemb@google.com
To: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alex Elder <elder@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Robert Ijtsma <robertijtsma@gmail.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Robert Ijtsma via B4 Relay wrote:
> Add Devicetree binding documentation, IPA v4.1 register definitions, and
> SC8180X configuration data for the Qualcomm IP Accelerator v4.1 present
> on the SC8180X SoC.

> Register layouts, resource group limits, and shared/IMEM regions were
> cross-referenced against the downstream Qualcomm msm-4.14 poipu/sm8150
> IPA v4.1 driver and SC8180X devicetree definitions. The corresponding
> sc8180x.dtsi node will be submitted separately via the Qualcomm SoC
> tree.

> Tested end-to-end on Microsoft Surface Pro X SQ2 (SC8180X) with the
> integrated Snapdragon X24 LTE modem over rmnet_ipa0 (QMAP / MAPv4).

> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
> Changes in v2:
> - Drop deprecated imem_addr/imem_size from SC8180X ipa_mem_data so the
>    IPA IMEM slice is obtained from devicetree (Konrad Dybcio).
> - Omit v4.2+ SSPND_PA_NO_START_STATE and v4.2-only SSPND_PA_NO_BQ_STATE
>    from ipa_regs_v4_1 IPA_TX_CFG field masks.
> - Set IPA_ENDPOINT_AP_COMMAND_TX .tre_count = 256 to match .event_count,
>    omit unreferenced modem endpoints (MODEM_COMMAND_TX and MODEM_LAN_RX),
>    index ipa_resource_src/dst using IPA_RESOURCE_TYPE_* and
>    IPA_RSRC_GROUP_* enums, and express .backward_compat with BIT(BCR_*)
>    flags.
> - Pick up Krzysztof Kozlowski's Reviewed-by on patch 1/3.
> - Link to v1:  
> https://patch.msgid.link/20261125-qcom-ipa-sc8180x-v1-0-48a889acbe6b@gmail.com

IPA maintainers PTAL
