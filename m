Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622038;
	b=Z7J9/PNrcCIFEoOy8en1i/MRK4/DonMKzQK09SN4MJPBkEdaw0YNXYNVaiwXOLHS/xaO
	 36oB8rhQlZgvGFX3n+5ZbWZhAXbULbLeJK3NsmkWi8/32U9klQQ5eBcm0gSD3hJ/d7XUZ
	 Kg29gEWuP6Rlmi4Quq12WkcFZqai3nLwpwilxfIoBmhQPvfjJAPz0tiw7YPwKC2Qp8COn
	 B7qQfNt7WguDFyoes27gmnRq/jAofhQDyTwNTDfBFopuP0cGE7zuCqrQtEZ1uu3g/j23N
	 Cl4UXo3+u2gJloZ3IMIqnxu6W2x5QI7aCcCTjSGHFp9NQK3r9E2HOn3MP9Pv2suZxxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cM64eX5NdeJ77ifDCv+sJ963/he6ouOyvfQW9W337Jc=;
	b=4DLJizDvKyrCT4+5T5LxcDgs+xnRKSANvalwR72p4SsR2UJkVr889bj90tyCXMaAIkJB
	 FdgAu/ECbk/dlbnBGOvrn0m5a4CU4RoM4KHlwb7PftJEmh4HlZ6oNc41XVL9RyGZm0a8N
	 g7ZCcvgtEyNAyZ3oDorzO8V0HpEQ9gwjUTBmDySBSyUb1InbKlU4AL5Oagj3nWBFNLvyf
	 8RoIEITUt/5lnysFL8tgCl03U4B1Zsz0AoXd4ZLGA/0k94Yg+xtyaPY1oTaPQOZ59ZvZx
	 UBp6nWzKc4bSVKOqJslfGsyqO3PjyFHYep47rDYYC+/WJSd6wf6mfFqQklo6W6IvM0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmkpTTWQ;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F60606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F60606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmkpTTWQ
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2221907b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796622037; x=1797226837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cM64eX5NdeJ77ifDCv+sJ963/he6ouOyvfQW9W337Jc=;
        b=hmkpTTWQRaZhVAOg16KdIOwuWtGaV7NrVUwztjGnY4JYBdBUnK2nHJkvzBql6rdQVU
         rPW/kH5SuqVeAmBtkKwxSMYJi2+zg6C1MhJJY8Ix10MFwwHPNTVMnYfHiAc5KpctSiqZ
         CR9Iv38Wq2A8PtPUCmxt4CHAsx5RFl2MgecQntIVnV89VnqP8LUq8mp2fpCkOWd9KxN3
         DRJI9HqXKZe8ucwdF8IUBbm2WCtavZet7TVJtm7IeSHkk9F/vG1uS0lfYa8c18ydpnn4
         Be0/Cfw1MYqaiOhmOJJbY2Iwb8qM02ID0NQzI3As9xQa+oWn7ks4hbWNbJdSrMv8iapJ
         3/6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796622037; x=1797226837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cM64eX5NdeJ77ifDCv+sJ963/he6ouOyvfQW9W337Jc=;
        b=lV1AFoqHiWOPT8ftH8oNdjcecXkL6+VNaDgAbyLygANdHPfVHc1AuNoMHi1kwtrHuX
         NRsu804nR30lNbVxDodzUekNqUU0th9lHOYs6qUw+GAM/4RxiAF+9GvYFV7DxDN/L/zP
         qosG7boeoWNs9qBLiCmnGXSFc8msr2RoIA4AhWTM6XL41XybRqXShTrd2EPpG+wVb3cn
         YaTAXwino9F+b14b1FJ5NqwCXiXXJQJ2wKooPed4p8CS5YJbMdb/sp8ps0cNz0/viUxu
         x4l0JFlMCEOQlDF2ccMlLsGDHRwYsMOM73tE04xp6j9tQrBGbR/5rtxukUGtp3cqm20n
         AwRA==
