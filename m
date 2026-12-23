Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040173;
	b=q3/4Z8WwPDHGafWJsDUlsCjsBa0pOO8SIvZjjKPktBRUjdVi6Y2t+UGAjFOnVNtB6JPG
	 g2jARVjpjY9v72XCp3L2ZCjH+hyP04+MKOysicQRyN4cWE29UpPtqa9KJV03DFqirxltU
	 kntMIxfEpom/84rsaE7PJe40XNZ5vZmxgmulfBfM8/jWH9HExFRhzMt2UUjWVtQXqygKz
	 +QJSHlju2pFLY7W3rVpuuYxHoap4uk/pZYWQ4CIfsaSSLLwMtBnRuJfkZ1ThuTUWsf/x+
	 QfAwLdRmNjsuuloXusKhurATiKGBn1po0E8GREXCYZXDonYg7NFaIxZuDjwH/OyklOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sWZLwv004FF5lOm+uwxeFqYGOsjCAzhFTKRLddbC9MA=;
	b=2GzhayGsFsbYWyFqZvtBdeQADHw2mifWlhL/XYF/itd5gq4JiDPh8HRJaH2ov9cmIqiF
	 4QhxMOdFl72OMCmheUtgYczLQEEWEfgrpSqSTE0L/XZ/2Cng0TiEnxGJrtULLz0oBq76U
	 XoUlwauRc+rfvnzUFcdEiokfj/OEw2jxt5N/b/8pcEIvaMHJ8XUawHPC/j2aKFj79+7zg
	 7s0Ms3pWHMCbjK8cfgOD/k2xQJLtTUQG+xyyJiZFCBnTef/1e1yU+xbHszjR5U+MLo4A3
	 5vqFzL1gTtwroklVeVa9m2IttFg0yc10z+C05pgv5qkzt3SrJOijLlz8hzvZC1QVV5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="moJ8f/gu";
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9757E606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9757E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moJ8f/gu
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so636676a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798040172; x=1798644972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sWZLwv004FF5lOm+uwxeFqYGOsjCAzhFTKRLddbC9MA=;
        b=moJ8f/guMO2N3dPisEd2lIbI/5NMlieI3qHaByzDofRIeiKi4Zf4S8K4nWRMvJMbVA
         yhNwVK3t1dzM/uJEDfXBclEB4CvhWobrFvMPU1ZKbq9z7z6cq5PAdMhHBWTf2DQExx+b
         NVV7Tbu6RwPSjo9UG5dbVMecM22dYzWmgB0GVN+8R3dMd0DlsMl1JY3Y4/FGNOEvl+4f
         bcaUj1NTvIem0aTBpPSYNp3Fy3iHnjMHz5qZsQ6ycGM5tJE/Iao9rEsi3CrxBTly4JRK
         a1+SGtPvmwBs8HB7bttHf8IhRL8Qv7Fn4z217Og4uuPzAmimnokIIBIl9jCBoAZTb96w
         VzbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040172; x=1798644972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sWZLwv004FF5lOm+uwxeFqYGOsjCAzhFTKRLddbC9MA=;
        b=Uzd7gxFcSPPtec7ePOozDEOOE9OtMTJw/Yh9CPlBf1Y7K6x2pS/8IidMtZ5InCYN/l
         rjzQt0lka1vfYbWrgFg/X4d5uD36RJPC53PkpCTOYhDfm2WJ87fSo1mfsD4CSC5xx5G2
         Ysm01Q+PPzIMXbu/Qve/xuj7kc2T3ZyXtkm/QXCkUenPMsu1c4/paIQp2IpEivM5uItQ
         UrvxRPTPkT8ReabxWHxKk1t2YNy5mh+LzeFqGxz7G8AwztHOwBdhXz+sGeNFyIn/Rp3w
         m7tC3jS0r+xqZbbQctvVuBZ7s8rBpd8qzh8rHXhTgKpy2dHD3DWToWc0TuliRYpRmWsJ
         jwyA==
X-Forwarded-Encrypted: i=1; AL+hErEkivIMziAVRlsO5n66p2Tm+z4zhhOrxWASGuD3m95AELANDUAkbo+QyRMOc07mZQSl7kRbIfgeeGnfvBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsTtBLyyyrWVRl6Cy0zq1ezuLqEGq/7lAFB8DWRSxMAu/dorEs
	0VGvRGnZf4yIYSZC6WKwytdKHgIozrLSBLEjne4uhPydNQfR2PyQO47b
