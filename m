Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098538;
	b=zb5AIU5yPuEgHoVeafKdt1FT+n/WtU9RfeSsLoP0bW7m2o3tF91tnKVnf4A/9Q1JMwt2
	 83pXo1QU4wGwESbSureNSjfONO0L7vHHD7Pkr33a75+yeoPA0a94HcSkABOJWJ4ZIKbf9
	 AIOKd2JVVF+rufT/kV0aVkuT7crfM0iebEkUya4qCiKQjhZqC6ztSHYYaziKu/2ZUKXCH
	 BsHWU7VPLCzcsdMpSnL5LFhDrRInMbrkRmQi2i2KDRfAzo4ZaHqszxRIMliEKt9Al0XjG
	 ZlhpBSOkEGXZIKUN98b/i1FUvKUSxR6Az8vgpGJsmjYyp0OKbCFM4vKZLU2Aecf8b4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098538;
	h=DMARC-Filter:Received:From:To:Cc:Subject:References:In-Reply-To:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=vFtejzBEPqqI1g3JJpovKDga2VCzX8440mBWOj0N9zg=;
	b=YgUHmnEGRuL4lefIWBEgNgUeGbO5Tsv0PKFkKAl7HrZtFoFz7dqtwsgZ4mQoSwoz8fUh
	 /aLZzWjORHNgf7xchbjt0uFdYvBvR1sYmswyJ+YMsvi87n4aXmmCLlVCvbvXftwO+pjYY
	 FguoNZHgSZYrGJ1KgnZWjCP48+wTLWDu7qyn/0BMIJaSiQBvWU6vIxjeWuE/F0yt9V4fU
	 037Ik8grX1CAlh+gY1uq90Oni6VQ0oeHbpKEGSsNt27gZ4/xT3CxDjQZG71uPA2v5snPU
	 VZafSMDqY4WkJFIFlhVD7C0gMC6QhLzv5o7vkmmTp2Cz9x4Eth3uBGCTf0aGuGvP52Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0A6606A320;
	Thu, 24 Dec 2026 07:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D0A6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowAAntF9dzixrEbbGAA--.18777S6;
	Thu, 24 Dec 2026 15:48:53 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: hdanton@sina.com
Cc: romieu@fr.zoreil.com, jedrzej.jagielski@intel.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net v2] net: sis190: replace smp_rmb() with smp_mb__after_atomic()
References: <179790806013.1290947.7903106532099804083@otcaix.iscas.ac.cn>
 <20261222220132.GA762178@electric-eye.fr.zoreil.com>
 <20261223093617.666-1-hdanton@sina.com>
In-Reply-To: <20261223093617.666-1-hdanton@sina.com>
Message-ID: <179809852384.2423894.4559500288364127354@otcaix.iscas.ac.cn>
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
Date: Thu, 24 Dec 2026 15:48:53 +0800
X-CM-TRANSID:rQCowAAntF9dzixrEbbGAA--.18777S6
X-Coremail-Antispam: 1UD129KBjvdXoWrCw1Utry5uw4fKrWfWw1fCrg_yoWxWFg_Ka
	18K3ZYkws0yFyqgan8Jr4aqry7Zay5Ja4UX3ykZw42qrykJFs8ZanF934S9Fyxt3yrAFZx
	G3y3W3yqkr9F9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbHxYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2
	IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
	kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2
	z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4
	kS14v26r126r1DMxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kK
	e7AKxVWUAVWUtwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jOR6rUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Thanks for pointing out the completion-side snapshot and for the reference
to the wakeup discussion. My static analysis focused on the stop-side
recheck. Both v1 and v2 missed that sis190_tx_interrupt() computes
queue_stopped from pending before reclaiming descriptors and then uses the
earlier decision after updating dirty_tx.

I confirmed that only the stop-side barrier changes in the arm64 object.
That does not address the stale decision. I have not demonstrated a
hardware stall, and I am withdrawing both versions.

I used AI assistance to prepare the original patch and to recheck the
review feedback and draft this response.

