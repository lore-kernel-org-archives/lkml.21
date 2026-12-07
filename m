Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617396;
	b=44gOQnCLPdvF1pZkwCv6GoTuWPuMhsOSJiZc/o6ZdsGZIPsoK0qTA4ceYsFRDijnBm/4
	 LYV3bE0KyLiVZKPstrXi/xB/w5tjiJtM0wYROAjEuexv2isacmQumiGxsONU/a42bDr9d
	 2qQ2VZHr05i6wBiFmHCab6ZcEb2DKM2wQj9jmYwk/fkFCxxcHuKkSeo9Joe/cv2UDIIKT
	 dn8FBtnxSr4qMLidwtYIAvhtIccaDQpD88dg+dlwzS/+3KlQU7HHxvqc3jUdj/PJqD5f6
	 iNlxmKLy7+v7utxX3W7uMgkNJiGwyT1bvY6hPx6Jwuwo0rIEPsVYk5fj37k+mwk90ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617396;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=4undgCqriwwo46Zvz4jX+nAiYI3pV3sA/DHN9Atmh+U=;
	b=HEmYBckxxNxDTpZ82WXVM+N8J8rFQ8natKilo36SmIk2NmVw2yK/SZaSMlwMPoi6Uhyz
	 bZA0iiWw52IHN1sQAhD1/E8+QRn5u4KZBaGrhxd7oK76FzbfKoQlxEot9JRFIPjWl+zFc
	 2D30zFaffPQHJByM/TEf15oPvIG9CKxKIbAcjSvKOyV+I0ESjY9i676PM3OOY5Cg1lDa2
	 A1A9UTuFhcy75NPT3v+fRPzmkYMr8v95CUpk1+SKLyYkaDGlevXhiIzenl8PAPrwc9ePs
	 geCIHTYbChG83feV9lpfiIHuJBDll5Qlbvs/4dJetOPo6yp/cPAAph8ic7mjjNfOldw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=TWBGSX4e;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F3A606A31D;
	Mon,  7 Dec 2026 04:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=TWBGSX4e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796617393;
	bh=4undgCqriwwo46Zvz4jX+nAiYI3pV3sA/DHN9Atmh+U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TWBGSX4eNRQ/1Aac3fn/geJHgzN1MBSONHwtVNvXuG3yPIdeNoMJ9uyYE4qZ/CdU6
	 NoD3Arh8StDZM1f0mgnPRbuhmu2NsPIJVAa/yKxM8H0UFe1aoVbPuBEdWgGMV1+u/8
	 ElR5aMX3bOx1sVcJeN6weEkN4lBEBTbHHm4gfyrqBYtONdIB/hkdkIP50B4rpJOjU8
	 mELnkW3yzoHJ8FF1BZwPEXgqjb/cBq5wQfJkwZAuG4U2dgN0XIUGv//7ltgVq+RjPV
	 HhohB0Nn4rb1ZgJkStGYcGdaMIk1NVprSMt0pqo07oV3BboWJmwwPkKmYmYkC7kcwK
	 1xgolaWQ2j+hQ==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 8810E611FA;
	Mon,  7 Dec 2026 12:23:11 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Joel Stanley <joel@jms.id.au>, Jacky Huang <jackyhuang@nvidia.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, Andrew Lunn <andrew@lunn.ch>, 
 devicetree@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 openbmc@lists.ozlabs.org
In-Reply-To: <cover.1795081735.git.jackyhuang@nvidia.com>
References: <cover.1795081735.git.jackyhuang@nvidia.com>
Subject: Re: [PATCH v4 0/2] ARM: dts: aspeed: Add NVIDIA MGX Vera C2 BMC
 support
Message-Id: <179661739145.3140003.16232196206215175150.b4-ty@b4>
Date: Mon, 07 Dec 2026 14:53:11 +1030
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

On Thu, 19 Nov 2026 19:16:39 +0900, Jacky Huang wrote:
> NVIDIA MGX Vera C2 is a dual-socket, air-cooled 2U server reference
> platform based on NVIDIA Vera CPUs. It provides a reference design
> for partners to build and customize Vera-based servers using the
> MGX modular architecture.
> 
> This series adds the board compatible and device tree for the
> platform's AST2600 BMC.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

