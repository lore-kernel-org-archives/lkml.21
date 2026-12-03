Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267530;
	b=ZOb2oGulbYjigMpc4+hvRcz275jVJzg+Ah3S9in1mTpdSxahf2Tcd9CEPD+k8P5VfVIS
	 FNZNZ2rz5W8lUJoASr8V9VQVfnUMExXJ7eaNjLO0JfJCk6C6oG1TbKPYw3KbUHnDT2hEn
	 9RyLvv8M3ItA3oeiQJej12tMeFkhQNBuTyTWxbiQ0Khjl3Pj3Joz5mzoiVQIDaSyL4iJS
	 Lla/pNtJBPnDHb6Dj5dzcwXpzlxGnHxxKqhXi0tItHsE98QTBMaaRZEoEvCWuAT3aZ+6K
	 nIkmS/3Lfm54AGMH95WNoNaO0eb4h4coURxtmq6l+j5xelCwSZ9M2FWHf9XYb0vfX+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267530;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=6wsosxs1CdNI2oBtrhcFYy3fXNiK5+4G1OdBu8L5hZo=;
	b=CHOKxpIzaMgBfOGGXbRvhauJ7xrRMsfduhYHhG4zzZpduwpWBR0rWdPnKKGUomNrQzyw
	 WYHqGRqqGnOm5uIZS1hprOyFSgN+0aL0ZqLNHynVqoTfIDHZaSyhHBSgOHYTU/TYegVII
	 NLY4Dqb0GvQc6uWrOW8E0Bu4RXa+AMkxxax3WixjRczEacbHRGyfFJ1kF1p836foGIJKA
	 NTXjbsCoQZEEocKPxRcDNHckACWiLqR3bi5W9rdCjnq7foquUnIYOJVrxJucAtXjn0lSo
	 DVh5zqAPG9dg9FMy1TjonZYbBW/Hd0Ar/GwTBN3eYmh5kR+iHQewOcsbPBYYFAxeuQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D74B606A322;
	Thu,  3 Dec 2026 03:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D74B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAAXIpP63RBrTFFFAg--.1498S2;
	Thu, 03 Dec 2026 11:11:54 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Zhao Li <enderaoelyther@gmail.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Johannes Berg <johannes@sipsolutions.net>,
	Brian Norris <briannorris@chromium.org>,
	Jeff Chen <chunfan.chen@gmail.com>,
	Jeff Chen <jeff.chen_1@nxp.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] wifi: mwifiex: validate event lengths before copying bodies
Date: Thu,  3 Dec 2026 11:11:52 +0800
Message-ID: <20261203031152.46546-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261121142254.99326-1-enderaoelyther@gmail.com>
References: <20260731141600.2-mwifiex-v4-pengpeng@iscas.ac.cn> <20261121142254.99326-1-enderaoelyther@gmail.com>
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
X-CM-TRANSID:rQCowAAXIpP63RBrTFFFAg--.1498S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYQ7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2
	AFwI0_Jw0_GFyl4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF
	0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87
	Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUouWlDUUUU
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Zhao,

Separate RXBA_SYNC fixes for mwifiex and nxpwifi make sense to me.
Both mwifiex event handlers pass event_body with a length derived from
event_skb, so changing the SDIO copy alone won't fix that mismatch.

I won't resend v4 or duplicate your parser fixes. A transport-side v5
would still need to preserve large events parsed from the skb and handle
a rejected PCIe event without losing its receive buffer.

Thanks,
Pengpeng

