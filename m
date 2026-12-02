Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193803;
	b=leXzvq4J4KyDWk4Nh4xHTLvWugkP9zRnsTQEKGstfX7CHBOIV6i67jIvgOUwXDV63xzf
	 /wyacpO9jhj3wwd6KQ4suNPHqNS7i+oKwR79ctqS8wCd47OScdM/Ma62qdSo2k4oubpze
	 KkwVLO7do201CIYcMgo0veRN5zccVkGriGRtK+WyDBxOGoLva5dyDuDmwp6EP05MHx55A
	 GNxh1lWuEdhRshMf2ejbXt3mFX9KlZeHLFIgF8aCcVU/w7g5ucVPzw3HY2lHMkyNTV6x/
	 h3pLbkttjTupGBuL/JBYMKo9IVdtdrYfDTCvB+FiTnJflBxx+figvzmMVpO13GiqSYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NdLVTGUGYLn0DaxKOefjsxn6dPRyWG2b+CxaFsDiUfY=;
	b=geTnRDYJZJ2Q49f7chulRWg/qD5OnKLwCAR1PrpNrG6xEK9cjRDNaLTD2xx+pDitpzUp
	 b3AqURGcJ3vcgCYhqGc7OdvxfASNTbdklE2BWnvbj+mHSK1kqUhalTD2AzSziAurxGvBy
	 VVbeC9GcJublVb/eJ0FOuLGhl7aanW3zcUMt9lSRi6AwOj0fP5w7W6Fo41i8xyVSGSuAe
	 pZDIiDEooMzxbgu4XnDaZw32NeF7/s8MRnrnHy+OfTRPItMFujjGkyK6BuRWSDEl9z543
	 1F7uhRUCqG/Hizrfo/jKS/4tsmKnwgfMMi58ngH3Z3G2TJ/zKr1CPei0MWQRkdrgfVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tw30Ygv2;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA192606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA192606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tw30Ygv2
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so11547568f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796193801; x=1796798601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NdLVTGUGYLn0DaxKOefjsxn6dPRyWG2b+CxaFsDiUfY=;
        b=Tw30Ygv24qqikQpEBBY4EShvSE2qIxaJuuhGztyzCYqqwJjZWClY0y7ykL5xHPmvJ8
         tX2ZC9q67XRcjoILRRe6829Fy8mnl0B93JXWjl5UHm2IzLX66omdUO6eI78Bqe1KuGt8
         SHkTA09toziXpfenPfy4s9kHCQcEKtA7Ra0Fd5tjlzmo7Ka1o5UeXXXjjKk6niynG5WY
         l6KzoivUuuJtAAji5Dhx0GR2Rn2pvVS0fIdEMMNYI+1AxIEmp06E+PFOAN2mIp/pDyug
         7UchBCMW7tp1xVo1qdyBvPmvmG6ENh8YeWI7KTmyjcEow9M08O36sl4DmOMGFaq2APPA
         T3XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796193801; x=1796798601;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NdLVTGUGYLn0DaxKOefjsxn6dPRyWG2b+CxaFsDiUfY=;
        b=ql+LkrpQ2dNxHtGiwsKV1LXKKtnwCps9WZxfCF4OseiGfFZbgrgMv9eq7oQG8Q6Imq
         /lwtD38kIVTxSY4uYPCLAYqdpgA+y9pqF+MLQkviYA3PDZFbYt6H7wVTQqtf0c5ugzmR
         clLx3xPfOlfFmShRnOaeBzkf7V8oEuBlPyV4/44xgBt7la/Ou4BWkuMjOwNNOYm/TjN9
         nt6g4zI0IzQDMywvDk8D4mYJAeD8zevnPXgLmV2pB7M+PwxW0VL9PiieF3sFcr6mqdPM
         0yNJ5LyV07LChAwmbrWajXVwsAcFs7C4zhEx7wBzDa6NXfrYgSyzIju0HtLq9ucGcuJ0
         rzTg==
X-Forwarded-Encrypted: i=1; AL+hErESXokZpYqxh1CJoGa/r29eLIBCGMHjeUsB/2d8Dtu9Wx4MC/yBpcRRZnuZMHfz/vCH7h9VdKEsA369jmI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9V8qInnpLbx4gAWm3mzxHgW6fMD5tgVFs1UB/9OOUMqraiJH8J
	OQSAaoM7YcnrRQDHJAy3Xtb9p7rhGst8zHjJsn37MXiW2aERGihLKbR3LwQbctXz
X-Gm-Gg: AZFdTZe5KzPDVfGRn1UbhOA4PkGuUSKOVa6JseTRVPH7UAnLrF6qKKPNw2vsWE/aFVT
	ly8wGmgE4hSVoIPSIHZtgAFxOTay3ZvkH+XFk2iH51Rikpcdt8flyGcVM71JglRVLOVj5aazQrW
	V6FeBi98nIhur1FZ3I5tlFbK/5a5tr3bUZF+7JiiEJfr7Tj2RWCDc7WK6EQ6E29WrwzUnvMNmtx
	dI37ptv1icI8pO8uZngAmaISZFlfzRZpLrn9nbDRYmqDJQwe2jOpQgiV67B5kScWE1XcRJodKJ1
	+usQd6hd83VDdbORt0VqmznvUsBOEBpKXjH62Yap/DCCKvHZRGlLkxF/w1EdemrOIvbtHC4EcsX
	HmaWawyh9LSNRfmCx2JZPDyvX/oJ5XBj5zLp3Zwsb6+SsfVJbICrv2hi5xUlBL1F54GAK+Q4Bkg
	3U6o6iAh2PgzNvw+pRGnoL/ivYDnabmTKkVcbs3aI/82c13XqyMwYoV+r6RuKLhN/QSRFkRI/WX
	w0jNIUc5Fd4A1IudEuRn2138safdDG4M1VDAIHLE9w9fqlWJh7xd0wZVt7W0hqEKU/YqaAbOoc+
	bNPK/ueMs0AcK6E+eni84vIfgy6xixpZlSsQcKR4uTY=
X-Received: by 2002:a05:600c:154c:b0:4a2:729:f7ce with SMTP id 5b1f17b1804b1-4bb8881c378mr788550395e9.8.1796193801199;
        Tue, 01 Dec 2026 22:43:21 -0800 (PST)
Received: from [10.51.13.84] ([193.118.38.73])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b1ebsm74528531f8f.33.2026.12.01.22.43.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 22:43:20 -0800 (PST)
Message-ID: <4d006f6d-aa47-4828-9fe4-daab0b2b7e99@gmail.com>
Date: Wed, 2 Dec 2026 07:43:18 +0100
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
Subject: Re: [PATCH v3 1/2] dt-bindings: bus: Add Altera AXI Timeout Bridge
To: Rob Herring <robh@kernel.org>, Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261120-feature-timeout-ip-v3-0-affcc644af5e@bruker.com>
 <20261120-feature-timeout-ip-v3-1-affcc644af5e@bruker.com>
 <20261201204917.GA3857649-robh@kernel.org>
Content-Language: en-US
From: Vyacheslav Yurkov <uvv.mail@gmail.com>
In-Reply-To: <20261201204917.GA3857649-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01.12.2026 21:49, Rob Herring wrote:

>> +properties:
>> +  compatible:
>> +    const: altr,axi-timeout-bridge-1.0
> 
> Where does 1.0 come from? 
I tried to follow the naming from other Altera drivers. The IP itself 
does not provide any version information 
https://docs.altera.com/r/docs/683609/26.1/quartus-prime-pro-edition-user-guide-platform-designer/axi-timeout-bridge-ip 
.
