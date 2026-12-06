Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562411;
	b=Q2gXnIBSWQGVPiZXuuU2GYKaCeNDKxiyXheh8IO6F/t9XP2g0wA8uJzdlGJ5VSj52k66
	 dNZFWTF9I3LGfM+OtmozbI/ktfU7bpdjNlrD2ZcjLxTmwm2r9R1/zkryFjsL9p/CAecl5
	 /8GT10Iug48D5CNSfm9TZSXar78gJMnrFdAXKacLd7w9zyB7O4yVxJN1CJ9QbJttO3o3N
	 TDTESznnFIrel0zvOCQo17jqn/XlB7yl9NZ+2JHfwGGXwnlsmIEMzQ2Y/hxGlQ3/yfuK+
	 oZLAavr9jjgyko9bHN9JoXWGZBiJ4RB/j4D9K95cxrEQe5gqsUMmVpbcvRYu0M26Xmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=Q1V6O26xU2q+93QPaQl/K0+6OX4zjCi1Mz3+32w+xMvru5+xKc6xtbKDhxhm5799QvgV
	 PclXWOos5rQJErSvXMVib1SO7DUarNcNXY1glu/tl8AHzwUBq6YC0xvYhj1BsM+AZDr4O
	 9vrlGfTt3QYY03741BpTx3Dkx8tXt8oJjKO9S7Ao8owlezfp4RfzZGknLyZdU/ySYkF1U
	 +fE6mIorDHQNtUIuylm2BvmLXxJZ2u4wBeu3EJLSdXcT3IkI3g+AtKK/6F5MoHFoSGgnh
	 joIoTRb/RDEaDiB7i20o3aa5npAg10C/nObCLGt+t6cno39786tIkLBVTK1aQcQ3DJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Eu8r8jW;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5F3606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5F3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Eu8r8jW
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso5694977c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562410; x=1797167210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=0Eu8r8jWJINtzANlUCgiGZSoRBtMg8LCr+OLzCLn5WpTERdFxUAQjw4aCUoXqq1bZO
         JYLzBC7H9FwSZXYdXyoytXgs16jwbOd2keUcdd8ovOi4YBV+FDoQy0Mk7uKBNBUTujN+
         dl7ihc9CxRRycOIgdYVscjuwVyxkL5elwH2YhnQu2+VNTlx//hDN0R962oLPNKfDDzsf
         0q0UjVc4e2qvB6Xk/mO4ArRcUCL1YqZ5xEyFUc6ETVv377k7OOBQMGCYFoNUYMG3AJba
         2lcq/SHg+WXmG6tjQxcgW5ZbOTJN1x+qsKjcMmbz0P/E9QSABiUSsBxXRTsD1UVEcpdZ
         4PVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562410; x=1797167210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=xd1UzZ0jEMiSzS297ANqD5OmKcJezNQEBObYmV3NrOGZWb2wgoh08d72CPvATs9JY7
         WCDpNasSujDMOp//gkr4lPc8J4/5buqkfB7+5/WXp88O7+vW9SgsMK2AIleAuFH7S4y1
         suk/FCADX1hz3Y/JmyBTCk2CAXjCoLhlAhE1QG59Rrml2XvC/V5K0FVfuq92Fbz0OwR9
         DTi/G4zuBxlDD/Idu6/48ECQ49utgDNqPTZ6vkuzwvK3qemr8lTNtdBdEmi6dPseu9d2
         jmTmWCXZUoReyDMwLtvWL+R8//zFhqJqqf6WtDcmm92Lw+4w1f5R7SDJHZ6dUN6PXaC6
         j5Tw==
X-Gm-Message-State: APuU4Z/fJdOvyZPz/yRTEjGSAU1oi5jrFPzgFWGCRz6pwRI5bwbXks+1
	Dsul+ThpTFmVIwk/kpdQXJkw6yt/tB0UIAZfkvFIJt8MDMWqjvt215zv
X-Gm-Gg: AZFdTZeSuIqhCF/QtCXBWib4OEdU97pzGrVi3b6qlkFDaCIoJhfSdx+T8RaZYe09kcE
	WxW3IaVhyBYvSC/dwHv8xzok46N3hU5poGb4MfYsDptw8Ktgj/DXsppAmkQxdBoxZeMgSM0Oh1F
	FCmKHzWFgKCwMux0CY1ed+0Fohak+/AbEOZz2ndPag1tOVMVMmxfArcRr7SFslXGyFYJCcOG4J1
	3j3e4UOo760pYR+pCAznRi693nujUZPL2J6O+JB8iVOPG/Pvr7Bl2QqSlcui98Il7gGg4fn3oqo
	sIfWZAGV7lPT/1HVx9J2HzfV5Y+Fd7V0NJ/qev1xXGIpHhs6+udvNhuoOk8W06O6CFH1AAZQzZJ
	fShhx/jKaO+PCw5oAwqh8FaPk79+ujaQMlpvpVb/5ydqxWGwK09ky+9JC4/H8LNpr3N8wGuL0tR
	y72xXkSotR0Jqn8b2sJyN6Be/9poV1wdQO+pnCsE0ZZIVgWSzaiMBtgVYJ1Zt5velCT8wk7+3XW
	yB0I/2uwYR85aM7x8B65O7XQ6HhhA91CM74Q6i9kmzfRSBSRg6t9x1DtNngZsmkcRDYjJP0cfIR
	NOFfyNDO1jAOpYD6EEer5+GHxbtEvkxjEd/CHelw+XNx3dxO4g==
X-Received: by 2002:a05:7022:b1e2:10b0:1b4:fa58:9d8 with SMTP id a92af1059eb24-1b5d70e3712mr7230593c88.20.1796562410167;
        Sun, 06 Dec 2026 05:06:50 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.80])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm28778261eec.29.2026.12.06.05.06.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:06:49 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: hda: intel: Validate master count before creating link mask
Date: Sun,  6 Dec 2026 13:06:24 +0000
Message-ID: <20261206130624.2648-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87a4mism1j.wl-tiwai@suse.de>
References: <87a4mism1j.wl-tiwai@suse.de>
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

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj
