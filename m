Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615169;
	b=woLicgBYIFOJHDstyEeh+yAvHqRXuFNIG1z/OJC92pVFvSw29Dhwd9pHhnpLheRFLnSz
	 ozeeX3Afh7bBfH+jcCpNTX31ro4JTOs57H3lN0YZcr36IdvbyopbXu4MT2rRAcSfvjD7l
	 Q5/bj4wK02bnxQE6mYR5WV3+sK74sAOby0ImsG5DHSEXURYcFPpGf3VQqdhYqx+w4cVKc
	 uoomBH6WZQUrhP6Ph2L1iEWO4/WefAcuR0UQGZ1VDYWiCRJ9nSfA33oo4mpGy6yVGS363
	 W2Z9bPq+jmfoy8T059Kj0/ZYbl0jVHmVyUkjAmA21Z6G0cIhhuFej/gxrZ4+C2AigGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=YSd/dLjM1AamiVXdgFvq9DWzrmAnhmkTwJJgXpOhW/A=;
	b=HfdVQA3K25YOgLkqVaKOU6XRf/u/Wj5ERXtyEJiYebQkiiPfSmog9wpRCB5LMTy9oFD4
	 OFZur2Q8jsUWiw/p8gUtQ+mf0/Fn4WsKtj2DWfmHRcVMsGOodK3FRccXuSvbduMPMCrQa
	 9b+XpIoDreSbNc/K06VcJJ4gEg1yPmGBO4V2fyFWDgTQyt+92TdcyDIlWCk3Lw42rJmyo
	 Zu2PfHmTv23c1qKawAs8Rx2FeMnbxkcZGRsu8KrixDG6WA03GA8Jq1ajDIiXTm68HAgrL
	 8KqaJXeupdxVPMYhH8TJPw5zXciUr9dsdiLFGicDC/RyIq+IE/Xvpx1FtK7NsHelNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=amzLrndR;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6557C606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6557C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=amzLrndR
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce4b5e2cbadso343725a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798615168; x=1799219968; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YSd/dLjM1AamiVXdgFvq9DWzrmAnhmkTwJJgXpOhW/A=;
        b=amzLrndRT8oFmykz/wrfGqgc/zKIFFNmSnM90C4lpcS/IM7mBqb1dCKIWoBAxIzOdV
         6A9VjB6wCxyH3faPy/BC/3FJdYrTYfAzZGLLrC3LyaTx+g8bghJT+jCcbdqbCMwxaY01
         4szxwR4NI1ROn5bZvEXTolyP+4I5uiZEwsSGDKSezxGjb/CJF7RkBvpxMWQfL3MmS9io
         RXK5aKlccwWZ78lkRX6rtpayh8GwB4lkOdl3MctYoU20RthcIuA5grtoI7lR3XCveARK
         jrmF111nxp81CrJ+Nm+9rXpYj6XoYTlUST1IeI5+olBwbB9hRIuY1/YBKdLFXXHVkx/H
         6Aww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615168; x=1799219968;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YSd/dLjM1AamiVXdgFvq9DWzrmAnhmkTwJJgXpOhW/A=;
        b=iWNI8uzFbSz7kLxzF/ypAzHF2Le2NiXeXAloyZ1W+vRp4MG1HDfx+DYGx/Blkyu8CG
         dps+fKCHD+Q71Xdj7d1ILdgY2t+geUjgUr0lfchKOlyNlBLkQOG7SrSJgBcGkP3tbewD
         k6m2K1Qt8ny2/rEkzfJx81JOwwhP6xYa3ZDBFPuN9aeS0v7l2907l5Ow/16iRyHENGPt
         SVHUDzstCYdj5fp06FtJWQSDrG556RQ1qs9Bfku3R644ywcF/CVdargCnm1g+sGRBeg5
         gyfyW2YkGIj0srLlSGfBc1lm7ttnV/3Jf9ezzKpOnCTNa6r6R48xDz+MQjtP55VvQpQR
         VaUw==
X-Forwarded-Encrypted: i=1; AL+hErGgIOGekm+x3cRBdnS5EhtHntN8kajKiWPgyISMT9OxI5ZJGbTVqOw0istYc8Lku61bvWfo8bqFoft7cSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/O0F9Bp3qcyhxpcGOzqyY0kdZvW/54DjqIKetfIREhqAiCm+X
	7Ff9fQfdkUIesuLp2RtWo7E3jrPBsUB+OwRSUiBd8jn2SJ1KQ8ElaqPHKOrjBrrJVNE=
