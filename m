Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107938;
	b=bDaLGAr9ZPjS7wgV6KoKgMkSg5fIjI3Nip5ruOsASYAsg4O60ZsdONqZka0n0me36qgR
	 RW01BJ4hY3A6eJAYhNwfCnXR+viOz3bUJkzSIWhPE4mV7QooV6ETmYH1CMIZhF7lN1DI/
	 3ue4VMLr7jI3S2tgLWZDYRcBF9CgfbpEFxV+Uhld0khljBScpSpPWjV8agIXB9+XJbC4n
	 47dylEOFWnFuI1TqUdDF+Vc9H5HUj1AdVzg6yv+Jr3O+jCeHDGaziPg88K6GkOcbfU69Y
	 sTH0JsCcSgSAOptrCgKk8d9V4db4J0qh5a6kYhLkfKODVQHJERzM1319vG4la4cUg2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
	b=AnJOj2UwUXDAVYj38U/u3t3IeUuTEt8+8JY01j6mliysbe2Xos3jQimUem6rrHgwc59r
	 SR/ULmeM4HS80+jJQEkCY7Ai8EvHlu2+HyLbcFwwaFfULotgDKw9rQtGSki449374r0JZ
	 yXHNxigqdn3JAaliH5b5vbbooZ9ivNswhchjCluBYK84Wit3VBchot9jas27VdUgzk6dD
	 mxgOXZu3GlTD1ubKy6+Ff/iUNu38XuKtmDyoTIv7/g3nov2kfXyu6AQ8nUKgZ9RcX0gST
	 y/XkeWpMIymNBtwovYaa3qG1Oi3UOMrzk1EXKLGgjXUpV2IOs1LQQsmuM5tE8WSCKtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anZ2dFvY;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745B1606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anZ2dFvY
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f720af013eso18398315ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107938; x=1798712738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
        b=anZ2dFvYJoKRLrihG0xiQueidAJMua2920/+AInWMj5m7PGVPedRJB3cx8NKGWUm21
         lvLguZF6RUYBt9s9rOls3966RlmEzhO6ApMBIZG4EYfRdwq/zmfQzjvQOg1Zo7VxDP48
         z9ybuS5WBHTKTjS0Ph4BbyztpbwQUK6FaA79qV6x+NnVfsEA5ApFpo91BXpOtK5O98ek
         NRWsU+TFe6Tvrwbp01C7P+oBRQjuhmwK0YplyjCWCINnT6iiyftXMHcFj6erU+mQS4lM
         F5E3veThwHl09gFfK9tUYuN3L74YzAVCfiZP/P0EVEVnuipiDmIGb4b5jlqCo1Ch84dj
         qKvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107938; x=1798712738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
        b=D1201XHYXJKn9oESmyEXEhDmiK35c6EWotVOEf9XcW9rSvRsUkwDmOLzCjVfWrkowa
         8F6NVw8lKjoBaDDC+cTd4eJnTQZgKSsNgBGSnClHIRgbVNPnlXEVtZW9VrnQXWkbbUiJ
         EzzN+5nM7B01OEda5aIzynZn+qiFzyLOpHr5WZ3LwbW+GCh8aGhd5gzyuQdv+DoE+iY8
         xf2kNJJKSU7T36ttKD0Vr45+DXIuIrxNcevyExhyXaZyo70E31xEvLl2HLogvHBvfEVa
         OvSPpygCeGguNLkazfN5WjFAvtAxv+rRQVpUSwB5gYONzrnDKycjBGwdHTjqhaB3oRae
         sQ0w==
X-Forwarded-Encrypted: i=1; AL+hErF4uRQR74pMTRGIxnEbgF2xfWrdzujkWLjqyb6Udue1K5nh1O+DOF/dwIqn65VZI/LVgob1OXSrVdrHqI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI5+MpgSY5DENeR0F4fDEkGgnX0dI292mwDUHX+crpDiOwpNWp
	2KGwJUSMhcCsVaBpjMxGHDXgFEQk4Wy1HuSFYjtz3P8j9VDwqCUbmeksXQR4TGyhOssHVPgC
