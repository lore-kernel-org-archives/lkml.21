Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843479;
	b=J4Gf1bSrbL5FWap5gdYrDuNBv9V0QXEL2/nijMjY9lKIEuAybwAXKrhpE5wxW4cAFiNL
	 FKT96TM1k93f/Lq4Be2tGfx+i++bm5UwTtQXJNhn8qckilpmCRw3m1/Rs7J+VF0yZhTv9
	 IVXSPO55bgVYzxHZ0GFwKsqWrqCwMcuRKCjGVWFzqJso3sywNf4JPUJPiBnKFFt5PtWdo
	 4ywytX++q/CjnjN+ifQ0h1v8sVB79QQawTJM62Pmczv8QrZhSb6xgJWi0rkIVrM9hsV4t
	 12Ok56ukkq0jsh9mSH2+rEoLUOgw/5b8WsaQBuu4vydffaNaZaXx9U5QPqkEKMDIBGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IkC6VeyH1tRyeq2mOkr1sdPoYYH0ncFbHFtYGL6ByMU=;
	b=ZivbIpzy7FEGwBPdIISoAeK/S4wGlT0xM3v1Z4bq8qjTMoMGSnSwqZoVZC9epygdIqAP
	 sCwh87YsmxkW8Yn3K3gAwyLQexE1jut+q0+6nECrzDfxwxRNBkgEo9fLW6BiXHoEXzlNm
	 G6MiNVhixEjgL3V1V7Iv0Ia3IBUJS3uMosBO+4UiANJ22CTQsRpFJENmVYwq21sxQ5/SR
	 vJ6XCImvc1u9pZ64/cenaLhRLu8l2M/v0SwTnnmKrSrS3Am7ZLelb/K0yMs5g90J+jwnV
	 0UomIp0tQbDEbuj61ArxVvGxaNgKgURDvdcYC0DrWj5799k3hAkb9dmjxS/kSg/kYkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1HFDntq;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F41606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1HFDntq
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so1958933a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843478; x=1797448278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkC6VeyH1tRyeq2mOkr1sdPoYYH0ncFbHFtYGL6ByMU=;
        b=z1HFDntqinx6qlSaBGqzO15wyxvxwBLtJYavuC8ScEY9BRorGhTIpJumop6lD56IbH
         io1rnREUJDO+0M8SsYl8hQe2j+pglA7GD18LMPasJPZ6HLr0OpBeGiE9kkhXiC5MM1WR
         RjtTK9r7UHQ/4LQ9Zq47WIjb32+0gNko99DCyLQtrBilfVdXxt/cwBbPy8SbZ8FvGPYy
         i6DCm69dRHFWPPUgrM0C6IDn8vqCWhGVp6S8w8NYMT6pz4DEMzlR6cMLS8dOFASIfnHg
         Zh7Bb3SO14N/22GFgHk3WunQ7cMwRrMSnkim28GSAruRsYfQoXPt2VaJRiqJ8LmhU4gd
         mCkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843478; x=1797448278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkC6VeyH1tRyeq2mOkr1sdPoYYH0ncFbHFtYGL6ByMU=;
        b=H51k3GUtrKV3p09tzdosUR7D018ix/r/UGk/UAJwb5LjL0nKKV7cKZpa64x+saF9mD
         91a7oEsWU3B8aie7+n//uC87iqqjaw5whXe2UQ/TV26b9Iysu/v5BLg6w6VWHY4FUGOX
         ICZuaJ5Vyv47KMtUQWxU26njekb8BPUWC52u9zU5r48TvVhlpVM4HVQkOavvhzptm9KZ
         L3Cjc47eWwrYTI7cOK1Z1epOEXx3Wg5GpU10SXA1Hn491nYemiQaD35bGuLTlRDVgruE
         +/zCb39ABnbK8mb8Zya37je+QZke6F7ztzNCBLl6MuVHWhuBeYaDCCrV7+dR/ow4wJbY
         U3Mg==
X-Forwarded-Encrypted: i=1; AL+hErH7nqrQ2jBSrNX2AuTK8DuVCcbj7gpFf7hUcN0ws1ndrVDYb7nPSvpK2qn/pDiHcaGIQj8ee1Iv/EPrfzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEimIN3hQN+cS/0uKb6JcePo8Ja1e8ycTScnvwBVfJFUWxjWAFp
	zbM0gb5/mVtdTPhKaUsVwC9mIHx+QKGwkFOh9IXKOFTv9FOyzciGJZoZ
X-Gm-Gg: AZFdTZe9FiNAp7ZIBsshaBAqkYgPlkNDYAZ6tJm9Z1heT27WP6DVDx15GJ+EQgLSsI5
	NR1xTvelwQYi7eapmpmAFdFOHwnirTsdiCkvRjYCum6uIhdeeUsxHynAdakuBZj37uklfRvtFCv
	6FlK+l9T5dJzu9qYsWmkowGVWw4LodABz2EZSFS/mRy8/K1RbDwtjz8nmCzb3TU8fG5RDhN4HN+
	F/kcqdCQl1w0W71+YJNjSZxj0s1sUjiQv1r6K6SQCmaUo2/Z/PbqzwcwXhgbGvcqkUzYzcBNbKM
	BhtkYPFvdKCy6efvI5YsgDPFl3mCrhfsjMamS+WUKnyod8GJklSoDwcl2/rP/iF8m4VNLo4HAuI
	pZ6lpApUHt1BkSskNvW/0dNT0HouNvWzMS5U9WYmerk6jcQdR1E+ZMw30HEX2hs1alG/GV2+A3y
	7rl750Ck6P8LR2dzob/61B2A5Pv03ZqRHPLVx2PMZVQctwYfRnBV0LWSDkgR9n8cmzgat8+LAkK
	sYCJmKP12dAbRHZzfi55SmgS3QyRk7SU3wBP9g928IFr03/6ZOjb8fCfk57l9qKj2e6IVx0wCGk
	rs5FS8/uJJCevWv3K7k5/l2DCmR+ZTa6gO2aEWNHvj0k5wqNeOMds38GkA==
X-Received: by 2002:a05:6402:4598:b0:6bd:817d:a840 with SMTP id 4fb4d7f45d1cf-6be65df1669mr2139056a12.22.1796843477763;
        Wed, 09 Dec 2026 11:11:17 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c60c:2e0:4cff:fe68:4a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660a10sm949274a12.26.2026.12.09.11.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:11:17 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 2/2] net: bcm4908_enet: disable BH while open() fills the RX ring
Date: Wed,  9 Dec 2026 20:11:06 +0100
Message-ID: <20261209191106.3446637-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <73deb5ae-4254-4caf-8dd9-8adae8409a1f@broadcom.com>
References: <73deb5ae-4254-4caf-8dd9-8adae8409a1f@broadcom.com>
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

> Another option is pass a flag indicating whether we are calling this
> function from bcm4908_enet_dma_init() or bcm4908_enet_poll_rx() and use
> netdev_alloc_frag() in the first case and napi_alloc_frag() in the
> second. This would make the BH disabled section narrower, too.

Thanks, that is better. I'll do it that way in v2.

Kordian
