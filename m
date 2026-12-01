Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121363;
	b=TsrizrSE4T1r8o5uOKhpcP9ZZ2ZrA1M9D/vIy55ZPSPdidK3p0JgrIGsROp/63639Coi
	 US1Y0SauzVKath74VV/klLibOJXKzaNNsF2QPYWt1qhNxZiPi5jPE2Lxc24DgkXq8vg+9
	 yzc8jas8zbMkJ8L+TN7MDoNatQhHfE8WGbhekFKvGhH/IGxOj5KHeLfiKafwC+DZYFR4E
	 VVNlyjQQzYXEcPAmS+ZXFAPdydF43KtMj7aZSay+9+0MKkk1ckOJSS9m3IhsHWO05HbbS
	 RwqPtNa6hwfU0XQaB4tEzwMSEXB5tN0sLjGNU/EaN1PeCsglXITUQsSLj0twUul1Dog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121363;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xxsAHKMHJWK58UiZMm16UUz4TrVBFAkfqth6fzPcWpQ=;
	b=RahbytALBfNfLC0+PVGl4qKEDMX1/vAvLGKNZ6tGGvauxfXFVijuGkNAJbaSvYBvmF0+
	 6j3EukqZyUaCaY1uyBfRzBjJKYpy4BfxZ0g/pC7UipqCl6wA4v4ecuwOwgET3lpKds/9T
	 htAXgh5HLvFjuuM+/O4cgnlHkxD6x1hFdSbD8uFhrM1XYdNmnUbJRavZ6JibOJKnq+ws7
	 GLtxwzKbx46whldaBJncOnccWIUOUdSOL8gl2nvyd/jjilnxX6QiZJi8LcT33IF9QFTdX
	 v1stGLsYb1Pi5SQjeossUEG/6GTW+0G7ID+gC1RpuZJ9gbRmL47Z2wVaGdSj8lrY9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3211E606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3211E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 30994240D1F;
	Tue,  1 Dec 2026 11:36:02 +0100 (CET)
Date: Tue, 1 Dec 2026 11:36:01 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Jean-Philippe Brucker <jpb@kernel.org>
Cc: Cam Miller <cam@linux.ibm.com>, will@kernel.org, robin.murphy@arm.com, 
	iommu@lists.linux.dev, virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	schnelle@linux.ibm.com, mjrosato@linux.ibm.com
Subject: Re: [RFC linux v2 0/3] iommu/virtio: Fix remove
Message-ID: <aw6i94BG8bKBZsCQ@8bytes.org>
References: <20261129164704.279261-1-cam@linux.ibm.com>
 <20261130130339.GA2216821@myrica>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130130339.GA2216821@myrica>

On Mon, Nov 30, 2026 at 01:03:39PM +0000, Jean-Philippe Brucker wrote:
> Reviewed-by: Jean-Philippe Brucker <jpb@kernel.org>

Applied, thanks.