X-Gm-Gg: AZFdTZcK4UPbq+rU7jOB9jRkj5bd9LQKWjTK5/gfvDusoselygKwL0Qk0SF7oix1yaJ
	nztkouTn7XjteVduln8EgBmjkSsyGLJUJ7kkmnhkTjcq5y3qL9jfedPTiibJZ0ClCpyoYXrxK3v
	OA6KoKYIeutSn0zGZWSCtjdr0CULUk0shjT5NNsUbzDl4fVKL8CQgl9zZBlsYgSNvgGYg9bqy/8
	MLPwZP/o24DQQSL4FrW3tfMUSaZomvYKoFHz1lsI8yUKSV9iMGyn/WYPXghfrdHTNudv3BM8evm
	wMu0Wody7aLviZEf19towV8G3WvDwgau4bG4bDtxL8IM7ZBDZnzAqIxvhCkplbj8/rDRvBVGads
	p0zleTWlf5HX1C4yUguFwGe13uTwa9kgSwT4vjsonYhi/jFPecBN+S3T0lvHXAGX416AQShbsvu
	wmWXO6e8cO4PGL8xHDxaqvh5qneoMftNj/+eRGfFEaC2QpigI13G3u8cKfsNNlifWD9nF+M3oui
	85RlXF91IPctv3jSdlv/bOuSHeunMJk9XUF1aQ6rwJJ8R96BgsPm9Tp1Q5b/MkcBJwrB9aixUV8
	HxWEE+AM+0zbHY1NY2QXmryM48o/YFulb57dR9ksAUOiX0o2ENbv084z6LRVDgDSns1kDNzpweQ
	94Go=
X-Received: by 2002:a17:903:94b:b0:2f7:6f9a:34ea with SMTP id d9443c01a7336-2f77210e8ecmr64413175ad.14.1798107937280;
        Thu, 24 Dec 2026 02:25:37 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm113540055ad.52.2026.12.24.02.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:25:36 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-clk@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <unicorn_wang@outlook.com>,
	Yao Zi <me@ziyao.cc>,
	Thomas Gleixner <tglx@kernel.org>,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	sophgo@lists.linux.dev,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Paul Walmsley <pjw@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Chao Wei <chao.wei@sophgo.com>,
	linux-kernel@vger.kernel.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Chen Wang <chen.wang@linux.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 09/12] dt-bindings: PCI: sophgo,sg2042: Allow numa-node-id
Date: Thu, 24 Dec 2026 18:25:30 +0800
Message-ID: <20261224102531.2999727-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261224-sloppy-stoat-of-joy-8d669b@quoll>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

On Thu, 24 Dec 2026 11:10:33 +0100 Krzysztof Kozlowski <krzk@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 08:45:42PM +0800, Han Gao wrote:
> > Allow each SG2042 PCIe host controller to specify its local NUMA node.
> > 
> > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > ---
> >  Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml | 4 ++++
> >  1 file changed, 4 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > index ab482488b0475368cd85b86698d6f82d94eea8c0..8259d46e836ebb30227ed02e98b38d08200c9655 100644
> > --- a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > +++ b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > @@ -34,6 +34,10 @@ properties:
> >  
> >    msi-parent: true
> >  
> > +  numa-node-id:
> 
> : true
> 
> You do not need to redefine standard properties.

It seems this was previously described in numa.txt,
but that file appears to be completely gone now.

However, of_numa.c still uses these attributes.

$ rg numa-node-id | grep -v dts
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:    * "numa-node-id" property
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:   *  "numa-node-id".  Any other type of error indicates
drivers/of/of_numa.c:  pr_warn("Invalid \"numa-node-id\" property in node %pOFn\n",

$ rg numa-node-id | grep binding

Nothing

Thanks,
Han

> 
> Best regards,
> Krzysztof
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
