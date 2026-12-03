Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269789;
	b=0fD1DCoNKxFhfDM2+hQye+3IeAj64r4CuIfXrpPNmkIYLG76zIpTA7HeD9i5aPNCICc+
	 zXHk5hwCphkYDb5+EPBs6t9XzpYSapVrD68OKupbs0J7zdobIx7K5YcL4lcv+Zbrcdy7U
	 NogQD3TRwi5JOrmq6ViaBrnDYZzWqsOI2xzO0prlIGjO98mZgwPOtU0E93B4zNz9k6kL8
	 DpcwbnLily/wcwfTwWS2JZMTH0Pi+uWvW0aTBeBiX0RzIu4VNUL2azHw0eqj1zR0gAytp
	 tnw1Y7gGltO5e8qHcW19n+XYATsl0K/0TfKeHX55IB7+Tg8tBlbntdJoKIIhnYeJrbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269789;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Uqiv0f5MOQizhvmFBtwj5/5o7oKW8yqXVptUzWQSpKA=;
	b=wL97BHI4QPdhaeNnGQ2iSwu088wjerYsjA/a3X7GIck1PfheSu8nJmw8bFkweSbyFKdl
	 Vcm1/Ch/PYGfz58YXlQuhx0dj4dTbH9jj6uzZm9ktq7pmWhU8HJdSzVvI6dQ7JzHG98iA
	 kHOBYcdBRLuGXvP7cfWSn8mKwOV7R4SNSq1s0qeOiqmpvY3d+hpd5hMfNbGztl9ssHkaK
	 LXrd5oKz4U/1bf/HwTuSqKk803rHfWslqYtkuHVZj/HmtBx4hYnP6IJc80JlNjV7mDYGq
	 10W4rNhjaeMq/uXED3CwTMkA0duh2vMH4MWKknzpznjYhBslCORpeNWDvleRI6gsKcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D331606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D331606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAB3iJnW5hBrRshFAg--.18498S2;
	Thu, 03 Dec 2026 11:49:42 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Thomas Fourier <fourier.thomas@gmail.com>,
	Russell King <rmk+kernel@arm.linux.org.uk>,
	Linus Walleij <linusw@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] auxdisplay: arm-charlcd: propagate ready wait failures
Date: Thu,  3 Dec 2026 11:49:40 +0800
Message-ID: <20261203034940.65233-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAHp75VdeiGPw_5jzhFsm9AW0si82JyiWmxr9wcjXh6iW-6w8bw@mail.gmail.com>
References: <20260623135159.38422-1-pengpeng@iscas.ac.cn> <CAHp75VdeiGPw_5jzhFsm9AW0si82JyiWmxr9wcjXh6iW-6w8bw@mail.gmail.com>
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
X-CM-TRANSID:rQCowAB3iJnW5hBrRshFAg--.18498S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYs7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7AKxVWUAVWUtwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8Jw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcS
	sGvfC2KfnxnUUI43ZEXa7VUbjQ6JUUUUU==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Andy,

No, I don't have this hardware. I found the unchecked wait by reading
the 4-bit receive path; I haven't observed an incorrect busy flag on
a display. I'll drop the patch rather than change that path untested.

Thanks,
Pengpeng

