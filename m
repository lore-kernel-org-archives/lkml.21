Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796672280;
	b=EO9eYetNU1PmW5QelLL/U9ASLyVm/wNxTQt4AmcCVXj+jqOnBDSJkeUrp2/4aBeEhyq1
	 QvpztUpT24JmnchyZOcRfdoUlH5+1O9Ll/kt75+WFwA2KAP/WD4ocI6jmn4KqF7Iy/GcJ
	 +RckpF5X5lHzEbPtZ3ZfY86Dw5lw5FmQGJGGCNht4/gPxXmqye/ZUDEARXUKnMMywTwCb
	 V27bL3xLpVhGfQaCLvKUO24MHjsQhz7rcpS2Hh99SK5kwIHSQwNawmmse7bwnNC7l7ltF
	 JYxayQ26oEIyyz8MGOEge6O/PBWx/gImUsPzQzXGKWjNHl48dhXXNhh7rkH8peo/Tmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
	b=oug/iIKPv++Re6S+HOEsuEDH5z4DSM/N4vY+PO1GJYSkGdt586uj4B67QB44hvDLCuOe
	 8BiLSlqejYE4avMm8+7Enae6jvjWJfRgGZyKN603U2pgwOxXcdcp+AmsQ2wYH0ZzgMShc
	 uVUkos0i5Pp9Ul4NHw1ucvvwWDJp0+B4Jl4WUD9kbg88OdqAO7vByXAOJH8kd2Eoj7oIk
	 HpzSSt1gnAK/OpH3qNYXjKYeJwp0sbolfvevwptAw4eQzIptq0wYhPabKHF7j7Fk+9g/G
	 Fz3UObpZkqtNLjVigHAV19eCyZRSOgMShXADxEXl6dZ+TbNc+yC0JTB4zhbiZ6KDFFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f81KBC35;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E31A606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E31A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f81KBC35
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b01c2f2a9eso12114481fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:37:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796672278; cv=none;
        d=google.com; s=arc-20260327;
        b=UpyviAsXj4SLc8lqp8V5mkWsP5OS7DbVU7D1PYFiYHxkw1lJ4T70hqe9bEgynJxQOp
         rE5O+pkz2wE82WRAQU81bMJ+2FRIgYgr4oJTXO64vOZbkSuAVwIGySjr9IFyUIktK74H
         /u7EH5yHTJ9MoNO1t7RU2/ain1TphgV74XY81ei3uoUely9IyTMREPdmVfkVhPLwiU5e
         /CTeeHEp2tp/CvAXxnajOyxrKV/fP0DtGNL5Cf3bTvac8Lr9SAPIObmrLpmya0aTFoW7
         1/UDURnoyUi/JFL7f9N1++0rQbcj0XpiZqdlIArqE9UzG+M4TIqNx2apmVjGVebJOR25
         YHgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        fh=Oh8t50xftMwfncyPPogBiD6radVUOxet9u1fQF9eBOE=;
        b=pXW6NoC66cHHbxzY866HY+YFCsr6ZOVcXM1AoyTgplxSOt4HwnIX0DMGs49FxaxcB9
         /RXpU8xn9y9UzV2fXq1J3CYJy7uI6EUGPyTsEcNPSozoL61ZdivBraoNe1HSIY6kiIud
         wi+Wz83SNDbQ9QpcIJTg0uCumSgtKw/baFOdeRVjpMJtpPkAaI5PAJ0H9vo23+lBCLRn
         crX8a5J1MCjryI4PeaxmNApJACUwAm9c1uEGbAQe4EzAMUCEszTYRctEfBloD8k6fkxD
         9EHuzkesGbpLrrjSlFb4LNm+o6TvitGlrWkTVXOp3Db/FLtuhGYRaDkwSV7Y3Lf/ZAZV
         3LdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672278; x=1797277078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        b=f81KBC35849FPVIvp8j9TtjbY+QE9Dw0DmMfhRbi9AKupUvQad34AvXsEO9YYPzFd+
         j5qYqyRsCETz1cIaAU/VSJEdnwmEpwathcxThgTD8BfwOtbR66Eq7uS0djGaF6R7oxJu
         z9/PPg4PXt4mTXczixBpm9Q+Nixfrhpzt5w0vobN19o5XsEiMMTwxKo/ye+/bCeQoPn+
         tp9W4Ue++BBz6vF/NFPyU/3h/JJWvG0kFXyRpciWxbv7HetGAi2nVVBQmlxB0mhu1j0t
         kKQQDEu+dFKCtdl773F1CwD5L/LqEdqZ6knadFOpsbt6mJHP1c1RALcG10UY0rrwH8cw
         +mqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672278; x=1797277078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        b=0TFDdy2upWdyXleFPSIn0X8kGwbhjzPqhrhEG25ZzbXUaFWKTPxY4ugaB/d9g7EJid
         B5GrUAoS5oFjCSMuVpWDH8HhOPTj9V6lYRQPK5EzfxSSpC5MfrWwu0P3ePezzOaJQEhv
         fy6meJh9uDKRqTK0gq9luHq4SyiVZ/a/ksqZ9QzR9lULsyfVAdzKJgLCVz8WvKPyvCWA
         BS0lWokv3ILYXtVQ/7PJ/rrlF5iTJJxmWjjdTZyqrqIezRz2MT1A/DZEkQglNvqmk4PY
         M2hNLmc4oGwzflO6JjIzgS9CApPavGaNuRtD5i6moLdG8gAzjbyiCaK5NaLdA23qouuT
         YyIw==
