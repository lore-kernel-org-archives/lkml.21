Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494859;
	b=Hh8STJFeGbEZHf7N3pe6TuBLMtjgwwms7OxslhFk/AOkfkdaXEnwwHH4T+sKWPsuk0nJ
	 uhSWz/odZ+p6QGrNcebMf6sM1mnlxxWEe8Hncv7fHh1zAvM1NwJz/0NN+GjGtEW4ihiyT
	 UAn0cu+wvZuRqxEMhxkY/lESwN6UtdodDZA0duGsLcv9mL4FXTHIBok4shOtE0QKzOkxl
	 oXHAQn7auEd7C3ZaTBJsDu/fEHUjzV3R9enhzn4b4510I2r6s62IW/K75v2gr4eizqZi1
	 b2EIhymP95QQDIqQnQUCB5EeZnYYv6J8LRTzINZHPgroBJAF7JJIZyWkKFlAiUgsdUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494859;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=IPzRVMcFZHRb5f9TE4YktGL7/2WieQ/1CMs3pvol/cM=;
	b=pXtj4gKMaWkfrdMkZ5lXUKcwiW8Fuw89v9Ibt5SvPppaxzbT+CdxH69mU/KLqD1Cbd66
	 8HqMFAOA4K0Ck0gLyox5oAMsyeE9t6B0f4WhUv0XjKriayiZwHpcx8lwwTiIZ3yBHszLJ
	 H8h9JlH27v4o4A6DtvcevIcQ4BqfhO6vNUQDJTKMvrehlAHiRjJGoaVKfuhxzW5+COj7M
	 wUdIs2VtAdEseOBx49fvJ6sGGvChrqyONKnB5jSpBH36tDkJ0BJfthRYPMdbDRQ4BelAI
	 gdQ+/f9Tr+EMygQn+Imw6H/egfjmDLrZMaOpcBdxWGXXFKR78KAz9yJS62DrbEcI8fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=ttuM6a71;
	arc=none smtp.remote-ip=115.124.28.195
Received: from out28-195.mail.aliyun.com (out28-195.mail.aliyun.com [115.124.28.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1963606A336;
	Thu, 17 Dec 2026 08:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1963606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=ttuM6a71
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797494850; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=IPzRVMcFZHRb5f9TE4YktGL7/2WieQ/1CMs3pvol/cM=;
	b=ttuM6a71gimAYXqvA170DFYg4HQdq1tG7+1xuFMj9cLZkXrulveXi99fmguoBavbldcA8aINB4fZBfyuf3ivabN/RqRCDT9vrL83YIOlGM4vrho4TYtr8ugiNxVgKQvQJk1jDi2XfxpFdcVAIf0tuuXjMgDER6Su3Kasx3O5L5Y=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1164108|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0137383-0.000366727-0.985895;FP=11454567356773238390|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kPvswXx_1797494849;
Received: from 127.0.0.1(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kPvswXx_1797494849 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 16:07:29 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: netdev-bot+sinfo@kernel.org
Cc: Lino Sanfilippo <LinoSanfilippo@gmx.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: slicoss: reject transmit completions that name
 an invalid buffer
Date: Thu, 17 Dec 2026 16:07:29 +0800
Message-ID: <179749484909.2814839.6603652329288149469@xiaopeng.com>
In-Reply-To: <179749242947.3303.3491775114715261469@kernel.org>
References: <20261217072118.2322030-1-guozh23@xiaopeng.com>
 <179749242947.3303.3491775114715261469@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi,

Thanks for the reminder.  The two missing pieces of information:

 - How it was discovered: an internal static analysis scan of the kernel
   tree flagged the missing bound on the completion index in
   slic_next_compl_idx(), which was then confirmed by manual review
   against torvalds master (db76e4b3b62c): the index comes straight from
   the status descriptor written by the device and is used to index
   txq->txbuffs[] in slic_xmit_complete().

 - Hardware: the change has not been tested on real hardware; no slicoss
   adapter was available.  The out-of-bounds access was reproduced with
   a userspace copy of slic_xmit_complete() built with AddressSanitizer:
   a status descriptor with hnd = 0x101 makes the driver index
   txbuffs[256], past the 256-entry array (heap-buffer-overflow, READ of
   size 8).  The same copy with the bound check applied is clean.

Thanks,
Guo Zihao
