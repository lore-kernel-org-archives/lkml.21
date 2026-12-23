Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041128;
	b=ZRszAfC57aYWU9itCV10cIZIOfEh1dk9tIDxx6u0KiiT8VEAw5oS+NZSfqc5vG9VGbWe
	 izvvfyyPUvY7Dh8Rk/LZnnQl0YTwo/emNaNDqVHZLfVGYNTEEQvX8tj9p0H5QcfrRw3dL
	 aoYFIbsyqrk4S6UzDFNdP4xrZL1FxO6OmHYE8qt8/pbXCkreENiO8qJ69EDwb90i+/FE6
	 ltuJeyVu+dcsYXgaXhWCxRF31x3WmVpZUtMbMDmbWwQQJiYSyVEto+B+04Q483nlwR5tg
	 4uORBNuICityRDa+tpjzgjyt+rrlaWRwvELS5KIncKOOgFDgFvOr8t9tKJ8CwGuXSxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041128;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=N+aZq2+S6xe8fGIdhd02KCrm2OOQGOs+9BrM/H4Oyxk=;
	b=K9LFCKKoeGFk3kaLtqCo7G2QnLmlE+7jBEgOIiw0OUTnxCISHm/xV0Limzv8m1K9XorF
	 zlpcxkVEpGF/7rHMY8YM5mSzkUyeIiC011aWb7PN2R4oNGk/i5TyabcnxEFH6kV2lfVWh
	 YJguo1oaV3EYB+y4YAFSDnZ34+Ie/Oh3GS4k8g161EXmuZANFO5qvRvzqhYoKnjOZAbRJ
	 2knl8PsD14Y3BFCmL5t4jK9qSArGBLW6J87FU9IR2bm7SaPOpvXzHnUIDjiJt7Gfp4mep
	 fZ9ZapPOg9bB4RVr8cv49CnnF433Tl6d8iNaTtNUdifCrmWcEAI3wpkNyeEYDVpT7uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=bZ19Cgy1;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8858C606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8858C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=bZ19Cgy1
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jvc1y19f8z5BNRf;
	Wed, 23 Dec 2026 23:52:06 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798041126;
	bh=N+aZq2+S6xe8fGIdhd02KCrm2OOQGOs+9BrM/H4Oyxk=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=bZ19Cgy1l79jTbpoAtpVRwKS2/qHq36VBgbKJrqtss++rcKr3gKT1d5oBSfU2tLSP
	 Zf/nrmCahZ0t3o8X4xL7v3gP9N6yK3EwtJ5O+Bi1gdF7y2CmFpoQdbQo/QNgS5p7pZ
	 vy9Jb8X+XFsYMiWNKHYfYNLDiQQaB1PqCkAQ5UfmLYzsMpSI6h0UoFE0KEzsW9EW33
	 T3b+nQz3ylesM/P6r1WEIjMw8EIKuGAHIbNv4zEW+DqD8HxJbtunWcBsdWuSaSLgQJ
	 Cpio39wFjVlc+th7LXRtoburFxz5RKVRhq8EAP6uQ9b2RyQx6J63hrnOqQAaU7SNfC
	 SRdyfao3xxjvA==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BNFpvM0052646;
	Wed, 23 Dec 2026 23:51:57 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 23:52:01 +0800 (CST)
X-Zmail-TransId: 2afb6b2bee21fec-c0da6
X-Mailer: Zmail v1.0
Message-ID: <20261223235201381VFg5jhROBf4IcK4buNsRF@zte.com.cn>
In-Reply-To: <87qzf8591t.fsf@bootlin.com>
References: 20261223161004657gyVckPsdFLDs0A5D6h7wo@zte.com.cn,87qzf8591t.fsf@bootlin.com
Date: Wed, 23 Dec 2026 23:52:01 +0800 (CST)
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
To: <miquel.raynal@bootlin.com>
Cc: <richard@nod.at>, <vigneshr@ti.com>, <linux-mtd@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>, <aambrozewicz@nvidia.com>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCAwLzNdIG10ZDogZml4IGRhdGEgY29ycnVwdGlvbiBpbiBwc3RvcmUsIG10ZHN3YXAsIGFuZCByYXduYW5k?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BNFpvM0052646
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 23 Dec 2026 23:52:06 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2BEE26.000/4jvc1y19f8z5BNRf

Hi Miquel,

> I don't remember why I discarded it. Please resend indeed if you
> consider that there was no comment to address on it.

There were no review comments on 2/3, and no code changes. I am
resending it as a standalone patch now.

Thanks,
Shao
