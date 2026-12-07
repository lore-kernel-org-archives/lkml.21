Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625253;
	b=hJH+dty1+laMyXhldZVjSkoUBaTlzPy1a0oxiLEgwRrsBV+DI+dPXvQAZvY6bggIxpMy
	 T7rUhTv4cAype/J9tkMaFAI5AOKp4DnW+izRaQRpTFloIEs14zU0g5nta4P/IZUiyUuNv
	 Crmo+ivD2Cm1YSywYNYV2o4T60WBW0sO8QjCvduZjMiwDDJq336+y1CnmBSMuoVvTln67
	 J1UjBKzlrXeSGm+wQ7PAti+FPpRaLIzYG4EIgm0GsAzVRZhIqxsZ3NRlM84lwpoOV/RDW
	 KkU8u/LPJ0zdaT6EF4a1iJqQ14DWdY9ZvNfFoayUSK/05Uf30sdB9JvaKR/Og8cKbOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625253;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=4r8DgA5Kaupd3ieGrRBTZJiw6ttyDMPxKrOIBvhwm6A=;
	b=uW2VgS7X4qy5umekNIfKmgUGbZkAUnqcMXZnhrYCRSHbswfmNCYC0W6pzFzbC3nswb17
	 Tvi41K/c6JbPHWcZOxywW+Et44Y+sqJ3LFLdNYAno4zMzwogcMoxnw3iaOoOoXuFZ+KUj
	 SnxNpJpRObOryQ+OvJcRlKEg0I/QKxmSSKIIS/gCes53FZj7/wkOVPIgQqPxKxwF2xLII
	 wAlAJ6gyxPtkNBRGW/mMXikkMoaBZI2wLfWFxLNq2yM47V0/LJhJtW9QK3mqv7zYLmzT2
	 NCiMnK6y8CzgSvZL5u/Wa68+tWmngJT0ZDXYTa58hfBiOsA6JCFYzDnG3yiMyPKrutQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=GHDIpbWy;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B195606A31F;
	Mon,  7 Dec 2026 06:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B195606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=GHDIpbWy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796625250;
	bh=4r8DgA5Kaupd3ieGrRBTZJiw6ttyDMPxKrOIBvhwm6A=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GHDIpbWyOwETIT7wVxQFtAHZetvxjS4+scCQvk6zni5OSvyZrBNO1UjeeYZCS8box
	 p0cLAA+vOFjGudRZa1ORJPIzNy+XP4pQ2bsFjkJ2Z45kvj7mtQeWk0xHsQwBz3BkRE
	 OYhEjlAQsalUOQi/uZUisVB3DP4mtWUl/Co1ol7f3wXEfwMTmlFvsLahgoOf85pfFp
	 TvVC548+aNMJ3LX2ts1oMxVXjxch8FkdcTnLFYOFhg8B+fobp+xU2yuRIO3EotdfmG
	 CVNeN8FOaDgFn2iBGtfeTjWf4Ji6UXfDKhodbJ9ejBgKLF8VbUvyrE3FqzR3LbnqJ5
	 A2Eu16x2enh0A==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 5F3E86062C;
	Mon,  7 Dec 2026 14:34:09 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, patrick@stwcx.xyz, 
 Eric Yang <eric.yang.wiwynn@gmail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 Sean He <sean.he.wiwynn@gmail.com>
In-Reply-To: <20261111-yv4-remove-ff-nodes-v2-1-aab5516c4305@gmail.com>
References: <20261111-yv4-remove-ff-nodes-v2-1-aab5516c4305@gmail.com>
Subject: Re: [PATCH v2] ARM: dts: aspeed: yosemite4: Remove Floating Falls
 board nodes
Message-Id: <179662524933.3299811.248528778541356983.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:04:09 +1030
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

On Wed, 11 Nov 2026 10:04:03 +0000, Eric Yang wrote:
> The Floating Falls (FF) board connects to the Sentinel Dome through a
> connector and carries a PCA9537 GPIO expander at address 0x49 and a FRU
> EEPROM at address 0x50 on each slot I2C bus. No system currently in use
> has an FF board, and its connector on the Sentinel Dome is not populated,
> so these addresses never acknowledge: the pca953x driver fails to probe
> the eight PCA9537 nodes on every boot and the at24 driver does not bind
> to the eight EEPROM nodes. Remove the nodes so that the devicetree
> matches the actual hardware.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

