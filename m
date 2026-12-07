Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629379;
	b=H7lyJCYYFEn1sDCEUWYiCVJKYxxJ2Q5lT4G8hIP35GQv886NykhKaLpAHCSv/TG0VpmT
	 Jxe36EAfZphe/MA/P4eCPjfStbv1eJAvOD8MHWCxgia9Jt/9ENhnK110TXnouTQgCwX21
	 L0KsLgIT1fwl39H8LJvRV8JG1Ogh6tN9ujs2PanEOASnzINYjsBo2WWFVJHo+YkQwRyVS
	 xAOMeA31+Avn+yRPlMUTs3FwQSmOA3KjKtmbqmCXkI7lGE6RefyPiIhKYVuC9l1lvf0D+
	 1ycHXQx8YxjmewgU1z06ZSTzm3QQ9bS2nW+eSqMFDVYrBsp1nFImvclDxnTEoZNVCUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629379;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4RgubPax3LUbI+Z9Y8hMIRhNQ88alES1p/q830Zy4FI=;
	b=OvGL5b5qEqW6nPTrBPvJDzL5LWG10B7e1qKalrJrjDVaEDxoUKN26HicnwDaScscXcBi
	 GLfZWHU2sY5n6Tj1afdniWul+XUHgWD2hNqhzUb/eeRsvZaDLSEGeTbHGmR9aFZQ+Fxk3
	 Vu6rkab1H8tRO8fNdFLy+SJ7y9CDqv3OEZ4ACvkTC3MXKYnrJ7IdTQhBV8bgBSy+kuNpY
	 F0yqSJjQRS8UXEXGEXeTqvQILu5idcbztgq5X0UxX3OraE2gul1uqwIo0/X92jbOp/1m3
	 Ab2tZmrCb/Ka5eRxjp2EQnS37M1wMEtheOotIyRzKV9YblFJ/9Rf9Ro/zUHwKnm+Fmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkMtuVaV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1EE1606A321;
	Mon,  7 Dec 2026 07:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkMtuVaV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D39101F00936;
	Mon,  7 Dec 2026 07:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629379;
	bh=4RgubPax3LUbI+Z9Y8hMIRhNQ88alES1p/q830Zy4FI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LkMtuVaVHa8ofnaLpEKL9sqoZA0NjBQ6plGMCDlvA4D6xtkKaH/wCkM39iFHwRBHk
	 SKOU+dfko6IYp3S+PEqQN3+ChtMq+/nn7Y50olzNnyA7oskcFHVrxjyuSOyZdcyBST
	 +LREMD7wcF9e9avJbvW1IhulJBd4KNI/yDwK7RmSzEVYQsTv+82elGOK0eQQDYImnW
	 +3TYnxYZUEDb3Fr0PP88ZAiSdWWAzyGBTNGZM+3O8S+hZJxn4PCFOwRdauWS9D/E0x
	 ec5d/qeUi1LU9epv+GosMUHSFgvfQk2jD45WjxHWK6uUEYZIjG3+x71MBwHf8vHcE3
	 /oiMgCZMZzaBg==
Date: Mon, 7 Dec 2026 07:42:56 +0000
From: Yixun Lan <dlan@kernel.org>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Anup Patel <anup@brainfault.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] riscv: dts: spacemit: k3: Disable the ACLINT SSWI
 node
Message-ID: <20261207074256-GKA170650@kernel.org>
References: <20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com>
 <DNCX31CXPHLC.37WA7PGMYW1Q4@pigmoral.tech>
 <dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com>
 <20261207072305-GKD107080@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207072305-GKD107080@kernel.org>

On 07:23 Mon 07 Dec     , Yixun Lan wrote:
> hi Guodong,
> 
..
> > >> +			status = "disabled";
> I'd suggest to set as "reserved" status which mean it should not be enabled,
> and can you add a brief comment for it? To let people know why we are doing 
> like this
> 
> This approach could also apply to aclint_mswi and aclint_mtimer, which are
> not used.
> 
Correct myself, aclint_mtimer is still used by opensbi, so keep it.

-- 
Yixun Lan (dlan)
