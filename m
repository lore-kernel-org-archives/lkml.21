Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200611;
	b=hd/OsQrmGNr1UOU3JZEykhxU3RMC7swawdZOChSH99kzCBvm6GtpT57KTu1mFCMbTsMv
	 qtJod9VvfJPJVbVsEHqHCP75DyZDp5GlZvp0mWOd7P5rd6351KnNk9HLtDiUds5ogPmCG
	 ORHakIIPQhNb+Gp59nc1zx2JWPWyIghrrGVL28p9eDdQGi+mj+65ndmEQS/yPlG7I6++D
	 AbNzmTFqQv95H5LqCWLeJ83jdrKfENdRJcGCMFQsnq9XaflutA348c+l4s5JyQrBsdMAb
	 1rZnZu6MRw2SnC/ElYKIqJQK+cl86nO9pv/QUrT/aE563cfo2SyuRXVdojQvKmKRQ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200611;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=yws6w4c7OEZiF8MHZPuoMjSkw2ASuCTIW79DEI9MhaY=;
	b=yie3spWP1keGx2TJCpeynVBd9cB9PU4NgLGDUzCp/XgwwRhgg9ivWYZLPhk9c/WIp3x2
	 P0HuG+fc7+rk0RdRbURTHwpMU/aK4yTZwlix7vRV8cRctRyBV+9HvSbThHhzeIYR5Dalo
	 9qVsVoPOuIQ558EVBVt5CTgkPsDKy8pWfpXJ8W2jdhbOxp6f6qRkpL63i6LCGaV6yzOiW
	 DOEn66SDXyvtTDEb4uCWsRP9L/vjNQ6eCpnxn0o/A6CqKMZ5CpVGUcmTYqZldoeo20yom
	 WLneM/iADaXNYeNRAIYk7i3s8ZgUOJVEKE4n6cl6hgFRhxOk5mCGbE3HfchJqwMphcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UD2AEDDg;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E80606A31D;
	Sun, 13 Dec 2026 22:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UD2AEDDg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=yw
	s6w4c7OEZiF8MHZPuoMjSkw2ASuCTIW79DEI9MhaY=; b=UD2AEDDgQpJanHy3QE
	1TbLK0lrOxgDEvb+DKMlV/K5obI9mcm2ROWa8LFUakyf8v8wFsu3raOGe1kARufs
	V2BNtCVrffJYXhUy+//xHbFC2pJk4TRxqJK98bI5iXBiJzLzw5NXxlCqDjbCPh3P
	tvoy+nF2vIts1xySl3YnFcEvk=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3H2PTGh9rSS3gOA--.3859S2;
	Mon, 14 Dec 2026 06:23:16 +0800 (CST)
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
Subject: Re: [PATCH v2] arm64: dts: qcom: reparent the DSI link clocks at runtime
Date: Mon, 14 Dec 2026 06:23:14 +0800
Message-ID: <20261213222314.29076-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-267349@kernel.org>
References: <sashiko-outbox-267349@kernel.org>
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
X-CM-TRANSID:_____wD3H2PTGh9rSS3gOA--.3859S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRM38eUUUUU
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6RReY2sfGtSb8wAA3S

Hi,

The driver side and the binding are separate patches of the series and
are not part of this review:

- "drm/msm/dsi: reparent the DISPCC link clocks at runtime" adds the
  runtime reparenting, and
- "dt-bindings: display/msm: dsi-controller: allow runtime reparenting"
  (v4) allows the ten-clock form.

The DT ABI point is a deliberate trade-off: as long as the parents are
assigned from DT, the mux update runs before the PLL is started and the
RCG stays on the wrong parent.  Keeping the properties would keep the
bug, so a new DTB needs a kernel with the runtime reparenting.

Yong

