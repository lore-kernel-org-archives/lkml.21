Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269660;
	b=LIKCAzjhO8rLcDcaZ9GU98b4LRH6ojC/AVFg3tcRTsVPlfAg3eZBCjYjVswidljH86ec
	 pIfAO0YYTRLtmibb9HJj9WSlMRvklGnfxc1gngQeC8X2yQAGKo9c+S6RtMQjn/aAtqXbC
	 hdQY8GlDi9Jv3NzurqGEZNOj1sewb7H9WipRscXgkw/Ib+1M0zggXCpUe52sJl3mJXVuQ
	 YPs4905oju3HTFZuU1Po+Hzn6ER8lNaJ2twYqM6rPBJtmIZTxMZDOqfdtbtlAG+BzPf6d
	 Kahn++nypyjiNs8PbL8RCCx48zI/dYuNloePaIbQkPYFQi6BUdI8uLLOeLHOXvUS96Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269660;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=Z/IwhPkh7CdpfKHak+j5wAZzNNJCP1O3XxzHX1sHBEY=;
	b=Q54iAZXqjX1sWHkCz1P65LJLk1oyP/yN2RoDUPOiB+vAAeyds4ZF7fU9fn0J7FULRRQ3
	 oIL/bZyMkOdN3Li8dY2EunoHRekAP+7Pe0p7QokY++DnoKwULGP645OOFr4M9wMbUkQfD
	 UpRZP0659ppgTqF4v6n9qWtINkjv80kcOxOcZQm3Rda+N0Cnax9QsAYLRMRkG1R22DsVU
	 IBPDRSvrVA0MW5puy6WemX5I7eBDmCQy39dClq8uhs0HqWrKxJw2xoPTa071H8oI6CT3k
	 F1d2EAXxRC9+LzyFgBY0wJIR0CDJ8kseHHbT+HPpZ81oR0W2eOhTnaFZcnNT08ZKRKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00E0606A333;
	Thu,  3 Dec 2026 03:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B00E0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAAHFZZV5hBrD8JFAg--.1918S2;
	Thu, 03 Dec 2026 11:47:34 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Brian Norris <briannorris@chromium.org>,
	Kees Cook <kees@kernel.org>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: mwifiex: validate rate scope TLV length
Date: Thu,  3 Dec 2026 11:47:28 +0800
Message-ID: <20261203034728.64216-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20260715140146.GC56330@francesco-nb>
References: <20260706091346.76985-1-pengpeng@iscas.ac.cn> <20260715140146.GC56330@francesco-nb>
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
X-CM-TRANSID:rQCowAAHFZZV5hBrD8JFAg--.1918S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYs7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWUtwAv7VC2z280aVAFwI0_Gr0_Cr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7AKxVWUAVWUtwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8Jw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcS
	sGvfC2KfnxnUUI43ZEXa7VUj9a97UUUUU==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Francesco,

My report was based on source review. I don't have a device trace
or a firmware protocol reference showing that supported firmware
returns a short RATE_SCOPE TLV. I'll hold the patch.

Thanks,
Pengpeng

