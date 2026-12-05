Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435297;
	b=TttcjRobp9xZZ1e2OjkJ/ljyZOlrSR4FBgrWCgDzbYC5EqKP2UtGXI0ob2A3QBAL4x/7
	 xSCR51iX0pNUrkDAXPPbSjK2T0A+KuUkpKGKYtDu7Fkn6LfoCY3VwjohW3FnUuUua8f9R
	 DANbZGi+lDXIgvOnRNJgp21gtKbUNMDEl2QVolpafHKJ6+wBSBQROzMuDv3qDM5epQ9dX
	 X1ijWhkVlnvNbJPPBzc6yHtIZpV6Sw+1+BNou7XHr7jL/MkEvy5XBeOatkToQZcXoiDWx
	 VIbHfM+v90Z/4D1OfavvWCsQz7wrGam9wj+nBK0jiY10TqVkmrlNTpv83m5SrmNrXSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/h2Z6+hXT2N4V/8VHSd9OClLPwxgU6AhOtv8nlB9x1Q=;
	b=cD6PaeCAgDmaAyLpBqcFB79PLApSPdrEz3bCHgruQi3yp8U6+0EMehma3SRdNAcseB90
	 V9hqFY6q+SdLrNFbMOMbWil0kRHFsT93c209Zkq4NM1XcU5v2ILu23maj9qbOMnKRn4gN
	 c4SeTGTmeNCnAjYVdIX9ZtFwfiNxouVrC3FAKAKY6Z6gyjrtGwqiY1vn8u5amZxAxACX6
	 A6Yk6251Soz9zen2G3VuS2z4nzlYkj4Jp5wu1hYxOFrEXtC6O+Lo6A0ojkopB/hCi4bNF
	 PUwFBB9/6mb+jHTmWykqF9D7AVHv9rYDute7YDIg7NEZF/aCh9cqYdZBbiPq7sD3zPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQa8SQ0F;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D658606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 01:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D658606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQa8SQ0F
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso3616567c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 17:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796435296; x=1797040096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/h2Z6+hXT2N4V/8VHSd9OClLPwxgU6AhOtv8nlB9x1Q=;
        b=TQa8SQ0FAvF+YVrUmENOyR+rBorYWqjmt7Z/Hg0ihUjKzeDWuLnuqwAxfjWB1rARbn
         iVFqVS5WujtRjXIT5byGTXSysjPiiBWfW8wuxyvvsL1EeqEpqvGyRoRhdvX/eo8xSBx1
         r9+RNWmntCgXUJLLpm4FjLpbERkAYuXP6gNYzovH4Qle/+G7JqtQ8Rr8+/dVutOTzPe0
         GirKjTyFTEHhE9iOGiMStLzr4iteMep+FLXfxjLPg+Q6akdakR3gJFDWP2UA2nZCnLFl
         JDNf9g9iS0CvHQGOoVFy331L3sLqH+tPDp8lQgRz4Pw2YVMA7itV8I/GnNpR+Q+zwomS
         plDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796435296; x=1797040096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/h2Z6+hXT2N4V/8VHSd9OClLPwxgU6AhOtv8nlB9x1Q=;
        b=B1CSS0QIvNFIH/urKymStQ1RMPsfzh+IppQr+9bSQU70+n8on3IwS/F4jmv5DBvSm/
         tAWFUD/P0MY/W7EOkkyvSJUy5NNJqBDpUq+dQ8uVTFshrDmqkZzFIopBNfYrlf2uitJd
         lhvQ+k1BzIQi8+2KhCfAjjQZgt8n1PeJ/fQBsecaCmAjjDjuJu1v44F0HdVUHb638RxP
         UEIt0w73H6JCs/vAIPd73VhFBjEXx5F52lNkRwuWTDt82i7MNNCz99p/4bkssyvAAqck
         dqbgP/rh9DhowE1K6KjuoROFICcr3NifLmrR5WX03yar6ZQ0NmX8ABch5stKLOcOW2bj
         mGyw==
X-Forwarded-Encrypted: i=1; AL+hErEt2mE+LvAwozu/oLU9nFM/TxjXKzojNAp/jZ6jvebBRQOeRcFmwWSkV2wsDG2rIaWB9oFs4dWVslC6DjE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oicSlaAtbR/TJSrGa5XsnDe555PNRDjDFaBu8o8TjwpboCkhu
	aIoyd8nbQpKRO/0PhCT1+dlkSnPj98lCXilpB7sJTGvXdXQyCow6YOY8
X-Gm-Gg: AZFdTZfJdGwe4I8Wh6sv8tJhYWGDrCgHWOoRP/JIznoSiWrGh5mKszHsrwqNiGO7tsT
	9VhaDCGRDLtKtl3aQY0pBy62WjH8m4PX1vvAcliw9P9e8b+oYydr+SKh1C23e2OSVZC6hTXmoVM
	ej2iOtUXxiPhZ8xW8kCs5op1wMEyKoSESbHhcOTJdwJHRgBTJVPpGOhBke9JJJOqMqpuUbUls30
	kqXzFQzhPOXdEbOmIMyxVFu9XjCDCQhmZBOWXh5+xj2u4TBw4hp5c4+7JSwoXvR3LnbKndXlzYN
	3iYnAKR8KHrA5tYjRE257n+2wjZOvpv6tWiNfCT04B06fUhv6n+8T+1sIMqTqQl5yYELa2syFHx
	o6tIvHF9CjxWc4krKwtDf/rBafH2j1MU31T++8ubmonkxMfTSr5Cn0wcuU2+5sGtoSBarAztG5C
	iaw7ENlRRke6WpdRyWfMTNtDR3t4097LGLLhCvvXX52sCd0NWjDcnnB01S/3YO+dEwMJ69TgtC7
	EQqjkZ/csEZMntsMBVRwy7Lx7MlNRRtXu+20tkWYAHymG0Ak0y2YRTV7aX02yqrvLXg+DnQw7Pv
	V8Pi5tcA/BkGDmEfAfTXwHEU7/oqW2U2VMtwAnmStCVNJjZYd3vN/TE=
X-Received: by 2002:a05:701b:2203:b0:1b5:c1c7:6a4a with SMTP id a92af1059eb24-1b5d70ed213mr3292295c88.25.1796435296131;
        Fri, 04 Dec 2026 17:48:16 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:ebce])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm11495992c88.4.2026.12.04.17.48.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:48:15 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
Date: Sat,  5 Dec 2026 01:47:12 +0000
Message-ID: <20261205014712.44844-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129234207.138115-3-pmazzini@gmail.com>
References: <20261129234207.138115-1-pmazzini@gmail.com> <20261129234207.138115-3-pmazzini@gmail.com>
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

On Sun, Nov 29, 2026 at 11:42:07PM +0000, Pablo Mazzini wrote:
> The SY7636A is no longer bound through an MFD.

Hi Frank,

Could you ack this, so Mark can take both patches? 1/2 is acked by
Guenter, and both depend on 5f828ac25ef9 in regulator for-7.5.

Thanks,
Pablo
