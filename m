Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517073;
	b=Obsqgpj/Rzb9asyd4IUQCcXvFsGApEvLkFR+azXzos6ehS0uCGWikfXJbiQ8XJSvtzIW
	 KtRecE3im2EnIezU6y540+6fzgh9POXyo9B0MzoV1KgVTUaolPX0rXmnYCGIUNEaUVClk
	 oEalmNd2U2UUbOXOHx21HqHXVhUtx5B0+c9hD5ziFvii4kLQXNVrGpMteZFvmdEQpbl1d
	 WzpyYmQZi+8wiKZsztgGnhL4IO635AWFt9vLIhME64hI/fhGQzwJ3G1Gdhjed+IMggxhU
	 IS0iZCjkfNaXsuRxhTNz8CcOnEAJZubQ62IwHP5KZnl8AK4N+hfTZ4oucJxMOvvvvAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=F0kjyW+n3eeeym/l9S+VZLS1PK8R/fxSnCE2x++74ws=;
	b=Imop5D7A2XHijSXuCe/mBtwvgilb9glyObqtdy6ByvMtvEB+PTLIq8WDNabdD6DhmfkM
	 BLIYO2N0WqPFl9jsl0R7SknVOiV76p3xnohzy5bHo1utTmWcFVESEGtUW58+mOXSIw/py
	 /4IWy2hCZQJaGfdkJEng62tPaINU/bN1n4cD4PbXsoUHtjxtaE3hodoQwnCGN43g7Oof8
	 GnLUIDxICqCzCfeeVwcXTPOJ9TddVzC8g2VzfkaJF0+CBhi6FSy34yEHGkhZYfEFXvNe+
	 lZ54uCM2gXtfaLfn85TE4tIa0jQCsdEsTOtJTKuQ/UBsWYwWf1J1fnWG0xwNOD9pOzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtjLDt82;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBA7606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EBA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtjLDt82
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c599178442fso862348666b.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517072; x=1799121872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F0kjyW+n3eeeym/l9S+VZLS1PK8R/fxSnCE2x++74ws=;
        b=JtjLDt824TrnarJgJExc9dXzH+uzL0JLGyO+TG9tOjocnBW9x6qYlJ1C+PXCjwQcWH
         BPHBiiiAihZwtAFfn6yuUiyGquYYNVQPYqKbCnfwi2WeOSZgg38ZM7z1+Sod1WXj+lQW
         ruy6oCdNRkju3S2ZMx7GrXc+EnvxQrTi7/9jtCFbJTexibZoWfL/3ioBglE6hhk7duVT
         Z7THQWL1rvUAVe5bHWWzRMtNUcfwipfEQGdmbrv117kovQy8ReWHH4JMOOe0dMJ5urzp
         vyR7/qAHM2wcVp9MMLADRasogqSJwOb6C5EyudlF82AWAuY/L5UgqA/5FDinsXw68YjE
         mVTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517072; x=1799121872;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F0kjyW+n3eeeym/l9S+VZLS1PK8R/fxSnCE2x++74ws=;
        b=eQCzT4sIb2IOcPL+AkbHzyXN1CdPHj49dmStzSnKqv2vwpMx1tu3xJ2eXfusWb2I5o
         M9wuJPbqbBebOYcnlpnfWAu+cY7qlu/vaF6y/Yg/WwgGZEvtG+NUjLBvB8P6TeWIw6ir
         h+QYXuN8uQVLBQVqKFQ9Oroat3HFgaK6jmHlN1JUN1HaSwZM8Fm8Lmq0f4LSo9njuVFl
         q6tewF6+44OpMjzV5QZHaeHR1qiB0TS/ljjSDSllK9OROvcaJXxazdh6+fVatMJUGjFl
         dnejh/T3aQz0EFNhr45qGgjel5wIPwGvVTGZbBaK5iJq8L9T2ierqfubhTs+XNr+7b5g
         Q5Cw==
X-Forwarded-Encrypted: i=1; AL+hErGx0XPOncXLJYXS0eNzmrGgSlQhU2Jvk72hvLK2Nce8vrF/WE1aXtmZRNvyFcJWveg+qwTAjYWlRfLkNHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFFeKcczpDj2KJkDy1i9r0oQ13itFrLnnmAHMH7bgw+Wb50nDr
	H44QvXIzjoT1wbKrAmpy2oD9DNALR6BySRAA2u2jK2lg78pMEWOwawwO
X-Gm-Gg: AZFdTZcTgvmjqTIXNMpo+LkmVPARn7PGv2SJ89Xn0nH7625Kq4oA/84a3wZZS0cFYij
	2wvGqNkTMjycKcw4VRZ3mF/vpD44S9BZmhKCoKzry0JNFEUsQSHM1zNNDQDti05L7kh8V/OiJqG
	UGIxBpNXNphp7sV7p5uT7dM//NphhkDeAUBuvmSJTFHvevD2bFsNmXHB9s7oaSqptjr/1UE8oVm
	VnV+ElS42HlAxd4dB/uIluXNsAOBmn99noM4Cry7tRuB1NMR23TZbedOduEf8rgWsR0FuCBjkEP
	PRf+1cvIbYAZ75G+CvPr7LpI7TifaF6Y6mQd9SJ7RW+B0sLK3BVyW0grLJCdI2bwA2GoZs3ZN2n
	qFANjXuQCeSRzbJvmRSYpVt+XIu06nJUyr9SgXjS/2IKju/4ruMM118EGxpTVGqlBai+KXAQejt
	ZCToiPGAFazHHkISx/0lM0a70Rd59HE9tOrA0X9Pf1Zpvn0dljptCZgjwbv8Cv//YzJ4QtgtUkx
	VhMuCymrGuIviAuKWJwG8azPMrLkcXOEdfK5zEiZybT+bZ5zHWZBsMQNgyEeEmz/FuVSzjpW0IB
	PjD1NSqpsv2FjDlquunVZmRR3D2ApQS70D9hCZjtZaTOCsL2tNkB6/rVvw==
X-Received: by 2002:a17:907:3e8d:b0:c55:c7ee:93a2 with SMTP id a640c23a62f3a-c59ea81982cmr1331016266b.24.1798517071645;
        Mon, 28 Dec 2026 20:04:31 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec13sm840156266b.79.2026.12.28.20.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:04:31 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: qingfang.deng@linux.dev,
	guoren@kernel.org
Cc: conor@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	rabenda.cn@gmail.com,
	gch981213@gmail.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
Date: Tue, 29 Dec 2026 05:04:25 +0100
Message-ID: <20261229040425.70395-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e9d24579-c02b-4996-a378-60bd166d5567@linux.dev>
References: <20261221121140.36526-1-matjss3346@gmail.com> <20261221132715.34498-1-rabenda.cn@gmail.com> <CAHuHQG3qqjXc5UXfNTsSnQtqYFM+0jFdq52ecdodj8613cXmsg@mail.gmail.com> <20261221150303.1428296-1-rabenda.cn@gmail.com> <20261221160058.4581-1-matjss3346@gmail.com> <e9d24579-c02b-4996-a378-60bd166d5567@linux.dev>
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

Hi Qingfang,

On Tue, Dec 22, 2026 at 09:34:52AM +0800, Qingfang Deng wrote:
> FYI, SF21 uses an earlier revision of C908 (C908R0S2), which may contain
> bugs that the latest revision fixes.

Thanks, that would explain why the A210 is fine. v4 mentions it, and
only does this for the mimpid of the SF21H8898:
https://lore.kernel.org/linux-riscv/20261229035237.69657-1-matjss3346@gmail.com/

Thanks,
Mateusz
