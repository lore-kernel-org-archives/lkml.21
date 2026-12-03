Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307066;
	b=sOnQBNDUyh5r07aLTwIPEfueFwLWU96fJEOO1Q7G3szZ7PSq8PHs45rP26tqiuVs/Krd
	 ydsuyj8OQBk9N4/ylPSFdcxOMDIFP/+CETFVfSx5MhhAFVtsqHR9V144L0tB4GDAkIRmV
	 O6TpTAtgWu6vNDBcdsrq8/Z5a325KVCcneWrB3USm0BC09bViYYh9qIMrMT12YxhVfi8O
	 o+47d7QkkJ08DZY97aeo3ZPGDjDcxWZPhL+xBf2/8k+8Qwa/W3F9Pp7cDu0lBnvcCX74v
	 fXyc3wBuLMvYKhBVRP+hR1/ZCm5VIz009EqCEgGRTYIXVtzx4YeJxXnw3jfyF4uhZIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307066;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=JCPvKvfFS5yiRE9H03v8K3zI4lQm3t1hXTLAeRlIgUs=;
	b=bUkXVbVH99v5qxfReqjos+MIhNFUCzXHaW07hbQhqwyKAthOVMIuw0qWVj+D68jzilcw
	 d7V8hnnJe6VGP0eWN8BYSUHnxFLc3ODn2C+4Jh+GtzuIngwx0mMM4gO1+oH7g21l6rPk5
	 84SSNQn14GM1XuZKY4mS7ur9zEg7uWnhtcI2FKxYrrv1NJToUkfLAB2y0fThqT6EDzgi0
	 lRoSPqlu54sQcZQk0yV6leyCNZlPhVadq/2RofoGmMqw5VaU2PrKqI3hiqFDne1c+nnFy
	 OnQZMlM8z/Pw8XnPhiv/DtsI016pqnNLwYcehUUEGZ/MwS0AtUkcubU0gOpxSR85LFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYRCbsAV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63EB7606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYRCbsAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009791F0089F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307066;
	bh=JCPvKvfFS5yiRE9H03v8K3zI4lQm3t1hXTLAeRlIgUs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MYRCbsAVZlzwrqqjv072WzzVNjVRCAWoLoyWV7lXSawkhvoVvqAL912xDDVKGZFoL
	 OZhc8oqmmw+A9zCczHP0rmHQtNcncZS7bWKMz+MQ5Y4D+dbPqBxpLDZB3l7emclaGq
	 pErBaqHf02p0C6tfSx74YKIrrKZC6n9w1XEcab43HvzKjV7+NoSzbEyqlJ99IN3yVi
	 EpTx0xUT9Q6XhznM4a20b+iF46GDsbhI6ErulhLugF0fnbhYS+6orLaEbRVBm+NfMO
	 VLZ15pEiaB5z9GlQorV8g6yQyPmHTsu/pnjpTwpj8z5TpVfAQfSl6lybaM/IjMuKQs
	 m55q8ombV2Jog==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3adff684a52so9931971fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:11:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE/khaAtT5Yq1IFLb/W5DfEofYOjNd6lPGY+42o66uuxUF+V/cuxC4bTYGlZE1laODV8x2oomxECWo9Jpc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lnv7nPM9zbV97Zy+WAAdf8oMlt/LQAnMGQj0QkEvwYY3cglbe
	jm4rZbZ67TgFbuaScZ2q9gDU2Yigpq1OJUUxs/nx+u/Qb6Zk9jReHKTUabu9rixfVk8L4o68ioX
	EEvmlbD5By/JVgzMhd7obH8WSduLa1A8=
X-Received: by 2002:a05:651c:1552:b0:3ae:25c8:dce3 with SMTP id
 38308e7fff4ca-3aff0838b69mr6801931fa.0.1796307064794; Thu, 03 Dec 2026
 06:11:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125222549.1447825-1-elkin@google.com>
In-Reply-To: <20261125222549.1447825-1-elkin@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:10:53 +0100
X-Gmail-Original-Message-ID: <CAD++jLnFx-_zyp+GbsaLVcbyR_4CzthEbsWvYwFoExrhRo7b6w@mail.gmail.com>
X-Gm-Features: Aa3M54p9dCik1nisF84IXkUdDYe8veIxSimk2G4MavkTrU0Ss95damHiBAqqPvE
Message-ID: <CAD++jLnFx-_zyp+GbsaLVcbyR_4CzthEbsWvYwFoExrhRo7b6w@mail.gmail.com>
Subject: Re: [PATCH 0/2] pinctrl: tegra: fix Tegra186 AON bank index and add
 bank bounds checks
To: Elkin Cruz <elkin@google.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org, 
	Aaron Kling <webgeek1234@gmail.com>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	irogers@google.com
Content-Type: text/plain; charset="UTF-8"

Hi Elkin,

patch 1 applied for fixes, patch 2 as nonurgent.

Thanks!
Linus Walleij
