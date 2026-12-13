Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124597;
	b=GXSg4c1NBjWqFUfhG5pMaRFOcpt1ZD+tllExPJOpk2zxMUTR5aXoaUsiDJyqDCDFskbn
	 6xhlyZySAOi/mqbZ3XpLAeVQz1w8y3rW3vfjNTwmE8bVIHwyF7pQOXZPji8Is2SDEdySb
	 jS+6HtKiqvTTGhCjLh7Yl9lal4gFvjLQMvdRQ1tqMcf7r+ht1OFhgMsDau59GcqkbMflL
	 mCHggbvzoN4kxUTGl6ik/BvBmN6tJmINGFfC+/lNcvH9OsVCSzt95kRXyBlto5aO8H23O
	 Pqv3uQ0HqNAtBZBNIoCWQNrBRSk84VynsxjG0p0wS45sBWCOOzHKHMeQA+EJUMX69hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/1/Jjn2cHcufKGliplTOEcerzqryROoFD76m6Kl7K40=;
	b=PA+dZ50CkEjdpqQCtSDM859EIu4KiLoKSImvwfbynR4LU7i6q1apH5T6rpsOU7CUWM0F
	 8RUG5ju1USdkLfuSrWB0BmIx2jQmoR57xurXGsPKISDsbuR94gYT0Vi4b6Ey+4ZY6fvm6
	 oUkJg3bqzs9X1LJSNvQkOmRJmZeC/PScnvgoyZPFY+zHabJoYWhpoRa3GkLGQwmqdnu+v
	 UTe37FRXrTzAtSIsNsIoTwT5Ei/IP38Uskl7m+kWH6ayuXeLfW79L2By+lJF1lIhBsef1
	 ZQ7M7zH6+l15n+rEsFVlKElIuKLOXx0nVHa8r8GKwMmkXqpkTVtrlXixrN0qC2hxgqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lIkd+ROI;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09922606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09922606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lIkd+ROI
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso4856175e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797124595; x=1797729395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/1/Jjn2cHcufKGliplTOEcerzqryROoFD76m6Kl7K40=;
        b=lIkd+ROIit+SnG/e8QqpZbkGnyZdSoMWe7Yu2hVPJHsFJnwvDLujamKt5A5GBwN+RR
         bKpszXZb7CS6LC8rbOhmI45NQbqYz9ht6j15PcY9LVt1lkC4iBoVN8Y8ixFFHS0Atewx
         sV87f4PRzHH0SjDoOFRw2yRHZaXPQFQR+FIYLvURKKv4EgreMHJiMokvet8zOLC2MQna
         bqkHbNyu092Tdty6Tjd39TK3VgFBtgrdXSw+oa8Hq8BjT5op46HMFGkNU8F2aLUMUKni
         PeS4BKbd3Hknv3UeSXDX3Hww0/aavJaVVyHCTZ7hAKiDGGpNTw+wlGfHOyQeyAOARE5a
         ffEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797124595; x=1797729395;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/1/Jjn2cHcufKGliplTOEcerzqryROoFD76m6Kl7K40=;
        b=2bgwe6u5z9ajweW4sKdLAd/9AGqpmZne/wdxLx8F28Oy8JMHaOs1+ST2ppKoc4zme4
         R7NrNrvp6ct1cqEcRzbnw9H7YD5SiTrpIJQfwz2Ctl5WRTHf1HAbm+ZxssfCLwv6V3M6
         5Wfzvi39VUV3crADMUARDVsuTmpyAZlEquBfwol/hvGn0DHrRryg3D1wyCmBnLYrXTqk
         BvCN03fzAsj7RQslznWDbhM73dp/2KNiYHu0WXjvZUSWy8tErkNBHALyYtcUA0Kox7nX
         PDVxWkgjQC8JvOP3riPMhoga7iQTN0T7Pjvu4y4XJ5k8/rm+NjFFrByeFDNPU5N+oyMX
         Nf9w==
X-Forwarded-Encrypted: i=1; AL+hErFcd5B7bZDzonGYv4fXkKhhhCU0WQOEHEr0mFPj6ixD0Fqh0PrtItx6QTuBaVse5Mc8Is2NVPodkL0Pjag=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Lq99h1qzVpW4rNlMBdo2VTB0/GHy686wh1klC0lKNQCqhhevf
	AdTuMOqGWOMD61PvMIY8/PxMe5vBuQCHkTF+0NNAcf++UlTF1o5SYXgRtlr6bx4sQpQ=
X-Gm-Gg: AZFdTZfqrZky5NcPnnUaaS3JzScdcz4goCWO7s3Piy585TkDoowakrjNiDKGMwpd3JA
	rgMGuerO+2VNnWau7e8Thjxrsp0uXq+qkyXth4pFHkSzSvUL7ZwLamESO/MfESm569XISYZZgFm
	fm4GzHQf6fL99OASD73RRHyt90OE32pRLhaOmhVcEz+xuNulPhgkXhTR5JITi4V9ZTYEIOH01St
	5D4EiXi0GAizvtcqzlO+WMjc7Ka2g/M54oPe/DfpO+oEx3IcQKCB8f2rOGyClr9+BfAwcuN7Rrf
	6q2go2KjaDC8Pc1lxQY8cH5Dtpmk65qPbUaUp5zuL9p7cJ/p87R21cUynWw26/RdNQdOZqRnVqo
	Kwr9PKPILNKascfzc0UHgQhZBwx+h5xFbTRP4VZl1VbkppG48Sq5wDs1vk6AQYsbTWye6fhiCnb
	mQY5pdOKgGVgPBaJOQ7Ri/nPQ5yxNj1VWr4SMpO2YMyoyuexaI57kccpKCuJsUyy4bY8paZQ8gQ
	Ks0cXhTe9mU9tFzHB9fv5EK8TkDLD7aQ6yhx4uhNkbRmZX9n9ZWuSoPF/5VawVgvlT94vLjWaLq
	6jqkGLNduBNckfMcliZMMpAjrZ0nTU2SQCM6xHZNdw==
X-Received: by 2002:a05:600c:4e41:b0:4bc:587:fd64 with SMTP id 5b1f17b1804b1-4bc34d849dcmr48927215e9.24.1797124595360;
        Sat, 12 Dec 2026 17:16:35 -0800 (PST)
Received: from [192.168.0.167] ([93.107.73.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a152882sm848860f8f.3.2026.12.12.17.16.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 17:16:34 -0800 (PST)
Message-ID: <2827be3a-e506-4b86-83f1-41a0369db5c6@linaro.org>
Date: Sun, 13 Dec 2026 01:16:31 +0000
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
To: David Heidelberg <david@ixit.cz>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/12/2026 16:41, David Heidelberg wrote:
>> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video 
>> device nodes")
>> Reported-by: Allan Siriani <allan@fatecpompeia.edu.br>
>> Link: https://lore.kernel.org/all/20261104202313.72494-2- 
>> allan@fatecpompeia.edu.br/
>> ---
>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Hi Loic,
> 
> I'm afraid this commit made a slideshow from imx519 and imx363 
> (downstream code, thou still, not shiny ccs driver yet 🙂 ).
> 
> --- LLM measurement and reasoning below ---

Too much LLMing already not enough animal humps problem. Simple 
reversion is the wrong thing to do.

"Sorry, Mr. Kim. You may be the Captain someday, but not today,"

- Check the DT for the presence of iommu
- Set flag if missing
- Use contig ops if missing
- Else use previous method

Transwarp achieved.

---
bod
