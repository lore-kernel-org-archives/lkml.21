Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398785;
	b=K1vo8JYgU0CiY11wOe7xC4ZXwtAMYmtfBDwgyzbTlyZATc9vqj0nQHPgVx9juifmp45i
	 thoT5/EQ2DSibwAkJ0tQsSa8ucuO/d+dfSvCGl+ltUltAqldxKLwTP9uXl5H4JFbQC84U
	 DWy3hwn1KOF96UkWYxQu66O55rJ/iQqXKZVuigtLC9u89lHpR0f85yr+zI2A2fZTalzPT
	 vp5Q8vpNAyPgPRKBK/KEXYpN/BLwbhy2/oh4ZQ6hEvLem2/zixAi+bzFakZJn+hZ6NKTk
	 ooUCT6fZQvf4IHdgH1PmUwV3qf/Z1NJK1HlxEHw09RuZU6LlpH0LDaKH5mbD/8DBvrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=horonZL0EW7AO0nxOK2/ublqPkYz8rMMaBO5Qg4Yp7s=;
	b=Afushq+zBO8HdUQzXiAP7RStJ5V8awyOaZDChnpGOTo+tTy9qhxtBXPEXFYAFpsAWu3O
	 Cn0+azaxSesm/zx+nnTcB5d199jbfSHfUj9Fd+eY2QrOVoXBvKWCxWEiX7HyuBX5jn4Hq
	 g3gXpoHw4d0gfVU8On8+Dr/X3zKJs3dxzoWHVk/wqAwAkaXsi0Jngo4MbQH7jtL8xEt5E
	 4bNy5PjLzr9pvgz2iaPWNeIlhvHOgYTafEyWKFbGtS6lXO3iS/LtqSVmD+7B+s2VMdG/0
	 zIYcnQ1lF5uuN4s4+cn4pi0b21YL/c0ozf9wLHDhqQH6UeNEz3WApEraT+i2ETWKaRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=AywE7Yoq;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB21B606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB21B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=AywE7Yoq
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1169442a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797398784; x=1798003584; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=horonZL0EW7AO0nxOK2/ublqPkYz8rMMaBO5Qg4Yp7s=;
        b=AywE7YoqIronrL1P6snftsDuquT2wW8VlrKR2JW27PEsk5Mv8tqTFyAPzHrv5/+SnU
         HeLdUg7+aYyzVizRt0vAVhvdlgQDPii/O8jUD5KEH79WMeWsk9xHf//j5pYAg8V+1h43
         BqJy/NrwPzfguWidgWZ4tUsauJTNax9L5uKU9ec2S8mT7GE75SyVIKrTlygjwIZBS/2Z
         ARlwlBGLt9E3EJTIWNxGNfsk0oXuEcZi2INlo3IjwUVL9TsL31OLouP4RcHq+OLsCIyB
         9KQE6R4GoNtvFUYw44tqC9Kxe5LaSWYW0xkpmHjEzsSfgLW/RyWdUX8yfOUDn6nyBuAo
         OCvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398784; x=1798003584;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=horonZL0EW7AO0nxOK2/ublqPkYz8rMMaBO5Qg4Yp7s=;
        b=F2ILqA64CvYZxp/vSRxc2nWp54R2gXiJHqY3mZGEft/lx9h6lsL7V0aQpbJmlz4HN3
         Lx1u7wb4F0PEANGJD9APwkEGNkluG9AAWaeY09OhkqKVSaxIRcMQniK2v4NsqknXacjC
         x/z/VS8dnnFQuMdm0OE97IW4p61LOkOzkOV7HalQ+RjCnFqpKl5uHhAeSZWxiZtGWWkP
         NoWmDfDARNRY4g/QjRT5lhRQIOh1kSIaH0ufinyrMgiha+ZzttOVWZF1wq34dCN6qHLO
         H0Okur6FvZt13ezGAkVJTuizaOIMf1sTHV30zXdIi+OJ6R/6WP7lXTvF9i5z4xpG/t2D
         9wWA==
X-Forwarded-Encrypted: i=1; AL+hErFcUskZgTKkAUbb1rhIKyj6GNX91jOrNfF4WyRTSZGaliSKlDbatgrAyrWhoTv59Lm5ZbpYZLssojomK8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRd+Bc4siZouF+tjC5KcCUA/tS7XXNSdzDFOIlqOX2XVRvxLwg
	wFRQqzltVmDADjo6yNpsDJ1x5aEnL+s3E7NJf6hZKQDCZWkWhkWiIE120FPt7FvdPI8=
X-Gm-Gg: AZFdTZcg9o5FdZeyafNjDqv2yCG3Jrahc60JAUbMJtS4ff09nISKHCZpLMiKwQfJLal
	sIyiEEBtXIqujRpo6ykGd+qAKdAWIix3bAw2loCBH//0TL9xWH+M0zFEr1FV444ZDskaPMRsGTn
	kX3im7xWiKqTjhJuq2M+ZoM+XofYs0yAyg+ALCryM6p09YPI4nSEDpwUXczW0JP/Lc3qn9ZkJRb
	eMIPXz7JE96OwoUPmFzSdF1q75YBaCexrl68O9aYEbjh5DtorufXHZcoilXRs0J8XkPgJvlpBwS
	Fb651nyJpUADLASe9LCz0ujiFrSFQB0aWHDY72ThERiyWGFg47M6i9owBrlIEKdca93hWDG1vc1
	5zqkyzVtQnMdkrUPIdXQrb74+yGWo6L43e7Qp2x8boN17DHYA6kNWmHRsMBGrNnsJy23VGvgD+d
	169z/jCY4PzTNZJgMyzYlxh6cwyYy4AQExp/YmirK8hkFRYWWehe7zEHadsx5Fb466orsIgXiB3
	hwhnXuBdMQg2S32zPhJM/byW9VjPkR+Ic2CyNpw2XF/MDfaTU5asHMNTCm0YOXrWwTx9CYgxRmb
	fIWEoOfLSc9R6AcWx1CBJW2iOwveTBG0NElypoN4Aj2+TnwOq5mbxBZq15n8PzfGFpp4
