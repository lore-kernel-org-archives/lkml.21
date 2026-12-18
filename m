Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561212;
	b=LB+dKbAlfejSZuqoE8K+XGekJ6Bp35MaMaXqAkg4Rye/HMgF8j8LA9hjQpYB1kl9444G
	 jLckt1SQFo1AlWAdOHaXQu9h+YXgJ//MOIUF8g7S4Gf/tJ+LCbwj0VlZEyeVww9H6Fw+u
	 nr0F+mFr9JYgIl1d2PTUC0tBU9WUxW0b25auco91SHV4skr7K1X8KWW+k5eeG+/VuPgER
	 a4c4UckEIwmItj8ufnARY0PfPXHSiWQRylewcVXvmbipdr9TzxJPyUSpD/CKIenPJLWW+
	 4kact5j9NMQyDPFqBHOY8VQRtkfbLfQCJqo7i9pMxdThPJS+NoTD81tpz67oB7nO6HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561212;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=F/cyjkMRRq+zove1wi57zH1YEotePjvRZU9HhTLGdlc=;
	b=RwH+pBcvU5Zy2BJ8+7yyXojKprNaiGx3Mm1UruZjy6Xxw8w147IPwEItNNLm1G5UTUUh
	 T9LLW429NoCENi2Blds3EkG7hFrzXId0ZxK5+C3/GWay5L42kfjwDNLP/m+iv6yJsmxYC
	 4gjJBfgbL87A9dKt2Py+N6A+Oit9bjRxtiUTodrOcnYkbYf9khXzJIzS3LHY2uat2s5yr
	 jd0zEaYp9mbYVZs8y9FcVTp1kYWJRbBFj2btO+3lr6wqQqizjr3+QcALn0D28In27dLrU
	 mEAy6e1XrtktK6kJumh2pRlg2svTjTfJii0pAoby3woWynLN7+W1RrC6zHDKzeiqmGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=permerror header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=i8Mfmlb0;
	arc=none smtp.remote-ip=115.124.28.197
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com [115.124.28.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCEA606A32F;
	Fri, 18 Dec 2026 02:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FCEA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=i8Mfmlb0
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797561203; h=;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=i8Mfmlb0mVpVKN7sXEfHNHy/rpiRy0BDQEA8H7uuYTKJE12tdW/aQh0Gj/i/Btqe/gEp4oshsWG87CZKXGOCM+YviYNDk94I9TrwhirPWgUk7NLb5QTqgflop5Zrkg60kDPnbBm1fini8crd+9jagD/0UxvpL9QR/iSUxTQh274=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1046724|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0337708-0.0013463-0.964883;FP=17651284189670239348|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kQgXkBi_1797561202;
Received: from 127.0.0.1(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kQgXkBi_1797561202 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:33:22 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: netdev-bot+sinfo@kernel.org
Cc: Andreas Larsson <andreas@gaisler.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: greth: keep the TX rollback inside the descriptor ring
Date: Fri, 18 Dec 2026 10:33:22 +0800
Message-ID: <179756120222.231150.5914807997963165260@xiaopeng.com>
In-Reply-To: <179756091866.3303.11547664594152174813@kernel.org>
References: <20261218022403.136060-1-guozh23@xiaopeng.com>
 <179756091866.3303.11547664594152174813@kernel.org>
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
   kernel tree flagged the rollback loop in greth_start_xmit_gbit(),
   which was then confirmed by manual review against torvalds master
   (db76e4b3b62c): the loop walks from tx_next towards curr_tx by
   adding the loop counter to the ring index instead of masking it,
   so a transmit that wraps around the 128 entry ring makes it walk
   past the descriptor array.

 - Hardware: the change has not been tested on real hardware; GRETH is
   a SPARC (LEON) device and no such platform was available.  The
   out-of-bounds access was reproduced with a userspace copy of the
   rollback loop built with AddressSanitizer: with tx_next = 120 and
   curr_tx = 5 the loop walks past the 128 entry descriptor array
   (heap-buffer-overflow, READ of size 4, 4 bytes to the right of the
   1024-byte region).  The same copy using NEXT_TX() is clean.

Thanks,
Guo Zihao

