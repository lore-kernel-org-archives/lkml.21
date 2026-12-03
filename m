Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292144;
	b=zYZNLws4n4ProCWJkOy29WMIRtNRlnj4N7RV80LLY4gt7Yv460rXXde3drNoL8sJ6b4h
	 gQ7Wlobr5RhrExd96NmSOQ48kqEV+Km2YA0vAqw+zqfHr6/FAwM2DQwJUDr4oUBIPCqdW
	 kcSkh0axjYac14CSvcQ0GMcNoLzulXuX1edYAJenvE6Cybxrt9WKBaGqiVOAgOmUqE+et
	 SZephrv/pLEIfR4pM97qFm+QeRY0ZTcsaHe/fH0XCQ3dwiC+m9ZzPw5sL31NhmJyqTAlD
	 jejdZ0FHc8mIglbtlpCBWt++1SItMWWs2L3Te0tIWg+MuV1pUkAzbdydfdGxNP++z7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OGqUglyzTP7lAJpgrlM40Nvessurehfgv8EHwMxY7co=;
	b=P+uTL0YtitIaAk8UnxvhUyMSZa+HAwR4WWqVTcvviJH7vny6w4iHA5FVZ65KeuFO7SF/
	 34QQeoCzc6pQHicaHknohlQPNgeCUU+UhHhjoYuOU+KWh0WzajQOin6P6fu6bYAMcauLi
	 vxrZHUqMvaFB+GLjmyp2yWUcIX1vZ/6CBu46Ka9n4ryZKiEvQFze/vbA/JNrjNXRGvpHL
	 +xEMHyeZ3imwwERDRmPuJyKmB8ZXfDut+ZNXPUncvaDoDB1u4UPvt+kT77tLupeeHwpHs
	 WH4yKFEE5VgEUrCFYoirmgqzLIlRRkxwIl66Hd6xwS39h+69UmBW88SbJgd86NYtcAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RXbK6OLV;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43464606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43464606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RXbK6OLV
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c516a1623d0so1850515466b.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796292143; x=1796896943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OGqUglyzTP7lAJpgrlM40Nvessurehfgv8EHwMxY7co=;
        b=RXbK6OLVJbJgyUuUVeELpIMr7a75V1NPJ0FVoecHEUNxxdweTOjDJvERK9EV67yBOI
         2RXhJI4M2/bvyVfKf2epvjZ8Dy3U9wwKQp80tMJmSGtqkLOHS525nOrSfKkEebFp4foH
         IZDnjzgmNG6zJ8+LEhMk6WSjMQeL/WexlTBRvYMGwfx1nBobz/lhTHe3Y11ky+G+wd86
         I5UFq+MZNTS7EEOkthW1a74qB5UHu+jj413D0vf1oXI9acTYnuSEmQtnjuub5I+AdxmF
         Xs21sFpJcqjR1QL+rb/hF26RxOK81xTYcy/VniPZLn9Jsbp17nwSJeZb24UbHAzU1l3G
         pMOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292143; x=1796896943;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OGqUglyzTP7lAJpgrlM40Nvessurehfgv8EHwMxY7co=;
        b=AkqzdBF7MxW9rF4FW9uSL0xYamyeMHzu+KfV/L91+31I+7+OqDyGp4UEi9BUydSQSv
         rb9Un0n9+g+U8xNPnGY0UD74net0P1XamnMcx8FdrvUzMsL7N2rCPf+rH+bHuZ94M77n
         gZsAcPqxdko3PrUKtLEmRgvsPc6kx4yNYIQTtMPtYtr3yGycOP+ioSPddgKWamAvqp2q
         c4c+EROozCx8kmKvmljdZMI4nU3GYtpmcz+jpn2eQplWzDKJhB5tgpCeDkLfplMQPGu6
         QmfQorg1vAGkq7QURF6tpqlCI94Dkx7QiBA3mKHHVot3ko9rIxIAvN5LfEkO4MccNR33
         mBXg==
