Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795934886;
	b=kqNiGV/edI5cqmmdVSf3fKfPE6+wC18aFRivuKR6Q6j30yXm+UxL1QprVAwxwjoCi5Pq
	 5IRs6jAsz/WrGPyfVTMW6JHKXjohofRqmIOTattxMVGJ4qh0CNoPZN423ooo5q669cprx
	 g7TaY4Xcfuft+YgKq0G0/8pn9b134KHV1Mp3XcJxTTchJTkmo5rMgbk74ViZB6a0xsMgp
	 s/CVXYWTPbzIeNH0FEx1R5a9AR0WNfis47wb0ei6tb5ZBjxZflBq3uM7vOb9dH395n5AA
	 UVO+etyT8G4espR7r1NtYo7wmxUk5e6HxYezcViUaVNd/L9jNDjeCpUw1YZxh0AUWdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795934886;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:Message-Id:X-Coremail-Antispam:Date:X-CM-SenderInfo;
	bh=EsXZDu+zw37NjD5tFCw8i1n2zN3oCDpIUb+jDCh/dR8=;
	b=Zfsd6z5jFzlBDeEm/mreb419Jtx8Y7A6ycEhO4khQk5jbmdbDOPj6Lo7kHOLhqKJFFQw
	 iBd+0lKRO2l6nQB1/5CPjLVKPn86j35tmKoxlhmzfBOlQnZoUtADBJMnf+Xa+QCFeH9+y
	 lqFAzLO/nempR6UxhDeKQkN914yDT/eucd+R7P/VZ6NTIkHFlgmT4ju4SFkBPBDMFkKmz
	 j4WSL7ECRoE0K9XdxQbVFHO04+8PQBN6Zcx9R+F7E0u22MWW4IdCiqfQ+YkotLG4svdiN
	 8zVSoXXoSjFWKxczvN04FbOijS/3X1qsXONpNI55juePi4w/xXoPyV0n0o9C7EkCvHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Kne09+OX;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52912606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52912606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Kne09+OX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Content-Type:MIME-Version:
	Message-Id:Date; bh=EsXZDu+zw37NjD5tFCw8i1n2zN3oCDpIUb+jDCh/dR8=;
	b=Kne09+OXcq+TlpLlohNzJKAeOoskNTC+1WgxntWtC4qnPVTJC6emdpqSE9trKD
	VQGoC4txzJIEoG/DjhVhNHay456QkbJbiYf7nbpjT5VaVC90i/D7uJ5a/zH9tC0f
	i5mHzFm6/P4r2evwjR09mCLka1PjyMSJ4qlU1kNcPZdPY=
From: Bilal Hashim <AeeSec@126.com>
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH] accel/rocket: fix UAF of rocket_file_priv in rocket_gem_bo_free()
In-Reply-To: <20261129060519.1661679-1-sidong.yang@furiosa.ai>
References: <20261128140353.90-1-AeeSec@126.com>
 <20261129060519.1661679-1-sidong.yang@furiosa.ai>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wDnR+tzygtrcCTmEA--.5090S2
Message-Id:<6B0BCA74.0C55EF.00008@m16.mail.126.com>
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJb18UUUUU
Date: Sun, 29 Nov 2026 14:47:17 +0800 (CST)
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBnhRtCGsLynQBxQAA31

Hi Sidong,

Thanks for the pointer! I hadn't checked drm-misc-fixes before sending
this against 7.3.6 — I'll make sure to check the latest subsystem trees
next time.

Best regards,
Bilal

