Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201634;
	b=am7ZtJVzhrP425zOXnXcpwcwwfWt/85HZAUrr4+cWiqIX7NNyzrciE/bLiCOdCcVtin8
	 wkonw/6ZR4dIJFwjlWvJ8z0moy7gMrv2wJWdq5d9TMF7PTln1x9cG87AGD6Kk1STKqYgL
	 mWRETKxBXHgQPZzvTXDd/eFtpc4gn8+gBLBt1AmJGd/FXSVbRXytqaP1J1Mtgg3Ke0sEz
	 N294PmaJuIqA4YBcvhXD1TM2f+Pj2h5+j6rPEwI8AECnchj2bzqSeU7H4ykU4jvGFZyV/
	 D3GhQ1CJ/tWWWW5oGYG1tkFpDjAaD4q51n3HJOw38O96Dd6C69TSyNOjDvAiEDv4sHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=;
	b=W7VLgp3eHEOgOhKxeMt9SYezRYTsiWKegVWZUF4jzzEM560Xej9nloI1HVNAfIYenLvb
	 aGQqJ5T5rqv32wAAcjJLbzLE1lenN3ITjJoYqAdtoxEAaVkJEUxx5uUfwdg8e1uq95stV
	 fzW2hoDfirXM/O+ndWIMVBH0BsspzCBM/705VsB3a9nPzmFYpvBa/VpaLNTcvrCcdHaDi
	 73QnnZZ/A94UQB/dP/lDFzf9qEMHqcTOcog86jGsG8zHsNkOahb3PcYqQ/gVVEcw33dWC
	 CVW0/Rw5hUtVdfbYmdJUXS/txX/ye2TviIl7gE78GnU9qOWWvxJbsAmNXAJRpeAGn9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgfwyC2I;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF5A606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF5A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgfwyC2I
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso2537570f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201632; x=1798806432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=;
        b=UgfwyC2IpXOcZY1EiOwUAP9tlPBELoP+UVfXPARwQR8cxkRMVdRRGzWwfyV6KEiANT
         kFKh+/0hw6tBxKhybhMdH14trbU4Qh3nNCTuQfX1nncW2T56Hormx1MkmiDC8bhR/tvR
         Qu43JpRIxNIWyKDKJPOdmCOypypMoUfF/Rczgk3CpmZWt2gNjHlKohkSa87gxbl+Aq38
         d/IZceAL+fEKJODr6ZkmVFaElOE8JoLkGEV2SDT5+DQupgrd6D/HbHzdoZwNFuFGJ2DK
         0urdXCVzKWm6Y0uf88TNBrtWw804O71xBdxvehJVeh5/k09xLAMiPELraGynDh2bGfQb
         lnMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201632; x=1798806432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eAqAQioh2HYbv+C930GhON7uFGueaik42R3Yund78M4=;
        b=jezhS05D6C0AmQJ5vOFPj6wyuVdLuk7HmqJJQyLFp9O6nJl01bXvMkNfUUnmohwsZZ
         QCQ/Evd4DPUEASKiIe3Jqzx5lAV7lZi9LbyNW18Enl8zPpzQS5cweYhOME4g24tXsOAs
         A8OaN9sPsxiV/spHfmc8KNgS8hjNPdCoCxQ7t+3ZDPALxdlc3yN267KLzpTWZEsdr0i0
         75BLrOasE0YAW1JG/rY+gt0OcGOgasnOm9YgbVeeBwjSMruktDEzId13ljfhiEUqBGA4
         VK+WLsQBfQPqtkkoC5tDL/phoShNV9ODhXVRCpHajR9tGz5sH6uVjYu/VXZGFM3ktJEa
         hKhA==
X-Forwarded-Encrypted: i=1; AL+hErE3Z1z+JnOErjfW4GHbfzr2ARVffQcBXkPEo1fvVeCbXv1zeTOcCBYuRwweJ8Z9DdCKIauuiaJQexD+s1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1hrjs/e6eoCy+6JV/dfbGX4vLM5RWUez/xHKQcxgeVioxTRww
	+5ikweXKXpYzdruOhSHw+zTHDOtnhOR/v91akYUUZfBREqj1XpxWxuPR
X-Gm-Gg: AZFdTZeI+KcFKE5VSAkutcwP9yjuAvmfySnIzQcjjtwDXPN5Vun1TuHumFaOnekH4xB
	WNvt5ezLnUWI2H58gQMSLsmr6Icd05yt+31GfMd7BBbwmlwORELzM17Whk6I1kvs/wt6bziCGk9
	n0GsA5AoU5fCcOF5TPfLlzsOFzCMaOLl946YetkJ0CnJR1hck14vHugLTUao6vSfOAD52MOx1Mc
	sCrP3g0pNNwMvdXMMaDPB2tn5uMUTh+znbhI0sTnaxW8Be4Zh0V2nVO51WE+FXlNtF1HB3RyTFN
	9lnhIZRJcFkiCDNRbTYVqUhYXhahAYEjwBmhuN9fcjPBPtUm1dKrGPQwFeUQxpiRmu0IgAHMP4i
	3Bd+po0ZHGPPBjMOEe1yP9nFO+8W5TMC2nVlyyD6+MZhv5sS+kRpc1Sr6Fpq0k/ivQKiUO01lIe
	8zR2JSK1xOrnDlzp3owdhwUiuFldMD1Bxyppq8bFRZhBxJqgP50z6VVszq34BeEakASgjEtqe0Q
	pgSSGlC24LS9FCeHJKOQ8VOC4PlpeCL8Lbn2bkpjvZyaBPQkCdh+yisOsy5oSac53C/GlGeZfa2
	kr81EitXPgtgFBLryy5hqBVjldPsibwSDnT2ahjBtxvpDbtHkGEzuz4E
X-Received: by 2002:a05:6000:2c05:b0:4ec:ba9e:bce4 with SMTP id ffacd0b85a97d-4f005e129b4mr20404934f8f.14.1798201632145;
        Fri, 25 Dec 2026 04:27:12 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm16115543f8f.29.2026.12.25.04.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:27:11 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v7 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Fri, 25 Dec 2026 13:27:10 +0100
Message-ID: <20261225122710.1360276-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-288174@kernel.org>
References: <20261225104133.1249134-1-mehmet.fide@gmail.com> <20261225104133.1249134-2-mehmet.fide@gmail.com> <sashiko-outbox-288174@kernel.org>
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

> Does this Fixes: tag point to the commit that introduced the race?

No. v8 names aa11e38ce6fe ("i2c: iMX/MXC support").

> Does leaving I2CR_IIEN enabled in i2c_imx_end_xfer() race with disabling
> the controller at the end of i2c_imx_stop()?

Yes, the controller is disabled there anyway. v8 clears I2CR_IIEN in
i2c_imx_end_xfer() and corrects the comment.

Mehmet
