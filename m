Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098538;
	b=jxlhKU9tucLLpTIbqFWjaJBSttH5CVwsmoUvcg1tw7yC2ge4jhdzV4evUgnVj33z77q6
	 EO7WU96iFMhmxNhp4xVzC+BPSunXsIl5bMwD7biDvCLBmMiOx59ucbZD6PPdnWOFBGjr3
	 7T21J3OQRg9ZSakLAC3VA/nzERVIppp3oRDXmFtRisKq2oM8yj5bk6OORl6gSJgZNPBwM
	 z2EjMJFkj8Ye/vC4R/PPuzskwaRM6+l9scilt3hrnXdLiqe5E6RyfHXMB/Gu+ow2iBTj1
	 jlo4h15FoKJ1Ml1ybuSodSoKfdGUo7jv00MUDV9Ni8zTMrizsyxP5Q1UiBMnAISU4Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098538;
	h=DMARC-Filter:Received:From:To:Cc:Subject:References:In-Reply-To:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Vl/3ukrXAQX+RO+WDvZ+ybEquSQQLBD2qdOWTisVH6U=;
	b=buVM74E5LjFwlYl5rNODDEE1TDvSToHocW9gIctfnLSzG4DloATS4q47Quy1w/6R1XTx
	 RIe77UBYLifSo+/1RI8xyL0yLXzHR83uLnKXp5L0TgRVNQ/D2OZl7dnWI9x5pEjIYjELF
	 cbDIOgva5nJknJogKGoLoZ43ogZcwtS3ngJUZOKFQkhxXWFZE6Ban549mVKEnzmADFVed
	 j+4jbpQIqKRqyUJ1y/sJaL9Whpx9NwP2G4PrhzKAAg34JrauNQ3YFbeXv383z0RFron2x
	 K/ITavNhrruJPbxEYnV0GbJEc7nnJukIBkMMcxuiv59zq4O9GLtDFcMUgqmaYHImSLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0818F606A31F;
	Thu, 24 Dec 2026 07:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0818F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowAAntF9dzixrEbbGAA--.18777S3;
	Thu, 24 Dec 2026 15:48:47 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: netdev-bot+sashiko@kernel.org
Cc: cooldavid@cooldavid.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, kuba@kernel.org
Subject: Re: [PATCH] net: jme: replace smp_wmb() with smp_mb__after_atomic()
 in jme_stop_queue_if_full()
References: <179782946957.3834726.2329080068939711782@otcaix.iscas.ac.cn>
 <179807789401.179043.17726474774936528640@kernel.org>
In-Reply-To: <179807789401.179043.17726474774936528640@kernel.org>
Message-ID: <179809852140.2423894.8854998170586414607@otcaix.iscas.ac.cn>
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
Date: Thu, 24 Dec 2026 15:48:47 +0800
X-CM-TRANSID:rQCowAAntF9dzixrEbbGAA--.18777S3
X-Coremail-Antispam: 1UD129KBjvdXoWrJw43Wr4rGFW8uw43KFW3ZFb_yoWxXwb_ur
	1DKFn8Gw4DXrWvgFWDAFWFvryUKrWUZr4UZF9Yvws3trykGrZxuws09w109347JayrCr4x
	KwsIq3yrCw47CjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbkkYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r18M28IrcIa0xkI8VCY1x0267AKxVWUCVW8JwA2ocxC64kIII0Yj41l84x0c7CE
	w4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6x
	kF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv6xkF
	7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv04
	87Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280
	aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14
	v26r126r1DMxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67
	kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY
	6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0x
	vEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVj
	vjDU0xZFpf9x07bFT5LUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

I agree that the posted patch covers only the stop side. I found the
pattern by static analysis and missed the ordering needed after
atomic_add() in jme_tx_clean_tasklet(). The following smp_wmb() in
jme_wake_queue_if_stopped() does not order that update before the XOFF
load.

I recompiled both versions for arm64. Only the stop-side barrier changed.
A reduced LKMM test still allows both reads to see the old values with the
posted change. I have not reproduced a TX stall on hardware. Please
disregard this version.

I used AI assistance to prepare the original patch and to recheck the
review feedback and draft this response.