X-Forwarded-Encrypted: i=1; AL+hErFsWZHxR71U//uhRdHeuNoarJJO6QGbluCok/pPVFf53UHGrksTV4yPXlogGh1wRMbIVT/zoGGi7wcWVD8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuYA97FmrbXlfYifPq1UbvqV0qa5ONEbmO+PCaaQxwy0eA1SFL
	k6vMOqrjvrWEbgn2o00AT0r2yszlevrJbTYn0bioGrUKPdQvW0d1zZ7BVURLh56HICDXczfCPb0
	UMV7KekGLbfB89X4MGQSdq1z4Vak7TP4=
X-Gm-Gg: AZFdTZctysB4ZZfsRyY9TYOaxtvuhjHZ3PIZL4BAUKLjnACgdj44PqK1EgvvCiVgEwn
	u9TobT68kgaB7Hw650rjVD30mV52Hm4CPFaUHXG6SAmdG1rBXxui4iJfBNaU+dyR+GPYc8gkAYT
	B6zc86iK8gAUMkteflLdkQzSx2EsWur7YOorvg187o41bSzzIpYEIm5tVfUc5uFql9+kntalMeg
	TDgBt93xLFjJcdvDT2Rv8gjNJ5BMnjNWE2kBOAY+a67O41/blerGXmpU9+4EmtsdIru6DargpXr
	ajkb5QuD65eXHOCyvTsqadlOpNSZq27Ww6e/GWxpoaUvLY5NqM/0Tg9GnMfyW7C2INhB7x7YHAq
	g311OvX/pdzxWfrNlF1ne7twso1brtzfqW/Jny2zkJiPAw4FFPJVfV8sf/0cbcFN+ejAqXd9ttM
	yefrCvoF3NVFIh6Q+ghM3F0O07aw==
X-Received: by 2002:a05:6512:a86:b0:5c3:35fd:125e with SMTP id
 2adb3069b0e04-5c3861aa30fmr2529771e87.65.1796672277978; Mon, 07 Dec 2026
 11:37:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1790693249.git.stefano.r@variscite.com> <9a0f70dc168278a484bb336835bf2e419a9d089d.1790693249.git.stefano.r@variscite.com>
In-Reply-To: <9a0f70dc168278a484bb336835bf2e419a9d089d.1790693249.git.stefano.r@variscite.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 7 Dec 2026 16:37:46 -0300
X-Gm-Features: Aa3M54q2buQNnGKrMBlpWjhKORxAwk96ChiiYUqeUPeceK4yMDRS2-oCjf3-9G4
Message-ID: <CAOMZO5CEC2x=6wTFNnzE+iD0Ok3pTx_gr_n814vBdppWdD-Mqg@mail.gmail.com>
Subject: Re: [PATCH v4 05/13] dt-bindings: net: micrel: Fix RMII clock select
 property type
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	Stefano Radaelli <stefano.r@variscite.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Shawn Guo <shawnguo@kernel.org>, Joseph Guo <qijian.guo@nxp.com>, 
	Josua Mayer <josua@solid-run.com>, Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
	Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
	Stefan Eichenberger <eichest@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Stefano,

On Tue, Sep 29, 2026 at 12:17=E2=80=AFPM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:
>
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> The binding describes micrel,rmii-reference-clock-select-25-mhz as a
> boolean. dt-schema requires properties ending in -mhz to contain an
> unsigned integer value. A bare property therefore produces a
> property-units.yaml type warning.
>
> Describe 25 MHz selection as <1> and keep the property restricted to
> KSZ8021, KSZ8031, KSZ8081 and KSZ8091 PHYs, which have the RMII
> reference clock select bit. The driver checks only for the property
> presence, so this does not change runtime behavior.
>
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>

In linux-next 20261207, I still get:

arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dtb: ethernet-phy@1
(ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dtb: ethernet-phy@3
(ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dtb:
ethernet-phy@1 (ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dtb:
ethernet-phy@3 (ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml

Could you please take a look?
