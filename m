Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494859;
	b=eUPM+ezM9EHf1NmHBmwtKrqcaBor11JczQigFZpuEW8fz4z579iJNyAat9rwReGz0+3M
	 BRULoqQ/8lgvmiPeS0jIVrG/ijRJgmlkuCfF/YkD420XC9XZIMUshqdXNXFDv5KZ8akxN
	 N2mPLv7/bhKGNrPY0fgfJFv7rcBHl/vfivehKl7ta0cUMmjDVLVwcVibHXJp08k9j0S0L
	 JMe9ZRCzVMY84kOpLQuVIJy00GSHCN4+WwErF0Lr2wgmdUxFsR2aKKHWcNXZk6bFtp31G
	 3Y00uUpVjK/3fBMW7zkrh1VprH3yfz01OsJZAVdaYBy5WCAQZiz902pjPPrt0jAjurw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494859;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gF/rRQOh64xxOSn4mAsfEmTpL+EeSCWsTSe9a+oW1bY=;
	b=x0/a4UP/cJFTVt14y/KJYzkvP8idJB3KAJjt9p7TeRxlll4oWVfYNAeN8G6q4mRd9S3b
	 fIDAKvA0TjvQ0H55UWQSi0zY+M4qAuxoZQ4kc8A/L7oDDjZdnU7/qTCXy3yLb/mz5+V7I
	 WsEysYXkAMTjeffKn/+2Dm/P+OBtNsEiXj5uxPbf7gpTWmC5b9j+vebPWqowelL7Ai7gi
	 /f+0w/AyYEJTOcsAkhgxmw13pOszpBrSxxKtACRioiWTpb3BNsS068T5b+8aFdob4rURk
	 9UzTRL7El6rHKbGIQyOaqVgHpsFxS1KCVQpDZkT9goTIv457hf4UH/UdHmGdnp21htA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=u5jinLNe;
	arc=none smtp.remote-ip=115.124.28.51
Received: from out28-51.mail.aliyun.com (out28-51.mail.aliyun.com [115.124.28.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C159D606A334;
	Thu, 17 Dec 2026 08:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C159D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=u5jinLNe
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797494853; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=gF/rRQOh64xxOSn4mAsfEmTpL+EeSCWsTSe9a+oW1bY=;
	b=u5jinLNeqNxXyJuANoXcytil5R6cijlyV8w8Yn3NPEcfMVvk3g9D8j+znJJyYT/XQpe/xGcnwzXolX2zvgDGgPMYeTgxpV32Ui0/+HI+OrAcMu97ahFkKTKgJ6c6k8FRY3mo3idnxLbxH6mJ78xet+f45VJLaXRMIhuib/Zqwko=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07820772|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_social|0.0159543-0.000303966-0.983742;FP=9575425849024841851|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kPyVcFQ_1797494851;
Received: from 127.0.0.1(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kPyVcFQ_1797494851 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 16:07:32 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: netdev-bot+sinfo@kernel.org
Cc: Arthur Kiyanovski <akiyano@amazon.com>,
 David Arinzon <darinzon@amazon.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: ena: reject RX buffer lengths that do not fit
 the RX buffer
Date: Thu, 17 Dec 2026 16:07:31 +0800
Message-ID: <179749485141.2814839.4505914720159325101@xiaopeng.com>
In-Reply-To: <179749244772.3303.5032816609900267833@kernel.org>
References: <20261217072119.2322363-1-guozh23@xiaopeng.com>
 <179749244772.3303.5032816609900267833@kernel.org>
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
   tree flagged that the length in ena_bufs[i].len is used without a
   bound in ena_rx_skb(), which was then confirmed by manual review
   against torvalds master (db76e4b3b62c): ena_com_rx_pkt() validates
   the request id against the queue depth but not the length, and both
   the copybreak path and the build_skb path treat that length as the
   amount of valid data in the buffer.

 - Hardware: the change has not been tested on real hardware; no ENA
   device was available.  The out-of-bounds access was reproduced with a
   userspace copy of ena_rx_skb() built with AddressSanitizer: a
   completion descriptor reporting 4000 bytes for a 3648-byte RX buffer
   builds the skb with a 4480-byte frag size over the page
   (heap-buffer-overflow, WRITE of size 292).  The same copy with the
   length check applied is clean and resets the device.

Thanks,
Guo Zihao
