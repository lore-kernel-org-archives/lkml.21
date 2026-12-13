Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194093;
	b=1GLSls1G+VigOFMrzoMVtKm/sKE+FljwllUljo+/EnGKnPK4MSvkmcS1a5OTc04KRzQ0
	 J28XOPVSHF6bL9KCIpnPRFQzDhetH+gSLx2aJ/KHKJDFwvgg8RS7KQq2d/EghBT5IA0YG
	 J84UWpNNMdFFTyxQl/Ivf2PA1Yf+EPqRcSeejJMDVyagXQp7iatvVh+mOpA8orqHqLkdH
	 Ufj55iUNKCEIkwzNptwWZVDMI6nuEOEd801d7TQ9nOaRIzJA1geC+LJiaCZjrjGVNjxPK
	 qAjPWJUG+9OmXIaV7lzG3YiY2+OchHl45uK9VXY6WUAvMtkqi9WBImm7D/Vx9mYkAtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194093;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=oW01PLjgY/Zi3qwErRB+k32b79EmBis229QL7lUlC9s=;
	b=hVqu5LQ0P+GVaOoXoB8kTj7h32YniG2MrjGSq7YTxADHDFNyqVpqOSz4/KFfRacCpZs1
	 vA7sdpw4+zEyAhcpK11NhLTDFtcPSRk9IZhurz3vlHN/te9HABz1E+Xu24jnPZjcBMjSm
	 7Gahtxh08ZvZTRt3uupcp4MV/ZjmIHwy/21CA/TfW0MB5p5vbDomeVBqxvoQHy+zLKCr6
	 pHm7mdiIZcOwv/Q2eXZUmAfy/kp+Ny6mTKAR/6CG+u5C2r8/UEcGOSqgCOl4PopUwSXYg
	 jBz89Gj905TFENrsXNhdwKjd14cpG+eoqaGFV3+h2xqWP3kmRFac0DYB0g8s/vpMuzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XbGAzUtz;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AC4606A329;
	Sun, 13 Dec 2026 20:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76AC4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XbGAzUtz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=oW
	01PLjgY/Zi3qwErRB+k32b79EmBis229QL7lUlC9s=; b=XbGAzUtzdKnhhPqUcY
	YRE/OSrz5jftk4faIWZqnTD0SnRyXZJ9LTfSC5u3VtJv5nxIASUDByGr+xbq/3Cz
	ADrVJKMgFO+9yz4nBGRbsCyCheFEwwjR33yONJrzh0Fzi/geL4U4GpV07GL9b2Y4
	g99MZV/QTCx+EOFM3DMIn1LVw=
Received: from localhost (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDXK3hjAR9rzTWzKQ--.57636S2;
	Mon, 14 Dec 2026 04:34:44 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: Re: [PATCH v3] arm64: dts: qcom: sm8550: fix the swr2 port configuration
Date: Mon, 14 Dec 2026 04:34:42 +0800
Message-ID: <20261213203442.27491-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213172722.9618-1-zy349931@163.com>
References: <20261213172722.9618-1-zy349931@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PCgvCgDXK3hjAR9rzTWzKQ--.57636S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfU00eHDUUUU
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gT7AWsfAWTt0AAA34

Hi,

This change is meant to be folded into 0d3ab4b8d41e ("arm64: dts: qcom:
sm8550: fix the swr2 port configuration"), together with the four boards,
so it does not need a Fixes: tag and will not stay as a separate commit
with the same subject.  You are right that the revision notes belong below
the tear-off line; sorry about that.

Yong