X-Gm-Gg: AZFdTZdLJ2sXaW0j+Wu3yPiEiajLPF/SaiNzrKKD/Cxi3g/bPmD606IC87pqyyALpdT
	6IJJPbEP5xKeKq2XVAc6pWy5MGz/E83K+JLRfMzb+vnwC0PXyBcYk4uygtNjS1pCcU6cdGsRRC8
	aY5t/0MoZ1kefyMZOvk7ejlfXM/Mnsv/ID6m4Vu6GPhvk/+PVjQeTv3GoSUcaYwkQ4EfBfrHVFW
	CTVF/XSNbcz9l27SzCNFbdWsV6MSZznreZxTTF+RtQtJffvBBj7Xty9ODonrRplQlihQUDAA5vw
	3iB+P4IMBGnogf6LLKhitAD6SYFgmMPMa0JXQyRDhWxO/KyECglfAFNvpSpxnT+DsrVSnwwe9sL
	rt74Ia4wEJdoQo4TXJnVXbAV1UPu96CjcXcAGbRj2uhcc7EL3pMqq1d+we2lxOUX8cMqfdpOQR+
	Ghbt9pZCvzFA4mfD3OmUBl57JrUkIVS91u1+yRwJi/ayvYZtiyh0xhWvO2bA+OEnIRKhSAplwG4
	Sos0qsHIMzpg1mHGRH8LTL+e5MHrwFjtDtA9Ts+p0VSNdLFV+oDlBDYc+XWmCuLWUcEmCURGmQE
	GsJFELU0fIhHVO9/T2kl/RdqvBP9qjBwlDS8aVg9w7a0RqmzdTh1aU8c
X-Received: by 2002:a17:90b:562b:b0:3ba:58f3:531d with SMTP id 98e67ed59e1d1-3bbbb4ab315mr4388062a91.43.1798040171652;
        Wed, 23 Dec 2026 07:36:11 -0800 (PST)
Received: from thinkbook14g7-arch.lan ([2408:823c:2e13:bc80::333])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm18131618a91.17.2026.12.23.07.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:36:11 -0800 (PST)
From: Liu Changjie <liuchangjie1228@gmail.com>
To: hal.feng@starfivetech.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mkl@pengutronix.de,
	mailhol.vincent@wanadoo.fr,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	p.zabel@pengutronix.de,
	palmer@dabbelt.com,
	paul.walmsley@sifive.com,
	aou@eecs.berkeley.edu,
	emil.renner.berthing@canonical.com,
	william.qiu@starfivetech.com,
	devicetree@vger.kernel.org,
	linux-can@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] CAST Controller Area Network driver support
Date: Wed, 23 Dec 2026 23:35:50 +0800
Message-ID: <20261223153550.192528-1-liuchangjie1228@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20240922145151.130999-1-hal.feng@starfivetech.com>
References: <20240922145151.130999-1-hal.feng@starfivetech.com>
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

Hi Hal,

On Sun, 22 Sep 2024 at 22:51:46 +0800, Hal Feng wrote:
> Note that the CAN FD license for JH7110 has expired, so JH7110 only
> supports CAN CC now.

Which license expired, and when? Does that affect the use of CAN FD on
JH7110 chips already shipped? Can we enable CAN FD for the JH7110 in the
upstream driver?

The JH7110 datasheet revision history [1] mentions partial CAN FD
support. Are there any hardware limitations or errata affecting CAN FD
or bit rate switching (BRS)?

I tested a modified version of the v2 driver on a VisionFive 2 using a
test DTB with 100 MHz CAN clocks. I connected CAN0 and CAN1 to separate
channels of a ZLG USBCANFD-200U.

Both controllers sent and received CAN FD frames at a nominal bit rate
of 500 kbit/s and data bit rates of 1, 2 and 4 Mbit/s. When I alternated
BRS on and off, the receiver reported the correct flag in both
directions. I didn't measure bit widths on the wire.

All 200,000 frames matched across five concurrent tests, including one
with both data bit rates set to 4 Mbit/s.

Separately, CAN1 stalled when sending back-to-back Classical CAN frames.
Writing TSNEXT and TSONE separately fixed the stall in my driver.

Are you or William working on v3? If so, I can test it. If not, may I
pick up the series, address the review comments and post v3 to
linux-can? I'd retain William's authorship and limit JH7110 support to
Classical CAN until these questions are resolved.

[1] https://doc-en.rvspace.org/JH7110/PDF/JH7110_DS.pdf#page=3

Best regards,
Liu Changjie
