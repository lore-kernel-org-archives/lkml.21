Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765509;
	b=hD6XQI0EcIAioRpFnQX0VigwaX3hdCZgpW6+SuElvgdbrr/anc2Zj7D24K9nbpntITax
	 xC+fegWgzA1QhuTF2RIM9gOyg1GSlFCrWHV5/ZdkQZovI7998j6sQopBaJCj6Mtc4Bw8Y
	 80oJjVNNOdU30AID0bO9irBAr1b8koy8z59cFhyS6lQJAOL1bWy19itjw4/DoJHPhPjim
	 65iCHIW0cQuXeEZk4Gs1UVXI/eZak0J8ABfwGPSDTRqSqzr/aMXc5u0W9fOTBIZMFysoY
	 CMwTi9vdgkMLAr8HA4DeOfZHqvKJ7if574ZsUFR2/ULfcG9CJ5dnmUY4NAgmk2YI7lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xQAjv4btW/V9f5X59hf45lXMpQKzCSs9dNyXPJT1rFg=;
	b=cQeEJEAYUbK78VKjk+HBEEnbb+7EevONIwiz8iEpQw9Jbf05KVTsDqakt1/n8a86X8Qf
	 +rK2vA8dJTkKivWJNqqX+/G3TPoflyzHwkPWHmA+E468nXXr/ue5MhQZ5x6STnBjYohFT
	 i8VNzCKnigLklQvQ8BwbdmOhQ4QLpevPA2d5+J3aHaAFIy2l7ukFeoirBnxj4LxiMeoib
	 56WyJDR+BEJSbjkLigTgFFbvYKliwzsGXfB6i7mgPocy7rQl73uZe7BN5oXZkfXUZPssI
	 ir8HLOAUwBhFrfvzlq8JpvVbXvnsb2Sx95GKguns/mka+2wDbUHo8nKlcLyB/WG5mEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=JMbDxoA5;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5330A606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5330A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=JMbDxoA5
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-4d198f1a591so215354b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796765507; x=1797370307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xQAjv4btW/V9f5X59hf45lXMpQKzCSs9dNyXPJT1rFg=;
        b=JMbDxoA5VY/ueRUTP9hWSDQyo4MNV+YWJKjGQ9fMdIcFVTK+Hihx/niZQQQHae216K
         EtoUhYicxX81ZAp8pdsyiPGWZkyy5lB86KXV1XlZRbAP16eFdiU++3RvtRYgeBntBiXY
         9aZTkrpkP0eyTOMWmG+dl76PeyHZjnO4z3nAU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765507; x=1797370307;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xQAjv4btW/V9f5X59hf45lXMpQKzCSs9dNyXPJT1rFg=;
        b=lpC7goflKmUrBE2LLP1dY9/MvkjVV7VNuCGKcO2eB0CL7yUHsoJDLAEr9TC8sfdaBc
         Q7NEUjm5FEqucwByQ9SU/v1TgnZJMYuqtVe/OUCgukhOkMyVYrQ6IvBn0oqj7wXaG/ik
         blUyZAZZEo6XLtiYAGEwuaJuZgRjq8ZaSwdt63ANGK3gzF7ZGyNYoA0jw6QB4Ef0Sdmf
         drfbWsljv2jvhAs0dYa193qu/kmJnJeKlQMMNRKBpyOw4ED70F6iwkgIp0tDY/JY1i4h
         6ZoQtERNmNaXvFJHmLjGpzszBOS6znhrJpEDypBcmpJcptS8xsInWV6h968GE2BaRSCR
         BbDw==
X-Forwarded-Encrypted: i=1; AL+hErEjSnqi8mrQnzjXFAr400WrR1mAn8JfVew1HkH/xs8d2rKKb2dvSSxcEilWh9AUTvkqVNizLg+hqo14tzQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pQnh08GGNuZNK6rS5/BVIawGMADwsA14oxOxAjlMQoeec1KO9
	Wt05gpAQb+FtB1mc0IEmg/UE427ysZpG4VERieO0aEo52HBr3VLV7G2rMoXTNibJvK8=
X-Gm-Gg: AZFdTZcBi+YZ8s27wkZvsw1tUYedzn0PRIbAmFyhNGHguE+d9hpnwsP4SFPE4selfTg
	fuIwyRE7yI0VxNF/RAeUS9Ko8KHI/W30T8T933Lk9Alfag0GVxjUT8SibLPwrF8BnzkI0JLrSC5
	OsFALPs9ie7Z3OJ/s2TwxICcXTX/kpGtsAwZb5yaQw5vPuZF4dGLZbn0CRLptWEvaxcWW8J3sg7
	gBLYSxwmMPIMDFFfZvdelUUrppnkpLFJz4j3N7xVz6+ElMAVk/UzdDl8BmgLci3xKHfhr3oGWkH
	/GZJZF+nJmdPziGZbZ6lb4xC9AAsuTIcNvPxujWHQUoGH1W1CnFlxHfTpSOdaENVx5a9ix1wQHf
	+tqaYNqYtA4NP0LFksKL6Ejq6Hi42b/lCWxZu5BrBp8Pw8dNyvLDfWrKnMvCQU4zl1yXGXhZktA
	nBa0CZ82yFAhuiMkm0qEo+ZXCC7Gqx9clf0B17LDiGsoti9GeL+5/joxBT022svsEAVaparS/XV
	u2CbxN6IMQIU1SAWGCh8RneHeVZ3sRLpc4UGx2mGWVWkpKwShar+rSDyKCvjOKPvuKAXHgOntQl
	pmPyEOr13t9A9zF8+jXnM4elkvefrVMbYyrc
X-Received: by 2002:a05:6808:3c47:b0:574:6f37:6727 with SMTP id 5614622812f47-57f93b4bcd0mr666627b6e.3.1796765507025;
        Tue, 08 Dec 2026 13:31:47 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960542desm257143b6e.9.2026.12.08.13.31.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:31:46 -0800 (PST)
Message-ID: <555db0a4-16db-49b1-a1c7-389aa1d73686@linuxfoundation.org>
Date: Tue, 8 Dec 2026 14:31:44 -0700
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
Subject: Re: [PATCH v4] usbip: vhci_hcd: time out unanswered unlink requests
To: Hongyu Xie <xiehongyu1@kylinos.cn>, shuah@kernel.org,
 valentina.manea.m@gmail.com, gregkh@linuxfoundation.org
Cc: i@zenithal.me, bgmerrell@novell.com, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+b6f11035e572f08bc20f@syzkaller.appspotmail.com,
 syzbot+a7edecbf389d11a369d4@syzkaller.appspotmail.com,
 syzbot+bfa320b67fcbe2583c6f@syzkaller.appspotmail.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <179618252653.6035.16935625331395123264@kylinos.cn>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <179618252653.6035.16935625331395123264@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 20:35, Hongyu Xie wrote:
> When the TCP connection stays open, vhci_urb_dequeue() queues a
> CMD_UNLINK PDU and waits for the peer to send RET_UNLINK (or
> RET_SUBMIT) before giving the URB back.  If the peer stops replying,
> usb_kill_urb() hangs forever.  When that happens in hub_event() or
> hub_port_init(), the hub holds address0_mutex and device locks,
> wedging the rest of the USB stack (second attach, usbfs, udev).

Is peer usbip host in this case? The device needs to be detahced
from the client before another attach is possible.

Can you describe the problem in your own words and why this needs
fixing keeping usbip use-cases in mind, especially when you are
proposing substantial changes and now you are up to v4.

thanks,
-- Shuah


