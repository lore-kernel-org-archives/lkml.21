Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168199;
	b=P92A9vh43dOLXY2rq7m6oBqWG5sSpLs19ayqPl7kq9XGjRRXzdqfXQ9N9Dp7yHrCy/i0
	 L6okGuBqBjxghFXm3sF757O8TkrczWRgqB2dZLgT1bRiNZmeZ3aiB9mBz195Za+T0mDZx
	 JNFCSa2wcg6RrN2OU9K85Pf2zw19mHiB5gnxpSsWBK07dJ6iRFrDQi1nWd8Rq6bVjZ/WV
	 0/q+xI51r8Aez7wsPZ/5Puq7e3fTftbFGeVhnd3qLhXCByBs0Um0RQfsp4JXAYtm7C/of
	 Hf9nqe2bPQU/AE8QZBCOWcBm0/OGRXM//0dr1B/gMjBlFOmCb/whKe9QntYSKaZHVTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168199;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eSay4ANMDGeUGCkumyfI4UA5XBmlG2ljNYSPWRmVqEQ=;
	b=RoTEevLDUvueIEUHac4XvznYmQYgH66fCLnhmlxa8qugIcNYlA+nmtPykEbVbfJI/3C8
	 GmFDnMCoWfkIaXvapmP1znZqcZX0ulNCWGWm3e1SrU7SD/0KlZ5yB+D21zOiLyrKO/WNO
	 fRudTKvbOGLacNTDZzoTZwTJtyOmZjt0K4HcxnJivZ3HORxrl3sASyoYRAIvgelus9Ojs
	 5GPrvt1QZBG0jc2HfNXT1LWpdv0Jh+sWImetP38rbVE/1ptOly7ZA1S0c5h6gXFOCfr98
	 PX0oRjebNu+fIFT7uzxgzzoBl25OIInffde//RdTGuF9+R/Jj6kleK9TGCr8t1SlfTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1hK01Gy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3940606A334
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1hK01Gy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D72DB1F0156D;
	Sun, 13 Dec 2026 13:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168199;
	bh=eSay4ANMDGeUGCkumyfI4UA5XBmlG2ljNYSPWRmVqEQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d1hK01GyrJz1F4PqWI5AjPuflpw77TguM31V7lPgm0gv1w0eZK3ISXQgVPEs2sMAo
	 BZ2FJs8m3qJ0cY+jId4ZQ0AJYyi5kkPhGUFg7PlifyS2iCdX0YDLRo2Z1x7mtUtU99
	 AAZOf4uHWUh7Do8Dib1nRz0jQ+IMygmFDW/18pQm3TdLsZR3Md6DcIgcad8UA5dDhU
	 rXmOWTlcyTDgTAX0guQcBwoXPCp/PS3gk2z+14VYYT/YkroWD2b7kPbB4yEIdAurcB
	 fNvVPBMHiUBXp8BjZ9AqZmRqQ6vOdDMQquHCP9EicKzFx9PVqsfqjgBJ76y/VW/EpC
	 n/uURHwNj/IMQ==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: cpufeature: Check the override in __read_sysreg_by_encoding()
Date: Sun, 13 Dec 2026 13:22:38 +0000
Message-ID: <179711302040.3158133.2611114150305988429.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261113095701.2042858-1-fuad.tabba@linux.dev>
References: <20261113095701.2042858-1-fuad.tabba@linux.dev>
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
Content-Transfer-Encoding: 8bit

On Fri, 13 Nov 2026 09:57:01 +0000, Fuad Tabba wrote:
> __read_sysreg_by_encoding() backs the capability checks a secondary
> runs before its cpuinfo is stored, and folds an ID register override
> into the value it reads without checking it against that CPU. A
> secondary whose field is below an override the boot CPU accepted
> passes verification and comes online without the feature.
> 
> Apply the override through arm64_ftr_reg_override(), as the cpuinfo
> store does, so that it only applies where it is safe against that CPU's
> value.
> 
> [...]

Applied to arm64 (for-next/cpufeature), thanks!

[1/1] arm64: cpufeature: Check the override in __read_sysreg_by_encoding()
      https://git.kernel.org/arm64/c/7680d04ff484

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