X-Forwarded-Encrypted: i=1; AL+hErFsqQqwdh3HdzXMQ6u2mPsGUSqfqtA+fD5Mcgu/yHJ+cfGfJz2f99EV7Xvdh0DMtIVuy0bNcG9abdVdlYQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0d6ogOEKiFXo0BZPNNRxGs6R0Sye8jOvsbg1i4rDI/J5m3cH5
	SCY0cGxwbxDhPbd3/Onc4DBaNNwoZw3hZ3Adr0vFvBTAHZh2js2++vTnVkKQ1PPXEP4=
X-Gm-Gg: AZFdTZfMaJKov8HYcnAT3vD+nxcUD6R+8XJD/GsjwO+6cKGPZv/LywvZHsRwfqDIDO0
	cETtbUpo6BgV5YikV6YUT2PsXD9HFX9MpXsfpKjnPAODpccIYK3PW5lmL6pMb9rkiVZdGkgVpjH
	2X2UIQZhMD38EwJiboFyVr+sB1ryzq+mavJg1ZdPYmOOGeX6Llh+BC861YsheNa8N8lg6BRLKIu
	5lKHTyEjLWjGHgaATcISpCgkgcZywOcci3z2CJC7xh9mv3iGhJqOu437xmgBaJziGo9u/fDV8kJ
	iElLnzD2Q3YHEP29RWbRNZf2O/HoKuU2VqVdRcY5MrlyCAMcNjayaT8zLXCuBLN1lbQhyHKvdFx
	fwHkkBjmaJfyDPs20ox+nla3aD4kGvElEpNVhUbGKykWisvmSp3KueVExJ7TwS1C2hWpSOyZbLM
	2dezSS0Co7rLitBKESrfjlK+hv/cM+BcdGICiEhCEjdvWPZOVR6fz7BjqHFMw6jTkvMSL3bO2R2
	q1mQjuSOEFhcV2pfPkqd7rL+UKM5nu8Gw/JodzRr5jQbfxGuoSlfBaQ7kn59Og7Uok/qaiKUm32
	nrJwKW7Vh1lODwnO+62dfU1UWWmLqFBkG+1DtKaFCp9UIsz+8xwADTmU617HJkp5e7/51t0=
X-Received: by 2002:a17:907:940a:b0:c50:94be:22ab with SMTP id a640c23a62f3a-c513a805245mr3933778466b.18.1796292142682;
        Thu, 03 Dec 2026 02:02:22 -0800 (PST)
Received: from ?IPV6:2a02:3035:e88:1d3d:72eb:de3d:b962:a322? ([2a02:3035:e88:1d3d:72eb:de3d:b962:a322])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51a161e387sm932578566b.47.2026.12.03.02.02.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:02:22 -0800 (PST)
Message-ID: <a0cfd8a7-e937-4156-9ba4-1f8365a23ef6@suse.com>
Date: Thu, 3 Dec 2026 11:02:21 +0100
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
Subject: Re: [PATCH] usb: cdc-wdm: fix double submission of URB
To: Timo Joannin <timo.joannin@gmail.com>
Cc: bjorn@mork.no, gpsuarez2512@gmail.com, gregkh@linuxfoundation.org,
 hanguidong02@gmail.com, linux-kernel@vger.kernel.org,
 linux-usb@vger.kernel.org,
 syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
References: <73cba3ca-f937-4588-9a00-28d178b4f76f@suse.com>
 <20261203092136.247497-1-timo.joannin@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261203092136.247497-1-timo.joannin@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 03.12.26 10:21, Timo Joannin wrote:
  
> Yes I believe we can divorce testing and setting the bit
> in service_outstanding_interrupt(). I verified and every
> path entering service_outstanding_interrupt() holds
> the desc->iuspin lock throughout the test_bit(),
> desc->resp_count decrement and the set_bit() sequence.
> And every other path that sets WDM_RESPONDING (wdm_int_callback()
> and wdm_rxwork()) also holds desc->iuspin.
> 
> Does that seem valid to you, or did you refer to another path?
Hi,

OK, that is valid. But it is not obvious to a casual reader.
Could you add a comment stating that we are protected by
the spinlock and resubmit?

	Regards
		Oliver

