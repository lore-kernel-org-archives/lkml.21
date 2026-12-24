Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099730;
	b=IG7jsCv75Ju0KFgS2GkKXms84JC+bgX6CMCXucu3CQlRZIFJktUGbsQ++khW0AsUhd0P
	 5KnVXBFaOG0PtYgviSWD0u2ala0FObB8r9u4Jmo3oNt+TIm687BMIoS0jN+V/XMnKBR9h
	 gocFsGwlw9/9P/ov4fHE8IUD+2syvJGKCZNkbnAIuUgxSbYqPuU4ywcAj2GTGmgAppwbO
	 scuM1Gf4mXzZdAbJ9Z8vSA8+D7VlD1SjpDuweSMTy3quKyZ/bp8rdz8UFKFiBsAXMiq5p
	 /9aa3T6aO0RoCF0h8xubfDqfBja3dJBJ6sLih9PzkhmIHocWkg2neajy7QkJI+poKWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099730;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ulEXSVdV1B2f6JGG/efrzufrTAD26X0NskFuPXtHmZA=;
	b=HAnGOasLHqqkrbI7I/b6VxB7YU4iM17LGh/xrl2j/6FSWwjt1ENHTvlEkOWGZ5OrhuFu
	 O12C5XvO9Niu46XibzXq+7NRBmzyKyrhdqQRHEwqfxkTThuW21mXwpyXu1R1bhbpTEzDC
	 FkjIf15OBWmHPwTa3MwBP1h1FE8HEoySzCghz1BcKv/NoJwsmpkgLcgXnxqpbNeDqHtGj
	 bYrzer+T/D0jpeDoPdrr3oEitozsDrFVhEsYUhXQMLANsAReygcDKgMvgZdLcVu/oG+NC
	 rA6lfLm4mphTtSc7MswcdLLzyPGBf1diAnS9O0pQ8G3El6+R4lWUeCdFwfM4cUeOTKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAF7606A320;
	Thu, 24 Dec 2026 08:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DAF7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowACnMV0O0yxrEPXGAA--.18067S2;
	Thu, 24 Dec 2026 16:08:46 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Francois Romieu <romieu@fr.zoreil.com>
Cc: Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
 Hillf Danton <hdanton@sina.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net v2] net: sis190: replace smp_rmb() with smp_mb__after_atomic()
Date: Thu, 24 Dec 2026 16:08:46 +0800
Message-ID: <179809972642.2481829.11075687678287481033@otcaix.iscas.ac.cn>
In-Reply-To: <20261222220132.GA762178@electric-eye.fr.zoreil.com>
References: <179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn> 
 =?utf-8?q?=3CPH0PR11MB59027BCD57E54E92FE0BBDD1F0592=40PH0PR11MB5902=2Enampr?=
 =?utf-8?q?d11=2Eprod=2Eoutlook=2Ecom=3E?=
 <179790806013.1290947.7903106532099804083@otcaix.iscas.ac.cn>
 <20261222220132.GA762178@electric-eye.fr.zoreil.com>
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
X-CM-TRANSID:rQCowACnMV0O0yxrEPXGAA--.18067S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYQ7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j
	6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr
	0_Gr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWl
	e2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI
	8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwAC
	jcxG0xvEwIxGrwCY02Avz4vE14v_GFyl42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2
	AFwI0_JF0_Jw1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF
	0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87
	Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUxeHqUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Hi Francois,

You are right to question this patch. On re-checking sis190_tx_interrupt(),
the reclaim path computes queue_stopped before updating dirty_tx, so
changing only the stop-side barrier in sis190_start_xmit() does not close
the race.

I am withdrawing v2 while reviewing the full stop/wake protocol on both
sides.

pw-bot: cr

Regards,
Yang Wang

