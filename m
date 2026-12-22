Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908277;
	b=nynJmaWsWQ9hrGqMYn+Uo0rXarOu6h1Ft19HDYZ8WM7lkq/LE95LeoJd9hg7T27Whlsn
	 rTVg7blAPLc9PMc0Fm+HB1Pn23BaEvHsglLwFYFMkqvsiPl2JcYbk3sqpC0k2ELtwFCEg
	 erWLt7fOV7KpjsK6KOfwPzs10/YESI6dPUWFCOmiK72FmGOvKBIKfO5Y3WuU4BaOqlwhA
	 sn0WmPMQTIhHfmnQyhB8iGa7jzrTcgDqZVpcMeMAVRuryYVzu1U6RFO6rHn6v2DMdyR1n
	 1zYOa6k8bU2ESBMFckdXkXkjQLOHseDbjItkG9rt3jTHfNwDg52fZuh6VsvepJqJG/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908277;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=jIYk5envhJk9NVklPjj5P3tNW/AqflS6T7fRbg6PVOE=;
	b=zzmTljWKSMTGIPq7HMVlJh1BWkjEG42EZp20gNMUGCCjFlXjMTcGBgTxmHPGZvafGJMw
	 Y88kHt9x/hIleR1T7iqvZnE0v0yP6j36RUHrCByOGNzMGDTL4/dA2OFioF3rNdIpcs6Af
	 KJlwHYxUvj2VfQDaXRk4C+6XBRehY/W76UqCFw5L0J/9O3Nz1/05w2Bh5yYIXh0Umaclb
	 h11cv0kR0A2vCFbAS+N1IUzYx8C5lDxpPeaglZIz8oMP+qRHNCKjTCwIYIHE2wqhw871B
	 bFVM63L+T4xdEAnMLxi21z8x6H18Y5M70HCv6xrkcggf6yPNNvguobCdldPCwy4Shbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D71760A3804
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D71760A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S21;
	Tue, 22 Dec 2026 10:57:49 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/code-patching: add "memory" clobber to cache-sync asm
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806015.1290947.657587762320126471@otcaix.iscas.ac.cn>
In-Reply-To: <f67fb7ce-ee17-4b9a-b02e-f7c751219bcc@kernel.org>
References: <179784542787.438758.5085458909128796548@otcaix.iscas.ac.cn> <f67fb7ce-ee17-4b9a-b02e-f7c751219bcc@kernel.org>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S21
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOh7k0a2IF6F1UM7kC6x804xWl14x267AK
	xVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28l
	Y4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr
	1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr0_
	Cr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2
	I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8I
	cVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjc
	xG0xvEwIxGrwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AF
	wI0_JF0_Jw1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s
	026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF
	0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42
	IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280
	aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7xRZGYLUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Hi Christophe,

Thank you for pointing out the existing patch and linuxppc issue 480.
Please disregard my duplicate submission.

Regards,
Yang Wang