X-Gm-Gg: AZFdTZewEbqotE1R8ujsFRSM/yO0etJ+VyJ/ZAUM9ZScru8SZ+L6QUpLzXfF7+eCiHm
	ba/KOWffQkfs1ppNnpRuy2tCARAQmSa+plbtWq048IP1E2N9XeTSay4rMoR2qzzpHSv1S4Qcr6M
	zybgMjsJzkzuHOjrXWUOB2I5tD8V135XnDkC01NrGS0TJIRHwVt1irQgGzVK4CZngM23+Y6MKos
	4bPgsrcBpP+LYBzVsOqbT7WpYcubqHLyL1pfSild4DOWuAFMCu9/45MnXq/mesuO/+dOyqKrT96
	fUP554stYl737HGnI0eUzJBhz8ngiNfZKehfhQezAvGkBmQypTSDdq1LVUrS3nHbvBsU1SK5t9d
	FUTFdQo0R8Jj15Q+odW6WN1/4p+zr0AbrCk5NYxcpsgJn0Ml3FG9LWcfVWPZw1ZJ2spPfkThFSP
	Z+8bMG2a7b0YLiVoxDap5Cy4zdHjmyX+0hwQgP3yL/G3X/E979E2grk4U6QlYyTmqdwY0OBeKly
	/tR5Z60nc/vsfaQJchX0JYzROOFP1dScoOxqspRUUZEq0pxWB+XOOeRNLaTPrc2gnYBjMjrBnY3
	cfuoO/0rRzG/+TwiDV4RGezYeWB0YqhnGwWuGFQpqx4RmNSc
X-Received: by 2002:a17:90b:17c2:b0:3bb:818d:35e8 with SMTP id 98e67ed59e1d1-3bbbb7c763bmr19037969a91.35.1798615167442;
        Tue, 29 Dec 2026 23:19:27 -0800 (PST)
