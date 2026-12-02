Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221156;
	b=xDGii3o1stGyXd2ZKSqgt/sxA/eXMDKL7orSaYIy0qFCm70ZlRBto1qqw+N+0Cyr2IqA
	 TCMtH7tAG+LdPT7YwktcHVjjjaLV0/BjJinKsWMAI+lLPVWNamzmJtwetSPrDv9YOLl+R
	 HgtSOMDVSSOfjIfS7Iv5BPqGMKqu+MoNY4smBlmLe78thHjahF7yWrprCp0PZbdM95K+T
	 MpPAzpH2QmRCniluWoBpQ7zgcGCLQChz/8vCFwID9fPhoo4T0Zlntizc4JwYuX7+UElEa
	 /d/71KI1/r9h1BXRq8m6Efi2XT0139tCCmC/srzcSX4ocmXQacwFybzQ/FfmwBiVrhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221156;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=3KnJk3cEI2S/c9guvsVXdPaDfJIHbOtrwjK5wfwXSGs=;
	b=RTgAFZsFAC/W0JWlRz2eg/dU3bdRffgR7ODJQis3LByKWKvhGosjK4t4S/DyKArjlNbR
	 TqwpYpIaifywzYQG7u7pTrVLvaCqL/4ltTkgdHT8AIaKY3VZpgGw5Z40o9BIwa386tQOD
	 0gHQbC9SH0hO+VNx5CWl/ht3Gw3Gu/ShwEqVHcIilSQEhgSpAGObmlQCGs4tNBYDtHxLb
	 YRUA8zy+aN3BQfgqLvVT53YSrlE0Xu3P893yODVRu80+8sIQbehpzc4hnx8IzgYib8By/
	 URr0HP8rUo14mFMiIcHH6j+6BtnS6ajW/PkrzHwqYqQaWYUeA1COzjuz4ERiIzTJ8Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzaiKxCU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049E6606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzaiKxCU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03A421F000C1;
	Wed,  2 Dec 2026 14:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221155;
	bh=3KnJk3cEI2S/c9guvsVXdPaDfJIHbOtrwjK5wfwXSGs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FzaiKxCU6Tnxn74ZKFU3eJmpS82sGn95aeOLrui5CqPItkZ0mX0d3r6nsU0xHYC6C
	 bLXccEuGXquyIoYi6QQ6q8DGlU5xEQeCLG6vwx9vof3Sa3sBUBQ6HNywirJioewO3i
	 6W7rScLYzfbp28Enns4gldHGD2x+a+LKe89vbr0uk/z9V1qi84wI14nd7uiqoGprPj
	 4DjzIFOiewP2Ttx6n0qUtmpmFaafE99rb8KXdN4HgEBW4NShrFzRIOaFEfL1FQ1YuO
	 BqaRgUJccavIVuMTIOF6QL/RydLPLZgc+LntAhH3lhJWg3YvqUgkakSecmoGv+1Des
	 CkhX78A3HM4mQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261125234820.94635-1-iasnezhkov@gmail.com>
References: <20261125234820.94635-1-iasnezhkov@gmail.com>
Subject: Re: (subset) [PATCH] mfd: mt6358: fix MT6358_AUD_TOP and
 MT6358_MISC_TOP interrupt status bit shifts
Message-Id: <179622115226.66568.18272975177999238744.b4-ty@b4>
Date: Wed, 02 Dec 2026 14:19:12 +0000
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
X-Mailer: b4 0.17-dev-80538

On Wed, 25 Nov 2026 23:48:20 +0000, Ilia Snezhkov wrote:
> In enum mt6358_irq_top_status_shift, MT6358_AUD_TOP immediately follows
> MT6358_HK_TOP (5), assigning it bit 6 and MT6358_MISC_TOP bit 7.
> 
> On MT6358 and MT6366 hardware, TOP_INT_STATUS0 leaves bit 6 reserved
> (corresponding to XPP_TOP on MT6357); AUD_TOP is bit 7 and MISC_TOP is
> bit 8, matching MT6359_AUD_TOP = 7 in include/linux/mfd/mt6359/core.h,
> MT6357_AUD_TOP (7) in include/linux/mfd/mt6357/core.h, and MediaTek's
> downstream MT6358/MT6366 MFD headers.
> 
> [...]

Applied, thanks!

[1/1] mfd: mt6358: fix MT6358_AUD_TOP and MT6358_MISC_TOP interrupt status bit shifts
      https://git.kernel.org/lee/mfd/c/c46eed35cbf5

--
Lee Jones [李琼斯]

