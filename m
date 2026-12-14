Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214193;
	b=AUfr/KDJ/GVeLjtMtZL0IUyuiEv5CHZbBrvw31Vn3wD6T1s8k4IydwzVnLDCuMUwCkdW
	 Tq8z1w4Es4lrkYYgqLOO6ZHOwGIOOlg2opJkCEGaiWTn0kRDXsucuB3YuFs2/3OD1Naet
	 CepJ7WGo4JWn4Ol6Bbr9WOE6cevDcQEuFkd6mN9FRSc+b0bRqVZZeyz0XiTJ2Vlo9KDGz
	 Njzj82QbRfO+lPDb+MDkpyAwTkO5JyGPAEpYLU8EunCPTS/I+vPUAgvhAgz+GDnolJkcy
	 lnOWRI3FUa5/+wMcWstT5IifjZt7YTEjnlJcAypkyZyTt7LGUEaNDdiZLtMmeqYS31Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3CQP1ST7+qlbkMFFRH1wBfB8Wgc21RgfD5G8e6SB2EE=;
	b=eyqEhlNeyvSUPw8w1G1cOB/ufd07ZJnniroFTuEQlkCR3gvNeYdOrL/UwNDPRPziXCpP
	 LnjH4o+gfKncKG4w2XhOCZ2rUbsRiEJIZ+YHnZaYt63E5xlbh9FB+lq8MOrSoIn1VMQ/1
	 1s5HRwUHtiQwGXeP0qLSGpnK5+G88/MyUlG8n7Vdi7qC5Vtww4ZU7RqZf/we2qdeZ3TnK
	 okxQdodFkmd/EbGfxaXI9eIHDACA46CumEP5P/WhuKHVeV8ADjtygE0aJxAST7kHd9qrR
	 7TSzR8EpZS9ROojFly21Sr7wc1rTmofnma0AzGcg7fPA6YLJU7Jr34IKGl3XeL+SCdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddXONH2X;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B22F606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B22F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddXONH2X
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71b30ed75a1so1915458eaf.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214192; x=1797818992; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3CQP1ST7+qlbkMFFRH1wBfB8Wgc21RgfD5G8e6SB2EE=;
        b=ddXONH2X38jARHdTaqsME7yxQ1BmDTZJ1Pk4NCsjbY8J3SoMjoyTpbEY03B9iAWa1x
         AhmFcBdqXZQfJkZ1bmtYVTCixZL+UI+Gq0r4l7dBO1pk9HL8l30Xv7bwp+GSlixhqRo6
         mdM8L317R9VWMu4jFnOG6G9u4iuLznvZcxCqLY8m4ZU6duWt6y/ohaSgKO6RHfRk4rp4
         PQfUIcKYcfalA30Yoenncch0+w0xRSrldhbqu+trSjwh+XoXAiXBVJxQuFtXxL5SFG85
         cFEqfBUkZiMLWe+3S5yHkLb3Z9Zf02zYNF2AkRVOT2AX0S4OsW+uRDnOcpG9jKZZDjLl
         V/Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214192; x=1797818992;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3CQP1ST7+qlbkMFFRH1wBfB8Wgc21RgfD5G8e6SB2EE=;
        b=UTDQkqvRzJ8VSm8rqDxAw89Ko4LP9ZXsDJagbHxDx/036lzD0JwNQD5sMqlpArVfl7
         C6tN0pNoj6AfEjUheTZfToiBaqAHa3JVnPqFftxJrZeUd1tPcObckL2egQJMtUgoOBJj
         xCnAXHb8vR1rgtBEzOCWmioLuk1V3BCEW5frqNyIt9GzulQXMwtrG1GdbjFbFojIuitM
         PKHmYpmqRyc8FDx/ei5KpFi28Pi+eeo5fiadGlONJU/1Xivpz5qbMgHRmTVvgvgGxlkf
         nh+OTcv4+qQikSov5N63hO1Mzg6ASxiqk+dMAjuLBzTkhxZO7GKnGrei4nNERDh0WEuQ
         jPTA==
X-Forwarded-Encrypted: i=1; AL+hErH1AdfgSdSECw/B1Al3hq8msJyUzz6woHGXZIIe1IGzbhooN+DByJge9/ygQkA6O1dZajq87mUnsD2/GWQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Rf6GtRpKWG9rB7Nd+s7Apm8pr8mJnnLGsdPy88uKqJkhDuyP1
	vkd35GKk9Gsi3kQS5VHPvlHj2UU1gJ2uUgui8o1LVVethLvZUSxM1fg5
X-Gm-Gg: AZFdTZfI+KODTWRmEnWhqk0cSY2Y03efxf4WJMbwY3sSM9XR5RpUWDVG7PexLqAFvSR
	VniM3A91KhpuFv2aPX4tC4dF6tPF5T2YLO35Wj0WZBYS4lRqBBBG5aucIgbT9Dw++jgxXApTHwh
	9zV0ASCd+GDz+WUO2/TLdgWBcKIF8v1Gj79C51qDxz9hf8zmDyBMzr6etjML5gjQhUMw/Utt0JU
	uXjLh3DmDgbcctQxZihW1Rdaxw3uaNinycWX1L6MpzlR52U3WiDEc/P7A+J2Jt9v915KlRShMok
	KbFV6eM0YWJPKcDeF9JzmAz5VnGbDIGf7GzLcnU67Y92mB01DrmNylc17m9DM/CFqnhRiMVktf+
	beat9shI115nGnXWL9QjFRqZoYDZrGyyi9XhSseJQapuBAhCHAoB/HhL5foZ+FVX/2k6Xs6GmSL
	pOAHg4a/z/0/2s84IqKiJKDetKVeu4Cs3sIL6KpDkkAwV8tyIdAyz+3UozDpL1nHn67l0R52gxF
	FeDD/SklHw6GxrxBNcAVdx1Xemy+3dyzCediiZVljzvLHxQJbH6aFYMEx2gZUMIBC7yvunIpF0w
	tYlmMkCYCyzOHPEpaYY7T37jDKvzVKP7oBM7CWIy8MpVD7oV1qrXEjZ3E5jMygHVwPZ8V6oGhcv
	lyTkdG8NoacO2mCSgM1CQcUc5RKVpuA==
X-Received: by 2002:a05:6820:2d0c:b0:71b:e442:ad56 with SMTP id 006d021491bc7-71c623b4655mr4394444eaf.55.1797214192287;
        Sun, 13 Dec 2026 18:09:52 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc61ae8sm6604208eaf.12.2026.12.13.18.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:09:51 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Breno Leitao <leitao@debian.org>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	stable@vger.kernel.org,
	Michael van der Westhuizen <rmikey@meta.com>
Subject: Re: [PATCH v2] mailbox: pcc: Complete the transfer when the platform flags an error
Date: Sun, 13 Dec 2026 21:09:48 -0500
Message-ID: <20261214020949.2367218-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261028-pcc_error_txdone-v2-1-4ca7ba3e45c9@debian.org>
References: <20261028-pcc_error_txdone-v2-1-4ca7ba3e45c9@debian.org>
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

Applied to for-next branch, thanks.

[1/1] mailbox: pcc: Complete the transfer when the platform flags an error
      commit: b40df44943c8

Best regards,
Jassi
