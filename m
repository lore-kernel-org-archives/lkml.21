Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507998;
	b=NNoL/Oj2FQ7EA8bWrj34IB7jQNg0i2lDyPUZj9DZKxHUmB7QO/ha671iKfASVhmDdbqA
	 kC+vEBe4syxhQyo/yqKxyxxhgTq9yiLWws8ohOlB9oNWcJ4ntDXNugX+A7GoArFqodJfc
	 3v3WDe2J+ou/EnhWRZlBsSaON5kGbzObYltN8l7MJwmC50lqcUDwQI+wZtitvelPDM58B
	 pABiBo8GaPL8l5yZtlznrGDeX8NhyZV8BPdFYAv7G8INLnuqPaDtqibzfasZl4egOr7Kl
	 /C+aaziEBQsVhumCYSXZI2TlsbvWmFXmqPiDnioCt48Goc4hFiqgzxEN7j7AF2cRF8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507998;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uCx/kUneJSQeUjQx+Yn64O5s+N3I6MjuOPDEf1z9t4g=;
	b=ocAHUHDSy8WxYPvgbt2f96VjfOLQPNM5DrwiUYi1OxiyHL/n9ivCEtS1CawIe0/5gsb8
	 66YmyWYSKqt4mIjHerZ+k6fw3W01cRu81qdBh3uDW3UaZQ6/UfcTOmSdFOmE9YWb13yX9
	 mo8jrKZBSyOcZEkbsz6zFfwb3mm28Mxv6aKI7LCLYY528jWjG5/HeCOgtFpveoOQrH3vv
	 79BeJJR2j8ATRMckjecYPlSe/gm257rrU+WyyZAu6PsG4Se0ObwGcF5+XXuJrAqTEXFsH
	 2HbaZWZOLMBArGBvFZN6IqZJa4461265oxbFLOEVV1/y1FPZQYQ7VT4SbD5jNuC74sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lorof88Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D808606A680
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 21:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lorof88Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F9DA1F0092B;
	Sat,  5 Dec 2026 21:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507998;
	bh=uCx/kUneJSQeUjQx+Yn64O5s+N3I6MjuOPDEf1z9t4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lorof88ZK7TmcPBBcH2ACu1uDlb02S+O5xg+LiN3EpfnspLhnAZ8+PJxTPHihh/EU
	 097ElM2Caxwus+5Smqvi11UAvyUY4l2tY+9eupDSUvu9qUxH6YBgLIp24Xr2PuVEhN
	 7fLy4pdpxtWAjaXsNUuXYkEuEl9PobHI/SKdMA+vHadNQVDk/0vyr5ksw0K/x4Mu6c
	 pIl8hc3WXSXdVmN+vZAcyOsUKDHjQvBTWlmxYVaC435OmEL6it0sc4SPQG/P0aHbjk
	 HUkcf76P2cWKmgLiAtUu9x7mkaWQjNe56xC2srxaNQ3UyXexnndI0e1A6eqLX4qfH+
	 2HRUp4Vl2tGsQ==
From: Danilo Krummrich <dakr@kernel.org>
To: Armin Wolf <W_Armin@gmx.de>
Cc: lyude@redhat.com,
	dakr@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI
Date: Sat,  5 Dec 2026 22:59:54 +0100
Message-ID: <20261205215954.23582-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107001330.403365-1-W_Armin@gmx.de>
References: <20261107001330.403365-1-W_Armin@gmx.de>
X-Patch-Reply: applied
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat,  7 Nov 2026 01:13:05 +0100, Armin Wolf wrote:
> [PATCH] drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/1] drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI
      commit: f3c74d724c1f

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
