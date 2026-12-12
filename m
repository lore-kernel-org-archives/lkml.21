Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061937;
	b=Ls2PhOM+2yTcP5XjUHhVLzhirQVN9At4vNFdWhT1P2kwG+WqCg7FeoW4omdVU211ZV+9
	 rgwY5eo5s6d+XUq+FERk11ZH6AqPc/BFfvVLBh98RVkKTzK3AhRnR9E9RBlyYGaUeZdEU
	 pnADEw7R9nYOMXuIaWa1YB/JEJrXzmmX+y26hR09MykIxdods2YJRQ/NwdkC1HHcn2C06
	 ZR9ZhU2ri4yu9ax9Wv4nk3vWArA9wEYP3ZCsteLMm8DjoaaJcIayTloco5el7aBy0xLy2
	 b5ld51fc61ykPjmpmqCDYB2qfzjgrmh1Hf25byzHszG45f1yp9Jf2Lwl3STMNq70ETw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061937;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=5Au7ynarzjbGWsaR37cEwTPCKujtGhddFlYv9ditf0c=;
	b=Jb7oqUxdcscPoLgMmz/OVMoGwR7oHHhGiJdZ0gKFEdrxRf5Kl6jXuI48Byvsq8mIFe5R
	 Ip4XF73eyoPpxmk9JyakzHBsbFC5xHK7WSRjTunqNKLmG4gw32JiJhUinNcLDsaVOCn52
	 ZXqaxB3Kn6wxUG/V1FRhgyDWFGZ639d0i6ZUxG5E98yeuQ4IVxuNTCQQvw6a0T5j7xYTz
	 ud0eTPRKkB2LZ3GJShD4GzXbSN5giXMAEnGaULgu4LVO4cjVIrUFNmXTUkobOOyT/eYN4
	 tNOMhPGE4+i6BgXf8MV0U8JZiRBvMI5W2NI4V+BIX59TmgaKMOPKkZivS2+ObaFSDeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=yz1zVfVk;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CEC606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=yz1zVfVk
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jmdv36R9Mz4xNt6;
	Sat, 12 Dec 2026 15:51:59 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797061919;
	bh=7fe1DrlUH9RDZJGqg14RPok/gr4Ubi43th3LJ9UuW4s=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=yz1zVfVkXPn/WqSWYxqYFPW+eMUgZsiPN0onHqxeeqHtShC4MqiPsgtGGCf94+dvT
	 nyY2ZdB4/1ePSIe3zujmAL9jIXc5tkexUqV39Qtrt2uvxsuyRLDvLzCZwmPfbMQ4UG
	 CvMet7NHOeJjb1lxC8f1Q5oVVMMOKIAFTeV6wDVNsemhDPZY1ztFHp6jflRoYaNBHp
	 GnAISxiXLIo+PVT5tWcY6Q1gYno7WUPDaro0qd43ajH2flgder7Pg50Z3F0xYCEIOG
	 DNxYFXQAiPtOVkyGtmzPMd0DNvmJdThSAGRp1f3/gTfMb+tv1tFxabfYYp1V1q4Vr/
	 LSk/A++dA3vIQ==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6BC7pw1N016445;
	Sat, 12 Dec 2026 15:51:58 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Sat, 12 Dec 2026 15:52:00 +0800 (CST)
X-Zmail-TransId: 2afc6b1cfd207ad-51888
X-Mailer: Zmail v1.0
Message-ID: <20261212155200487YqHSQJytuKvQ6ZltWQ4NA@zte.com.cn>
In-Reply-To: <20261210144924.GD6070@lst.de>
References: 20261209221813508XoToKpfkxOEERQV7rRXNq@zte.com.cn,20261210144924.GD6070@lst.de
Date: Sat, 12 Dec 2026 15:52:00 +0800 (CST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <hch@lst.de>
Cc: <kbusch@kernel.org>, <axboe@kernel.dk>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        <stable@kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gbnZtZXQ6IHJlamVjdCBhbiBvdmVyZmxvd2luZyBTTEJBIGluIHRoZSBiZGV2IEkvTyBjb21tYW5kcw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BC7pw1N016445
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Sat, 12 Dec 2026 15:52:00 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1CFD1F.000/4jmdv36R9Mz4xNt6

> The first one is real, the second one probably doesnt matter, but it
> might not hurt to explain why in the commit log.

Both will be addressed in v2.  I'll drop the ineffective error_slba
assignment from the discard path, and explain in the commit log why the
ZNS paths check only the starting LBA, so an unaligned SLBA in the last
zone will keep returning NVME_SC_INVALID_FIELD rather than
NVME_SC_LBA_RANGE.

Thanks,
Shao
