Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078176;
	b=5VOSATH7xSKHpzCRQe3AVsHWlhQ2VQUX5AUjfNsVB8f0HJ+eiilIfdgOGWXUrS2hSSCp
	 7613TI9Q92Bo2QieXbv4GeYRL51y+cZPvYKeNZZvXJj0G17D+PWGXZt8mTJEFYKbyQ4rn
	 gHlz9W7CCh37vjpfAOFdXPZvlEVG/VD/KPlc0vRuv2sOPeKuPLCYdkWBVAbLHz/pJgsKY
	 9haH+jNZgQ2z/hHt1D+HFTcsJ9P0Inq7RkU/73LK4IroF2F6WsGvv+NnyIoOL1/t/EkQn
	 y8i+QRVgJpsil5cD3Vv+jG81DcaAkrL1gRTAusW3zz0/dQx0ok5UxvjeWgV8OEvRlfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wXasdvMMpy9bwLL//Q2M93u7AtYuTvO+tSUoRQzpqVU=;
	b=EuxoVb0qfKyXXtNgQbUOXxGemygYLtDwBKgTodlTB5VR6M3GrvspouvCGd7lJUXylWjA
	 vVDzMZdGHntHWC4BAlDToJHmRmbw6qGhUzkiw3XGSnDEjn7at9xnQsU/AGgesNBmqx2FI
	 J26Woib5IjN9W/gmtdVuNQzS1oAWuLBIjsgAF3BjQgDDYwdjP6Ic8OEDSq5IkKjnh6BaM
	 3+4CZB1T52bOuZxLEeBf3m2NHezeEOuLl1qOl1AVmB580MHTl8y8Lek7jghUMdLJ32NxV
	 ggdsBzUJWDSNaVu0sLSORGLQHz3ADQey2UDSZKfH45wARhPQpI/RxZE/Gwx/kYoov3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULJ7QSi5;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0A8606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0A8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULJ7QSi5
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso961471b3a.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078175; x=1797682975; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wXasdvMMpy9bwLL//Q2M93u7AtYuTvO+tSUoRQzpqVU=;
        b=ULJ7QSi5NfGdJbFJitdVStPI3tEX8VGeSdeEEEffSo5NKr+jNlS3bExYh+tmPdon/E
         fEfMPm+8VEqUjT/zvy9nndKyYw34sLoXsgogHvjeQO6jzMvvOLJudmPPzzCkznizpIJ+
         Kug0GVfs1m1Z+x9Bn40rPHCVaK/nLk66sYR3GH9hwwQSNfTgTdzv2LxrLVqFRrF4rxrl
         XjH2hPEcY0lSZVhQxD49Z8xN0JCwExZVBcaHfdAua3VB7gJ+ToBgwCgjwc/WGIsaGNVh
         5hQWk6g032qk48V7HLUDCwfVL9WrZ2ozzSLoKuTkDcUYGEHfgnjRAxbGmlFDIVWFikQU
         iL+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078175; x=1797682975;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wXasdvMMpy9bwLL//Q2M93u7AtYuTvO+tSUoRQzpqVU=;
        b=wjVIGplhSIj5qw+T6hbc+z4sQ7explt4MmNlXPSdY0e5QxSdS7jKbl07A9PKFVn5jR
         GtXAphWVA+Tj7zkezq2qPrqrYo+oiJeEpNc5NT7T8q+V7MNIu1k/zhU/Kjce7EZEQZKb
         K+Y9PIJlaDF2UMGsXiKBz+RTvVCjgX8pc228He8KXhbtyNQC1yhwOCRYP9TRFnoBVfQd
         xlw/cUIdc65ud7ey/2TjQgtjMK5aO8Ztsn2kSHqRtsKipULSPCA3kAQqzXVU5Ql8A0vd
         E7w2FY0GgYV5ZSG3u8IOfBR69X1WP6vCDWpCmNSICwZf6qUHavRrXOl9PKxt86rzz4bW
         r7Bw==
X-Forwarded-Encrypted: i=1; AL+hErHQ6ajDpwK3Vm7lslidg9tJsyEUu6xdsXWHFvbmyiIgARcuin6IerR1MHn934msS+1aHin+G6/mzfV/zD8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGivSYTUOKQXhaB4qcdOGjjgUK8Zmigh8BvgMd8FappNh8gc1+W
	Y8Y02C55bFSjoyjQRW7x7EqsVrHG4aBlUUzJZOOnN06Ns4O9DkZBTIVk
