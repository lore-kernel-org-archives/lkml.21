Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269720;
	b=4C0IUP5LS5mzOIH2XgwYryJdg4LfUPTg9kafWdbcXQH83hsSY58mf80Un4ZyLqQokhm1
	 EYCLWVIcKELw5iOQtz8sDk73NN58WThv8bgG0Vbooxr4xJ79OsgQEAwbCFsDViSCO6sMI
	 nM8bNJB6W9ySf/woWMxPPorS5WCQ3w4elyfYgCxbtrhWyMJgzdX1Gv1TrbYCpj4DlZbeu
	 IAAUxmOHux3MUcACSU33u6Gk91RLdD1IoyxG6OBCfxB1mXXdJYsYj5RidDsX4Al0Kma98
	 P07q05Z4dWZmiyScMblETHcmddTVgnqRyEu5p0n3f8g+zsPv1NQKFCZ7XvxFVl3CGig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269720;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=+yclgk4j215E1tgYJaw8ydk4fI+X/4B9mz9JG1eUDpA=;
	b=GD2MWlYd4AqBzw1VgIEb83NFgYE+MGcbP+6a8AoagU6JGLpM/aYWfxbgVlk4tFLkxKuj
	 8IvV7MfO0p4yzmpvaDMCyvQ9rUmIIL6fWZLQ8oL2GsW6TR87KVHGD1EoZ0jz4CtiCepAm
	 3hkJI3uv+E9Snborn9WuH0Zd00//UAEc9aJP/87nVAOnsSUPSBAcWvWy9Wa3B9/89BYBg
	 YkShZXc/8BscfFBnm9Gx75m51bHq+M/s5KBln2bF1i4iMYfltJKjWvKKyH5/hvdxoebJQ
	 TrcguwVuiLU8PSbNHO0Qmg/VjB61QJOA1C61NGtBl4yU4seCZSU1sbBdYH1wpL8Psmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49ECF606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49ECF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAB3hJWJ5hBrO8RFAg--.18536S2;
	Thu, 03 Dec 2026 11:48:26 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Timur Tabi <ttabi@nvidia.com>,
	Lyude Paul <lyude@redhat.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Thomas Zimmermann <tzimmermann@suse.de>
Subject: Re: [PATCH] drm/nouveau/gsp: validate sequencer command span
Date: Thu,  3 Dec 2026 11:48:24 +0800
Message-ID: <20261203034824.64649-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ab66a9fa67984252c5b1562345313e4ae724bc49.camel@nvidia.com>
References: <20260722042123.39900-1-pengpeng@iscas.ac.cn> <ab66a9fa67984252c5b1562345313e4ae724bc49.camel@nvidia.com>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowAB3hJWJ5hBrO8RFAg--.18536S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYH7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWUtwAv7VC2z280aVAFwI0_Gr0_Cr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwACI402YVCY1x02628vn2kIc2xKxwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7
	AKxVWUtVW8ZwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF
	0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87
	Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7VUbrOz3UUUUU==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Timur,

This came from source review with Codex assistance, not a field
report. My change checked the sequencer data in the handler but
assumed the payload length supplied by the RPC layer was valid.
I haven't established a firmware event that violates that contract,
so I'll withdraw this version.

Thanks,
Pengpeng

