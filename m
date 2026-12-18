Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561209;
	b=uvh6gr9u2Cr7g+hgNnb/GS79LZJmRjpX7mvn+j5HHkoxyVsLNUNC8ZQT/SpGV1686mrl
	 KdNjnr4QtNfW3vHyv+dM49riRWGzOrSAX/kMR/jqPM/Pcp5ijEIMx+t4BN8TYrzSL7tF6
	 F0mq9T/1UKVno5KNC7r+HNPZ6aGM7BECtqikCPgSD461v8i/64ofpyNnOyogX7ada5tKJ
	 UWO6yfU8NjNb9FFFIOTdjazCTHDQ7Q6gEcVeOgmTr2V2oIPYSHBryCKFuVumPMgu3f/kH
	 LYUPs+yZ6v4NQ0aDjjl8X2XJBQSdViEDRbYOo2YGmcBB3r9Xp0rBQp9r1edD+GAjJyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561209;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=OuXIU94J0BsgJ+TVP27VmwBtxybXqqwfsgo4FDNfi3g=;
	b=x64OY54CjWJZ8av+zjO37L3NsMo724+VZz691Yu2iJxnmSM7Vs2tsI6SH3n7gQYLQ6Ut
	 TV8lE3erfbDJ/Ys8TllW5paGxaUNsBeR2zzpe37NGOQL/JsWN8Lr7+cksAULUDBardcr9
	 obkXVof2bTLUAJJP1akCiQ2eWP5F1KcMCpbRhlwrqGYuz9rAj9v4SWBzxvqFjfQ7szELr
	 YeK6sBzbzKkBYJnlQ7+LQTSoXvtgd5UsPTQu0B38BNEcO33x3KA3v/3eaoS7VTnuJNtwW
	 LYOZjEiw+B5O8dcWV3BPuZiqccwoBkNnWj3EdS0cT5EpQtq+Go9Lnyz02/OF+xsKRfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=permerror header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Q0TmijOd;
	arc=none smtp.remote-ip=115.124.28.218
Received: from out28-218.mail.aliyun.com (out28-218.mail.aliyun.com [115.124.28.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07457606A31D;
	Fri, 18 Dec 2026 02:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07457606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Q0TmijOd
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797561205; h=;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Q0TmijOd0te63N8QB3T78kgb6RMHgcYO4PThLAIm481JoPmAkaxfiaalN6Bj561BbkzHvkjNuddtKe1qrChfYPIA3h4mRBtRfoGoyYJgql2zfg+55QS3j1qtT+y1x9vE1EL70RsU9kEvBI8vJY6nQ01INYzWPvy4xYFbRzpj08w=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08405927|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.03481-0.000622942-0.964567;FP=14331855100037409079|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kQavm3M_1797561204;
Received: from 127.0.0.1(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kQavm3M_1797561204 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:33:25 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: netdev-bot+sinfo@kernel.org
Cc: =?utf-8?q?=C5=81ukasz?= Stelmach <l.stelmach@samsung.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: ax88796c: validate the packet length from the RX header
Date: Fri, 18 Dec 2026 10:33:24 +0800
Message-ID: <179756120428.231150.15239947013575078420@xiaopeng.com>
In-Reply-To: <179756092727.3303.18121788340342476384@kernel.org>
References: <20261218022406.136649-1-guozh23@xiaopeng.com>
 <179756092727.3303.18121788340342476384@kernel.org>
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

 - How it was discovered: an internal static analysis scan of the
   kernel tree flagged that the packet length taken from the RX header
   in ax88796c_rx_fixup() is only self-checked against its complement
   and never compared with the size of the received buffer, which was
   then confirmed by manual review against torvalds master
   (db76e4b3b62c): the buffer is sized from the word count reported in
   P0_RCPHR, while the header length field allows up to 2047 bytes and
   is passed to print_hex_dump() when pktdata messages are enabled.

 - Hardware: the change has not been tested on real hardware; no
   AX88796C based device was available.  The out-of-bounds read was
   reproduced with a userspace copy of ax88796c_rx_fixup() built with
   AddressSanitizer: a 64-byte buffer from P0_RCPHR and a header whose
   length and complement both say 2047 bytes make print_hex_dump()
   read past the buffer (heap-buffer-overflow, READ of size 1, 0 bytes
   to the right of the 64-byte region).  The same copy with the length
   check applied drops the frame.

Thanks,
Guo Zihao

