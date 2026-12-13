Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192981;
	b=AOu+uzRtpUnxCECxtnAVhv4D7ormZoepIdZCwA6rWSuNGkmDAxBiB/WjLMkZVt5aKvVq
	 MFX9rfYLt4aBquBmwbosnM92DVAU0mswsQhFnY+MLAhQa/Im5u0Ttd/4EQSrtn+QXV/6f
	 DuDliaz4G64ADK+dIEqldP4DBI1O4yJXhR+VGb9f2k5mDFPPJkR/LT7+8JG56/uyjb+JZ
	 +O5LW4BsQkggi+xELUGQM0AVuuZ4YXhen1oUoyL475ZE4D1yYWgVHwOo4oQpzmERW2fTP
	 MRntsMosUH3C2cEDeUU5XZLzhq3/WXVGH0D3ogaaYacng0kRo2iua07qWEiOHUEMR0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JPt8UpLauNLHk37iq99hoxOoIVMa9sRtfIz/sS9OBOA=;
	b=2mll1/8TYPgWpz31mLLap4awPwGAkFGl9UhKaEdBeFdWnIK7zW+LYGbSMGxT4fVrEdNS
	 nlKtFS6bQgC1lzPznPf4hJ7YS+r8fkziYMRbt+Y0FvyOOdkzdyOAIBkA9rd+oQ+8x4sKN
	 JJDrIjUkw41UmUf6/mcEJ8oKWGON7osQPRNB/APzVzy8WmAjzpnDfrxsx1MJBmwpM9Etk
	 O9yh0oGYkDwY+8Y7X+l+x6MY3lxw0tkaWHaGwdsqFkwBktHu3Mf8Bp5iGDg61ruQWsYs3
	 tCeuN8K2rwgeUxtDZVNBGchYdCTxfuw6QIM8GlKHDbA8q6+67Ow7T3Va7xvzvDmwovg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGIQEK9c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C477606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGIQEK9c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC7851F01562;
	Sun, 13 Dec 2026 20:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192981;
	bh=JPt8UpLauNLHk37iq99hoxOoIVMa9sRtfIz/sS9OBOA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IGIQEK9cuaXiwUah2USfgEYlypWyjGxfcqOggxXNUg3+4dHGATsPOqG3yrlPSgSVC
	 wTp9LvhqeG/Ayt0e66NC3iSQAlbupGwTTUbrCfZtDtbXuUnFRc6koqtbHpBAAgY/cu
	 L8Ah+nyq6v1icJzDucJWNVjREnkD6Fv+J8xdEml4PcFXmEZInZpzTarfg2KE1eb/5E
	 Xqs0qzUpwCnDUnJSaTldWev5BxINKJWozr870XRQgLZ/RkXXg0dC1k8ybhedejGVcq
	 Vcvj5JEQBDSFMgRo/q6bp+Ys59uTphA+o+2wtk5iGccCUosU3cC/fIAdVkCTPL2kjt
	 k5PoDzOM3L2EQ==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/10] arm64: sysreg: More input checks in the sysreg generator
Date: Sun, 13 Dec 2026 20:15:32 +0000
Message-ID: <179717376914.1227120.16369356227326222715.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127074426.50739-1-fuad.tabba@linux.dev>
References: <20261127074426.50739-1-fuad.tabba@linux.dev>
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

On Fri, 27 Nov 2026 07:44:16 +0000, Fuad Tabba wrote:
> Changes since v1 [1]:
>   - Split the TRFCR_ELx.TS change into its own patch. (Steffen)
>   - Reworded the leading-zero error message. (Steffen)
>   - Collected tags from Steffen and Mark Brown. (thanks!)
> 
> After finding yet another bug in the sysreg file, I think it's time to
> stop filling potholes and have the generator reject them instead.
> 
> [...]

Applied to arm64 (for-next/sysregs), thanks!

[01/10] arm64: sysreg: Map MPAM1_EL12 to MPAM1_EL1
        https://git.kernel.org/arm64/c/b9d1a90058c3
[02/10] arm64: sysreg: Remove the dead range check from parse_bitdef()
        https://git.kernel.org/arm64/c/90aaea0ef0f5
[03/10] arm64: sysreg: Reject a Sysreg and a SysregFields with the same name
        https://git.kernel.org/arm64/c/9fdfea7c3c1d
[04/10] arm64: sysreg: Don't run the end-of-file checks after an error
        https://git.kernel.org/arm64/c/315e94512d65
[05/10] arm64: sysreg: Reject a Fields or Mapping line with an undefined target
        https://git.kernel.org/arm64/c/fdf0725f8cc4
[06/10] arm64: sysreg: Drop the leading zeros from the TRFCR_ELx.TS values
        https://git.kernel.org/arm64/c/fec77beed8e7
[07/10] arm64: sysreg: Reject an enum value not written at its field's width
        https://git.kernel.org/arm64/c/905c2ebe7fc8
[08/10] arm64: sysreg: Reject a macro name defined twice
        https://git.kernel.org/arm64/c/34d0b0812280
[09/10] arm64: sysreg: Reject an out-of-range register encoding
        https://git.kernel.org/arm64/c/2d111e6cf995
[10/10] arm64: sysreg: Reject a bit position written with a leading zero
        https://git.kernel.org/arm64/c/e7d1f8c9ea5f

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
