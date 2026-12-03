Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270005;
	b=g9zQaToUNpLelBdBMRpcppcxLPTfVJX2BzZ43n1bi3jin1UCbvJT0VtJSZav+jOE0FJd
	 qmW0uWXqlIKoRLeYsQri+8vRo57v73bqUoJhKL8faaWRlzLMnfhXiPudVJ/7O2JAmRRZ/
	 652zOMLh/MZ+ns3ZbAbGfvN4cBOg94FybfIouC7HYFL+OIj8HJ/dhn6M6DhQJdffxFNbv
	 +Gf8SfnP/WzHCE8/CQViMELk4aD8z37KnwIdwAL9F3+iI4eiY7Q7qdDaPqlY58SIUGyoF
	 oC12tDk79PJ5IK+0wNlVzmZb7RCkykAT4jL/4v9xsUEp7MkoN/I31skW9B0dtqiqw7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270005;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=LD3EhKaX6jUxhHPHnZ/7h2TCoSjAfs7irXiWgd8Upio=;
	b=cHpxJTuT743Q3TmMo2MwobGJrKAZKmJteyfs9DhkawVIRxNHHuwX/Aq3Z5vV1ERwWVVG
	 bEtS8XDQI3PfY3Y5pqzqoh83TcU3jFLhFbqk4U9QXmtW+PFYjIIUdRhiXI7HZoQTSE7Zv
	 Iho3Wd18GlzfEYn+55ZGiesbEZRmm1WgPKtbQJl9g42GQDVPpTstlsE4EvKG2Ele/93fk
	 K8H7TJeU6YFEd1ZT/VzFAVreZIkdEZmBxc44WMxpLsbX+rgOwO880/WYz+3vsgTWIABv/
	 OS2MLo/BMlMw+QxUdTIPd+Prg1+/PCDn1boUphlecPvHFF89VIfmcaRMY90zJ6MjlYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6111606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6111606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADn9pey5xBrC9RFAg--.15240S2;
	Thu, 03 Dec 2026 11:53:22 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Lee Jones <lee@kernel.org>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mfd: tps65911-comparator: fix sysfs file creation rollback
Date: Thu,  3 Dec 2026 11:53:20 +0800
Message-ID: <20261203035320.66922-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20260701220418.GF2108533@google.com>
References: <20260615065051.73111-1-pengpeng@iscas.ac.cn> <20260701220418.GF2108533@google.com>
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
X-CM-TRANSID:rQCowADn9pey5xBrC9RFAg--.15240S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUU5i7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r
	1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij
	64vIr41lIxAIcVC0I7IYx2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr
	0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI
	42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7VUjTKZJUUUU
	U==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Lee,

No, I didn't copy Jorge Eduardo Candelaria, the original author, on
that submission. The probe programs the comparator thresholds before
publishing the two read-only sysfs files. An error publishing a file
therefore isn't evidence that the comparator itself can't work. Nor
does the order of those two calls tell us whether both attributes were
intended to be mandatory.

I won't pursue a change that makes probe fail on that assumption.

Thanks,
Pengpeng

