Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251652;
	b=COst/wJqMWOmkPclleQe8ML5Uke/9I0r3BpX8roZA+CG24fpphH/fjrvoeDr+AHyD2Ja
	 Pq8VZvWAY54HKL9QDyn1R+st08YmUJm87OUyZ23KzJTXe52uzYohoZixkCfUe+O4OmICK
	 NOQwtX4f+V/CCvoips0tXWvJJrGRBGuVoeDHrsYgLy2vYAOOg9ZR3IofTPSWPvvtn12q0
	 4tPqXBlDGVGVZnQnFsJN0meSULF+nmF9Vp06bHAGn8EvYm7Gqcoux2hoMINnxPKaGzJ8M
	 6m+TXINulbgJNs9BdZYNVcYbC01mP3BX8dyoF1eRo0HW3e30/DhDPQzyVe4gvHtwevw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ki2U3x5UowFA24WYZtTktHfxSparZS1ntx32EaYwyeE=;
	b=upNKBye45YASrUWkvQwCnx2LXSoEBcJ52waQhlkD8lPKf8jiQqmFvMomAlp5sIXuMrbU
	 AhJyMICZVMpWhJfUGGkzzrcBH0/eHYkIqH2y6JSevQP4iSTcNs8KN8n/2ihznNjJMX74P
	 dn6HEyFkgIgzyz8mGunQzm0cShI7kApT2q4EcFE/wb4CtlVZE1ifVH9M288x8azeGVuXS
	 KpBus6QbhVfEewlXwtSBFjh2KBzyM3ggU57KIwUMsEW4nVLJzeAz3nGfh/1K9Z6aoubaD
	 C5rA14jJ30rqVhbWbEfoI9OTV9qG8XRy55UUfrx939m1jEfUG9COHTFcG1aQco94hEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9aB50Xi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDEB606A339;
	Wed,  2 Dec 2026 22:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9aB50Xi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395931F0089C;
	Wed,  2 Dec 2026 22:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251652;
	bh=Ki2U3x5UowFA24WYZtTktHfxSparZS1ntx32EaYwyeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J9aB50XifmbEwdmEyiTUA09zoSp3UDPcbbDGtGrJlgaov4gnvzUtgeZZ1J3VN41XU
	 sI7bkCIdMQR5RizVyuRupMaLXR4Ak3mghpw3ZNORl+s/Jo9glTU2RJUJzhUcB/CZ4p
	 B1s65WGBaQxnsukFgeL5gmncJ2SsONSiHaqVcD1YdBy/nC13WyxAKZRbMisRoLESzh
	 V+JgYinmIwrDuLoyinS6xIu0xQesKHiwaN1SoHYX4TKjtOTYn5uTH66sL+aU5i5NJy
	 qHj+ZfrsEZZ0aNQZ2d/wzlrM7Mk3IZUW7NNZEU5cu13upBEKql/NH+Lm/Wfs4jhCEP
	 5u3+U7LcTYpNg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Andrew Halaney <ahalaney@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v4 0/2] arm64: dts: qcom: sa8255p: add ethernet nodes
Date: Wed,  2 Dec 2026 16:47:13 -0600
Message-ID: <179625164019.296460.12992932864930523335.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127-sa8255p-emac-dts-v4-0-f0c5a95cc6c0@oss.qualcomm.com>
References: <20261127-sa8255p-emac-dts-v4-0-f0c5a95cc6c0@oss.qualcomm.com>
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


On Fri, 27 Nov 2026 17:07:36 +0100, Bartosz Golaszewski wrote:
> This series adds the ethernet nodes for the gearvm variant of lemans and
> enables them on the ride development board.
> 
> The first patch is a fix to the iommu SID mask - it was wrong all along
> but only triggered a crash with recent firmware. This should be queued
> for v7.4 and backported to stable branches.
> 
> [...]

Applied, thanks!

[2/2] arm64: dts: qcom: lemans-sa8255p: add ethernet nodes
      commit: 88b58557a2661f7139b2f55351ef670ae68faa1c

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
