Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796755297;
	b=ghrUDZyeBtt5DORHYdTBIeJysDSkX0FnWdGw7c9sce2pDQb7NGNPyQOSaG0p8Tdq/k/d
	 1wfFUvNdzvQxq3FUvMXsetZxjUSz2/FzlBzLujy5cxXeFrKkzvo7f+fCzSIk58WTKyqQw
	 uG/efXhSO+83n2oyVLEWOfXzf046gVx575P5PkPfha30FyOssYK67y2TSrskJlvRuq2bJ
	 BsUgI7+9smMsd8HZBE1QFiwBpG2HM8LD/5QMBXq6hz6Z3VDs9XZGssJCs3Q9nbv8gXyis
	 lYWHj+68amkJ9nirLTILRe5rQBXz1v13TV2OAGgJuyi9t+KjSRCKyB6FXY/G2/R+BYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755297;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=nvS59nhjKYU/m08JYAJjA3ywaHJK/BZ47moQ4YvdFhM=;
	b=cm2nS/MVvqDyN2CFnUXDkt/glyjSzgWPwnG3X7j55VovQWolYrJuS1A3PO8IJDoAhnuV
	 mT6SKm3E1chCiIMpQMYR8UUq/yVrLWXv6CPkffZ5EsXWyOmPGviYkP5uB2bSsESnfCQM8
	 bo4g5Iw9ySBzRpKE0ZGfTjSMFvmp1a33DZvrP08ASKrV54BpFuFEXUw2TyPxPWpCUAE3W
	 6jPyBpzC4Zss5GBzB5Ep7wCQ5qGu+6Ri4MjPSApysT1YpxMkFlZMirK6h3Mx5kfOS4wYt
	 lNhng3QwVLodLWafC6jscECj16+EkwtDT58z3J26TtK4I51IGz2Bf7UWYObbcK/ZsaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=rfj4Sg0B;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=UOWt5dWE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.1
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC7D606A31D;
	Tue,  8 Dec 2026 18:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=rfj4Sg0B;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=UOWt5dWE
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1796755296;
	 b=nOLLxMSrEILH4ra6EzfokncuH7/ojH81JS9hx9QA5Fzw8hlsIBUXVwdwhI4Medg44vJCJtrS5y
	  iQ98Qtmn3l/K4xbrrhjnoZAsFwciho2QA27nrCd9jhw6DatzCl48jz86JQoGyp74oImg/uiJoT
	  ko3aeivDt85eIF5t3LEW4EcrFhC62MhNpt+ctEl/h1+zMJYyro1fGmR9yVdHTZnIjm1uWyr9d/
	  SAqEqy43vywYMVPs+uL/MglE/Z9+KZrjAFufO/Vf/Gmy/sRWtwkSjXGS09QdrwU7kDimAlZeX2
	  p1rMuAA3GTBhVcn6cCgATn7JVLG4ZxpruHNEpsWyhWcdkA==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1796755296;
	bh=U0lU+UQhIKtDq/hVFdLMkOoak/Vv2VfqMNP7vtgtT/4=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=RbZWNc2O/szt1kHednQlF8YE3oluBMbIClZLq2d14ZJn92FGIdb/W47+jf9G6jP9ZmDuD3gvtl
	  MBH/0MZnJZD2MOts7DqwY9Kcao9XmuuU0UGThJxPhr7PIPUnziSdsdvCuzqsoI/ssB4SUXUwjS
	  Om4nMiGEa0Tmw2a5sJ4hI/3tPFqwFB4VNt4gE34D9Alx3G6xQ89BMb10Hn9Rnb1KZHJot2Mo+f
	  bISHSwAVxuf4u77jZmKcS3MB5aOmg9ai7Jdj32mywj4eoi90N4wZ6vFJzhAhUd/tPBJ9mFiC8P
	  sB7fPj0xCZP1qf8V+nPLgxeoBpB0K4XY3A1F4RApTKXoOA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=nvS59nhjKYU/m08JYAJjA3ywaHJK/BZ47moQ4YvdFhM=; b=rfj4Sg0BqTWqudxWAT6/jJWrBa
	hNVd3TkZjNVP4P9MWKV16YO4Pny/NjEp2hcEWkMflK3OekFCCYWQAvFq2IbWHkmwzr2/Fae7/f6pv
	nGTNml7c1YPCgu/Nwk7pYzUqWIMDEoby5zDuQAbcBnE6AQvEhDzWpBDRcl4EyyZOcuAM=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xb080-000000044x1-39jk;
	Tue, 08 Dec 2026 18:41:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=nvS59nhjKYU/m08JYAJjA3ywaHJK/BZ47moQ4YvdFhM=; b=UOWt5dWEwNFsu/hPtVvrSpaMTg
	VWJkfczMOCgw46b2K2ZJTHV363cpSFQctgiVINctN4gql10/LxqLfa9nd/tyYLTOhvgHcBme/W8A8
	/J+xm1b7CqQJbDLtXjiSQVVdWhOJmD6QTqdfh9OlemNyjHS1Ehc6vhXA2TLCvcp1TWGI=;
Received: from [79.28.115.6] (port=60005 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xb07r-000000003zs-1a6s;
	Tue, 08 Dec 2026 18:41:19 +0000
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
Subject: Re: [PATCH v3 1/3] arm64: dts: freescale: imx93-11x11-frdm-common:
 Enable I2C level shifter
From: Francesco Valla <francesco@valla.it>
To: Freimut Diener <f.diener@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Francesco Valla <francesco@valla.it>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Marco Felsch <m.felsch@pengutronix.de>
In-Reply-To: <20261208-imx93-frdm-fixes-v3-1-5e42fe477166@pengutronix.de>
References: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
 <20261208-imx93-frdm-fixes-v3-1-5e42fe477166@pengutronix.de>
Date: Tue, 08 Dec 2026 19:41:04 +0100
Message-Id: <179675526494.223001.11882690463236409236.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=465; i=francesco@valla.it;
 h=from:subject:message-id; bh=U0lU+UQhIKtDq/hVFdLMkOoak/Vv2VfqMNP7vtgtT/4=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkS/r7yyg53NypJaTlvEvC+fO7z7+NnX+tZKCitzslfq
 /9EiWlLRykLgxgXg6yYIkvIuhv39sw1/5a2gfERzBxWJpAhDFycAjCRW0EM/4vijdf5HHFY4+Az
 OYxj9kwV+Vf7TBffVVt3OjNdYlGLzlRGhkMG15clNjOH3FxyKl4/NiAn+c2Sq59+qaw17srdd1K
 AkQMA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 8fba7ff71181837b01e310951fed8bbb
X-AntiAbuse: ID - 8fba7ff71181837b01e310951fed8bbb
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xb080-000000044x1-39jk-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

> Without the PMIC's I2C level translator enabled, probing the GPIO
> expander fails with input/output error:
> 
>        pca953x 0-0020: failed writing register: -5
>        pca953x 0-0020: probe with driver pca953x failed with error -5
>

I assume you are booting using Barebox? I did not see this with U-Boot,
but there the board setup code manually enables the level shifter.

Your fix is indeed correct.

-- 
Francesco Valla <francesco@valla.it>
