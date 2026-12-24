Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098538;
	b=vdjEp1M4NsO/i3IIVZnS3HlCl3LPlrplLPYE666JphxyTQIa47NON3ozSjjhoL+cYQjP
	 60e8OmPa1QtDcJ7Xueo6CUUGYAsi2MWAOBXYVlyQRympNt3D8IV1AvLd3pahFIOXWobiu
	 FtMARsY0SEYtg1BE4B5jgSz5R+IOsdkE/jlDcWYkNwwj3m8r7utbMP8XW/wRJKt42MXrP
	 4oIjSMFfaghWisx7MMvAen4tqx+HzcNC8w7lO/p/cA+ebgehnRLd5b2KuX7g1S6Ot1B/Y
	 widfNqu84LQEEg3FjAzAKjs6ahdsfGzEO2btI8NarD/9DFxRA6jeQaxIdPBU6ZHJYeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098538;
	h=DMARC-Filter:Received:From:To:Cc:Subject:References:In-Reply-To:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=U6EW1fgeQ/i0PYI0ExmVBN17G4jiqedWSEewlSbOuCU=;
	b=cJYbrqulci1yMjy7BzUuPhES/pZAJ8Jv99g8wjHTNIcIoQM2uM+vf5rqc3mHGuNEmugn
	 RHxvDMsuBg1ouHRCB28sKeO6LqhG7uAArTa4/miKxbVGb6eZ9bzaDo89gWmsaNThqDJdS
	 9/OrKOlZdQiCtBqAwj//M8rUTNe4nsJ6RVefyVmwvRAq4wl2oN/k1A+0FoLWGb8yUwMkm
	 OgIiDtfeWDdjvFRNMoowQv+od2WierA9xwPyRRdcEdELJFxQNRoK16sGnK9oFTRI0HWeM
	 pXRpiyv6pbffMH7qQSPNBCTRvQOEu1o/bwqHnSj71oXW1vbf79B05an+2vinHGozcSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F53606A321;
	Thu, 24 Dec 2026 07:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F53606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowAAntF9dzixrEbbGAA--.18777S4;
	Thu, 24 Dec 2026 15:48:49 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: netdev-bot+sashiko@kernel.org
Cc: kevinbrace@bracecomputerlab.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, kuba@kernel.org
Subject: Re: [PATCH] net: via-rhine: replace smp_rmb() with
 smp_mb__after_atomic() in rhine_start_tx()
References: <179782946958.3834726.11712716810685720988@otcaix.iscas.ac.cn>
 <179807789522.179043.5712341170393699984@kernel.org>
In-Reply-To: <179807789522.179043.5712341170393699984@kernel.org>
Message-ID: <179809852226.2423894.2003695048909727583@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 15:48:49 +0800
X-CM-TRANSID:rQCowAAntF9dzixrEbbGAA--.18777S4
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUO37k0a2IF6w4kM7kC6x804xWl14x267AK
	xVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2048vs2IY020E87I2jVAFwI0_Jryl82xGYIkIc2x26xkF7I0E14v26r4j6ryUM28lY4IE
	w2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84
	ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2
	z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcx
	kEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v2
	6r106r15McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64
	vIr41lc2xSY4AK67AK6r4xMxAIw28IcxkI7VAKI48JMxAqzxv26xkF7I0En4kS14v26r12
	6r1DMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7
	xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xII
	jxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw2
	0EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x02
	67AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUY17K3UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

My initial static analysis missed the completion side. In rhine_tx(),
smp_wmb() follows the dirty_tx update, and the full barrier in
netdev_tx_completed_queue() is conditional on BQL and a nonzero byte
count.

With that full barrier absent, a reduced LKMM check still allows both
reads to see stale values after my stop-side change. I did not reproduce a
hardware stall. Please disregard the current patch while I recheck the
complete stop/wake protocol.

I used AI assistance to prepare the original patch and to recheck the
review feedback and draft this response.

