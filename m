Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127103;
	b=Mw/JyVXdaK36i07DKQZgCwG2PXXp+f8uZ+JCgvEvPd1CsaRO+av5Mh2GIW+NsB12eCx3
	 EfxLRI+Jagdm1yLVGYX/pIg/c1uIVKfvGey02gRYcEHKmmyBdjmeiV85L610zui8+k6GC
	 R34NcfzYeMmfXYDCUokHJHZpReq/vOtYoseMTHnaN4X1ivdUr/HZLThRd0SQi1xqTVCMW
	 dN6148T9wJgNHxhs1uLRHyBXPdQFCsD4FSdWduIAe5jcgerdlP2psqOrvp/5rR8kXNxzh
	 inwSy0+O1wjxbXqqURDOd1/ITBjP35rpeM/5ISQbUCHDrXwvGBIUf/E0j0L4j++fhPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127103;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wmuEfcwTrQQU/NES4QvOBKj2z6PMPx1Jy5uqfwMnfC0=;
	b=W3rGVFCFBGFmcCL0Xtxg+tPl3n7E0UFxaMdu1IfgFryMAXtzdTCS+alahU1srF7DDHZ5
	 MdlktbRWZEvAmKeXLZr2Ie3F06k2z1hKz1mSyU/KxGXmX3ZnxX3HjGNnrhrm71zv5rvOg
	 XL8zJjWANtwhHd0v0xM2HpGWyngf0Sl8Ib4wLSBx8GsGYxiGGctz99sBNCWOEv+5pShbQ
	 lCXxoUag4x1k+CA9mT/Mk5Matj2vAhup/RZ4uiroH7kH53N0Qd9XQrvlsyR80pEdjtBtt
	 iwKZzW4uBONo2IpJIFwCwIFLBQkv4DU62QNklToVBIWT/B+8Bkko0AjHUHIUyL4bI3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDX0P68N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446BF606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDX0P68N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 373371F00919;
	Tue,  1 Dec 2026 12:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127102;
	bh=wmuEfcwTrQQU/NES4QvOBKj2z6PMPx1Jy5uqfwMnfC0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jDX0P68NyT3oqi3Z5m00SFmkAGBRRrDOgAVm7qR27PrgGcyvIeGRAzOsH05zFXDMd
	 VNXjZiwjvBTYKYEbXYUsD14h9is1Ko5+Od9QQUxkWWgVnUJAkqTS8y5RuUg9SsSjBz
	 nyiwZH3yFlugtrFzkSCAQT3q10NFOGYJngxAZDptmxvhvt98rVILPOB53JLYgtSPYp
	 GzXA/cwYAVS1U0eYOZq7KrgtjcJa3UyKVrssCYnCcl0lrF45SOZIdUV+v5iJ6o3pXC
	 2Ld6KboZ0wJZr4UDbP3I9C1yPe8jDKUhtjLdGuec2hy3Rc2n8s/bUJYK36FwlA12wF
	 yQ6465/L5X9EA==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jiawen Liu <1298662399@qq.com>
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <tencent_96163941EEE8A6382901B2FEA2549AD41B0A@qq.com>
References: <tencent_96163941EEE8A6382901B2FEA2549AD41B0A@qq.com>
Subject: Re: [PATCH] regulator: fp9931: handle no-PM cleanup registration
 failure
Message-Id: <179606750280.2274389.10810669890670869235.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:38:22 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1144; i=broonie@kernel.org;
 h=from:subject:message-id; bh=lQkBbBHwB0GSyvsNel9sIwm9o0XjMy0PhwbQ5Mn4QIU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5dtas75NMPjT/sMPloPzsAvuZ00zvXJq1wbh1e8u2q
 P+l2rwFHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIwBxGhjvSKxW2dMyeoTZ9
 mu1vh4jCBf1uW5y+JkdsuZPSeE6lVonhf0TOhHVZ8264tsZuk8+POVPt9nWHc3qK4cTeH1HP7+/
 X4gEA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 17:45:03 +0400, Jiawen Liu wrote:
> regulator: fp9931: handle no-PM cleanup registration failure

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: fp9931: handle no-PM cleanup registration failure
      https://git.kernel.org/broonie/regulator/c/08d8724ea91b

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

