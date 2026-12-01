Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161521;
	b=trqWHiu/Z8VNm7OFTuNkz/Jobeb1x80s4kZ+/EVnr0BQS0ginV8fvjZ8zCkoP84R+bK+
	 khh4rVfBicm72t1Fg4PCV9wLXTVKim8zjqyOwpYZo7nmyn9waV/0j9VEzI3zCAwDGI0dH
	 XqSANBGwzwjX/mrAbhw5xHcdt3BT5RIOVSc/bfVOZ9PV4zJRly+jV/ZzlBvL7g9KLZYQJ
	 QKeA6LDlDuS9xjYqkOrbWHaBA1o8tFdSYxIQEElXo94L/GSqr0lmaDazxf9WxGRuNHlLI
	 oxG60G0bqyAxzmpqr+/OKPt24CI09hLU62NFdbsy5ts/+9L18XutCIrZVo7VfWpfaMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yuynsYHqJ5FofM0b1iBmJNZlgg+GwQZFeXM/dlUy8no=;
	b=g9Eu2eg+RYBzMev0+eNwn2XJUq5tLJDTjQUL71S4SHGRrYVxpCpXE3HS8fdBfWmm/zkT
	 ZqHrvfdhatIar6aWc53I11+esTIiuzDOxxylEXatzA/vLTifYPNP3zdnUDVaNSSxjQ7H3
	 bA/eb5fI9IDPIHxKxlGAKBeqDS9fyY6MCv6jEg/K1zOdoSYng5m8SgBTcwAYZSxQriDw1
	 OBrkMzdZ+iLCNjopztayK9WhXO0Rb6INL9AZSyHEn+jASwfuAevD/ifu7iF4XYmr4bAFL
	 PdManuUMWEWhkFq66+zmgCoXZ+hpIpkMFo0/BpklgL68EYhdHjKVtir1EUHwgeqe54g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVfJAGPi;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E61C606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E61C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVfJAGPi
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so7467378f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796161519; x=1796766319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yuynsYHqJ5FofM0b1iBmJNZlgg+GwQZFeXM/dlUy8no=;
        b=WVfJAGPi1EGv80SLho/djqJfRjYiJqaQYuAOORb9jnEdhxjsACae9ITsSu6z7QV/SG
         AJNLLyQDQcDTTsTgNivbtktBAKheaANzDNH12QSWhXl9Q5U7ImAVzv2daWnQ1/EWaEwz
         7Kd1O+4IkRwv7KJ5Rfk+YUztT5aNxIXhn/xqINOoTFHpYnSJhvbWXn6ZFGjJdgIaUXzu
         fqM+D9KGBiHiNeoIK0JbH9m8sKbcmHJDNOIiZlPRgTPQxK35Xm2qqj2sfncBhOt7c+MN
         UjJi9egpSJWrlHdQDC2EriuCWVDcYK3Q3ZYV0RtJaqE59ueb53HCurjg3G5krFatxRPr
         jUhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796161519; x=1796766319;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yuynsYHqJ5FofM0b1iBmJNZlgg+GwQZFeXM/dlUy8no=;
        b=C9t53SWtWzOyRAozoG7OzDHKCbuFVQGBq9El3jPLw9BQVq0qlqQH/pJbuyAnXZzMQ5
         rFaC/O40X+xv2E46gHe9xTkbVyACcbl3PhObGXgw95WYB60ZvhUrVk7JEVxqpDGAVezH
         WOsidJ5EylI1PdyVNnB61VCL+lHC/MqTGP42z72vesZ4U/e3eiBqiQGG/Cu3/DfFtKh9
         dN3PnCRfT6L7lCOZ+1cjIEsvu9haHqah85bUt8aNSafDrgaRh4mSa/RK8QE1w3kOw3Hq
         jsntf4zpO9uVXb9QzfQlpr/jpCJh5bj0QYXR8YoMJ3lmEcwzT/JyY0qCmAcEzFp88Thq
         QFtw==
X-Forwarded-Encrypted: i=1; AL+hErGq2iUIQ8Yl79BLvitp8Pv3Nf0C5j5JtuVq2bGPk7plQxYbk+UC7M6QzrolvE4FmxQnmpAP814nHp8xjwI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nTH71iNy9zBoPH1Z9EcdjM1K+rHyFF0Af/uMrmGPb1j2KXSiA
	ixT1ysKYxcXb72l/4Cw/cefDsxIpLQm6qWoxzrzSnfBT7EfC1pGJBUdk
X-Gm-Gg: AZFdTZc+BxwHEPeA4JZGaKrt1ajX1uHoU/H8JZHto11q94gLEKiqyQZdEHnANIFEpfq
	UFzdukKaZF55nlBvwRxgUdnW1/mLi+Q97nD50LQggTVr4XqAWQoMVFiauN5QOZ62ZL5FUTPgtXp
	2/LnKwBVG0C/qeluvQyYEJj5niKCrmZmEyxnD7R+MvfYGZp/K5xcCVPK2ECU23nzuGM7OAlkK03
	NznJdVKKOl8Q19A8UhVD4iRnV5Nmrc+5OdDrMZaANxQVNccXEuq6GcuBjIcxsJ/wkOYMQxIcJ25
	suMeKu9OucrKavevUemHmpw9nGslkDsDEHfCcz7dufHZbJSBd3n5q4PcSpGT6sUC9kkUIpVvWKo
	Creg8O/f+BLJYiSJSoaK62zD24RQT7MC1U04ui4T9Un+42wTwh+RWbtjdKu4ZRBrai6VQRFC55k
	6FWHGaCCCNXBfHtdRZBFslgVqLevYS8ck4Qt2ieDPIBDmBDbTOOXyzYV3zimW3YsLNhUMZzUzYv
	LP/4Idtl5wWyj1Cl0jTnX5dfQZSCuoX6Hkp0bh2LlHdilPqAI+3/Nu6aVI6Pxd7mT1hYPfQY82a
	RmxCgOts5bIpZBYHrSzvJ6m7qotPgSmloNVvcg==
X-Received: by 2002:a05:6000:2893:b0:4a9:6c58:1799 with SMTP id ffacd0b85a97d-4aa56c442f6mr85439625f8f.13.1796161518940;
        Tue, 01 Dec 2026 13:45:18 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm70604357f8f.7.2026.12.01.13.45.18
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Tue, 01 Dec 2026 13:45:18 -0800 (PST)
Date: Tue, 1 Dec 2026 22:45:21 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Artem Dinaburg <artem@trailofbits.com>
Cc: mathias.nyman@intel.com, stern@rowland.harvard.edu,
 gregkh@linuxfoundation.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: xhci: reject bulk transfers beyond mapped
 scatterlists
Message-ID: <20261201224521.11feb037.michal.pecio@gmail.com>
In-Reply-To: <20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com>
References: <20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  1 Dec 2026 15:24:40 -0500, Artem Dinaburg wrote:
> A bulk or interrupt URB can request more bytes than its mapped
> scatterlist covers. count_sg_trbs_needed() counts only the mapped
> entries, but xhci_queue_bulk_tx() queues TRBs until the requested length
> is reached. After the final entry it continues from the last DMA address
> and length, so the controller transfers data outside the mapping.
> 
> A USB device can cause this mismatch.

Which one and how exactly?

That's a driver bug, albeit one which could conceivably
be triggered by a nonconforming device.

Regards,
Michal
