Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042850;
	b=b3iDSRVg9N1K60MNPrrgtyg19JcXMc8Zd3G9sj/pVugqYraxN2kPZX14O3Usmvdz6B68
	 pZYxK2qCxQZiY1tVhSDUgqumqrP805uCj6D+zvSGsez0nAkeuvYypZtv7XtTZ/rvO7scz
	 b2iRtCzCgWqUJsFcM9JqTwdhiIFF2N78SyfEet7EDkQg2jVhssBhrD4JDSFS0oXlE8hLZ
	 sQvEJ4Ip/BcbVUM60hsOXwkHl3M2uomFxRkbzFsE8Cqy0d18v6BN9G1sYQ5cmhWOIi9o4
	 X/gTDG9mb67BPWjuLZF5V6OSXSm0bkP5eNSmkGQP5EdrWSxVbwkWEPup9XZFdWFGiDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042850;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=c4iAB3Co3vblHFzpyz7HM7aSWRyUKE9K6g8hcTtNetw=;
	b=cz0r1QiLqMk6Xp4jVALHqP2gjUdDwuyK/0jMyVPd2LE3kf8KvlA4DD+HyeDPMGXQsSFf
	 3whEHad3dHDNUvyhKzepErgWsCFRKz0XG34q8VPAPNFDYvLg5nA1YPb8OIRdCvANNlqUZ
	 PXE63YZ5e6fk370fm19OB0hKQ230VGDrZceJ7zQWbRaL8JSuK04j7OcfkGEqWF/pHd/FP
	 JmwMjRFe2FYxQpSLU3E2Fh+W/ifecnktFVGWvuLD5FO7LD7I/ZGszoK8hlwcLqYnUuNDi
	 7fUU0rhvwKS90UfuSAr6iTADQHbvmY4WPXFAltoY4SSb2oFiUrr6V2vwAoNBYi4Vi2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+aAhQ8d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571CC606A684
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+aAhQ8d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 631381F000DB;
	Wed, 23 Dec 2026 16:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042850;
	bh=c4iAB3Co3vblHFzpyz7HM7aSWRyUKE9K6g8hcTtNetw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B+aAhQ8dkKP/RCtdporMJFScRjkqW6/P/3yyvHS4k6KMgGTy3XQkKyBferPSPNnST
	 L4iL9IJpz8pYxgD5qtqbiZIpvk9yc0ntcZQWCyD3uxMMByWGfgquINpFzwezPJQFWC
	 0radcWJczpwRUUdSOMisK4QMs+sVXVOohcjm2ZXkAs72qv/J6C+jXwwebn3wrMzCIg
	 4pF05ZbxTJRo2mNIQhQdYKJiIOq3Z+CAFkWyYqL3IukcAZzRK+J4RX8TIzOYDwUm1F
	 3yQRmdVRdt1KYTKKKWawrHg6ZU9eHiR3VHEy6q89Ccj18N6ts7Ky8J/f/k3eVnJbZb
	 hAjnvXPODE+8w==
Date: Wed, 23 Dec 2026 21:50:44 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] phy: berlin-sata: count available child nodes
Message-ID: <ayv0wq-FrayAS4FI@debian>
References: <179619853724.28192.10295220010402583530@mail.zgclab.edu.cn>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <179619853724.28192.10295220010402583530@mail.zgclab.edu.cn>

On Wed, Dec 02, 2026 at 04:02:17PM +0800, Haoran Wang wrote:
> phy_berlin_sata_probe() sizes priv->nphys with of_get_child_count(), which
> counts every child, but fills priv->phys[] only from available children. A
> disabled child therefore leaves trailing NULL entries, and
> phy_berlin_sata_phy_xlate() dereferences priv->phys[i]->index for them. A
> device tree that disables a PHY but still points a consumer at it crashes
> with a NULL dereference in the generic ahci_platform path during probe.
> 
> Count available children instead so priv->phys[] has no trailing NULL
> entries, and bound-check the PHY index in phy_berlin_sata_phy_xlate()
> against ARRAY_SIZE(phy_berlin_power_down_bits) rather than priv->nphys:
> the index is the hardware PHY number from the reg property and need not be
> contiguous when a lower-numbered PHY is disabled.
> 
> Fixes: 942a31b52191 ("phy: add a driver for the Berlin SATA PHY")
> Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
