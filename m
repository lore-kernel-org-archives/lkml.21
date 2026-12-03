Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268486;
	b=aJcVbnPXxnvncW0Wa6LmuB+BL/pvF9r/8IMpzcNrCFFVUJoaZAF96aQl3mISJ3zZN9tk
	 7j4uh3W676/kvoXl1OZ7kzb0fMbh3gIWBpTPgmGz5MWDslDlRtXoIkrT8h3tSlZriuYo+
	 FDTzGpThreJxBtxnRaSAyCR6EzVZWm7So6z+iIIfT3HzSuv2+mXwPVYv7giqJ6kGKEYT/
	 6+36oyruPT/dPB3BxRXPnJrOAAz8xLq/vGHTlQ9T7vDVkqebmhbob4GFFNP+K7JMdq9OT
	 J1LjbNdPBsOUY+JgAwxyDhrWYY0CGpkUYKGGXY19/8aIzWEqjJLqYSie/gmvGwcBOfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268486;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=a/MSHsf2BZhyC0h+aCh00gj9UawxzlopQM/HQ1ar36U=;
	b=Rhd5m1mU1qi/4WN6/HaB+2NLb8gJ9zaqVotZMEkWjLc45pkQU/XHB+gMVFgTaC8EdkkR
	 wEe9WsmbhnFbATKdGjZvTKeazDgdJ8JpkJi3IWsAFSuFAIKuOLARDL2+mG7kxOfrZgmmZ
	 o9t3Qnri3mlwXpldy/KTvfq5JfKnM2LiZLs+QVIgXbeW5IkilHLn1h1DhjZVOxly5gHE6
	 F841bRsM59acpNV5/CMIz/lMD2QNMSSEDO7MUxlEQDqoDvdmI8MSnB6QcrZ32EQTcuLwv
	 oWg+J8V9sufDoJyPzTrx65t8xQb833d4LQsnQIBRB3tXtR6x5EHWVjK1bb9HGZ5Qrkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C298606A680
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C298606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADn9ZbD4RBrh4RFAg--.30172S2;
	Thu, 03 Dec 2026 11:28:03 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Lee Jones <lee@kernel.org>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Ben Dooks <ben.dooks@codethink.co.uk>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mfd: sm501: unwind common init failures
Date: Thu,  3 Dec 2026 11:28:01 +0800
Message-ID: <20261203032801.55246-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20260702111149.GK2108533@google.com>
References: <20260616004159.90144-1-pengpeng@iscas.ac.cn> <20260702111149.GK2108533@google.com>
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
X-CM-TRANSID:rQCowADn9ZbD4RBrh4RFAg--.30172S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUU5R7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxV
	WUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI
	7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F
	4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1l
	IxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUsiSdUUU
	UU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Lee and Ben,

I wouldn't use the proposed common unwind unchanged.
sm501_register_gpio_i2c_instance() associates the lookup table with
the child and registers it with gpiolib. Unregistering the child and
removing the lookup from gpiolib are separate operations; v1 didn't
establish their ordering. The point at which the child's device is
initialized matters for using devres there too.

Ben, was the lookup table intended to live for the parent device or
for the individual i2c-gpio child? I'd settle that before reusing
the remove path on partial probe failure.

Thanks,
Pengpeng

