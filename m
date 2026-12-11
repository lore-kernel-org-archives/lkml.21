Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987298;
	b=ywRd88wVfCtmGhc+No2etfM4K7076sE8ftQLs8OmY+KX4uCvNucxiMYddBHJr6wEaARd
	 89S72QocKnPyBUkQdVtbQyh4QhiSQLTw7Q2XceqkE9ZQKbu/hWTyP+QibLY1gZEKZ4zqk
	 CQWyMbE3pP3R5qaRoRchzDZypCxcpA4U9GKovrjc8hhP8Ls9vlMID/E4yhvzjrP2nV8iK
	 LHABqCYyBekes7mRJcMrwqb74SLI1TsdORwI2ZjV/oIX4+Li0ti0jqRq5HHw14vNtF4Fn
	 MB7LTYsiBv798Y80jz1h/VAVE8peAq99kPWG+tfNSafg85rrdv8cs5ZXdlE4NVvxhoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=c9vryEqVCzetkulNzXDXNRsK1Qr13QY6jhcy4DmMrdM=;
	b=E3JTxjIXmvkN6ARxTL4cuKFQ2dLlAT0hvnHxwx+ATppJ0p/jLDVT4FyBIq02jiWOiUz7
	 9jStno/5MRsbFA69Q0reo2oT2RNjchIphVBP5z6s7ea0cCG109rG3XLowg4S9Sg/v86rW
	 MIKzU2hhZvnjyTn2I7I8fmeLrQcSVIjpCrMlLt3w0+XPrqRMuNbZ6rYk+VvCcmDC5sdXd
	 0R5+EvYucmQTLqbOXRO+IO0qZvb76aC6fN84IetPi+v7ZeXJfqd2Jdm5mRrqfgJrshQ5a
	 HZVp8SvFhyucTzR9eXDaNXpTt1/xKPnmk4Qd/VxaZdIQMKDVlNSLgRPq8ddbf/mj6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bD97FMBC;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446E8606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 446E8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bD97FMBC
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67da3aca3b8so280272d50.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987297; x=1797592097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c9vryEqVCzetkulNzXDXNRsK1Qr13QY6jhcy4DmMrdM=;
        b=bD97FMBCV0ZyJTwk9otxTFne/1QvjAzHDvzO9qVXqcLL+vHH4V6w8bc/gF+ta3yzlv
         trM/KFTrdwCto7W9XOHBLuah2qioe7A9BvY2i37hrXW3+RZo3ghqIOdu3uFdYR/LgET/
         P4dLg/Fym/O0F+WJs+bsa9OBVHb8Pfwl1S1uzsZbb1DG/URvkDbwhBbTirWU6Sa8sOGX
         t7iGK3d1LLz7TaEIYtomABAWzW+HzR7Ql5ReoT1agTErjFnJMXDVe/znYpn5cZ/V2gY4
         oGTOCydFFy+ABx/vfIkd45LcriuOffWMSr5dzi5RRerKL1ALjtLgGNxaBfG9T9PnNDJ2
         gwQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987297; x=1797592097;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9vryEqVCzetkulNzXDXNRsK1Qr13QY6jhcy4DmMrdM=;
        b=cXAzQeMwrDySljhyC9llDnnp1dpIheHlKmex63fsJ0EYOTgjGdX4IbX7lzGV9I4wns
         zILS1uskIRRmDrP3qHNuhvCUY2QfVntE7Waw1RBXGKlVEcHrdrwlu5J6pQPk/ZpPI8a0
         BFIacczUFA21MHDTlutrdy4KRIsHImSetBLb8pUnmt0ESaJGSs/SNZemkJotZ5q8RK7R
         CQZ2tu0eX+7hMyMBcRXXpKD59QIvrJ8LtDkA2kvIxAJM0RmMg3OBxGV9nA5NBzAJ53jn
         Jpo2+wWeQQFh/b2gKtDXwWjjeixd9Jd7PQsAWgH9ukw88NFeT0H/IeQdTLJ6V/Lb2jnd
         m2VQ==
X-Forwarded-Encrypted: i=1; AL+hErEY8Lydw2aNEauUT9QfG4+UCZrYAcBDOCVt2kSUBO53cDJldvz1mxOVll983RamkD6CX65rw3cOBNUWWOo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pYM74/new+YbUT1x9GTxq9J0LA1R2/gtIDpA9gBo0aktpPfNo
	RudIK8jhSJcfK66qnMNNq8W1MazxA9ZGzmbTyL8UsTfOFP4g47X74Vpf
