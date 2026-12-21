Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848455;
	b=xcXMo9cFXkZXxnqbn9gsFznyR9AqzAd7gvlgSnftZ/FXytWzKaCswmZbnBxzg3PFmA15
	 wsYfcvhvZahjUW3WY/Wj8NxuE5G+va8AANPr1etza3TG7ndlSTTVMLHV/NcpJbvLV+sTj
	 9tYNsA6sB5S9PclU85L76tSiXKaxbPU3Z9DPyicnJld6q4J+rf4fGkJ5IyqYmpJihnv/k
	 g9zpcQJCC5oVJSgSLwZ3TPZDljykWVXc6xZfQf1U0C2mQ3td91Y1wKtQiHGoy63gpEBsp
	 sx9VGcXbcg9JQCEGyilusdFmRQQI/Vg+9wHCrPGJaEh5RF85BpwVKIrCHRpNzdd0yiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848455;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8lamSc2MibkadfDGDlaff9Gf6iqEzq3qWKaD0eKPADo=;
	b=cegwWNhJZuOr3TmTIw6xMSh9WvHn1Mt7TulzDguIZRpDucZEYeezxJfuXCqQWWXXwx67
	 Kgxy6C1jZLwnPrKJOAoo98oydENROXwJzZnPYDRSprlc/4J3DvSycBTTNkL8+mbExoVK/
	 3kNwSkwYZg31tsmzIfbehdYc8Od5F/qjj7RWh/ViA0PRal3ZpbDMsOiJB6UW+CX1vkE9v
	 B4F/JOEEI+b7vY6zFWFzZEw4rhbi+oY1qeoOG4lGKTEBWItNCz2MTa0TTExJfVQgzrPyd
	 +hFOmxAHs7vHR1a5Kj5ofvcjw9ZD3eJtvK0E9tqyiwmUG+pK56EK66uK+oDp48gEN/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=S+S4CMzG;
	arc=none smtp.remote-ip=115.124.28.194
Received: from out28-194.mail.aliyun.com (out28-194.mail.aliyun.com [115.124.28.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82454606A332;
	Mon, 21 Dec 2026 10:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82454606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=S+S4CMzG
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797848451; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version;
	bh=8lamSc2MibkadfDGDlaff9Gf6iqEzq3qWKaD0eKPADo=;
	b=S+S4CMzGQVztxCFsRGW5EBav6hBba95K6D1Jvtv3gcfqEMq8+EetbMvWAtQB9SSkDjXMe4av//Sy1rcFa4WoqnbHbkkChubt5V/BPw/y0S71dK0s2gG8cqKrKJcckltKM5cw4KWH++SFRPWPFs833adKunYMOZDQieqozaEpJwY=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1313538|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00456855-0.000334635-0.995097;FP=13758599742295715194|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kShHcA3_1797848450;
Received: from 127.0.0.1(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kShHcA3_1797848450 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 18:20:50 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: netdev-bot+sashiko@kernel.org
Cc: Lino Sanfilippo <LinoSanfilippo@gmx.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: slicoss: reject transmit completions that name
 an invalid buffer
Date: Mon, 21 Dec 2026 18:20:50 +0800
Message-ID: <179784845003.757270.7502428389606008409@xiaopeng.com>
In-Reply-To: <179784234816.3147.3955582994654138773@kernel.org>
References: <20261217072118.2322030-1-guozh23@xiaopeng.com>
 <179784234816.3147.3955582994654138773@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

Hi,

Thanks for the review.

On the [Medium] point: you are right that an out of range completion
index is not the same thing as an empty status ring.  By the time the
index is known to be out of range, slic_next_compl_idx() has already
cleared the descriptor and advanced stq->done_idx, so returning
SLIC_INVALID_STAT_DESC_IDX there ends the loop early and leaves the
completions the device posted behind it for a later interrupt -- while
the sentence in the commit message saying the two are handled the same
way was wrong as well.

v2 posts in a moment: slic_next_compl_idx() returns a separate
SLIC_SKIP_STAT_DESC_IDX for an index that does not name a ring entry,
and slic_xmit_complete() warns about it (under net_ratelimit()) and
continues, in the same way as the existing check for a completion that
has no skb.  The low field of zero, which also ended the loop before,
takes the same path now.

The [Low] point is addressed in the v2 commit message: it now says that
slic_init_tx_queue() writes the handle as i + 1, so a working device
only echoes in range values and an out of range index can only come
from faulty or malicious hardware, and that the AddressSanitizer report
comes from a userspace copy of slic_xmit_complete(), not from real
hardware.

The two pre-existing issues (the unchecked RX length in
slic_handle_receive() and the missing dma_rmb() between the status and
hnd reads) are outside the scope of this patch; I will look at them
separately.

Regards,
Guo Zihao

pw-bot: cr
