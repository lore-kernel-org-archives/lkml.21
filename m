Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533182;
	b=v/bTpa7uXp3zCYY0XO2KklYzQLEjHe357dEJJr+N2dURNdGSprBRrcfTtWv4kaELcKza
	 YMyeSjt46iRbOWrWGYI3KxqdX/zvpvCauWwLnXBxZQc+J71TgoCLsiOqJ4J8xjwnC4Lx0
	 8o2HWS4915APTxtyyIs6NBMdHPQPVNsmLjy6j+6UbyOC8cHVY0uhSgugjxQYq3OSGD1pn
	 3CsjLt9TipH3M2Tpar6QljZbNJkVkzqSu5R8OZ25pMZG3dZOIir4qS/ESYPAOvPNUZIbN
	 Ym6xuKgf4maBXLnRx8E1JttAYY6zYcQ9K++lw3GCBySBDiGKVyuPiE9tN9hcpSrYMaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533182;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
	b=dwpejvv0Gq1Izo1mQu1GpumUEumrPdACI8O3MfdqEymy2pIdGiecqep5T3/pV9ckZrGl
	 sKRbqCuCYnOYb09ecY/aMJxZ1UEYkLBp70ZBtf02lBETyUjUXXjJmQru1wBzJlWnQYqC8
	 IxMXCmtSElpYw1Gbk74DWb5HmDYV9clusYe08sxyhJAfx3TdXGzgBjqqSQZCvJwzBpCI4
	 V03H9Gd6DQgNUbdrv6WD9jJNnC3sbzT7lZDuNUe2/050Cnj+MNr16GrAYQObxwDo3Xg3z
	 9sYwRUCvMFIB2uYw1QSnxuFjXVcCwmbb8UQCXsXbQoMoqwb4ag6AXQgnGt4snitl4yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OUIoIRK0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qike5uZ9;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9594E606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9594E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OUIoIRK0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qike5uZ9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797533180;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
	b=OUIoIRK05m+RTX/7xbAYNKf98ZVvIFMnoxNf2XjfmRUDJ4jvXlZ5y9sxbnb8uBCTSi+t8Q
	H0bKfzAWrwSSkTM4BbbzQNcs1JQxTUhJGzOTW4G/Uqm6do3m6z5jfq3Q/wsDxVF7uvonRZ
	+yBszFIUvIAlR96r2sJpOxM+2C3Z2pc=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-650-xj4iyYAENCaB7h2VQuAp0Q-1; Thu, 17 Dec 2026 18:46:18 +0000
X-MC-Unique: xj4iyYAENCaB7h2VQuAp0Q-1
X-Mimecast-MFC-AGG-ID: xj4iyYAENCaB7h2VQuAp0Q_1797533177
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4e37b35f721so758115f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797533177; x=1798137977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
        b=qike5uZ9VUb1u8sXtDYo9jxP1vjqDyBoqjKKXZ1aj3/0Y2f/FMqjQg74YNw28/6O1y
         mVLzfBR6hsXPbF3pSjtAeGkrwvbAIkNPnB78f31muYb/sla+WzM2bQ8236sWD+zWUfxK
         /89QOPZbe40jXrwvy4VNx5J5ya3I0TzfrvulAGeR+ouWdrtEBXogI7xzSor56eQWDnrK
         fvaSzvrKx2U579eu2qL1a/lZuoEF2TPpltc2D/EdSzJzy6q+C2AjbtA4IhtgLinhh5tA
         OAt76uovJagizgpJibsUkIql4m3eCnhgIT/nMtXgQLrSrh7GwoC04faaBYejuAVjtS1n
         1Pog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533177; x=1798137977;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
        b=KgPKdM7vtHHnYB3qfCjuKQ5BW1ZsF0o75Rl6R7q7MHTP/BdSshe5RETBpyZxU5DZLX
         25YEE+X6rxmAkWO8ROL+CWOgWIfZy5bN+CjxZEFyPE5JZF4XVhuB3o+5DHFy6w1N7qH2
         1SDP9lNX9QhCxWLILX+T+Dw/PfXTqjkINfjFlHVOgNQeY2s40BcNtgG4axkrj3qeiwCq
         H0I6qSsO5PkThYOLxfoQ5pPN+2pL8ZcI93q6qTHkrfMbxLxSW1l5er9snIskjF0T53Lh
         rDho7RbsvNjCnigEXkHnNLRKnK07gNF0UDR8/H+5PFHuHVzyBo6pjh0j5b6bxNjJkoSe
         wPBQ==
