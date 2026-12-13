Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157542;
	b=NZ88/rh4OyJbDclC76/23eNx3fyUEPgb4e03VNuP9wwXxTQ/s4vNDAF0Seg+BpOB1txC
	 5EnQ7r8p/3teO45iVg35Ok7w+iaIUxlM00nwfAwimc96M9Wxi818pA0jUb+pylg859kYN
	 ACaka2nS36Yv/O0n1Fb3mdyKWN78JKeh9BA4OoMHCClqJYHpiEH0PisYErk/J7AbgJzSg
	 Loa5+2yDlYPd+ul/XrfI/M6YFDfPnzUt/8q4jYyDZHjcRRgjdPoaKyRkCLn6z6oHCKUKD
	 lxW0PZih88Si/7Um1ctPDxz2rLfAgpVkgfsNAK0chcJchYsJpKtqTN+a80xGOI7+L4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WeXUQnG4eyLiUBdVdmlhMwmMr3ULfZixoa0H6qKspLs=;
	b=3sotKRJla14I3hrgRnk1SsP28LvVubdhY25P2rHjtlvRw+ScVuEhdLAdIc0PXrKCFY5m
	 o5NUmYKWnf8qmj9cBdGfejeO0PziXiErFmlUsd4bwWdvZ7LtQnPxm4cpZncW3cynnHBq4
	 vgQZrzKV6vRYl3U8OgjGohAnAPx2fVefvErnvLm0lnxPem2DcKIGOf3dNn6lsRoAkSQZI
	 EVQuX+zsySVp/L4N2E6nG3JnhTK9P/XXoHp5MRDfDDQgd0RAnxIwTKFwHkQPXMVbpdZ9d
	 9Mq4BoGAU+eFf84acN/nQRUR4Fe1XjL7CTBuBQM2aBWYQFCA/+oFVwoC2Ie1YEOj/0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="gCw0Og/7";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC80C606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC80C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gCw0Og/7
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso862016f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797157540; x=1797762340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WeXUQnG4eyLiUBdVdmlhMwmMr3ULfZixoa0H6qKspLs=;
        b=gCw0Og/7wtjIBg0Wa9sK5YmfoQKQkUqnXw6E4ZUF6tKthWxSRth1mxIDkV4nm9b09f
         gdZld7yEtzD0Q0Ure6fRUPuvgl345K2/HRGmXV0GCf7mxo2vyLb4QgJZl+Oo02qzgVgM
         W0khMgEDOOKXoQV1Lxsjw/Eq+uxoCj+p1sfzpbsoOEkLXW5RGLU6quDSnAZx0aBtg6VK
         7N3kx2ZdUOQRS26qbYBTUP0b4xnPaGiaugdGqGBJaFhcGqho4LkFViPx7G21amd+InGk
         ARyM0X35NkMvn+b4C8qz+OdeuKc9ynuhS82jUFWvrNmk0YH5RDb3k+jXsHsvp7OcfCiI
         9R7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157540; x=1797762340;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WeXUQnG4eyLiUBdVdmlhMwmMr3ULfZixoa0H6qKspLs=;
        b=BCVCOGq6puuE1RelF97sXFw+QXnZNRrqdO2xdeJfQWs26sDx++CJv1eysPsDt147lQ
         me97BfKWVcuToh/NbIfJE4qodEmR/YhT8hBXaEVxQTh2eMiOT3nkY8R2AqUCTjjzFIIG
         S76YVGg2rbkNMamoLc8jb0dJ9x0enMVRI3zdFh/vdMgi8Ei/pg2dUnGtWTuiaJQ/uxOp
         6rRkJLxsyPFFoH7+xXL49N68P2v7y4uVErp8qsZEBn9wBJ0QeB6x3CQdlYwMX7KNdYrn
         75KSZzDqNPcmsQyeu4iqvBZ/meOjRqJjjvo1Sp46MKXAbQyY4F24atoY1szVT0+S86JE
         VxXQ==
X-Forwarded-Encrypted: i=1; AL+hErHqJk730suYMjk/eUAtSOZQSvEexbNGKbyR5VfbT+QJa0QgndT66fS7BWXb/VRTkeI7ewkrjmg1HlGRU3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUr4e8pvg7m5W4oHdVXErqP7iwtfZiVGGC658fjcTHXDv+ylzh
	9yhcsGdjU9+bNc9Oe5URm+5sVI5C85d2r4P/xU+R45Sku2CLm4AmNLupzhRNunUTQtQ=