X-Gm-Gg: AZFdTZcZoQhgmdB2AMdSAaGCf0o0ubIepuIi+gVJPLj5eXJyuSKxxZ6RTdYwFzUWqxD
	2OSgjFhLkgnG1BB+jGy/hV5+vcHwhPDo0dfs5aOc1QE/Mm7K5v+iWyEtAlBjyHr9IOYOY30TZ29
	Wsc8ZANV2c+dmgkVnoCHKp4lR0O9O52eU/+fJDcZjzqXb2GWRkdqKTR8ey0PFeJ2Qba6iB/3U8D
	jklxV7y/u6J3NynDHvHfmSoExMORoaVnd+rlBSspWSRICK/c5yPCWUjHe6I9bZawEjziuEYou6J
	2iqDBPIXjUUoYrX5nmUDCvrqqaV/PMQrGP31bADBACTmLdqf9AHIaRKOfHdU2WJoWEV/gvSBUhW
	sE5GBpmR65CTB+O2JTVIDWmZE4uTxs3MO174xTekni96mPV+z7L2GmWBNiI+DKrT1U6fovmHkOU
	K1G7RqB6BLJ6DvjpiG9p5/1KALakpDd30MmNFbzUk/RVa6vX+1f7K05Emjo5oxMMNnBZz+LVMCr
	Qm63DyPyy3BjQWVu+dgmkdGDijk14gmN0MV88fpZWONGHM+0oUusH1U6uTFD8740/FVRFcpy63g
	AH8O/1yFPYDq3H+Uo7LMmSIJkhrVsAwqsj4PvUYBt3Bp3ZTt
X-Received: by 2002:a17:90b:4483:b0:3ab:2737:3392 with SMTP id 98e67ed59e1d1-3b8e071d6fdmr1322075a91.53.1797078175319;
        Sat, 12 Dec 2026 04:22:55 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm8414395a91.6.2026.12.12.04.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:22:54 -0800 (PST)
Date: Sat, 12 Dec 2026 20:22:38 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
	Inochi Amaoto <inochiama@gmail.com>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Frank Li <Frank.Li@nxp.com>, Sherry Sun <sherry.sun@nxp.com>, 
	Niklas Cassel <cassel@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Marek Vasut <marek.vasut+renesas@mailbox.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Xincheng Zhang <zhangxincheng@ultrarisc.com>, Randolph Lin <randolph@andestech.com>, 
	Senchuan Zhang <zhangsenchuan@eswincomputing.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
	Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, Gustavo Pimentel <gustavo.pimentel@synopsys.com>, 
	Alex Elder <elder@riscstar.com>, linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	Yixun Lan <dlan@gentoo.org>, Longbin Li <looong.bin@gmail.com>
Subject: Re: [PATCH v8 0/6] riscv: spacemit: Add PCIe RC controller support
 for K3
Message-ID: <ax08bI874Ay4LxMT@inochi.infowork>
References: <20261125041523.242588-1-inochiama@gmail.com>
 <179683476550.82809.2664220943021474413.b4-reply@b4>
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
In-Reply-To: <179683476550.82809.2664220943021474413.b4-reply@b4>

On Wed, Dec 09, 2026 at 10:16:05PM +0530, Manivannan Sadhasivam wrote:
> On 2026-11-25 12:15 +0800, Inochi Amaoto wrote:
> > The PCIe controller on Spacemit K3 is almost a standard Synopsys
> > Designware PCIe IP with extra control and external MSI controller
> > (IMSIC).
> > 
> > Add binding and driver support for PCIe RC controller support on K3.
> > 
> > Since v5, multiple vendor fix are included in this series, you can find
> > in [1]. And this version required [2] for phy bulk data support.
> > 
> > [1] https://github.com/spacemit-com/linux-6.18/commits/k3-br-v1.0.y/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> > [2] https://lore.kernel.org/linux-phy/20260923023304.78428-1-inochiama@gmail.com/
> > 
> 
> Series LGTM. But I'm waiting for PHY patches to get merged first to mainline.
> Since Bjorn doesn't do immutable branch often, it would be better to get PHY
> changes merged first and then we can apply PCI series for the next release.
> 
> - Mani
> 
> 

Thanks for confirm, Let's wait for the PHY patches.

Regards,
Inochi
