Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236594;
	b=3ff2uuNZ0lelYPTPcUsvz1Deoeck9H8vOJt7C1fPsAFxl6UMryOopoi7JsttbwgNVcI5
	 wsBUcT506WimJgUYSODsgcbaUjucmq+vJNPIAshRw+yxX9jtWbBzE9GS+ZH23qK1+lWxc
	 QLje1KRlYrgS8YSDmcKt0NGpVWkbHWoXhvVyS5Qp6xBs1ufPYp8qBVSRVCBzp35pd5PNQ
	 +FYCV7gpu8tHFrqJam0yFL+Q2fsu6lyHRy53Q8S5+ddHhocJF8aVSva+F6aQL1lWqYzaB
	 CWA4zPrwSBlS8tYPWW7M1bP2vJLFM83GBKjCz7VTDkR+Inhc6CVXJTau7gsRbLiJqrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236594;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=t3dZHEbflI4R8fX62XYR8hEWS64oDFrjZs61csSczds=;
	b=Vc1ZRS+ndt8ZSkMYd7n7RaxSFAUb1j4KId62WL5+ZcucYtEgTEMbMDUsgmW5QB/RrfBi
	 kYgaE34Gd00yLOVVuKIaGoAifaX+TV70kv56neCnMzAIJlMdoCV4c8t4H++GHI3f1zacH
	 FTLJ/eYYvEVFcuO4ci25iUM17Bk4CHLyyziJ90cmsdJmWYNV6nYiVErKrV5cm+Zonwse5
	 tzq8jErQJ74EfBthw8P9qe99VgLgksGSPnbQkAz/1zSeMtyVreY5KbViQz8uYhBbXCQ95
	 V1O1zs5mYkl0tz1jsfdf3GfiCBWM1j8ipXDemCmd+0h8P/nu9dmK3YSH8IKKx5AGyXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZUTZXXrW;
	arc=none smtp.remote-ip=95.215.58.2
Received: from mta1.migadu.com (out-2.mta1.migadu.com [95.215.58.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD28606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD28606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZUTZXXrW
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7GK9uPqH/jeBK/Tiy56Mv1w5VfdRp1G+qDZY0tD0364=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797236591; v=1; x=1797841391;
 b=ZUTZXXrWCtA99VwpCPMazEUQpt9rY6wpLYQkj2ZfAS/KflkrAPJm1TTDeD9HIolBmv1UivWv
 Zo4pEAiyGdJJmz1dlpRXN3mlyEYdcHrXhGiydkMfxsVhoJYjMvZhlmsxgrGdzDiaVjEmVPcYBmY
 F3W64CWD0/8YgyfgGZ2DBHoc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7a3e7145037a4522;
	Mon, 14 Dec 2026 08:23:11 +0000
X-Mizu-Trace-ID: 7a3e7145037a4522
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 09:23:04 +0100
From: Richard Leitner <richard.leitner@linux.dev>
To: Alexander Stein <alexander.stein@ew.tq-group.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Gyula Kelemen <gyula.kelemen@advasolutions.com>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH v2 2/3] dt-bindings: media: i2c: Add
 vision-components,mipi-module-controller
Message-ID: <ax-m3WTVaPInnMgk@bombadil>
References: <20261210-vc-mipi-ctrl-v2-0-3c9b6ee2c497@linux.dev>
 <20261210-vc-mipi-ctrl-v2-2-3c9b6ee2c497@linux.dev>
 <7213805.lOV4Wx5bFT@steina-w>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7213805.lOV4Wx5bFT@steina-w>

Hi Alexander,

thanks for the feedback!

On Fri, Dec 11, 2026 at 04:16:20PM +0100, Alexander Stein wrote:
> Hi Richard,
> 
> thanks for the patch.
> 
> Am Donnerstag, 10. Dezember 2026, 17:15:56 Mitteleuropäische Normalzeit schrieb Richard Leitner:
> > Vision Components MIPI camera modules feature an FPGA-based controller
> > between the module connector and the image sensor. The controller sits
> > on the host I2C bus and forwards I2C transactions addressed to the
> > sensor onto a separate, sensor-facing I2C bus. It also provides the
> > sensor clock, derived from an oscillator on the module, and switches
> > the on-module sensor supplies.
> > 
> > This binding describes this FPGA-based controller as a single, generic
> > compatible. All VC MIPI modules use the same controller with the same
> > register interface regardless of the attached sensor.
> > 
> > This stability "guarantee" is based on information from the vendor and
> > on about a decade of experience with these modules. Differences
> > observed so far come from FPGA bitstream revisions that fix bugs. They
> > do not change the register interface, are not tied to a sensor type and
> > cannot be distinguished by a sensor-specific compatible.
> > 
> > Should a module ever expose an incompatible interface a more specific
> > compatible can be added then.
> > 
> > Signed-off-by: Richard Leitner <richard.leitner@linux.dev>
> > ---
> >  .../vision-components,mipi-module-controller.yaml  | 101 +++++++++++++++++++++
> >  MAINTAINERS                                        |   7 ++
> >  2 files changed, 108 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-module-controller.yaml b/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-module-controller.yaml
> > new file mode 100644
> > index 0000000000000..feb40edb2389e
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-module-controller.yaml
> [...]
> > +examples:
> > +  - |
> > +    i2c {
> > +        #address-cells = <1>;
> > +        #size-cells = <0>;
> > +
> > +        vc_mipi_ctrl: controller@10 {
> > +            compatible = "vision-components,mipi-module-controller";
> > +            reg = <0x10>;
> > +            vcc-supply = <&cam_3v3>;
> > +
> > +            #clock-cells = <0>;
> > +            clock-frequency = <37125000>;
> > +
> > +            i2c-tunnel {
> > +                #address-cells = <1>;
> > +                #size-cells = <0>;
> > +
> > +                vc_mipi_sensor: camera@60 {
> 
> No need for a label here.
> 
> > +                    compatible = "ovti,ov9281";
> > +                    reg = <0x60>;
> > +
> > +                    clocks = <&vc_mipi_ctrl>;
> > +
> > +                    avdd-supply = <&vc_mipi_ctrl>;
> > +                    dvdd-supply = <&vc_mipi_ctrl>;
> > +                    dovdd-supply = <&vc_mipi_ctrl>;
> > +
> > +                    port {
> > +                        ov9281_ew_out: endpoint {
> > +                            remote-endpoint = <&mipi_csi_0_in>;
> > +                            data-lanes = <1 2>;
> > +                            link-frequencies = /bits/ 64 <400000000>;
> > +                        };
> > +                    };
> > +                };
> > +            };
> > +        };
> > +    };
> > +...
> > +
> 
> Superfluous newline at the end.

Sure. Will fix both (and the relevant part of the sashiko review) in v3.

regards;rl

> 
> 
> Best regards
> Alexander
> -- 
> TQ-Systems GmbH | Mühlstraße 2, Gut Delling | 82229 Seefeld, Germany
> Amtsgericht München, HRB 105018
> Geschäftsführer: Detlef Schneider, Rüdiger Stahl, Stefan Schneider
> http://www.tq-group.com/
> 
> 