X-Gm-Gg: AZFdTZdlmzhDU4PM37Wq5V7wbF6eRVGC1uVqFYqv7aSi9RWkp0uwSGe1YhLz/tX87GB
	s1rm69eeFLwF8c4EPjV4CWEeuQL/54SO0R05+UIex8o6uzN35o2kJtlkx5hn/T+ekEtp3YrZyjR
	EZ770cfGwxQaMKU35piVOTyP5WHDaw8IlsLd9dKCkJlVePWyFlC4LSeV7sJN2rvibXNOUXrdO4/
	R1qKD1I8e7oA7LcVRhP4AwN2328VQvAh+2bGuorghDikISBDk/ZgkBQpp3TY85m5AHauBJTsEjR
	2wAjNZOf5qY4FCdkpRiWMVt9qlrtDB3qGqyTQ6qKLGOy6EizLjzYfTIpSov2YzM4pflivIYnwzD
	AUuf/fysnYUd9E97YvEVg+ADLN/g73KBLODScjmexDTQ6jgYoRht0/q/+pmY3ltNj1uY983BvKe
	vjXVkfXiIfWnt31jGYlvR2xoFTL1hpE/RkNEVcN53LWGU5+Heiu2igkdWHbbUPygnTmD5/iVPEs
	Gwg2PadTxlgfB8qUCPSYphD852OJ0MR5QA5hJl1Dz/C2f6338vd5zaKDKYKn75dTC+0z9iJMfJQ
	nKc9w4o+hY2FrQgYmGCMqNbZXaO8XXHkg0cakFu8Rw==
X-Received: by 2002:a5d:5850:0:b0:4a6:4862:28f5 with SMTP id ffacd0b85a97d-4e4e35ef942mr7097100f8f.3.1797157539632;
        Sun, 13 Dec 2026 02:25:39 -0800 (PST)
Received: from [192.168.0.167] ([109.76.11.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cff1sm2810590f8f.42.2026.12.13.02.25.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 02:25:39 -0800 (PST)
Message-ID: <bdd19646-285f-4bdd-b19f-8cf6d8353a80@linaro.org>
Date: Sun, 13 Dec 2026 10:25:37 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: David Heidelberg <david@ixit.cz>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
 <2827be3a-e506-4b86-83f1-41a0369db5c6@linaro.org>
 <CAFEp6-3++EhtcvF2w-7tbjCiiURaU1HVDLf_ZQq7S-xW_gisWA@mail.gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <CAFEp6-3++EhtcvF2w-7tbjCiiURaU1HVDLf_ZQq7S-xW_gisWA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 13/12/2026 09:30, Loic Poulain wrote:
> Hi,
> 
> On Sun, Dec 13, 2026 at 2:16 AM Bryan O'Donoghue
> <bryan.odonoghue@linaro.org> wrote:
>>
>> On 12/12/2026 16:41, David Heidelberg wrote:
>>>> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video
>>>> device nodes")
>>>> Reported-by: Allan Siriani <allan@fatecpompeia.edu.br>
>>>> Link: https://lore.kernel.org/all/20261104202313.72494-2-
>>>> allan@fatecpompeia.edu.br/
>>>> ---
>>>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>>> Hi Loic,
>>>
>>> I'm afraid this commit made a slideshow from imx519 and imx363
>>> (downstream code, thou still, not shiny ccs driver yet 🙂 ).
>>>
>>> --- LLM measurement and reasoning below ---
>>
>> Too much LLMing already not enough animal humps problem. Simple
>> reversion is the wrong thing to do.
>>
>> "Sorry, Mr. Kim. You may be the Captain someday, but not today,"
>>
>> - Check the DT for the presence of iommu
>> - Set flag if missing
>> - Use contig ops if missing
>> - Else use previous method
> 
> I found this nice/long thread, I think this matches what we want to
> achieve: https://lore.kernel.org/all/20250102-b4-rkisp-noncoherent-v1-1-bba164f7132c@gmail.com/
> 
> Regards,
> Loic

No I already investigated that, the LLM suggested it but, user-space has 
to churn for this.

We 100% have to change what is in -next right now, this is a regression.

Adding q->allow_cache_hints = 1; and churning libcamera is requiring 
user-space to change because of a bug we introduced.

It is also possible to use q->allow_cache_hints = 1; with the existing 
previous buffer allocation scheme and the one you introduced.

---
bod
