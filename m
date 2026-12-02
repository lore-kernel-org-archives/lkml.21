Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247685;
	b=znzgGvF0whHts6cGXn/bHD+jDGpQ52IxPn6D6BwTvNLj9fXNNOzAbDGsbfU5m1xsPmjo
	 9Pd0iYWu1k04RFU2eMHWpznuJIAsZIWRCYZiCNXT7SuIICiFXZwQdeUEupw8CA78866oJ
	 3yYIabasn6u9jfzJ2g1K02r1IOSk5OyPvbDmzJSILdF1a/qoP0DcLwxr73KSlfVzwn/35
	 p/zlD5/sZcn+vB0aWXYLhmYPH5KFYjJFOyOCfjHwqGUxIL0tXT8Pojf3pQsJ58zeMWlBm
	 fsO3pcQqmXJeF+WjVX2nw+FPf0XUiw+zUGx3SsKQfZ3RpSPl648A8IC3Lkfg8TXQZ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247685;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=/kXJs/DIPKDJ2nH2uJ2+ldG3n62GZlL9djX9lqJ2iGI=;
	b=IMvkB6okI/+hqjw8wfH+uDkyhmGqZEzSwrRmdClSGbqRPAvS1hpMPTv3IJcLuaz9qKkN
	 k+3DG5QYuO+SCC13YWzZjW/rSfXmwKa/3v/Nz/iKEh0gImMH8edq9qXqFziXrUeyuf3Ec
	 XqgwmFra/YoG4Lts+gql93mpAae+RVpJWdewS5n6iienO5SBt5wiTLQ8gR+KFCXsO6U0a
	 bP5wh6S79DPLEJFngB3+AfFGZdUTJSK8EFoOal5kRUBFVTyxqiTt2/+r1+FDPCj2+GrIV
	 U23p5pz5D294MF3sxT7QgsUfIQEqn3ddww32kml9RbFfTckl9oVTC/QLLUsJduqR3aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JhoPJZEj;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9D3606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9D3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JhoPJZEj
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D11494E41851
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:41:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A67026075F;
	Wed,  2 Dec 2026 21:41:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 519D011EA1DE2;
	Wed, 02 Dec 2026 22:41:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796247679; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=/kXJs/DIPKDJ2nH2uJ2+ldG3n62GZlL9djX9lqJ2iGI=;
	b=JhoPJZEjGvKOJ/xWbG5FSI4aWKJmQqNWd4SL11lZlUkQCSRF369FALK/rDKMfUpL5T36Bx
	xBQkY5uQWTmV3oQsL8YqoGM/bLcrksYsKbhQYMpFCAvuhhoYORj4V4twvMHzM6GveEEH6f
	HLqWiYsXuMHEIS7SWtFia4Y9CMFq3ihSvXCTv9fzDWoQn0+5mNbUFx2XNIdTtVh9dE3FeC
	7bfAtnZ/dzF2bGDDPWpRMe8a4gGcdEYRqdVK+JCY2nhG0fRuSJLw9gKP/VCBqmW/jyHpoI
	CiIXPSb7JsR5ziM+/rFyzS2Zk87hK569ffHOmddGOisl0KAzlxHKBkcibuIIGw==
Date: Wed, 2 Dec 2026 22:41:16 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Rui Wang <wr574332525@163.com>
Cc: Frank.Li@nxp.com, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] i3c: dw: Prevent premature transfer completion on IBI
Message-ID: <179624765940.680200.16832269275818741241.b4-ty@b4>
References: <20261112090538.1917-1-wr574332525@163.com>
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
In-Reply-To: <20261112090538.1917-1-wr574332525@163.com>
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 12 Nov 2026 17:05:38 +0800, Rui Wang wrote:
> An IBI threshold interrupt can arrive while a transfer is pending and
> before its command responses are ready. The IRQ handler calls
> dw_i3c_master_end_xfer_locked() even for an IBI-only interrupt. If the
> response queue is empty, the function completes the transfer with a
> return value of zero. Later responses can remain unconsumed and keep the
> response-ready interrupt asserted.
> 
> [...]

Applied, thanks!

[1/1] i3c: dw: Prevent premature transfer completion on IBI
      https://git.kernel.org/i3c/c/fa9dd321636f

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
