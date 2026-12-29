Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541974;
	b=C6YjJd8pC3Ho05GKWzNPbbAZk+0nu7FYmIxdU+2AyZKIIoAuxHAkVMiVnLactybYBxDs
	 XRZ5aydqqb4vVlOAjUo1ibsbcThSE7geWUxqm681BSgfaPvQt3eVti3Sw9Huo1c26gl98
	 mP3vOUyalYWnBu97WI3eTu+Z9A4px3Xif2w3XgomBc/TeaMIBR4Z4Wb9fJCdN19UM7p3N
	 zCyXr4viTMnc7iOY6GpxBflXqka/JC10rfiNhg07qbpkrjllpoTqzpumNb3kyJZ6cc1k9
	 +qHEHrt97SAZEu+b+JW7CSqhrxqgxn39zGMSGlcTeVYirrpw6C09LxpBYF1GsXuh3ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iGtSU1+qKTZgk0vstDuHozIJxs+jnPUfldi5d8NWZnU=;
	b=0P0xK4ELrzdVSem6tGSF294RyTarV1y11C76zUtMxOM9JASoSd9K2Zvpau+Mbr1M+F4M
	 nwI13GA7HNHthc1vm6/FUTiOwu7gWaygtsKJBbnpLW+OXJIDnkM6ON9Rx+xuGksxAuI/k
	 47KsEDNEl68mZYJkT0g8NKwu7Pp0SiztCd7Ov3l9LQFT3yghHS9y+MFluZ4ftc8qPc6Sa
	 cdLdljmHAidlgg2MCNtwcNBcuFek+XNrO56em/iNXand/Z1qesJEKhifzg+V+cCUze6QR
	 ncuzr16QZP31fq2uxC2Sy7thqufUp3V6OcbaUjEQOm/U4KDtZUtRZZOCozPF8M7YWKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Irl2E3oM;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB289606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB289606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Irl2E3oM
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso59605085e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798541972; x=1799146772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iGtSU1+qKTZgk0vstDuHozIJxs+jnPUfldi5d8NWZnU=;
        b=Irl2E3oMkIrwRT3U7Pk2ebCJxqHxmthu14b8sWgU1DDcjQg1hiebJA75XMJ71MYa20
         p9vQKyl9nWTklCAjWV3wTmu8kOSfqCOkkv7QldogYIHiD2P4QfkLypSqT/ZMcNFs3jxQ
         R77268LG28vYLG7v4rdGrVCSlcs5tF5BZEwtbyXQHtMnTBQGw7bYXzb8V2HiHj28dkxd
         PWLqX1bErIzPduHY63cY20ZWyJBTnT/LpnN4tE+Bov5hAR53lUyAFKaHnjBPwYMNfvOC
         X2quc5YXZhFN18Hf1mhA24Y+JRmMUYOpylNa376dWol2tNXBeivBwSJTOgaTqnW+pF3g
         wUWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541972; x=1799146772;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iGtSU1+qKTZgk0vstDuHozIJxs+jnPUfldi5d8NWZnU=;
        b=BFUh0394AyPwuMdIg5i0nryzajJSDK+e7YAIjxultBPzB5nFLQGRJ6yxQeyYJA1dYj
         lAkUQ6Z0NHDNro6IzRKkkAxgO34/Nm+RL9BGTfPNDqqBQCtoxiq8vHchMjVDZU9ENKeB
         2CmHd+imloTWBX9CeFf+H+bncuC0pQFDb9zJIHjsAhzHuSbu4C32mfTkt8M26+8cm+QF
         useqv+TzD92Ha/M/6yQ+8xKeBRQeUtjrA0cKMAOoyJhD02OtIlk1ducpY9e6Y2UmeXpB
         uYEyuNLCCIGnbEZB8uJN40Ck9JGmb2K/mnICj/c65cz4tgFeRkgKe+QMaVWyh/BhjYFl
         HakA==
X-Forwarded-Encrypted: i=1; AL+hErEYyh+s9ylz/Cd7QmHz2AiFsy6itIbb6uDRmraISaF4IE6hZBK9xXNtRCWOeurQuFo+AkILNmCRn2AHdW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCG8VQqB/jPOQuVHE4bbqv8SDSCp8SWDAIVOBUwXWQxTtUgl1M
	UTvwE1Kk/KoslJZoGg2u2My6AE9fUZ51pU+qPcmT1vp8CAg23a4bHsWFBOfE7frKLNo=
X-Gm-Gg: AZFdTZeBT9XeMufznyg/7mgvJtEiJ+MOIUxl24ipc9PQ61LVlc6nbkOdHifkirR9SPR
	U5WPN/r1LLlKQAhGJTBFA6erdHk587C1hKixekeANE3GjHH/RugPBa9gTk/3WAA8fEk7Unskitu
	ISSlYO7Aap2XVinG2h0xiWanXXXTrY0T8uUf4UQmqt/FDCKS2Z+eDgm4/RqRUHPGyOLBSzqeXsg
	KryX8MdGciClW4g6kxHW/p/xv73AmOWDcpd3/TDTglH2BoR1PKbYQiJRDzW24IvdcPD6f5dH+9h
	RxKsiQgGiGZsPDA/x1i7CAaosHUmfUyp9gyB1CTAWMnaPU1Bxl/Y58KxFLrukEqRPvXNVi1s95S
	622g99XaTNxD0UBYvrH7Bv5sM8rjANnciStLAyvtxBXiQYxAmVmxnKkcTH8wwL5sgUbplB8lrEK
	2sCgLo4REJFGwtonn2kietAhpT4PFhRoTV6sCuDRMRm+uUyOhQZdXo7+b+X2jn1pHlersojUegU
	5RtxQww33ZTEWAAfPZ40+9gHxzLXsQuNG6zh1TRJiYXzKFBIv7dUCw0p3cEGEh2OVuL0WfT8W3H
	f6K8p5yZj5pStYvOVWfYTO1xHwHitHcJgaB++1b/CSUyNXacZK4zscWTvzaUtoQN9/0Q5via2kk
	IaLOg+0MSGFU4W+G29u6jm6gUHsjv7wuljMZp/+Oki3URdk05d+/vvwelzbbSFYTaxOe74gNEQY
	G0Bh0m
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr317343605e9.9.1798541972183;
        Tue, 29 Dec 2026 02:59:32 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm53322705a91.10.2026.12.29.02.59.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 02:59:31 -0800 (PST)
Message-ID: <43c55ec6-3773-4316-a4fd-3b3bf95ec4f1@clyso.com>
Date: Tue, 29 Dec 2026 11:59:20 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/3] rbd: add "full-force" unmap option
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <1798419706.6B31B4FA.000.4jyJ2L1kvPzf7R@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798419706.6B31B4FA.000.4jyJ2L1kvPzf7R@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for v5. I applied it to current testing (a4e6d643554f) and ran my v3
and v4 tests again, plus a few new ones, on a KASAN + lockdep kernel. All the
problems I reported for v4 are fixed, and I found no new ones.

Patch 2 has a small conflict with commit 75dbb685f4e8 ("libceph: fix
potential use-after-free on linger ping and resends") in linger_ping_cb() and
send_linger_ping(). I kept lreq->ping_sent from testing and put your abort_err
check in send_linger_ping() before it is set.

For the series:

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
