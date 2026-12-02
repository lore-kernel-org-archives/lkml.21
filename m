Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216732;
	b=CVBJNH6owcuUzNRFLDpGBWXmkGQojJL9khT2VFT4ZZZMGZ3E9dOX2A5bGobHXO6ybZWT
	 5xpfQaJvcDO6G7lZaEsABw7Ryvcdrf1/eV4IPlCoKAs/OrFOg8/5BT6iZFRHKUKP9xY3K
	 HRY8nTbetQ1Z6/sxcPSMj1+azaDPLCUu3BCXh/pleKLpkydwxLjzri9DQUcQ/sCgfYmwq
	 787c2Dyuf3XpopNF1J4XBbAULDr3vqmgCIXiNJhTufAQ8nnnJOBpT3yjmRKLYlwhNZaFt
	 YCH5ki14vNRTuSdcJaTRy15d9DWBkFVohjPtkh788W6go0IgW9bON9Q84oPzGxIC3bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216732;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=qiaOZhg91A6HT/vzLMDgVwe5uOitCnEamxqkAcdjqw0=;
	b=VEXDto0AILkwNNXXXBAqOCVsnkTHrbS/QaeJTQ0yaOwBzjS0NIGu7rQf4mFOG7mxUcyw
	 6icjTjS757PuPEfSwDB7uPbn+3S9QB71qILI4yaxyTZHdeM5P/Sdn6az2pnT7638i2q0W
	 ffZa3nfGcz6xInw4NUVzfIJ7hBaePegvUf/YlUB0jVXPNmnA6YfguRHYvRMcwa1MUT2B4
	 7vgcopObK4q7rywArMkpv2CovJy61d3gXQXhb/C8LE5wICqAKBXrHS7AG8RtUwUE7DjrP
	 KrMTuR1s2FcbfIfQ/5/v2sj4PxnR1aAmjm7XLjYoHEZMGlcGtdXfZFLnhSxQ2QrjWvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="vKB6/nFV";
	arc=none smtp.remote-ip=91.218.175.121
Received: from mta0.migadu.com (out-121.mta0.migadu.com [91.218.175.121])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DAE606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92DAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vKB6/nFV
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qiaOZhg91A6HT/vzLMDgVwe5uOitCnEamxqkAcdjqw0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796216729; v=1; x=1796821529;
 b=vKB6/nFVTOcxv3h1tzVuxvDGWl7d6tXix9LmudRLbSTsechviNkW1BUYHxC3aK8TEpimAUGT
 x+MkssLvKOP4ZFmPN/tw84VtkXAQwVCuNVRb1mBJTk1IZgsJ7/c47SxayN6ZcrLOkArJORQfiQP
 Q0xQO+o1XTsqH/6z1S5TNy6A=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ddcc3658f36aceda;
	Wed, 02 Dec 2026 13:05:29 +0000
X-Mizu-Trace-ID: ddcc3658f36aceda
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso6020e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:05:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHjCkWkutLEeJoAwK/szv7JLMnPZG1qwiuu345D/BEIURNLfBugblxs8+3P89AINzqH9lNUd12yIg7zjSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z823IcMYd3xVPXgH7LtGsBgkj4zkYW81FQ/b4tCmTc1+XYSkN3R
	1+bnheFpHCnQ2YsRtbiil1F+JzQLUC+6D1ck/rNw3FilMMYC0xub4YQisVNBsL+t+mvkzEPzHcY
	DBKy7IT8nH6jx0hBfoa2uoAf51omXxWy4ALqkACcT
X-Received: by 2002:a05:6512:3042:b0:5bf:f84f:1d74 with SMTP id
 2adb3069b0e04-5c36e1e88e8mr140739e87.13.1796216724227; Wed, 02 Dec 2026
 05:05:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-8-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-8-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 13:04:48 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxU-CPO1x3tyFp__rTMnecw0rkiLHV0NhrXXJWEhmX-1w@mail.gmail.com>
X-Gm-Features: Aa3M54qtHA76sk_sfDEnHXznZYxwlX4IPiCk_BE8pOXGfcYWz17ZU0UffAIGVx0
Message-ID: <CA+EHjTxU-CPO1x3tyFp__rTMnecw0rkiLHV0NhrXXJWEhmX-1w@mail.gmail.com>
Subject: Re: [PATCH v4 08/13] irqchip/gic-v5: Invalidate ITS device cache
 before freeing ITT
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 at 14:40, Sascha Bischoff <sascha.bischoff@arm.com> wrote:
>
> A cached device table entry can still reference the ITT after its
> memory is freed via kfree(), even if the DTE has been marked as
> invalid. Once the memory has been released, it could be reallocated,
> and it would be unfortunate for the hardware to interpret this as a
> valid ITT.
>
> Invalidate the device cache and wait for completion before freeing the
> ITT during device teardown.
>
> Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Cc: stable@vger.kernel.org

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