X-Forwarded-Encrypted: i=1; AL+hErGmYMND/hUSSudG2SfRjPFOFRhMHoW+iivQkCJF9EjHhiqamrV5DVCxhO1RCC5aPnFGj+JohlfggWqBD/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx2R37YIjhbIRV17ZtLDsP2rTFsXrbokw3qo3l002sF9tFP3Wz
	/xIquK2QWOgIauSqQrQiYEQWCukVWPhqxXOQ3fEr50j02mLqXqrEmWYIIM1C6rj5uQZZ3pTsRwX
	kllHBw31nwZVgVoMfo6rw5NtT94MHNh36Qnn8MHm95d34y+pBtbXY/OuBbaQCz2lXrWFvtVTpng
	==
X-Gm-Gg: AZFdTZeqlbrkElPgH9yPsgi5sLJNjrHtepOg+H+k7zKXqeq8GKUsOclht+CGEGyFjKa
	DE2WOVCtfhmHNE98kQK6gK0gMkbrAQReMRi8wtkTQ0QgxOWSC/BJTnz4mrvFd9cXbVjF1GOipRX
	pe6WSz51VXVUfSN18tKS2sbEYZAgtb/0tTZuVhmofyOEK7f2gSg6IsoKTUmXE3Zb1Afq6dtp5ye
	2Ae2qmVVLS33mc15j1s9fylsRpG0qsUshMT1QTbGtlepw7igqlYMcLJXU8y9h4UeQ9wa6mMC38I
	DrYxPh1YLUWDfsZ0IJMHaOo/Vor3EEKCoZM5eaPTe7I8Bjm06bFHfR7HHpvdAoHVrULfYY+sr8x
	Pou0/qhNXDfMORj8pkOCRfqJCjsQXUSYhGApbpENPOQ2UJvKK6GNzuYkiCD0vK//Ogjjqz+hXHR
	CG3uI4WDCkoNDr5NhjyQBpy/0yvrWf/Nr1JIpo3XYTqLdtrkubr7ycrgE=
X-Received: by 2002:a05:6000:4202:b0:4ec:5562:2014 with SMTP id ffacd0b85a97d-4ec55622151mr3914384f8f.3.1797533177288;
        Thu, 17 Dec 2026 10:46:17 -0800 (PST)
X-Received: by 2002:a05:6000:4202:b0:4ec:5562:2014 with SMTP id ffacd0b85a97d-4ec55622151mr3914333f8f.3.1797533176823;
        Thu, 17 Dec 2026 10:46:16 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm15274239f8f.7.2026.12.17.10.46.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:46:16 -0800 (PST)
Message-ID: <eea30cff-6992-487a-95fa-3f6911195f45@redhat.com>
Date: Thu, 17 Dec 2026 19:46:15 +0100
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
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>,
 regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>,
 Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
 <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
 <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 19:43, Luiz Augusto von Dentz wrote:
> Hi Paolo,
> 
> On Thu, Dec 17, 2026 at 1:37 PM Paolo Abeni <pabeni@redhat.com> wrote:
>>
>> Hi Luiz,
>>
>> On 12/16/26 03:31, Zijun Hu wrote:
>>> Broken HFP over HCI data path is also reported for the Intel btusb
>>> controller 8087:0a2a
>>>
>>> Core spec requires [Input|Output]_Transport_Unit_Size of
>>> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
>>> but this controller rejects 0 with "Invalid HCI Command Parameters".
>>>
>>> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
>>> controller.
>>>
>>> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
>>> Cc: stable@vger.kernel.org
>>> Cc: regressions@lists.linux.dev
>>> Cc: Kiran K <kiran.k@intel.com>
>>> Reported-by: Adam Reeve <adreeve@gmail.com>
>>> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
>>> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
>>> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
>> This fixes one of the few known 7.4 regressions. Since we are closing the net-rc8 PR
>> right now, do you have any objections if we pick the fix directly in the net tree,
>> with your ack?
> 
> Ack, please go ahead and pick this one. I assume the one from the
> Fixes tag has also been merged for 7.4, right?
Yes, we have 3efdadae3a252b14ca1f62b16e31a9aa7c5d30cf in 7.4-rc3

I'll apply the fix, thanks!

/P
