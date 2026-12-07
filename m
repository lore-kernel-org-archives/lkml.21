Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648592;
	b=ws2lqL7+0hnwsWT116ePGjdOHqg/31bcGpze6SJkLUDm83xqDg6APc5VETT8XxSeJVnp
	 7SGL0ZLv4caLKcnyvYUMfFW4B540Ao0LJ3q5XQdhQhyUJ7TXAOxpTljTd+cK6M85Suf+v
	 okAeGH8YeBXH62Kf91k41+1maR0uZfSAixZYLxvPdiGaQAtAXI5qVEGefe1dE7TigWq5X
	 M1iy8mLOrZS/ze8uIp6JxkqeU6ITMJDe0iOTFoNh0WWqRZDfDXzxwQxgoWRPC+rS8lwg/
	 15JtoUBrmsl1RJrlTPw0Scx3WsJHlwaFjSoXP0xXvsxWPPGaEHKIXOlJAEOiM0p334w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rJuRl1SrCpC/AG+9D92tFJwEvc1HMEdqJ7FNbBrL0QA=;
	b=4H9i6678UAX2sfr4WhAu45GXTODNHiQtzZqkjjltCoF8ZERb4A+JeRt9o8p3ofUGF5O5
	 1OVzxT3cqfSYZbkUGGLUDPSwzPkI1VTTAgjSh15UxS+cZMuWiXpMoFnsfoBi7hPaBsUeN
	 GfTTkJj1JPrq6XlMsw4hCIGZ8Btbk51BAZodDpSaIuwrGSm6hKUWas8+v3mPHgh6VhWHD
	 qa/xGlkGxuCTSMA7tEp7A5W3dgR3hgMQ2KG4qp72hcqN1AhBpEgNiIws1qmXiayfo4wKG
	 PR2CGpJPVeKHwFUCk07Wqop6agMVP4myDH7mTy+G0ytFJehfm4LjQ9Fz4DeBLqKK2vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8Wbutjg;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6D9606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE6D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8Wbutjg
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949680e6d82so352895985a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796648591; x=1797253391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJuRl1SrCpC/AG+9D92tFJwEvc1HMEdqJ7FNbBrL0QA=;
        b=j8Wbutjg5pAfq2Y8fELODthfBxJtzX5mD8ZWQXJpK6nREz3QJI1D7xE7tTCEjFKG6r
         HPGW4IxjYhhR7oHnls50Cql+5sYufIoq8xTk8RCc8XLHFw8Qel/dGWyor6jlN6BNvgWw
         HDk3M2UWCs7SI/9HM1zfiO/uJKpveH+gPoVrY0+U9LocmK5R40DDIWwY9wDAtY9eFs9S
         qd0uYCv2Le2fi88nUBRCUVrqdL9aYZy0IpO5KezYXGHklzFgpg5MVLZTCrfFcUzJf0WH
         8tupf/qZ2aHzTyLKd2bm86UwlLcKneOhAMECl1hMV6gMYkzQ7tGKjLl4CN+Z3FpFe7AN
         b5rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648591; x=1797253391;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJuRl1SrCpC/AG+9D92tFJwEvc1HMEdqJ7FNbBrL0QA=;
        b=r3YoHRlYyAoezGc8qNVADbxLs0x7AxEH43eunupIHlDY7+iD4b7me9LXgv+vXZj3zY
         XlMXsKAHVsYtXzVP28EgHNo6cVN0s9Sl0JEtfxJPsiO0zQU0od+iuo3mBm2gqnGbaV7s
         X6UMXPUt/LBGM+DkQRrqZgzi7ANfYnrI4B/lF/+yXs2szu+0dHmmgWHmOCRESRENmhpE
         2Sm2jud7lnXponEUH0hmfGbTAh3VAAUC0qzmevGwlgLyKyA8R7Kwwx7b3pN5GdYthLUP
         eV/nuui2IvNGZDJrTekRnxJAbgd/8zjO0Aaz+Qfs7j6yVTcUsBXU4Of4PVvivO+9N7cs
         MhWg==
X-Forwarded-Encrypted: i=1; AL+hErG4jxdDYbjE25DlzvGQZOxJEeUo/VNXRbQwkorKElQX0GCyljRgzL9OWI+1XslDGlGwS+cIwazgx5Xxo7k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5VaM7brUuhVe07+kKQfnBT5v/aLPA2Zohk/K1x0u49URdwiKi
	wq+DkTq5fTpzO34xfn78vAeUTk8wUtBw5kRiAEDdbUIrKADCRsdQodvN
X-Gm-Gg: AZFdTZfIduEaKk3FZpB5XBku//8MDptYSS5AiCVBhCCnydPyKYd2dvAZX8kFShbMdtd
	DFRdZiZTEidAdH4nuFuvm6ly6vxo+2GKdCYDusBRiqJeu8Y/jDUDAQomfOPr51Ydu/Fkbklxg6A
	kyQY0vY0ONeeqKXcYDoN+X+DCRqPGOXwJVHePnIOGAQ//iSf8varOqJR+KyWhJK8tuilAVOny78
	n9dZfKbYqJ6OfabFfjIKTiE4f5oSsZSVfUwK8eGDecNNbap+/J7S6VqkOi7YPtS4RzWtyRuLlXA
	LiklhJTsW0mvspw9VFkAZi7rr2A7ZOAdec8kZ5cCz9OKVfDfCSHzMJ6f2cab98SKVADxTsDvPUN
	/VPHw4It/p5zlkzfTYyPIc5sFSHu0+ddtyqYbayXd3jLIqqXBOtX0oL1Fd9d9fLSkgKyTBLNbkJ
	Kk/SXTd1X0WHIcL6JtMS0c9gYFyWDY8hgA6oAt37KtoSzkTkppCnk2VrAESHj5WdUGbDp6E/Mhl
	/9CmwG9ueMkDTSLGObegJbkq12w/bmxAdCHoeCHoY1KB4EhUcL16svlywdzXMACePylqNUwY4v1
	SBtlCdXi6ICXifMpSpwGPjCB
X-Received: by 2002:a05:620a:450f:b0:949:3c50:12e with SMTP id af79cd13be357-94a8268d93fmr1505054285a.12.1796648590688;
        Mon, 07 Dec 2026 05:03:10 -0800 (PST)
Received: from Gentoo ([145.63.172.185])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4eba7asm926861685a.28.2026.12.07.05.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:03:10 -0800 (PST)
From: Bhaskar Chowdhury <unixbhaskar@gmail.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org
Cc: Bhaskar Chowdhury <unixbhaskar@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] fs: Kconfig : help sections added for various variable
Date: Mon,  7 Dec 2026 18:26:29 +0530
Message-ID: <cover.1796648184.git.unixbhaskar@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This is an actual human being with flesh and blood. Mistakes are all mine.

Anyway, saw that Kconfig missing the help sections of these variables,hence added.

Bhaskar Chowdhury (3):
  Added FS_IOMAP help section
  Added FS_STACK help section
  Added BUFFER_HEAD help section

 fs/Kconfig | 10 ++++++++++
 1 file changed, 10 insertions(+)

--
2.56.1