X-Forwarded-Encrypted: i=1; AL+hErGfByVqF2B25miwNtxJEYr2Kb8B0OeWu/fPPKQN2hiXU2xYzYSGr4QGG3TLAGCXijkRW705PbHMkOBqHzA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MFyaYUMBVafgfUANsBC1kY9Pp1ddym+kf2W9PUuNvVQ4zkICc
	j0LMMKMLM0oEKSquYUKY7dx2xLUuSkBu62aX43GVELB2Y1oQXGQ1BhZS
X-Gm-Gg: AZFdTZec7fuGoPE060j81Lk3srKiqo3ikDAxHu5pPRZwPjt9J4Ng5c9BfLdprCn1t4d
	oh4FyttC3XI09x9HilFtpTtGqZf4OrQDoqZqUnqwRRQWhafyzqf7rYeexcJGr1pzND4ed9e0MoJ
	XsV+3R4J5y5/jclFTm94Yvwy2LER+oNA6UXxuKo8kzsHh9yv2Ze5WN9lbj+mrIciHBlDKjlz1H7
	Z7Cp+vUobk1mY1Z+dsqkNAYAXnxcrl5CuFUZK7Elj7y1laQCjOLqdKff3V8otMHatEmTG9kNYFb
	EANYv7yXqzk2cOPajDjxDvDQuuDncge7IyKwWO0kvGe67RXVPn3l3SVL0bp1E/03MPZTthvfrS+
	1G845qaOY6RRBXdjZOXIcMlFpdENLdLmh2ZbWHwN8yUI4zMa0RO+dA8jL1l0OhdHFkBzX90dPtt
	k4w8VZjEA5v7KGgDglLX/B6fbZ1tQsZAnHddp/LgWhGqtqFjmVueEw8l+UsMzysi4xrYI9CGzUp
	RCUvdlaUjDL2eT+Pl5qct2H52b3p1hYGxoDTx3FCfYiKodxXQhkH35fXCls02dzGfhnsbjyyh7B
	6HuZMpi9ctDgNCDSwzDAQfKT0foST+hKTVu4mA==
X-Received: by 2002:a05:6a00:1c8e:b0:89e:df2e:cebb with SMTP id d2e1a72fcca58-8de2edaa253mr8355547b3a.59.1796622037114;
        Sun, 06 Dec 2026 21:40:37 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:8509:32cb:bd2c:ba55:ddf7:bd83])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1dd454ab1sm767824b3a.41.2026.12.06.21.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:40:36 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Zeknes <zeknes0202@163.com>
Cc: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: aw86927 - handle the AW8693X play and boost register layout
Date: Mon,  7 Dec 2026 14:40:33 +0900
Message-ID: <20261207054033.1189-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <179661800997.426268.14973275805120373288@163.com>
References: <20261124045040.559317-1-xiaqinghuan@mail.ustc.edu.cn> <20261124045040.559317-6-xiaqinghuan@mail.ustc.edu.cn> <179661800997.426268.14973275805120373288@163.com>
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

On Mon, 07 Dec 2026 12:33:29 +0800, Zeknes wrote:
> Tested on two TB323FU tablets (mainline v7.3 plus this series, Fedora 45
> aarch64): while playing, both chips read back PLAYCFG3 = 0x10 and
> VBATCTRL = 0x00, i.e. AUTO_BST enabled, BRK_BST_MD clear and software VBAT
> mode selected.

I see the same with this patch on a Lenovo Y700 Gen 5 (TB323FU,
Kaanapali) with two AW86937. On v7.3 with v4 of the series, and then
with this patch on top, both chips give:

                                     v4      v4 + this patch
  VBATCTRL before any playback       0x00    0x00
  PLAYCFG3 while playing             0x14    0x10
  PLAYCFG3 after playback            0x17    0x13
  VBATCTRL after playback            0x40    0x00

Timed by polling the chip's state register (GLBRD5), a 500 ms rumble
runs for 508 to 521 ms on both motors with the patch (522 to 560 ms
with v4), and a 10 ms effect for 10 to 14 ms (33 to 37 ms with v4).

The Tested-by that 5/6 carries is the one I sent for v2, after feeling
both motors run; I had not read these two registers back.

For this fix, if it is folded into v5 or sent as a follow-up:

Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
