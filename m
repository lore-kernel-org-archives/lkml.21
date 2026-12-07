Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796616025;
	b=5fpxIL+R7QcykFkH263ucFve/5Gl/8gAPImmE/lctoEYmOQ2Osp0IS8BqA0ugVdau5QG
	 WSIDRInryfpTXWVMJAkIU6jIZy+dOIyPZ40ckhQUETV4Ea38Q9AcwL4tYhZSd9K1B7KLc
	 /OcTz1LeRcBnMN1piVOOSJ01Kd2s7IY8PY01QkNTzalDSTy/zr4jiMjQfUEcLsA6lwANU
	 M+tMXJa0c6skZzEdHQSdvQrcvbN34xTYAjQuj+86aQigAR9kLx84duo5teYLZ/79qZ3FI
	 76f1fMSpJ/lTSfetPBrCbyPCjDmpKn01E3R3mpo5V4YaeIywbEMPofopeRg5+ZU4CkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616025;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=ms6UjMxlo8RcuC+dbVxdcH5/rPsY6VZkI+y2eZ9o/zE=;
	b=gcfndRnVfKWmGX2q8raNp4zlT3ZWNryLGc2MtiqO68Eiu4kWrfYyZYFtIXNpQpf426gB
	 BX+uBVpZTmJrfxu1GVtXRTWtUAplz8fTKmzZjGgAAOcUehjg8bOTFMXuLIcTEF8lIbdGA
	 Yyr/iviQkL+eIIhXvHa8LcXY4h6XZj9G/YEnU83JT0qpr3o5H5VtgnhEwHc9N+e7V8vFJ
	 ygUpSoVkg/PrPLKTpHvM3n5KS7DVfvYSofcRPsuR+nwJb3XznFNnKv0S5Ur7cFF/VSH6z
	 ohDlH06Wzi8e+Elf2K/X1vQusYiBbECmedUKRJhxMUSZPK2fP2pxcMv7tcVhp3s4+eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b="lRY/+jFo";
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAED3606A31F;
	Mon,  7 Dec 2026 04:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAED3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lRY/+jFo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796616017;
	bh=ms6UjMxlo8RcuC+dbVxdcH5/rPsY6VZkI+y2eZ9o/zE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lRY/+jFop9JU7EL4/XHixh+K5DUjZ1IgDWL46yN7sT6vrAVAlrh5xogJaJBYVsY7a
	 A6mUaJ2I/Y+8AEpaHMtOr08sSLaDunUCk8LF0tOkrD5yFpzpsHhqTz/CLPdSW7Pcvh
	 zr3FzUhUkdSK/5JJMV9C9JCFt1KXq8w4fvfH/45e573cXU85/1qyGsj+WmnXTCT4+P
	 isfb5+CgCDIfzz4QjIiqJ0LhlOG2Zt81G/gKpxDUQpBhwN7LcYrqYQzL+yRRNrJSae
	 TQQJN0eFc2Tb1zSt9BDAYirMZ+F5eE4FqFz4e/MFnO1RmAJTkbj8Cr1fkrqr81b2Nx
	 VuD9rK3fbObXQ==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 0FD066062C;
	Mon,  7 Dec 2026 12:00:14 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 maciej.lawniczak@intel.com
In-Reply-To: <cover.1795114204.git.dawid.glazik@linux.intel.com>
References: <cover.1795114204.git.dawid.glazik@linux.intel.com>
Subject: Re: [PATCH v6 0/3] ARM: dts: aspeed: Add Intel AVCRP and JNCRP BMC
 platforms
Message-Id: <179661601496.3080525.3700341792338017875.b4-ty@b4>
Date: Mon, 07 Dec 2026 14:30:14 +1030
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

On Thu, 19 Nov 2026 20:19:37 +0100, Dawid Glazik wrote:
> This series adds initial upstream support for the Intel AVCRP and JNCRP
> BMC platforms. Both are x86 server platforms with Intel host processors,
> managed by an ASPEED AST2600 BMC.
> 
> The first patch adds the board compatibles to the ASPEED binding. The
> remaining two patches add the board DTS files and register them in the
> ASPEED DTB build list.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

