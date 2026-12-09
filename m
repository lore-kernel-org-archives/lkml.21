Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784346;
	b=1gs96Il89oZc/d1tVW3Poe0cpW6kH/GAT1oX42RVQ3MoHJaBAMPev49rlcXq9YloExGk
	 ra1Zhhmic2fKJ1Pz9Iqn9dZhLBF/8DNPljYRR3NEqdRHBc49x+ndRMNRPP2X27ulrV8BS
	 1gjIErjUYcOndvPRwtgtAEbFr9lThMMQZ/um1rtcUjoLVXcPhoE/n2BfT9bAMQY5SzHhW
	 Oxu9q271O9q1Dw2RmDY281SF8SnImkaAKk2EgJhMylwzyeWXMHQFBe0G3XIX4uWDpctC2
	 MK68KPNd+ReM6fILLlxrtaVmDvQId1B71Cadctqkw7oELj/bI3G5DJNyGRlqa3DC3qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=god1iebsjSWzKgtDc2jRDHVF7wq3KuPuNt53M85wF8k=;
	b=mNtfQ34PUmMgybJKqbuO0jN39w99fozgkKS4bez1xPIygGPzsrUh1Cw9eUJPUSDzk808
	 0RSMsTAQkKP+cPPq/YYHobQvLpwtztRUQU15Y8z+IeS0uaqquZgNI4ww1aeN3GQHg6i69
	 EpUOhNyw4xClV/60CMOlN2UEu1F1QqQNxPUkpTCFCNuT+rcsqVC7RubJLH4Qdh/JZ9ZUb
	 LyDMHrYicKp0j+PK7vMwtau52Mtnbh8094pq+RyKsDjEwkE0MYCVmi0YnvxVWRyJvegcc
	 aiFzfE+aajBApEXEpf0+bNtmhgJOl6/3GhYKbS4gmW/ybu6/CsH5rV5fE+IAN+6xjbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MwO2T/j+";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F245606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F245606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwO2T/j+
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f037bc348dso3841435ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784346; x=1797389146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=god1iebsjSWzKgtDc2jRDHVF7wq3KuPuNt53M85wF8k=;
        b=MwO2T/j+PIlf//uGDyqYdfWFajFx3Akbv/aOFZ6hG1GlqVi/Opw3ROnddq/UP9/7Ny
         S2dyA8UTzLXZE4g0RPr71GExL96hWGwKQSrn+qtwmOEZX4Agg4zw1LzYrQX5DaKr7960
         astVLJ4rMkDwX6moNJ1EosM9S3AQjpYuilH0e5WWIKZoDMAdAb2U93eBv1M94CXby4hL
         zxYYmNJvbBGuLELe1nYpqXFc7wBPGfqxDugek3UqCP5MeLAWE46QumeEPD/83hma2YKx
         RWyp/ufjj0DFa8LPjXman60tjYVrGcx1icyn2mAwS4xbzkdBG8HO2R6lnl+mOk5AtVD+
         QYiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784346; x=1797389146;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=god1iebsjSWzKgtDc2jRDHVF7wq3KuPuNt53M85wF8k=;
        b=orhR0Nv8vsfEGqv5cZ2aVjvQ/rhMmQmd++DkzOcluWi4jnxSz9K7uj3tErsCQ7l/dD
         Oig8uvsC6yoIPkNic+vtAypYe2SPDLUmcy3fXkP69Nhzyb54/RC3FADIFcXwcUGJhkUE
         +E2hvou6U+Lr+8pLgcEIjPMnRb/Ln9K6qK/m0pW59csfei/tF8y2Q5sGr9eHKcKZ8M47
         r9dWFbXs4SBWKHxSq09GRFoFbMeYYIOPkfvTN35OuAtaHs7QATJqhvvw1PsnBht88Bt1
         gzI6tlNh/TLAeCZe5wmQwdywHD1gsQFcEyMuKjxSplHc0Vd2ASoV1RK0gnsVUyzavh24
         +ltw==
