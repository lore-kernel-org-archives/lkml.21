Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908273;
	b=tBJ91u8t6KNbMd9vNCxATHS36MVkB7F8w1Rwv5aMtD/YNauoPmaNrHR87l70ysP0Dkx9
	 vfyabNf6eZnyPT9qZWpmnVHSi+DzYEqToGGupq89lXkTlyhsn3lNecNop9FKHZOGcgqiH
	 CPWyiGZUjFum/Kk+J3FgPxbtZYkRWKl5nGiuIoBEM/szhJoQvOlq2hWGvGHg+gpAoAl7A
	 7GZLgdP3W08Sm/MMmI0R4CRuFTYsYoOEKHfgDp2Ry4wzbSkxmQDj9QM3lILl2k0RmTWOV
	 GGZIS04cVYv5Hv6zmnN3Qqt9mk5gp3ENJyICvAdYbv5u1vJzZ/3jZyaXkIa8yysJn2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908273;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=5KAydNsYjLvOvX+hDKGF5o8o9Rw+tMfLyC7s3DJJbaA=;
	b=iHQxHtiQrmlM36cUo72QPuVqPC04Pi22SgXyBUeTI2XAlqcxFsAaGyr9cO0m5PP7Wyp/
	 OYqQpmRIFGLzxjkyasTqzVkvZFs99w1y2k9w/Glvg6t5itb2jhjczlgWZydIWDEAsGsSB
	 1L2GSBzluAA7RmDoG1/oRlJ+6hvUuDT3XYy30Y4RE+Nfl918TPANs0xrUF6SjoxB8JRg+
	 I2cjP2DQsH+9fotb+j6GjJwWDA/aFg2d0rsDX/w2DaNX8K3dzZYAIHsiRlr7vWVQ4tI/q
	 +uQnhsU4CVQ2zRa4zDFKdOqW1Pp5hY+qbTsd2+PVNKLfFLJkklLaoZl79VEW42BelrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D72160A382D;
	Tue, 22 Dec 2026 02:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D72160A382D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S17;
	Tue, 22 Dec 2026 10:57:45 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Alex Elder <elder@ieee.org>
Cc: Alex Elder <elder@kernel.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: ipa: use atomic_set_release() for modem_state transitions
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806014.1290947.1168991823500545336@otcaix.iscas.ac.cn>
In-Reply-To: <fdd75c02-0ace-436c-9630-3b54957c7084@ieee.org>
References: <179784542789.438758.8435227566049237943@otcaix.iscas.ac.cn> <fdd75c02-0ace-436c-9630-3b54957c7084@ieee.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S17
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOn7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28l
	Y4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr
	1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr0_
	Cr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2
	I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8I
	cVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjc
	xG0xvEwIxGrwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIx
	AIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2
	KfnxnUUI43ZEXa7IU8s0ePUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Hi Alex,

Thanks for the review. I found this via static analysis scanning for
smp_mb__before/after_atomic() paired with non-RMW atomic operations,
followed by manual review of the ipa_modem_start()/stop() paths. As
noted, it was not reproduced on hardware.

Regards,
Yang Wang

