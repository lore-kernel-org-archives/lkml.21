Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214213;
	b=wj5uSg92YyYQXJp5ihii6nH/sIMrxHwy6Hy/sw4ZcN9C5eA6zO2yb/ofYDubggdAMmHo
	 ms0QuCfkxyihISNDxj+EauGYGhLRKvdNdGW++JWq7fODFGA3dPmi+c/mslXPT0Rvg/4lT
	 lIwfzCLadenL7z6eUGOK3r12Dz37FjpTjTeVKRsQLwL0LluCJxlwmQJMquLSPCpb+nXCl
	 hJ4FzwHJouvYxu+z3jMhuPUFGMuRW7tpl0Ym/udHBFXJ6//7cPVULJMAm9T91odbvxQPP
	 4WKDOyrBPrpO8TLIatDTCRH9qHjKUZDwaQi5m88wxAnd0/N30GM4yoh9EqvDYInp3MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fdvQeT2tSOSibcyiSAnh5QXpt1XRC618sB+TMaKOitw=;
	b=lFkiWPAYsQMnrnQpY9jB0EsOdgizA3EHVAzOp++fcU+HUujXaYUSLcA471tu7wmM8CwB
	 NFFdenPtCuTLjt7b6K9n05GWjDAVXAKkR3Nk9Y/XD8FHH5xVEc+xSPo7xUsx0oTZhBeUa
	 WiriiVnO5N5qlXqFJANBgxBSoJgjI1+OpSqMl6l5bmCPhsc+PYqV5cl9n+hVjygk8cSq6
	 IQ3fkdH230EIxUl2enS6SuiOzuukCfPliGZyAeRE3LzQhe9mPmnZwHUejc83xagBO3T8N
	 myQ+WPGp3a2VSD/br7wgz5DpTpy3GewciZTkuUiTkc7KxOTdivkmrRhAUW1JwXD+56A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfmr8JsF;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F8B606A685
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F8B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfmr8JsF
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8643e92736eso1656979a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214212; x=1797819012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fdvQeT2tSOSibcyiSAnh5QXpt1XRC618sB+TMaKOitw=;
        b=cfmr8JsFUBq+AdnvIACnb7+c0smSGSIwr+etZ8cQHOnkZ2/F7nH1aavjMmEo4CkgpM
         Ko1sDtnkpm3pNg5NQzE0c3VVr+jVi3PdEJUu89d9TQ/96brD9qBl+qTmjL+tdmE25rdh
         CMbNeYL8XPVaDFCo2fAAJw3p/aI3ekbqO6d04JOwkNYVQTC41MGHUlf8tz9Z3wnbSZLf
         rQFCRzSYGciB9JTYPg9Fd7hQwjRHsJx+syLcC8B43z9092dmVjnIfLFidhzEdWJmAabN
         u5SdyiiPfYh5EOeOj1OwcmeFp7i7ENy+f7NdvXDGjq3Am1SD92GWyKQ/XJYm6YKztHA5
         ge0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214212; x=1797819012;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fdvQeT2tSOSibcyiSAnh5QXpt1XRC618sB+TMaKOitw=;
        b=nKlcaaNe2jYswdmmxDVetJvmt1DMbJ+ZU0FCuJTti8ue1G6OtLfePcPwFT6UaO+t4e
         0VVtgbdguOmeuho4YKhRbmYqqwfwtrxpIqyqSNxs+Xy02STdPIQrutaIHHhIl6pTsF9H
         JbSIktKljq74CDVUYbhwPM4c2FUIbSHNns6eVE8GhVaEbJS81/G+j+jnPOCpitZUY27q
         QFuj/FySA1T3XTaZ9ZYGOb+UyVXGeMIADFlB2WXYLoxY4co9fI7N5Jch7cNePEsrruC5
         t1wbnPHwip/l89/syxF9yKFiT9v6JQoaRmVWQ32Wve5FsP3h3Ebop9E2r4Yn7g3rFWXq
         /mqQ==
X-Gm-Message-State: AB4q+uHb77GoXl7N5vQzz7esWlN3NEtQpQChQut9jWNFWL0bv8MBzuy3
	pwGIbYr+agN6BJsW9i+TkK25ldMJY7PJlHrnhDPrbOSe7NN8uJx+aVmAKOApaMx9ctM=
X-Gm-Gg: AZFdTZedgAvT1Pu/o+QqqxoJhsvhZtAg1zY4P4pmUJMBIRqoOaV5c9iLoclaJsYlfAI
	V4lV6uNSWJfsoBObD8nqQW1FdMyKtwiyEiKkauRojK3uyhACfT0MB8avHWdK6qroKZrbVXY09j0
	gnzF3iR1d1xtjUH9k5Y5/qD2YDWwhyJkP3gxZ6bORjXe8PRx3vUjJRHucZ0vjUSC7BrCapsnAu+
	mlv5mmu6ZDq1C0O6zmiuicL1FckxZfHPh6oASvfhyoBMjDl+pG2NxEHT+ueL1wzCVWCyen/n3cG
	5vn1bMQzcx77L8mef3NysfZIKvOJAp57+JOHt4L3iJ9LKyBdkXIRzWIcOkD1TmWOqpDIuw9/zD2
	ZrEDuhAC6U9JpuWgorIRlGYNgJ2nEHsvwaR3zZ96GY27HeHkBBUw/8uBENFMGHnYisr+py9+lbA
	V+J7lmViVdwMNHCvdhuL74nXCrloaMRldwfNm60649Rozsp7Bwy66FkNumMxdBWfHamfwGcM73m
	gR53p/McKmDwpUoMUG3cD4FkdpNaTf9juPg43ZyKNsbnATXcXklL7rCn3vt5UvvHqycTQVCPOEX
	bw+ihRxbxymX8G/A2ncmFTGm2A5ihPNs47lGHh2JHbvHMy9Vdyg2kNwuoeqCdG1cO5Av/ak9+Q1
	TW0V4XWi6yNFJP72mgpbcp5z9AL/Ekw==
X-Received: by 2002:a05:6830:3915:b0:862:ba3a:f04b with SMTP id 46e09a7af769-8646f7e439amr6903842a34.31.1797214212004;
        Sun, 13 Dec 2026 18:10:12 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd1010asm4561378a34.4.2026.12.13.18.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:11 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] mailbox: qcom-apcs-ipc: select REGMAP_MMIO
Date: Sun, 13 Dec 2026 21:10:09 -0500
Message-ID: <20261214021009.2367446-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130131510.81257-1-hppiscas@163.com>
References: <20261130131510.81257-1-hppiscas@163.com>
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

[1/1] mailbox: qcom-apcs-ipc: select REGMAP_MMIO
      commit: c69951107ec5

Best regards,
Jassi