X-Forwarded-Encrypted: i=1; AL+hErHVL10SzL+poTHQ2sWKDyBdQlQ3sHrlZIyoi5p+Ucw0tDj0fNsGyurHQH4bKLYyFpSrYHHDXO4zDs0rniU=@vger.kernel.org
X-Gm-Message-State: AB4q+uETsW3ZQ1rMSacycOo2tCjw/duoyZhc+Dn+p4VeApONt4aHYWRO
	I7WNisZPRYt6M9GpFyW+aV6s1XXc0oOUFtLKoB7M2dcdznooMxA/Eq6j
X-Gm-Gg: AZFdTZe79aIITrJswzwebUUdSQrE8eWUdwugfH6MsJQGCoWuMGTAVY4TsovHYb6O9r2
	BJPY8lk6alMgEUapDqLFPtWy1C41zWIk9YIQQ84M9MgPT7pP9gJLLmSk5eflps+4j6D71xAfJlI
	PLPGR0jYcblTRc+uRRpxLZO9sY/vvFvSzSk407h8YsAgTehPob3vIE4maVdhoArdCrVamroqS8H
	GLux+mH9055fMnI05jayvJ2LvxfRRvEtJwW5kjyxSr/v3i+3QIylzS+wIBn1xh4RxzS6TDQjrzm
	TpTTIswCyxvzAfc/yD3W3qMGLTXS/w5K5WJmfEppJ0nFLNadbyd/vy4Nw6MSlmTyVgeNGhXNk/n
	B63rO+lpIif+nNW9nOiLkI03jP0UnVTraylSUUUFnN4VuTKQNmjLvNUnTlDq1GYrT87FObUgwGJ
	ZRZv4IVTEEU9LS2LMV+ViUU9MVV0Rn8Ce6AUl4spWlAxcgoYOwIKq2jxoWLLzF6T6cnDAvuN2QG
	0LT6Bls5ONRQ3aXJw0tDUUL5aNoMeq1KQL4Xu32v10T3ACzaeLYwarbcp4dnypl7KwRgYBhm+OD
	NDe+5kbrbLxI2Jm95qDQMBd6HD8IJBDhmIhV5JBk1PBvYOAHffy23H4gwsg=
X-Received: by 2002:a17:903:4b07:b0:2ef:f37c:723 with SMTP id d9443c01a7336-2f42c42f4ffmr12176625ad.9.1796784345638;
        Tue, 08 Dec 2026 18:45:45 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm5508345ad.29.2026.12.08.18.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:45:45 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v2 0/2] dmaengine: dw-axi-dmac: configure memcpy outstanding requests via DT
Date: Wed,  9 Dec 2026 10:45:33 +0800
Message-Id: <20261209024535.1817372-1-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series lets the memory-to-memory path of the DW AXI DMAC use a
configurable outstanding-request limit instead of the reset default of
one, which measurably improves memcpy throughput:

  X5 DSP DMA (405 MHz, 128-bit), 4,096,000-byte copies on channel 1:
    outstanding=1: 1175.693 MB/s
    outstanding=8: 2960.436 MB/s (+151.8%)

Changes in v2:
- Split the binding into its own patch.
- Extend the binding commit message with the integration rationale
  below.

On Frank's question about fixing the value per compatible string: the
generic "snps,axi-dma-1.01a" compatible is shared by several SoCs whose
integrations differ (the DMAX_MSTIF(i)_OSR_LMT delivery option, plus the
interconnect and DRAM controller behind the manager ports), so the safe
and optimal limit varies between instances of the same compatible and
cannot be pinned to a compatible string. This matches the existing
snps,axi-max-burst-len property, which is the same class of integration
parameter already described by this document.

Baineng Shou (2):
  dt-bindings: dma: snps,dw-axi-dmac: add
    snps,axi-max-outstanding-requests
  dmaengine: dw-axi-dmac: configure memcpy outstanding requests via DT

 .../bindings/dma/snps,dw-axi-dmac.yaml           | 11 +++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c   | 16 ++++++++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h            |  5 +++++
 3 files changed, 32 insertions(+)

-- 
2.34.1

