Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193385;
	b=pB07JpNNCAMCUhdK2rawsUPk4oEE5wDKii/TKCJKqutw8IyeUnnZcQEnTg4nVs+72VyI
	 BDAxgz9BuICd4HSCjiaJBkgwNXRzUeboTOa+jCCKJ1uXooR9whCic9Aa4ES+OAYAIfoqr
	 9jzyVKOU8zvxbWlFaaqVHYIBGzDQwTk+jbQ2WTMTAWe1sCI2JQEGjMFt/fxAlh34CzNwA
	 VnBZqirm358hEXgfHYSF0HyvnPovmvyvypCvp98dj+EBj4y/bOTezFjqC7aDPSMT7bsqe
	 NqXK02F2O6Wz+zinijy/EtMTamAamZIIXXj9zgo0diQBfIfjMbw8Ap4cLTySv8AkQnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193385;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HyR3H5lL4Ow3bL5HjIF6iiOeplLVSzd89nLh+7Tp3Dk=;
	b=rZaEiLU5aOXlCx6evL3XpQSEH8J1RA7xee74t0+JbCws45SUEnGguBkpWot0Q9VfsQps
	 kY97MyiuEmote8x5XbNRYvIf3IZ/ad6ZRe6EOhJvN8+MnFs9JTfd55sxEGu078C87KDk9
	 KcXu1k6xQkAuRF0nuY4jP03iELEzqnMyK4BHLWrq0ZZnm4Gyc1VLT7jU4mvA2Ey9JQbir
	 2+bO6x4Jtvo7vFh0E+2RVOw61oT4Ql/sZyblJtdR1etNnE3BOWv2NVEVUnFdrOnScKTLQ
	 M4SdZa+6h3q5GAIk0Rvk8Ito5l63dQLuRejd1p2PYcjrYpHmA80A8DWHagljQE2tOWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=NP+76yyQ;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D98D0606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=NP+76yyQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=NP+76yyQFdJ8sn+4fi+3i34h4w83zJ/akRsFHkZcb8LJacSPSVROJJQ/BdjThjYYaNz9zJy9PEM5R
	 JNwn7eM0CprUpyYKhU9u9Xv793r/wwa9XiYd98hFaVIv92HCctfCd0A8rRlZ8f61ZLMfJGI5BBaXvq
	 VonNBST0Zbe+MApA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b0fbc65775-58e19;
	Wed, 02 Dec 2026 14:36:22 +0800 (CST)
X-RM-TRANSID:2ee36b0fbc65775-58e19
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b0fbc64f51-3ab65;
	Wed, 02 Dec 2026 14:36:22 +0800 (CST)
X-RM-TRANSID:2ee46b0fbc64f51-3ab65
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: joro@8bytes.org
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	will@kernel.org,
	robin.murphy@arm.com,
	heiko@sntech.de,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
Date: Wed,  2 Dec 2026 14:36:21 +0800
Message-ID: <20261202065500.1867-2-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <aw6ik0vXBxSmpMBO@8bytes.org>
References: <aw6ik0vXBxSmpMBO@8bytes.org>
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

Hello Joerg,

On Tue, 1 Dec 2026 11:34:34 +0100, Joerg Roedel wrote:
> The patch does not even apply to 7.4-rc4. Please fix it up and re-submit.

Thanks for the report. The mismatch comes from the treewide conversion to
the devm_kzalloc_obj() family: it rewrote the devm_kzalloc() call in
rk_iommu_of_xlate() that the v1 hunk used as context. The leak and the
missing NULL check are unchanged on the converted code.

I have just posted a v2 rebased on top of v7.4-rc4, with that hunk
context adapted to devm_kzalloc_obj(). The fix itself is unchanged and
the diffstat is identical.

  [PATCH v2] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
  https://lore.kernel.org/all/20261202062923.1037-1-laixiangwu@cmss.chinamobile.com/

Thanks,
Xiangwu Lai


