Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193014;
	b=Yth8JKXqD4+1dQbuA32hgaJNipoEtTcEIrYBYa18m7X1dFIUzmx6lAjH27dFa78qAs9X
	 YLprXqwxmVb2EtrbXAU7YcYwjAS/FVrn7cEiIkjygm24sL4ECcap4vrUbAA2udm0uNPv3
	 D8fZd7ozc/01pdFrX8ts4XpXnMbIUtlnxFe670aABh7CFbSOVuBzWIeSpp7U58lJr/h27
	 NcSa82Lm7V7BNvWR8L762GBcF2Zy9iKIDkIfnsG6WNnNgEt3LvZMxwoIoa0eMwgo+gdYr
	 l5m+6hxFUBYyjv0T6/cFQiNrhugilfURg+shk6oMl2fpXVxRVbURQEAUghfhrgD8cbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193014;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EbW2BGnnPHDFw5RHryi8dSolUt4032hRzsKfqgvtwCI=;
	b=skrdjTWDGp9pm3shbWwDG25W7IedikMieUn3nbocdILsvl7BU/0/yp0dGzYIuBQr9pSm
	 LjZbTeoZniBwVorrmeeP532rv2Pnt0VJI/Ov9sLwPJwqfV6cl34xkzW7r3cJBOabglL9E
	 docBgR31UEVEXldRmS4o5wBi/AitRR34w8ZnQ5SwXVmbQUZ2Y4CctHrjuAGa0mzvH6155
	 yDXOB91Zn5DZL11UDYp66V3SJSiA13wWoyfnMzTF9YPgwhyIxmrYBfpgMKQgzX0QRFilI
	 yph9SiWjlToWs5ZTnUQVS2ycKKcGSazTWaN1MyUJJ7J3YJQMtPxqBBW+3A43WFwWeJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOJ+Lxj8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E31E3606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOJ+Lxj8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD9811F00936;
	Sun, 13 Dec 2026 20:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193013;
	bh=EbW2BGnnPHDFw5RHryi8dSolUt4032hRzsKfqgvtwCI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OOJ+Lxj8nk7r7YDjYPG4U1nk+ETC/1fmXkt5ORl4C8df4sgyXgGa/BSn2iec9YoOg
	 tZzK9hEOAibJAMnlZZ9ZTp90Vw4ZQl0823lVP2V0P8QRFBGMAfGC0UIh2hdigu6tP0
	 5tDPhpZgSyHeM4EfNZMkvCfAcz/DVNdvCJqyidWTuKHnuPxiqsY/DqOun9rcJYhv2q
	 g/f/hZS+FQ9LgyI7qgbL23FxOvKZ0RwLXcQsqbWGxJVyEWhYUHg5eTiayCLOBi7R8W
	 gEf7OWmjoppNvOboo77GgauF3lt+ZeMzq2iz7np3J66dXouzSmeb17jEQKzmZV/gnZ
	 bPWU84R5ruq0A==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Nirjhar Roy <nirjhar.roy@oss.qualcomm.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Gavin Shan <gshan@redhat.com>,
	Linu Cherian <linu.cherian@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	ganapatrao.kulkarni@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	trilok.soni@oss.qualcomm.com,
	ashok.raj@oss.qualcomm.com
Subject: Re: [PATCH 0/2] arm64: Add Qualcomm Oryon-104 to BBML3 allowlist
Date: Sun, 13 Dec 2026 20:15:44 +0000
Message-ID: <179717882111.1323724.13345929717068403775.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
References: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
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

On Wed, 09 Dec 2026 15:30:52 +0530, Nirjhar Roy wrote:
> Qualcomm Oryon-104 implements BBML3 feature. However, Oryon-104 does not
> advertise this support through ID_AA64MMFR2_EL1.
> 
> This series adds the necessary MIDR definitions for Oryon-104 and adds it
> to the BBML3 allowlist used in the C1000 data center SoC.
> 
> Nirjhar Roy (2):
>   arm64: cputype: Add Qualcomm Oryon-104 definitions
>   arm64: cpufeature: add Qualcomm Oryon-104 to BBML3 allowlist
> 
> [...]

Applied to arm64 (for-next/cpufeature), thanks!

[1/2] arm64: cputype: Add Qualcomm Oryon-104 definitions
      https://git.kernel.org/arm64/c/6f3e066b9058
[2/2] arm64: cpufeature: add Qualcomm Oryon-104 to BBML3 allowlist
      https://git.kernel.org/arm64/c/55e408b64cb4

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
