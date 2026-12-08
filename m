Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716685;
	b=ktOyNdtD/FpVec1yPCFQb0fZZPY3VXI9PoxvGP9j6CEqV3QVzwbz+vsBgsP4+HffIxQi
	 VQh8qFB4hloyIuDboq0aWvuAwreBFS6ZETM/80PsOw+g6oUDSMK79lc5T/y4MpvQ6PqAb
	 5aZh/b6rRbgE8LmdKjWreuCYufurCWHlEWwikSTVhD2U5mSMDeXAamFKk3BOTvElOIRFN
	 wB89BY+Pt1b2YliGO19HgK3XCnRI0oSQpDWPa5ZDn73tA++o9EdOf5MAaOLP+ZRhMmQlu
	 ZV/XEJhWn+mVcslsCx2AMMIbD77KUW04Ezy4TjrokN+UF4gCRm0ZR/xW+zUXID/JAXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716685;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=qGftWPkq12HH136El3FQ6UHk46l/eq/JWsFLxCvyw5U=;
	b=OFjEIsS+uQH+aO49jMZwb+iITRjK39uACYwb8rzzHK/dXT72SBZp0og6BKTyz0BMcOtR
	 xZ5S3V0Cjqj3Y3O3xAgMsXIbNFhYEFM5Rlx7QzIJxXkJKi2Vgd+Ybvmf0+68+IcU2cZn6
	 RDc2tp1lKYUnMFFli75bHtMxHT8oDWVoG1ZMAC+ZG2RnRCKTEDkd6wYF1WDtQ4/l7POjO
	 ex7FjKPizsWWallmx98uC5vdTun9AcYj5arT1o4STWqlVr2vUOUrLlcujOzmc3ISZaqdg
	 B4dmN0Fqru0mn/0CblNMuKSqMboblsgKQuK3Zk1FLOAdxVtW0mg6l0xvktQAtlNnpJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Iy9ahHLN;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E721606A31D;
	Tue,  8 Dec 2026 07:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E721606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Iy9ahHLN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796716681;
	bh=qGftWPkq12HH136El3FQ6UHk46l/eq/JWsFLxCvyw5U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Iy9ahHLNZ7G1wi01vh2A/Mp+6A3LXONfTL7H2KBXNLMETGobRHGAvc5c5/TU8J/3T
	 Qm/+6YEw9wqX9O5wgiM339qYdyJ8dzzXc5F0G7ZsGcx5G9HKbqHrUwJ94mApgWwyqx
	 wrMkSaAXIf2PEaflt2oUm9muE6AZ8hhV+32VEcJFwHXB5pGtBbrRoVWToPqrZPaCUl
	 faaeE8tjgnqcH3Ky2iuJyYc/zrRVRZq2qZh9scnzQhfypI6UGLrIxGVvoyKpPPfGi/
	 ARzn7pKk3cVm+/uVitglWqeqXW4FiKgsE2Gh7A6HXfpnDJAYBw9V5txIweZBHyY4Tt
	 6o90tUB70I7cQ==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 4666D6062C;
	Tue,  8 Dec 2026 15:58:00 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Joel Stanley <joel@jms.id.au>, Jacky Huang <jackyhuang@nvidia.com>
Cc: devicetree@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 openbmc@lists.ozlabs.org, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>
In-Reply-To: <cover.1793179064.git.jackyhuang@nvidia.com>
References: <cover.1793179064.git.jackyhuang@nvidia.com>
Subject: Re: [PATCH v2 0/8] ARM: dts: aspeed: Move flash nodes out of
 aspeed-g6.dtsi
Message-Id: <179671668022.4095464.2128926326109610838.b4-ty@b4>
Date: Tue, 08 Dec 2026 18:28:00 +1030
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Thu, 29 Oct 2026 02:36:07 +0900, Jacky Huang wrote:
> Move SPI NOR flash descriptions out of aspeed-g6.dtsi. The disabled
> flash@* stubs there describe board population, not SoC IP.
> 
> Patches #1..#7 make each board or vendor common DTSI declare the
> flashes it uses, and keep status = "okay" so intermediate commits stay
> bisect-safe while the stubs still exist. Patch #8 removes the stubs.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

