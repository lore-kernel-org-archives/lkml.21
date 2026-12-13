Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158348;
	b=LEyCgYJavplPDiABs2YqOjpe1tif5t59OqyUXvGUGmaMNz99rtDQY037tMTOhOnkjKHa
	 5YCWf12JKuKaA4Qdm5JwzHiqKG94c66U1vcQJHEQE+jGzjaV+2syGFHmpShaGxf1NOBcw
	 zMFo6I6Cb5+q9uDUlMVrbOSVLf1hvoApsQJV16CUkQqchM3KyY3OiVlCmkZSoFXwMxoQT
	 GOGtGABpuroTTc/55u+pA4M4yMKmikalbiU4JSe5xsmznePJ9FMewB/oifZCIrG8eRhtf
	 pVeTLb+3uIaB4mLHiK2YWmXHmF7t5458iKtkHcZldtdxIe+gdF0sJEigmLJeFmsIt2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158348;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tUnuFLlDzoIagzM8PbkY/t4Ocq+b453J43QpoSSDsYo=;
	b=MBk9FDu2uh91PwUygy5zjHNC90I7A+HxbQdTuF2XCsgbHJ3MwYRTy6MkoKpqxSYaRPPI
	 Z1xndflbuyk1toxGGCkbax1Y+Czf+AGRyrt7empRT77QgH2liKuYReHky+jeNrZHkNdwm
	 v/F9kWBDX2fNadRPeDx4/jlsxSB5wIaV3rJTXI6feZfMvNtW06zEMwYFP4JW2aFRzyj8y
	 1QBWoc1Xd3pfMNUWZ8PArEG1kWDmsOIhl9BTt27NfZoFRy4aOwfTuasB/VSSgXwTVjhsf
	 9oqxszzjUR5G7MjOglfCtLILfrTKXD7IUmu5e7/JMUFUcN1u578T5uwMybxywBwjrmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJZ2kljD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534FE606A329;
	Sun, 13 Dec 2026 10:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJZ2kljD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 180991F01562;
	Sun, 13 Dec 2026 10:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158348;
	bh=tUnuFLlDzoIagzM8PbkY/t4Ocq+b453J43QpoSSDsYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gJZ2kljDplZwH4CjVAxijQ29cc1g/G7OAvmFYtahWBMtMZs71n0JGDeXzLwT6VZpz
	 oTO+i8oeZtcQiMpcjAxmnthkcNcwnPIqVbWuBpO/LQ9K7dRx+Qsh8LJRO4CbZqZKJi
	 aZCfwYRA9I1WIfHgG7LzRErzx6VihLV4c1NFMp2Pw41oo8bOeuVYByQFOQS6JH7NZT
	 YLeOTVC7Gov2Q1h0isdy4KlOm3I8csJUYyTqFt7HvVpb7SyCw2/avBxlcfqegeHXYT
	 8PDXSBcdp4I/ENhO6VOJBdrMDwxumbtf5jCCaaLanmiqL40QiIRIoZKj3vJnMnaadl
	 S2zalQl+DVR2g==
From: Mike Rapoport <rppt@kernel.org>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	liveupdate@lists.linux.dev,
	Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Subject: Re: [PATCH] MAINTAINERS: update mailing list for live update
Date: Sun, 13 Dec 2026 12:38:54 +0200
Message-ID: <179715832015.737179.8439643830619113342.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211042352.276765-1-tatashin@kernel.org>
References: <20261211042352.276765-1-tatashin@kernel.org>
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

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Thu, 10 Dec 2026 23:23:51 -0500, Pasha Tatashin wrote:
> Live Update has a new mailing list at liveupdate@lists.linux.dev.
> 
> Replace kexec@lists.infradead.org with liveupdate@lists.linux.dev in the
> MAINTAINERS entries for KEXEC HANDOVER (KHO), LIVE UPDATE, and PCI LIVE
> UPDATE.
> 
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/1] MAINTAINERS: update mailing list for live update
      commit: 8ad30ce520950c6fe544a38df7762a007ec5b5dc

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.