X-Received: by 2002:a17:90b:1350:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b94c94c14fmr568556a91.0.1797398783912;
        Tue, 15 Dec 2026 21:26:23 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.190])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm7747705a91.13.2026.12.15.21.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:26:23 -0800 (PST)
Date: Wed, 16 Dec 2026 13:26:15 +0800
From: Leo Liang <leo.liang@sifive.com>
To: Conor Dooley <conor@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Mayuresh Chitale <mchitale@gmail.com>,
	Anup Patel <anup@brainfault.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Samuel Holland <samuel.holland@sifive.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linmin@eswincomputing.com,
	vincent.chen@sifive.com, luyulin@eswincomputing.com,
	pritesh.patel@einfochips.com, ganboing@gmail.com,
	dongxuyang@eswincomputing.com, pinkesh.vaghela@einfochips.com,
	nick.hu@sifive.com, eric.lin@sifive.com,
	huangyifeng@eswincomputing.com, darshan.prajapati@einfochips.com
Subject: Re: [PATCH 01/10] dt-bindings: riscv: Add SiFive pre-ratified trace
 components
Message-ID: <ayIg9_pWkuGSOi_E@lliang-1876.localdomain>
References: <20261126-send-preratified-trace-v1-0-1e686fd75be7@sifive.com>
 <20261126-send-preratified-trace-v1-1-1e686fd75be7@sifive.com>
 <20261207173107.GA1256361-robh@kernel.org>
 <20261207-hardened-crane-6b0c585493e4@spud>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-hardened-crane-6b0c585493e4@spud>

On Mon, Dec 07, 2026 at 06:45:52PM +0000, Conor Dooley wrote:
> On Mon, Dec 07, 2026 at 11:31:07AM -0600, Rob Herring wrote:
> > On Thu, Nov 26, 2026 at 01:07:07AM -0800, Leo Yu-Chi Liang wrote:
> > > From: Eric Lin <eric.lin@sifive.com>
> > > 
> > > Add compatible strings for the SiFive pre-ratified encoder and funnel
> > > trace components. These implement version 0.x of the RISC-V trace
> > > specification and do not support the generic riscv,trace-component
> > > fallback.
> > > 
> > > A pre-ratified component with an embedded RAM sink can use a reserved
> > > memory region for its trace buffer, as the sink registers restrict the
> > > buffer to a single 4GB window. Add an optional memory-region property
> > > for this.
> > > 
> > > Co-developed-by: Nick Hu <nick.hu@sifive.com>
> > > Signed-off-by: Nick Hu <nick.hu@sifive.com>
> > > Co-developed-by: Vincent Chen <vincent.chen@sifive.com>
> > > Signed-off-by: Vincent Chen <vincent.chen@sifive.com>
> > > Signed-off-by: Eric Lin <eric.lin@sifive.com>
> > > Signed-off-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
> > > ---
> > >  .../bindings/riscv/riscv,trace-component.yaml      | 96 ++++++++++++++++++++--
> > >  1 file changed, 89 insertions(+), 7 deletions(-)
> > > 
> > > diff --git a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > > index bb519bc4a163..10660b8ce071 100644
> > > --- a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > > +++ b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > > @@ -16,16 +16,23 @@ description:
> > >    The RISC-V trace components have implementation specific directed acyclic
> > >    graph style interdependency where output of one component serves as input
> > >    to another component and certain components (such as funnel) can take inputs
> > > -  from multiple components. The type and version of a RISC-V trace component
> > > -  can be discovered from it's IMPL memory mapped register hence component
> > > -  specific compatible strings are not needed.
> > > +  from multiple components. While the type and version of a RISC-V trace component
> > > +  can be discovered from it's IMPL memory mapped register, specific compatible strings
> > > +  are used for pre-ratified trace components.
> 
> I don't love this rewording, it now reads like specific compatibles are
> not needed at all for spec compliant devices. The old wording mentions
> that component specific compatibles are not required, but device
> specific ones still are, hence the qemu compatible rather than
> "riscv,trace-component" in isolation. The new wording sounds like
> specific compatibles of any kind are required only for pre-ratified
> components. I think the SiFive stuff should come as an additional
> sentence here, rather than rewording of anything related to the ratified
> stuff.

Hi Conor,

Thanks for the review! I understand what you mean.
I will fix the wording in the next revision.

Best regards,
Leo

> Cheers,
> Conor.
> 
> > >  
> > >  properties:
> > >    compatible:
> > > -    items:
> > > -      - enum:
> > > -          - qemu,trace-component
> > > -      - const: riscv,trace-component
> > > +    oneOf:
> > > +      - items:
> > > +          - enum:
> > > +              - qemu,trace-component
> > > +          - const: riscv,trace-component
> > > +      - items:
> > > +          - const: sifive,trace-encoder0
> > > +        description: SiFive Pre-ratified Encoder Trace Component
> > > +      - items:
> > > +          - const: sifive,trace-funnel0
> > > +        description: SiFive Pre-ratified Funnel Trace Component


