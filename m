Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045601;
	b=ioVwYYcpnU3d8+EVSdtcDHTJmddNgv9BheEwn00W82lv+cKa1/MQgoqurAmGwZI2dkbE
	 ZrgBNSGCQ6oGwLaMkraXbWnacLmW8Xc/e49prBfr/Pmh2gfMyIQL/cQkd/w7edL+431v1
	 KCcFYevbyN54bEs5SgetfoRE/1FuqvwxwEzo2yKBymfap3u0if2EG/6QSd0mSyf5zROlZ
	 oldo3yGlOv9fZqzdFVeegl2S3ogK2sE0dPnqthZ7QikfG7uN00TJ+QYhRy3XnkZbZmUs/
	 HclWRZS+LjW5ANodAgR4MKS/njY0ywOsixTAYoAGwlrYIsd2FYgEAmIQexqLjyURpjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045601;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vCeMsfLRfH4/zCwX+Mbm5kRECOVWkinByhya8LkI7ww=;
	b=p55H+xRsRC00+UccCxv3U4/rDWIXlp6v2zzo8SDShyitebDTu+ciIWMxcI1a9dNmbRsp
	 aWsyDuxukfeXHgkaz99w2UmBsUPZynleKKDrsk/HVdhQg3ZIJpW0h2ZPaXA87ZyO9zDyV
	 dU4lJsZWrMDdmDrrWFK8Vd690LxTFZLGjB9lGf8b3QMbv1rVWs8cvDMlCGmcAzuU8kKzk
	 7a9SUWqKodPWCOTIWJxamDJ2aAiWDBGwEpzhLpfHmXj94X1ENiYxd/5hsCnpu6sykrPFq
	 7PsAKIErsqcXe5BM0hgdmeSi7TN5aYiCPkQ2Htvc7/4BXlF/KlgpJ07jDzCrAg5Usug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ztub/b5W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774CE606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ztub/b5W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CB611F000D9;
	Wed, 23 Dec 2026 17:06:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045601;
	bh=vCeMsfLRfH4/zCwX+Mbm5kRECOVWkinByhya8LkI7ww=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ztub/b5W0Jw2qPhwH6ZXWoe+GZu9hNT9D0ie6nJTCK4h4VfbsHhQ3rxUF0dksF57w
	 QMxU/qbvnlxEMsJJtPjxOJn7uVDr7kAVjogKsicVfQq3OalHxWWX/RPwBVfVpTAh1R
	 HVeB9+ZMAdAO78z5isoEXlf1jtcPfjX1E6Pc42cblh0fTL3wk5R+qh9d2b76aB/pbu
	 Ovcd+sf6/2Vx4NZe0MLSJqnUUabA/QD5KImP03eWo0nmr+Y3yBcMPO1jBzKXZb5Vvt
	 XhXiTHpxUZDDIVv0IgTgQQa00SO26Q4+EckXJD84/yHEyxwHJY17+Xylb+AT0JMWN0
	 tPuFVWIJF4F7g==
Date: Wed, 23 Dec 2026 22:36:33 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Ziheng Wei <zihengw03@163.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: intel: lgm-combo: check device_node_to_regmap()
 return values
Message-ID: <ayv_ViQrDT9w0s1w@debian>
References: <20261208144035.2157559-1-zihengw03@163.com>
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
In-Reply-To: <20261208144035.2157559-1-zihengw03@163.com>

On Tue, Dec 08, 2026 at 10:40:35PM +0800, Ziheng Wei wrote:
> intel_cbphy_fwnode_parse() stores the return values of
> device_node_to_regmap() into cbphy->syscfg and cbphy->hsiocfg without
> checking IS_ERR().  On failure, the ERR_PTR values are later dereferenced
> by regmap_write() and regmap_update_bits() in intel_cbphy_init() and
> intel_cbphy_exit().
> 
> Check IS_ERR() on both regmaps and return the error code.
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
> 
> Fixes: ac0a95a3ea78 ("phy: intel: Add driver support for ComboPhy")
> Cc: stable@vger.kernel.org

Please drop the stable tag. This is not a critical fix to backport.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
