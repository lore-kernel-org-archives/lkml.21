Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266977;
	b=lzgcAIycbUW8bgV3sJ/cZ/gTY95ReaVfkqY28r4cxiYkRc3wh33ZXxPsah5U3a7gju2Y
	 jEce7eTO0qRaMYTV0mcD60O4wWpWpxZdaNH6UzvFSd7c2GxrFhZSfrLprtV2KYguRin08
	 OS/LQULywU1chDL4Ja/59J3E5dxrYqvDBr47oUZMq1NsQhXeH6+W0UKvlmV8lU6/HgV2l
	 q6X88CxRbkmeszuqEHtnjjFJQDpwxVKZ3XJlHd0PvFUAAPUHx3q+XWIRdUSCXH9uHGvv5
	 mPCm840td5ELGljM+4dMggk1WsNLPl4Pi0ZIZ5xUyIR4tOBVP6DGO4hwjFRfkd9Eghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266977;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:DKIM-Signature:Received-SPF:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-CMAE-Envelope;
	bh=1RlpeZ3zJ/cuFdSHRDI1LicVEx+8gQjKhWOptizbsOo=;
	b=fLlrDPe6cDP+rM72mSHHznSRcLuNcu4c1nFrriRjOmW4ebfkXPmb6r0uKohzp2dRNsJm
	 h/nrROSbAI45TaXf77xx/lx8hFVltEthS8frFx5X6X2AcGWFsOtU18WxeP8O/pWpzmcAC
	 gav8JtFci3cqSDRvTFsbxsx6EDWfGconWdprsiEZ3egkyKN3od/GACAIe6muSUHE6hGDf
	 c0sH3Jvj+0brevKgA8/gfu5dEq40jOcHMlKSlIz7qFfWhslym+qsDDeR87m8C2nZdV+Ai
	 FH3ogHm+dRq87bRASwGQsNvRjfIzwKYaGXd67LKM7p5oDl4MZLhqIjn4idbum0W1bgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mowerk.net;
	spf=none smtp.mailfrom=mowerk.net;
	arc=none smtp.remote-ip=92.204.71.162
Received: from sxb1nlsmtp02-02.prod.sxb1.secureserver.net (sxb1nlsmtp02-02.prod.sxb1.secureserver.net [92.204.71.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE40606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE40606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mowerk.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mowerk.net
Received: from 64.189.205.92.host.secureserver.net ([92.205.189.64])
	by : HOSTING RELAY : with ESMTPS
	id d9DvxaHrWKRRWd9DvxgZ4m; Mon, 14 Dec 2026 16:48:28 +0000
X-SECURESERVER-ACCT: 92.205.189.64
X-CMAE-Analysis: v=2.4 cv=I8rw19gg c=1 sm=1 tr=0 ts=6b201ddc
 a=CBZFPsu8XN3xZqRUUnmjPA==:117 a=CBZFPsu8XN3xZqRUUnmjPA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=hmkcLg2-ik4A:10
 a=t1-z7ZJkiBYp2MXWo9sA:9 a=QEXdDO2ut3YA:10 a=QYH75iMubAgA:10
Received: from [192.168.176.116] (p54b43e1f.dip0.t-ipconnect.de [84.180.62.31])
	by 64.189.205.92.host.secureserver.net (Postfix) with ESMTPSA id AB3C21A36;
	Mon, 14 Dec 2026 16:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mowerk.net;
	s=default; t=1797266907;
	bh=1RlpeZ3zJ/cuFdSHRDI1LicVEx+8gQjKhWOptizbsOo=; h=Subject:To:From;
	b=CTgeoiB13yWtB2dZP4hqqdK3D3NwMFpqcjURpp+BOHfCyc1JjYDNmB8sBzZbIrvot
	 Jgh8zeVLWFCbuYcm0inuLfWuM82SWNo5JAe8MglzWqZCNvqXk/40C6Hhy7XQfa7aKU
	 RJSMNfb1rTRWq4WCPvEs8uQWG8zdMgVmxKYV9IqR9pEwOS37BPIRdQFRMYeAd/Ka9i
	 wwjr77f9YNUbq1v0ke7DIsQrcnvoTdrHQZLMjdSPMjTmG74gTAJVUGb8waLTtMDCAq
	 +ISGKTebdpWiYOk8U034AiEQrjXA7CJf9yrhlfwXkU5/SKjHiLke1KsZvbPYiUihON
	 PnBvf2EtvygDg==
Authentication-Results: 64.189.205.92.host.secureserver.net;
        spf=pass (sender IP is 84.180.62.31) smtp.mailfrom=mo@mowerk.net smtp.helo=[192.168.176.116]
Received-SPF: pass (64.189.205.92.host.secureserver.net: connection is authenticated)
Message-ID: <7f2d5d9b-8bf4-489c-8697-67d76bda37f4@mowerk.net>
Date: Mon, 14 Dec 2026 17:48:25 +0100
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
Subject: Re: [PATCH] Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor
 event
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Shuai Zhang <shuai.zhang@oss.qualcomm.com>, linux-bluetooth@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212220803.571116-1-mo@mowerk.net>
 <dkxwjctfmndb6pvksqvd7jmadmai7fgnq5bmtfvwe3u5giung2@6rgf4m3ed47a>
Content-Language: en-US
From: =?UTF-8?Q?Timo_K=C3=B6nnecke?= <mo@mowerk.net>
In-Reply-To: <dkxwjctfmndb6pvksqvd7jmadmai7fgnq5bmtfvwe3u5giung2@6rgf4m3ed47a>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfJ3l3Z6AOxb+nP/f/+2wtNaPi1pdedjQ/jKHeygGQtUxKxvGJyKUKrslgp/VBUVQ4wA6TJkX/Vs5+SW25Xap8IEdg4eHxHBQ2VuK4qY1XnSAJhKoz/Uh
 ttV0LvnQ9IVq8u0A8Lnx5Hvs4H3s9RpMB9IEnSADyCbkZM36FkHUUG6CcZf6PMtjPkgTZZ6WbMkKfGYT6DpyG50k5G26FC1b7umdsNw4TgWT8EWydYxpcZ5D
 AWCaElKOIxWBJ5KkouUbnEYSZUUFaS6B3aJO9iTjETJhRMQfE/WUdQrHzBzd1956FqJLsMDpqMeV/5St1koorHvQ/9lXpR2E7wZAP2lHD6lgrGK28szlu9cx
 XN3Q7Zg9U3FM2Bu/Dy2nwGTshyQA/nJOO454NZ4v0S+lenFgEzvrlHRsSopOeg5gGTwRL+PKpBHuNUnvpZ688YWe+BPjw16w6QZjGsqNrEwDmOjFutY=

> Something's wrong with this patch, the divider is missing?
>
> Bart

Yes, sorry. I put v1 together by hand and lost the --- line on the way.
Thanks for giving my first contribution a chance! v2 is built with
git format-patch and checked with git am, it follows in a moment.

Timo