X-Gm-Gg: AZFdTZeOfbvLUvufVURoowEC7xQv8Iob6Cia5M6btV/SBL3a4esSWvgTa3RePo+8o7n
	AX4Vo/fKsO2bMg7cwJlv5h8ACLqnBlWrsj6K3D9Nh0595damK57uyTsEIkgqyMIgx4DAN2mBkxn
	UWkPe5FQU3vCCg9UkJOsMBorZ14C3PTk3NXaS1o3czAssuKxFdhSTvXfog3K4F/Nn5AVH4cGd0r
	AK/RQlJAE0gY6qujtsgfJJjKCMDu5PnbVQPB8M1j6pAyUbP8oer/aELSQf7+vdc4khNNfx+M6d4
	NvR12xOmTMWP0rzKp1a2PnoHmLtpNkJgFTeWMxCEuv+JZ0VXVtwtvfPHsnvHzYI5cRXh3xyqAA8
	ZNUPYzWLPo24s89uF1S9tqgpstDV8Ftvvrqnab3GRlaT0mOSEuaa37Dt9PXq/UmPnbCtBAaojkH
	IpLmzWAs7p/oIFXzlZDE+3MyQbIM6yto3RXzqRRtDqmSD+UtMK7Dyxt6O7HrnToId6CxZSkMaPv
	/M4QwHLQVwr7VyHLzYpcxOMWQGuSP4GJMoW5irXXRJUnNQB8Qc8NYOkuPbK2jmVzhNzof9cyD0B
	EsObPR3bHhLK1r97pMoZ2Ocg4Ym/+9l64as=
X-Received: by 2002:a05:690e:43d3:b0:67d:a6fc:6ba9 with SMTP id 956f58d0204a3-680501f7f35mr813154d50.106.1796987297116;
        Fri, 11 Dec 2026 03:08:17 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050aec61esm1072184d50.10.2026.12.11.03.08.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:08:16 -0800 (PST)
Message-ID: <0cb6c36f-90cb-4bd2-a302-d12af9761b4d@gmail.com>
Date: Fri, 11 Dec 2026 06:08:16 -0500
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
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Eric Biggers <ebiggers@kernel.org>, Hannes Reinecke <hare@suse.de>
Cc: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
 <20261211022427.GA2514083@google.com>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261211022427.GA2514083@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 21:24, Eric Biggers wrote:
> - For external rotation on the host, userspace can scan sysfs for
>   controllers matching the rotated key and write the key serial.
[...]
>   The only case where keyctl update avoids touching sysfs is if you
>   wait for controllers to reconnect on their own.

That case is the main one for us. A path failure or a target reboot
makes controllers reconnect, and each reconnect authenticates again.
If the kernel holds the key, a rotated key reaches every controller at
its next authentication, without any action from userspace.

nvme-keysd does not know which controllers use a key, by design. It
only loads keys into the keyring. nvme-discoverd creates connections
at any time, so a sysfs scan by nvme-keysd races with new connects, as
you wrote. Holding 'struct key' avoids that race.

So I would prefer that the kernel keeps the 'struct key' reference,
as Hannes proposes.

> - ".nvme" key description lookup should be dropped.  Userspace can
>   resolve descriptions to serials.
[...]
> - Overloading the host's dhchap_secret and the target's dhchap_key with
>   serials, descriptions, and raw secrets creates parsing ambiguities.
>   Separate key-serial options like tls_key=%d would be much cleaner.

Both are fine for us. libnvme will resolve the key name to a serial
and pass it in the new option. The new option also lets libnvme detect
kernel support.

> - "dhchap" keys should be write-only, with no ->read method.

Fine for keys loaded by nvme-keysd. nvme-keysd never reads them back.

> - Key lookup should use lookup_user_key(serial, 0, KEY_NEED_SEARCH) so
>   permission checks aren't bypassed.

Agreed. nvme-keysd will then add search permission for the key owner
(KEY_USR_SEARCH). By default only a possessor of the key has search
permission, and the connecting process does not possess a key that is
linked only into ".nvme".

Martin
