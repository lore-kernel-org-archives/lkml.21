Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040857;
	b=dueRNr3OfVh+92eYBbiR8s9/HGIq8emLrfqXnLUTTly2yRvSME7Ci49pcFQzmi03E+kE
	 7nn0OuSQkThYUepFAhVDgrtFOaL13r8iSrTLeBKngodY+aTC5QUMSJ2MZwyVzEuWM4JZe
	 shONjyV5Xd3HREKEt9muwD5NW9+2cej9v9YhptMtgmSYoXuScjki8N0Q/WBC4B0U6glEz
	 wqqVgQ5hglUfX4z+3AzPYgur7Dk7yXBkZq9/g+hKQv7o7jigtEif1fO1o6sZfZPnLuwTR
	 DUbhiqhSH79jViuEy1FxLxWLzcIdGNegjuL7xEivrsKlYoiGcK+1GsOajP0xMTCvXxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mDvZeiqqOJYzrS51nc8sVlHDvZLifx7LRZp6gaQ/e9Q=;
	b=AxFp8goiYMOaKSqTOuO9kfftEhMLlaKs2UHg1WAFAyqb1G9Ks0RtKHHvEhLuWbbB8UQ7
	 DseswylbjssMUKeWUwhckQEdNe6oqfF6nicjvHMer6TBcNLbOjU0WiVHDvUVhewxw2cFp
	 hYuHCoRWWqUjj129ykAcPcylXEOgCFfxJ0NA+ujBcoHpbjBIZK6UTHIItSOo8yFkMECSG
	 TSs5+eBE6PajEMVeojm2cKOjwMTePR51ygkjBtyJoaojhoQsqtQjkV6mHbeHLO9yNls58
	 yFrmtk11+y/zXgIiBUFONTLnCOfAog7fJq5G1HtVQDyL5orAFZ6V9WLW3+Rbxq4udIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rm8TrEIF;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93460606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93460606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rm8TrEIF
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so6593004b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796040856; x=1796645656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mDvZeiqqOJYzrS51nc8sVlHDvZLifx7LRZp6gaQ/e9Q=;
        b=rm8TrEIF44/7WxIytEYWqbvfO9RNvnNL6VJ/zsQa1vq9ah7cGJZ1FA06mOxCCkL0EX
         mLxntucE2VUpyoDzmklFOEv3Nrc2oeosf9INrpg6qWckdEkeetYFzjiDx5piC7mkWAqH
         pFiDPc0FRkVliDT+M0LVtz3JDcNgSqvW8sTNTkXmJ6L4aA1bmGYoUpN2tNV61DzI4p53
         cBg9Dg3M4ZWqfQ73c/W4b7+34cbUyfULGhVYiRnGnGh3QuKtYRK26LknC8UO7VMzpKHU
         cCdhSVAH3DFLPyzkVFunPnx/S3UtbJdAfvFW53yBWJM8rWPDcF7EZ4M0sXzvbzzJk2ay
         p8Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040856; x=1796645656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mDvZeiqqOJYzrS51nc8sVlHDvZLifx7LRZp6gaQ/e9Q=;
        b=DYmHOMF/t9I70wfq1izC984WdVr+w2yPdTCmPyjbh8a2skfhQMFAXh6QV9g6y+xNA4
         W3d+bDG3MFl/3by6JHsqjgKrPjPrDA2UYq6ulltmb/1MhmK1qYoohkdcSs2ajSisp6jZ
         QQc+6GPN+eHRhWm5oOkWIeHmDe81qESecnjJFHZ0Hs4P8bgHtJbVnoAxro8j4p5JMfuP
         T+qnmqOeXHw9uDYYHqjU1jhxfy/9TvCP02dF3Pr30U43JvxLLmNagf6W3UpKPNUIfoKR
         QKQKY1x5ML+yoO9Mbzz4oLZ0//U7D/Dx/eom/jyNhY+KZyNY0D8kqxyOyi8LQks1oeuZ
         1mjA==
X-Forwarded-Encrypted: i=1; AL+hErEMXUH4RZEMhvpJmARWf/SgKO7JL86axiR9IsZmtq78MteVUE85lJ5ubz8/E9s+piIzSmP44NOGM/BYDe4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+R1aC22t4acjSk9keIZyjewgUbKfg2JQKyCGH9VDJN4Pd/u36z
	6c1nZ+l3DMuRz4nZO6cOC56RJdPOjpTGT0iHDlJpSePVPur4LTCRLsNj
X-Gm-Gg: AZFdTZf4WxooDqnXJCiTD2BbX72nFZNzHYGhB/dz7B80rjAML1BNTZUn14lCQozY1LW
	+SCe3Z2ic4CNIRMXdWQ4Z2rgk9BO3J5iZ1qM0EIzhTn6rXGKJ+XyTkYzV32SOCPE95dZ34lUrTE
	bT3g2C1Soq8+CLX3L/q0n+LiyIxmBxK2F4kttmNyre6KTQTE1RXPiRA0mOG5o0NH/W7CcGYNDiy
	K1TXRo1VDZOyLrlxx5GP7Qos8ubwvAwr1sX8q8JLfoddH8qx7DcQnk2vKM6uwr5v7lYwOJZ5LVl
	Ks0+vHO3b/XDguLXGcwt46ZEGpdTUNJQ3W3bwHMtlfGkKjTbGUEd430o8eUJ350vnKrahhwPlHd
	SQUVEmdmAwM6wooIbMLgDTdVcqnjziW4xmeJI6QKW2hF9DbsAT7xepaJte3bQdXzyMU/thYBJ/i
	+2RTVNrhcGFsQOr8AFADAY5NfoimsLwlskYoRkIO8bHfpBEzYCVbabB2HdEeENzcs1YIBGhDPVD
	canvDCOz+wQUw9i2HVayBczLIrS1rVvPjGqLuOd2FeOQWV3i6rnqhfe1uQtU/YU6ZCTTSU2+FSh
	fEXqwvZcHojStekItv+aETSGB7CXmy1FKQ==
X-Received: by 2002:aa7:8882:0:b0:89d:e6e2:b2a6 with SMTP id d2e1a72fcca58-8c87ce33acamr32962389b3a.45.1796040855975;
        Mon, 30 Nov 2026 04:14:15 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87344184fsm18062273b3a.35.2026.11.30.04.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:14:15 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Angelo Dureghello <adureghello@baylibre.com>
Cc: Greg Ungerer <gerg@linux-m68k.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: coldfire: Use the builtin fls() and __fls() on ISA_A+ and ISA_C
Date: Mon, 30 Nov 2026 20:13:59 +0800
Message-Id: <20261130121359.3686507-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CALSJ-wBL_LXxmEYouPNbvCyEuG5ShtaZX4LgOpPam8HiVV2XNA@mail.gmail.com>
References: <20261123131101.639643-1-shingekinocore@gmail.com> <CALSJ-wBL_LXxmEYouPNbvCyEuG5ShtaZX4LgOpPam8HiVV2XNA@mail.gmail.com>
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

On Mon, 30 Nov 2026, Angelo Dureghello wrote:
> it works on mcf54415/stanmrk2 board.
>
> Tested-by: Angelo Dureghello <adureghello@baylibre.com>

Hi Angelo,

Thank you for testing on ISA_C hardware.

Best regards,
Tzu-Ching
