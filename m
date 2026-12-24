Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126485;
	b=ZwF0xgqOrzoIKsWYNYTTv6poADiqukp0zKh4V2tgbqRFsWgjRBkIt1qvSxFgsLnDP62O
	 qKEoFg6BC2iUerULo6cLXZiApbkbnLbcKI1vEOIgItFnl+DFGgxQiPsOs3fsnLFJarXXw
	 W2LnCtlsiIYAfY5GDmAeHR2/8y0ydSEbseRG5FSyjbw/kt28A2tErwCcERFlvaEGtbpDF
	 92ndxdxXMtIVJw3vSZVHVDopHrl0eGR1W5NFH1JrNgrCwySKX15AaJiD908Kr0aBCW/FN
	 EwpSYXO5OIquU/tqJSrr5QRS7GivG6iox2H87m0slMx8lr2hevtr88bSBakq2n1H7FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=;
	b=bVmfia63ddY2yiVABmdWKYvo6VxUvOUWsDlH4IjmVku1BNRTiEAy+Js0vnmev+iHKZPV
	 d/mJXLLAbDMBfidepyogx92KvpvVGs6jGR1zQ/W+unQaAXP/jk+kQ8x0uj+wrFy/TiuOY
	 u01LIEqkc5gAjkuQv4ZLmCsFLLlt38ze+LeOVl6MVvK/HFhx/X8eeB6c+6rKIjIGJwCLB
	 EqTe8moD7p6eYSNwnG78DUTNITEzf0t2o4UPB3mkSYIZV6hcPXa6MIs4tsWyYDgMgbt7R
	 ndZ4ggpCiJPf+rpsAGWTEo6Ez1PqcpiPiOfXNO7OBJ4kfSx3zJS2L6T8Z3VE32FWDGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcsZ9YzX;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D86606A689
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D86606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcsZ9YzX
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff4679153so2297507f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126483; x=1798731283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=;
        b=hcsZ9YzXyuuPSoTOcCWWIS049yDMs2NZHqc4jzge+JiEZmBrVk2aZSQy+Yu3U4hUEo
         JsWTBuL+Oe1nh+tufB2/E3dmxBBPrVWOA+wRLzIPVjJQc2gLIG4LFCXqml3Y5KXlmaHA
         R0ILxMTQ7tVQn0b1RfC+m/z/sHlxt58IBByrYO7cm6yz/rUrnkgHeQoH9upfxCD2aaOl
         0Bulcn6NOBieEAlDKaVEq+R0ntw/S5yV0SUpwBaRMBsS5hMgWl5YkVah/jmk3H0aBuyT
         k91BJBLfbzCPXQ8PM7g5150sFq7NKoPZaI2LYeuaMLZ6FnSv9m13sKwvcarMxyAO4JwI
         nlaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126483; x=1798731283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=;
        b=Nevf+UbjTR8kThpNonFB9tx8JKRVYB7uPsKAV3zFIGjjg/xA07+zusPvPob2s6l4la
         G1FsCgy9fM6tpp0H7UrUvPghd2gQ36fK+No+mVZ/3ExoQFFBkteUNksRmzZKKWLN9vEH
         Tl9lwb0um9efW92t3XaKYNFIt35ZnfoJK/e/yxB0Jd9uy94RPpTbhUsJ84vfHVA6VdJa
         64N1f0DpTP9j6n+8tXwHZ2q3IOMn4Bb/kOSgG2VZbiS7xLBE5eskoftT1o+1T2BxVbVF
         K3icvugr8MtUkbxndONxOipM2CtFIfNzLKs6umYacmcQSKmHiJlvTKzNNaJrtWCX2kGe
         v6fw==
X-Forwarded-Encrypted: i=1; AL+hErFvfJZKmdEshH5YWDtwKT7WpF6Bs3Py+sL4ztWDpoiDUm65dB8aeQm824YshkgaxnXuSDuhvI4Zdj3E2UM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp2jP/LvGiNqXdR7CcIFR7WqhrEYX+yYP86/Oll8S+ChM6bFYg
	VxrswSQil+rGcqJ49H9akT9dtdPL8riDdGqamqSsU+gfiXW6NGMAakv/
X-Gm-Gg: AZFdTZd/8lRrpGSsHs7e2Lw/6y2lANr5QwvH4UMvc8ZP1OaUf0x61R7JQV7JgQixKbs
	oU6GdvJgH315aB7yXVWth3u8nhH9JnOsY78cxgEaD9BZiS/sdMyWZMiqfHo2+pOCdQ1KsKJynPW
	1OMb0w+jYSyWJWXIFSBKcTU4rA+dIGQtvS89nNP3XKkSz0tEBO3g0C4DT/PHRYlwyktPG7tKBRt
	CuBbx5LDQFIJpznnr1LTeH7nd31hsekUgi7rMYln60IRwa7IFd/GiuY6Nwnp9qDGHQ9+W+HINY7
	7kmXFg+P2kxIGjkIUMiLqIuvEximO0AhXzm5ok6Twg0vIYwgtVQZVOYtU4hI5D3NWOcI3awwLac
	xL1/yJW0PAEr2SOBci6NMbGMBpWkhMEBRM4AV//TmllXErd+mWc8B387yQRIaFyih22XIK5aDMC
	RX60fgSYKhqQBu/LCACtCjwPci6He1qpfpweZKrGorKc3lIqbkl47QTyXRGlUuIyn7F8ISzXf1C
	NaH9Q/C8gnPeMrNTQS+2UbTmKiLGIDiHhJi/ZQAdPiuDF4gGz9fxVNI1+xrB9OG9GLe2fQ0yO0U
	OU31kQarNgac8SxP9pjiTa8xvfrHdUIV3Ve5rqpzph/W3stk7/fVEUg0
X-Received: by 2002:a5d:588d:0:b0:4ef:d915:b534 with SMTP id ffacd0b85a97d-4f00deeef8cmr17334067f8f.34.1798126483314;
        Thu, 24 Dec 2026 07:34:43 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:42 -0800 (PST)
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
Subject: Re: [PATCH v5 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Thu, 24 Dec 2026 16:34:38 +0100
Message-ID: <20261224153438.320788-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <aysH9KUSoq7pmCxs@zenone.zhora.eu>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <aysH9KUSoq7pmCxs@zenone.zhora.eu>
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

Hi Andi,

> Sashiko's review's still make some sense to me, can you please
> check them out or at least reply back?

They are right. I replied to both, v6 follows.

Mehmet
