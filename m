Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783763;
	b=TvzkYfGsn09LffkYxtBlvil0haH9VW6kRHlBKWa2qTc/EuGKMaXjbzxlWk4cEh+GH6uy
	 t290GJLIJ36wGpef0mYlC3jDD0szF2QxgtSPfiLKN0DR18Ao90tumqZsoc7sQlksTP2UU
	 CvY1g5BbAKDzpRmODPPI0t5NiyP63KcWEMrW5rPI6/CWT9D/Cc58stCWS+Mb5aiKyUeTh
	 6t5oA5iDb7PlVOkOIQLm3NisphmY9z414BBFTKxxMZBMiHQKEYhQMx3hp/OIiYY0s8daI
	 Tz4MAOj41cwxxWi4V9f6xFbu7N3Isbnd5C+Ia2/zcfar1AQ1eNFdBQUQAX3NpZJKZsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783763;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0MVettzIcGy5+9mdo1yfV1/xDOf1YHhJQQXYNmNL7xo=;
	b=EZAv4s4ioYFHbgPab4NI3BBFJiUnB42BGcZzc7QDTivjOpLmcYGvvswROBpQF91vdh3+
	 j9YiHBHlLTkisznlTTX1v44hxG9gwKaQmxHUqQJWZVWudFKAKi5lMKIKQdVHbmUH6Bs1m
	 jxcgcUMzgjdIy5xm1w98tGkqPTtTkD5Og4AyZrNRjcfHHxZuijmNUuAIogHTE8SgpzEXU
	 O1qHGHt/MN0Zr38Nj0TgWR3HwVfcWZSUKj43mIEwra2BbcROvPiedV8CURhYE293RDsjh
	 iK9KcNR+WxfISAoJF9FXr8hci2Yh5pP5RaMWIDa3T9/g9FALZ6THHr+uan0HcXGl76A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=pass header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=oS6bDssH;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43235606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43235606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=oS6bDssH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=0MVettzIcGy5+9mdo1yfV1/xDOf1YHhJQQ
	XYNmNL7xo=; b=oS6bDssHfTPvrtNtCTWuI0XoYO9iiWxkv7SxkfgYmGvKVv901W
	+2DYD+nLaBHz76PEhVoZk4OZU8291Zq+t1SqNLQbdlkGiSAuZFePW05lVBgjIySX
	+EYcknZyvAXIUtnNB4/Dr1iaByy/UNVa7lx098n5pQ+M5jDRF3osP7wRQ=
Received: from E0002472LT.eswin.cn (unknown [10.12.96.78])
	by app2 (Coremail) with SMTP id TQJkCgCnYRt4vhhreAgEAA--.18107S2;
	Wed, 09 Dec 2026 10:35:37 +0800 (CST)
From: Xiaofeng Yuan <yuanxiaofeng@eswincomputing.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>
Cc: Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nam Cao <namcao@linutronix.de>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] riscv: kprobes: simulate nop and c.nop instructions
Date: Wed,  9 Dec 2026 10:35:36 +0800
Message-Id: <20261209023536.1129-1-yuanxiaofeng@eswincomputing.com>
X-Mailer: git-send-email 2.31.1.windows.1
In-Reply-To: <20261020064136.665-1-yuanxiaofeng@eswincomputing.com>
References: <20261020064136.665-1-yuanxiaofeng@eswincomputing.com>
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
X-CM-TRANSID:TQJkCgCnYRt4vhhreAgEAA--.18107S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYV7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j
	6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxV
	W0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAa
	Y2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4
	A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY02Av
	z4vE-syl42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AFwI0_JF0_Jw1l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYx
	BIdaVFxhVjvjDU0xZFpf9x07j189NUUUUU=
X-CM-SenderInfo: h1xd05xldrwv1qj6v25zlqu0xpsx3x1qjou0bp/1tbiAQEQE2sYMTwNPgAAsO

Gentle ping. Adding Masami Hiramatsu (kprobes/uprobes maintainer) in case a
kprobes-side ack is needed; He was not on the original submission. Both
patches carry Reviewed-by from Nam Cao and still apply cleanly on current
linux-next.

https://lore.kernel.org/linux-riscv/20261020064136.665-1-yuanxiaofeng@eswincomputing.com/