Received: from plin-1878 ([136.226.240.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm29031569a91.0.2026.12.29.23.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:19:27 -0800 (PST)
Date: Wed, 30 Dec 2026 15:19:20 +0800
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, pjw@kernel.org, samuel.holland@sifive.com,
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	jim.shu@sifive.com, zong.li@sifive.com, greentime.hu@sifive.com,
	robin.randhawa@sifive.com, raymond.mao@riscstar.com,
	anup@brainfault.org
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard
 Checker
Message-ID: <azSweCrK4aRwHqi3@plin-1878>
References: <20261209104031.190581-1-peter.lin@sifive.com>
 <20261221-crazy-raven-of-gaiety-fabd6e@quoll>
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
In-Reply-To: <20261221-crazy-raven-of-gaiety-fabd6e@quoll>

Hi Krzysztof,

On Mon, Dec 21, 2026 at 11:36:54AM +0100, Krzysztof Kozlowski wrote:
> On Wed, Dec 09, 2026 at 06:40:31PM +0800, Yu-Chien Peter Lin wrote:
> > Add binding for the SiFive wgChecker, a programmable access controller
> > integrated in the interconnect fabric of RISC-V Worlds-capable SoCs.
> > 
> > At this initial stage, the binding is designed for M-mode firmware
> > to configure wgChecker partitions during platform initialization.
> > Linux typically runs as an untrusted World and does not require a
> 
> "world", or is it some proper noun?

Yes, you're right. I'll reword it to “an untrusted world” and update
the commit message.

> 
> > wgChecker driver; instead, it operates within the constraints enforced
> > by firmware-configured partitions.
> > 
> > wgChecker acts as an access-controllers provider, with consumers
> > (protected devices) referencing it via the standard access-controllers
> > phandle to declare their access requirements.
> 
> Yeah, but where is the user of this binding?

The user of this binding is any trusted agent authorized to configure
wgChecker (holding the trusted WID), such as OpenSBI or a trusted S-mode
OS.

> 
> > 
> > Link: https://github.com/riscvarchive/security/blob/main/papers/worldguard%20proposal.pdf
> > Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
> > ---
> > Note: This patch is split from the RISC-V Worlds and SiFive WorldGuard DT
> > bindings series v3 [1]. It is submitted separately so that the pending
> > RV-Worlds ISA DT bindings do not block the review and integration of this
> > SiFive wgChecker binding.
> > 
> > [1] https://lore.kernel.org/linux-devicetree/20260812122131.1534906-1-peter.lin@sifive.com/
> > ---
> >  .../access-controllers/sifive,wgchecker2.yaml | 178 ++++++++++++++++++
> >  1 file changed, 178 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
> > 
> > diff --git a/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml b/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
> > new file mode 100644
> > index 000000000000..a43dc737bfeb
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
> > @@ -0,0 +1,178 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +# Copyright (C) 2026 SiFive, Inc.
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/access-controllers/sifive,wgchecker2.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: SiFive WorldGuard Checker
> > +
> > +maintainers:
> > +  - Yu-Chien Peter Lin <peter.lin@sifive.com>
> > +
> > +description: |
> > +  The RISC-V Worlds ISA extension defines World IDs (WIDs) as architectural
> > +  identifiers that tag each system transaction with its originating context.
> > +  System integrators assign WIDs to execution contexts such as privilege
> > +  modes, trusted execution environments, or other isolation boundaries.
> > +
> > +  The SiFive WorldGuard Checker is a hardware firewall positioned in the
> > +  system interconnect fabric. It supports up to 32 WIDs and inspects every
> > +  transaction, evaluating the WID against access control policies encoded
> > +  in checker slots for each protected resource. Transactions from
> > +  unauthorized WIDs are blocked and reported as bus errors, interrupts, or
> > +  both.
> > +
> > +  This enables spatial partitioning of memory regions and memory-mapped
> > +  devices across execution contexts. Different address ranges can enforce
> > +  distinct policies, allowing isolated workloads to coexist with
> > +  hardware-enforced protection.
> > +
> > +  The wgChecker acts as an access-controller provider as defined in the
> > +  access-controllers framework. Protected devices are consumers that
> > +  declare their access policy via the access-controllers property.
> > +
> > +allOf:
> > +  - $ref: /schemas/access-controllers/access-controllers.yaml#
> > +
> > +properties:
> > +  compatible:
> > +    items:
> > +      - enum:
> > +          - qemu,wgchecker2
> > +      - const: sifive,wgchecker2
> 
> Why isn't this SoC specific? And why QEMU implementation is compatible
> with sifive, not generic riscv one?

There is no generic RISC-V wgChecker spec. wgChecker is a SiFive IP
block, so the QEMU virt implementation ("qemu,wgchecker2") falls back
to "sifive,wgchecker2" rather than a "riscv,*" compatible.

No public SoC with this IP is upstream yet, so "qemu,wgchecker2" is the
initial concrete target [1]. Future SoCs will add
"<vendor>,<soc>-wgchecker" ahead of "sifive,wgchecker2".

> 
> > +
> > +  reg:
> > +    maxItems: 1
> > +
> > +  interrupts:
> > +    maxItems: 1
> > +    description:
> > +      Interrupt line asserted when a WID access violation is detected and
> > +      interrupt reporting is enabled in the slot configuration (IR or IW
> > +      bits set).
> > +
> > +  "#access-controller-cells":
> > +    const: 1
> > +    description:
> > +      Specifies the partition identifier to reference a partition child
> > +      node that defines the access control region, WID permissions, and
> > +      access failure configuration. The special ID 0xFFFFFFFF indicates
> > +      that the consumer is not associated with any partition. No partition
> > +      applies to it and no access is granted.
> > +
> > +  "#address-cells":
> > +    const: 1
> > +
> > +  "#size-cells":
> > +    const: 0
> > +
> > +patternProperties:
> > +  "^partition@[0-9a-f]+$":
> > +    type: object
> > +    additionalProperties: false
> > +
> > +    properties:
> > +      reg:
> > +        maximum: 0xFFFFFFFE
> > +        description:
> > +          Partition identifier. Must be unique within the wgChecker node.
> > +          The value 0xFFFFFFFF is reserved and must not be used.
> > +
> > +      sifive,wg-region:
> > +        $ref: /schemas/types.yaml#/definitions/uint32-array
> > +        description:
> > +          Protected memory region encoded as a base address and size.
> 
> Memory region of what?

Will refine wording:
System physical address range [base, base + size) of downstream
memory or MMIO covered by this partition. ...

> 
> > +        items:
> > +          - description: Upper 32 bits of the base address
> > +          - description: Lower 32 bits of the base address
> > +          - description: Upper 32 bits of the region size
> > +          - description: Lower 32 bits of the region size
> > +
> > +      sifive,slot-permissions:
> > +        $ref: /schemas/types.yaml#/definitions/uint64
> > +        description: |
> > +          64-bit WID permission bitmap. Each WID N uses two consecutive bits:
> > +            - bit[2*N]  : Read  permission for WID N
> > +            - bit[2*N+1]: Write permission for WID N
> > +          Set bits grant access.
> > +
> > +      sifive,slot-config:
> > +        $ref: /schemas/types.yaml#/definitions/uint32
> > +        maximum: 0x1F
> 
> All numbers are lowercase hex
> 
> > +        description: |
> > +          Access failure configuration flags for this slot:
> > +            bit[0] (ER): report read  violations as bus errors
> > +            bit[1] (EW): report write violations as bus errors
> > +            bit[2] (IR): report read  violations via interrupt
> > +            bit[3] (IW): report write violations via interrupt
> > +            bit[4] (L) : lock this slot against further modification
> > +          Bits[5:31] are reserved and must be zero.
> 
> How binding can have reserved bits? For what and why would we even want
> to reserve something? Looks like you just put here hardware register
> stuff.

Will fix, sifive,slot-config is going to be replaced with semantic
properties sifive,bus-error-on, sifive,interrupt-on and sifive,lock 
in v2, e.g.:

  partition-dram-0 {
      sifive,wg-region = <0x0 0x80000000 0x0 0x40000000>;
      sifive,read-worlds = <0 1 3>;
      sifive,write-worlds = <0 1 3>;
      sifive,bus-error-on = "read", "write";
      sifive,interrupt-on = "write";
      sifive,lock;
  };

Thanks!
Peter Lin

> 
> Best regards,
> Krzysztof
> 
