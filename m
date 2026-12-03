Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270562;
	b=H+NLqDo0aD14PRpYvDKfrdKLCYN0TjNOARcQfbA9N7EjmkA6gqxWEnX07EkIp/NvW7Zg
	 OIEo8DIkesilJunj42kcL8IYZCho1Q36KaR2fTUK6KvBYPUVQO9m8+m9S0+x7zCcHaWUg
	 qWWRNTFyeojfUdTfjm4YWAN8WNppITNwLwybJ7L2z9+dYHstfWBKn9SeL3QmnlDxBl4gg
	 J49D8KXk2irP1AKzawDjFKuQNq7qKXJuRpni1cDgjkWI6+XyEeWlji6Nd9Hh1QrZAyXbP
	 0ye7K5DU78VgUXz05fZRksE+RZGmnolbWXZzJpmb75HiRD0HxPOrF35+AjXC6zikaIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270562;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=iO4fVDJyddn4KOZXlZoemz0iV1tZ54SCtrps31BUhs8=;
	b=drpJQ9qyFuSFy5tBwxVTnT6DuNLKi04An02rnC35+NiG5lyGpYakTXtaEb70S7J8dLa6
	 erFDGcKfZWl2KHXFJprgcY415hWFQInVVtQLlzzYr0MkU+uva3Dv6IezJm9T6y9GT9rwD
	 dP66KMgC5c9mQ6bXOaGi6lcjDCpcnvxxskIV/yAG8kWUCtlaLvDAnuv+0GkDYD32j9NjU
	 4a0lrv5qn4pKQfF4+5Fl/UblqGFIMdOgcLs4TAnx4BMgid59BqcGzHdMz22tmD1xcxNA4
	 3haJiAVeRjw0+gCZA+dPd67N6uihTbqoMRZ9aaPN+nVauKgUItEodBiaWWkKWPng+Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E79D606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E79D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADXqZra6RBrJvNFAg--.18294S2;
	Thu, 03 Dec 2026 12:02:34 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Lee Jones <lee@kernel.org>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mfd: stm32-timers: depopulate child devices on populate failure
Date: Thu,  3 Dec 2026 12:02:29 +0800
Message-ID: <20261203040229.71589-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20260703074701.GE2108533@google.com>
References: <20260615063042.36397-1-pengpeng@iscas.ac.cn> <20260701214250.GD2108533@google.com> <20260703065016.97181-1-pengpeng@iscas.ac.cn> <20260703074701.GE2108533@google.com>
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
X-CM-TRANSID:rQCowADXqZra6RBrJvNFAg--.18294S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYV7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AFwI0_JF0_Jw1l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr
	1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYx
	BIdaVFxhVjvjDU0xZFpf9x0JUD-B_UUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Lee,

I went back to of_platform_bus_create(). With the NULL match table
used by stm32-timers it doesn't recurse into a child bus, and failure
to create a child platform device isn't propagated as an error there.
I haven't identified a return path that both reports failure to this
probe and leaves a partially populated bus requiring this unwind.

The ordering on normal remove doesn't prove that such a probe error
exists. That's why I no longer think a matching depopulate call
belongs on every error path, or in this driver as proposed.

Thanks,
Pengpeng

