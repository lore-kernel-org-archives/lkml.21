Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118521;
	b=sBiuvsP9Z6ltqvibEZ94T1wWgx9YrGpOT1a3sT0ciGRn4DBVlRCcJdmiECdeZKeESsfm
	 TgzWOsL3yIDS+zr9PwwD4FoPbxvaBZZEgUuQlBzMwEJ98BbAEHqUj6qYtRK0JBypT4+PP
	 Jq5uAa/qODE0zHfQmIf3H/KkkUTGoa/9rqEZa12sp7wyp+vlX+pHhQWUgsNzkxdoOWZ+o
	 HN6SlrYFMkZ3I2s43LVVUe6Tva1H2JIYlzhhS8NMI0wxOFZzBCDdAtKhCgl6Bw66GEQLK
	 0iiSwDw0siOaMZPaEIx0B0o3GgQDwxm6+UaXbXWbDWgIGkL8CQgYdAwJ+Auqp+y+TTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118521;
	h=DMARC-Filter:DKIM-Signature:Cc:Date:Received:To:Subject:Message-Id:
	 In-Reply-To:Mime-Version:References:Content-Type:From:
	 X-Lms-Return-Path:X-Original-From:Content-Transfer-Encoding:
	 User-Agent;
	bh=VQPO9JbtSdqQFRDze6kIDMudqrZsk7EllJc5IiI/cZ4=;
	b=o0VxYka7Y/4ZoQz1nZ08B/cMpIk14FT4XU5NMXIntlljh+S1iNZUYoUJaHoVqhNG5rtq
	 Rt/06qWp1u7yRWjWXGJYG8exwwsYqeMiWg2htjN02EEIMnUvWai6lYYznFnYkWaIHgtbB
	 NnHzbohOhrD3Mlzaeg8lR4qs+K4r1KivCrcGwX2TQccT7VSPbJfbOQlDVuvLfm1ZLGGXw
	 ZFLKz/he3wUy6BSlvfE72m3OQ0PpidjE8NOofgD3PfxL1X8u1zVc7lqj4RyWPrteXmtKR
	 zq73UiiBryqu+o1COz1Cf2Lo8qKhvsSsz1zDMTKRBj88dXQLtE28Gcr4nunBu7Eagrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=XP535v0Z;
	arc=none smtp.remote-ip=209.127.231.27
Received: from va-2-27.ptr.blmpb.com (va-2-27.ptr.blmpb.com [209.127.231.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672EC606A33D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 672EC606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=XP535v0Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1796118516; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=VQPO9JbtSdqQFRDze6kIDMudqrZsk7EllJc5IiI/cZ4=;
 b=XP535v0ZGrv2CyoIak3LkafpVYaG3illlfBNHiZFkX2cRrxDQUxs8QVV+iG+P4RyiN+Fpe
 XKnnMvCjGZxmTZh1eSN37nTJLmD1FWGsJdbGvbcahNLRzqThzBh5rR+LTyb1VNmCCUih8c
 wPPpSDCpx7ufIbcJKS6QCjhA8C5pCNhK4IVWryz5yncazlPDQQICPa79le7Hh1EoO0AMnY
 mHw5/yFR++lYvrEzoDhEU1aKKpLdQj5w1siECWOj1tKJyIslSacRIpJIg0nouarp0Q99as
 /q5g3ElL7aKfJjujBYms6ZxcWB9PnCQT9zGtDx2OXqB67zor/uRQH7H2SDFeyQ==
Cc: "Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@google.com>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, 
	"Leon Romanovsky" <leon@kernel.org>, 
	"Junxian Huang" <huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>, 
	<linux-rdma@vger.kernel.org>, <kerneljasonxing@gmail.com>
Date: Tue, 1 Dec 2026 17:48:12 +0800
Received: from [127.0.0.1] ([183.193.56.176]) by smtp.feishu.cn with ESMTPS; Tue, 01 Dec 2026 17:48:21 +0800
To: "Andrew Lunn" <andrew@lunn.ch>
Subject: Re: [PATCH v2 01/11] net/xsc: add Yunsilicon XSC ethernet PCI driver
Message-Id: <93241e3d-01c2-4472-a17b-f20cf4a185a6@yunsilicon.com>
In-Reply-To: <d16e0b39-2f00-48ae-8012-95461ce94ce5@lunn.ch>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126145711.70868-1-tianx@yunsilicon.com> <20261126145711.70868-2-tianx@yunsilicon.com> <d16e0b39-2f00-48ae-8012-95461ce94ce5@lunn.ch>
Content-Type: text/plain; charset=UTF-8
From: "Xin Tian" <tianx@yunsilicon.com>
X-Lms-Return-Path: <lba+26b0e97e6+ffd10e+vger.kernel.org+tianx@yunsilicon.com>
X-Original-From: Xin Tian <tianx@yunsilicon.com>
Content-Transfer-Encoding: 7bit
User-Agent: Mozilla Thunderbird

On 11/29/2026 1:32 AM, Andrew Lunn wrote:
>> +static int __init xsc_init(void)
>> +{
>> +	int err;
>> +
>> +	err = pci_register_driver(&xsc_pci_driver);
>> +	if (err) {
>> +		pr_err("failed to register pci driver\n");
>> +		return err;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +static void __exit xsc_fini(void)
>> +{
>> +	pci_unregister_driver(&xsc_pci_driver);
>> +}
> module_pci_driver()
>
> 	Andrew

Will replace the hand-written init/exit with module_pci_driver().


Thanks,

Xin
