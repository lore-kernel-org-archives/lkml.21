Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270212;
	b=sh81/PIzH10kO0i9A3zB3HmJFiyswxDQWYQHZyOpUgFdnLK+Ck2ZTgJ1oVQcN7rxMGwr
	 raRje3peGPvW0VCa5bAMj9Y3KiqbAm5es5Ol0tffIwVe/EKNTGFug7m1AFTE6hacJQTIa
	 2W/MQK3Z/hukLZjc6H9FIyjHIqUs39ZBzP133QhyWHYFHk6x76I+2RZmzOl60bdWVcluB
	 AemKqpETTROIT7wCliT2WFLkHpoirfJ6MkDiD1VNH2+ViJMDNs6kBjsH2M3SwjWiSFdlC
	 WIzNXlFv/j8xo4NLLyLfp/R5fVYqFftWmVnRegx4pfjASqm02Ryox797M1Z8ejj7I8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270212;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=I1+loH2IaPJJcizQvOy2Jqk62PUC8A+MS+tjdC5uDcY=;
	b=TgtXvCTCfiN5/OgQ6PubhRSWF6iJuc86rWe5+VRC6KXV7y1K273qwsVZaGOBMGqU85ic
	 +IP83CWMBYpLNSRp9YhvxWUz6+QvWCYd+vGDiQwZnYl0da+a7X8WbtopjnOiyKid2n1ca
	 K7r6OT39tCToYZkN4k7e7fWSWKCh9AwKJYf0kwkHWeGpsBueY2vpT7mCkviZzvbnij0KP
	 BwjSy2UQklb3KXO7fatOvs2IOK7ISXK12baiRgWaEYQrgzdbV0zkjaWhdNJauVUnf73S2
	 TSza5z/+5nJG7TfcZRyxI9G1WZpZztNU+1nbLh6OgQfaupC1P6fPB/Li3NgXzZTjRDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139D8606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADn9pd26BBrA95FAg--.15272S2;
	Thu, 03 Dec 2026 11:56:39 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>,
	linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i3c: master: renesas: reset xfer status before each wait
Date: Thu,  3 Dec 2026 11:56:37 +0800
Message-ID: <20261203035637.68466-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <236829b5-1bd9-44ae-ad05-71e0ea183fc8@tuxon.dev>
References: <20260625030357.87402-1-pengpeng@iscas.ac.cn> <236829b5-1bd9-44ae-ad05-71e0ea183fc8@tuxon.dev>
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
X-CM-TRANSID:rQCowADn9pd26BBrA95FAg--.15272S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYs7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7AKxVWUAVWUtwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW8JVW5Jw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcS
	sGvfC2KfnxnUUI43ZEXa7VUbjQ6JUUUUU==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Claudiu,

I based this on the status field, not on a DAA failure on hardware.
renesas_i3c_alloc_xfer() already initializes ret to -ETIMEDOUT, and
the timeout paths also mask and clear IRQs. Reinitializing the
completion is not by itself a reason to reinterpret every DAA result
as an ordinary transfer error.

I don't have a test covering the DAA cases you pointed out, so I
won't pursue this change as proposed.

Thanks,
Pengpeng

