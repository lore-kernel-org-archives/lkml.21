Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620280;
	b=vyw2OXqFIFza4VKToD2kc806mW6IcbuVU4VSDnxRC4ytG/cRsr4p+frKP1bihY4ar+Rb
	 lidESwBrMMW8gLSNAFnY5p1B+MjGnam6ATlCHYTzA+NAY3AQvNFiSiJVucEL3Nknut13D
	 x7i1tKlq6Yztmxwc4HXK3oqW48Sy5bmD372vn9QCtgueMr1pqiW+iVj2e1ie6II+DMUI8
	 zfpv6UQPJDBt8zaqFX9s8ArWJn/2/hucrWgqyhk5QWGa8WMrfYOG8cpjzW8Nf+JHgJdv2
	 ENHh0WzNGZRmjSybuO/KZzjnLfH7Y+nE2dhfW9VEZwkph5AFmGCec5lkvXY/3pNe6Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620280;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=NNI7zkmsbdRB8Xl9l6AbTLAUr2g1NAGlw8xcVm3RbdM=;
	b=vSIXigUC1yIJ+PF5devrryQVYRZbVP3kket8jF4CJVNhZITZT8t4N2NhoRj8lFsTzhEv
	 7LTlMzV4QFIb6plmrH0LMJX5gkkcfbHlSL5UfPp7woh2lgTKswQ3WwHS8cJasdJ/Q5Xdo
	 IsTwooyI3f6zXB2ZuWt6KKmnB+mcEzZyrfIKOVG4ysDSf4FqsdpIaqqfBUs3icowgJ8tD
	 plk4J8lKLCjSOc2HcPjggY9ffJ0D9Be7/NbfSc/wId75BP/CRXMAkCuRsJsZcEeitgwMo
	 m/mNU0BblKHMWmk69P6Ns+xONvr9Qfv8o4o8bfYBtzX5FBQBo2v2dc6/3LTeob35iEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=YuPBOaTD;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DF8606A31D;
	Mon,  7 Dec 2026 05:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77DF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=YuPBOaTD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796620277;
	bh=NNI7zkmsbdRB8Xl9l6AbTLAUr2g1NAGlw8xcVm3RbdM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YuPBOaTD7Yi8jc22b7D+QKV1yFEfZzRq/EFq7HRtrO4lTPJfIAssnf/28GjxWt0DC
	 EJBnyEhxnTR+oBIbuGl7x4kd+IbfL8h4HtPrLVwD/yB3qgkf0N6PKIZV15wRsWeCv9
	 8SaX/YXhOALvglAb3VBAicFuBMK0TYbgC20lupDCnDmuV1VXOWWOMKbBbZpqWbG3b9
	 WbzuLtrWMY2BSBIGU2MEhzxBue3kZpl5Y9SrcKeBzsih1JMyYKYd3vRKuXRCGEvweV
	 z9oJityWjqcNUOrctoENAEO0hoqpDW6AkjCRu/Hwd8+pcLBOfMQJjmWFPHvpC2Qoqr
	 huYZWOTDUWnrg==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id DFAF3611FA;
	Mon,  7 Dec 2026 13:11:15 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, Carl Lee <carl.lee@amd.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 colin.huang2@amd.com
In-Reply-To: <20261118-arm-dts-aspeed-anacapa-remove-unused-eeprom-v2-1-ba49ad6e1e25@amd.com>
References: <20261118-arm-dts-aspeed-anacapa-remove-unused-eeprom-v2-1-ba49ad6e1e25@amd.com>
Subject: Re: [PATCH v2] ARM: dts: aspeed: anacapa: remove unused EEPROM
Message-Id: <179662027489.3218992.7393155729840827312.b4-ty@b4>
Date: Mon, 07 Dec 2026 15:41:14 +1030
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

On Wed, 18 Nov 2026 14:47:53 +0800, Carl Lee wrote:
> The HPM board ID FRU EEPROM is shared between the BMC and host, but
> is not used by the BMC. Remove it from the BMC device tree to avoid
> unnecessary BMC access to the EEPROM.

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

