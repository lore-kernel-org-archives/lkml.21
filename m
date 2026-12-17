Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533429;
	b=mdoxGmMWYSqyoLFFB5tjlN8kK9UyhaXjk5I0feiii+9xvtWLX8tHx1JqAqaso4Rp6fmg
	 pEI02XGM+WtVu1MmkdLQNUlEIacP8WHLYuPJqSwFG7qjQ0L3JKVx8U6KDdWKwU4UP/JvY
	 6iCPlcimghXB1/soljrTxJNX18C+TLH7EnQzNQXDlqUscFiF8e6bAx2mKvqsXnhyGF0UR
	 JS0K8+yegdTUZs0PDHO3tZvgtQ72OwlKfYRTdzv/IMRZddBDBq2t71Kutu5nG2I/GWe0Z
	 kPOR5jf3myN3UtcL9OS/BUeql9V+6jKGV9rMtRi4/ToKHs8cLZ14f/jX+eiPt8+SbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zmSYOYYoWzOH7auSDB/u/83NYB2GQM9ODnJ8NGaaD3k=;
	b=eK4madDtV0bT1F71WJOOi+qKN27Eh6GtUMKe9VVY6uOODt7IPh2/cRxEiFlJqV2ZPK50
	 oaOd6vXufAJbzE6cUVzPctNIhjonXYoqEr71ZWTwpDcmahosxaevYs0V+/RNJm3QC4CbA
	 VkYwuCi+bSnm0WoODUAOzKpoESZCXz5erCeUZG1By5C+1v0P8o7E+xa366xdn4ikG+S2W
	 ik2HXptIFNdhnLa4qY6kjmgSJKo7RYJ2jT8Y/zBS0yu7uA0Zy8Zrxp1W47AubJVW+ixAe
	 uDCr0BFlvaGTZku/1O/DTS8jemLIS5oYATkiqRpEVv7p2rAG2lWGhcPPl3Kcf2mt8Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIXZapDX;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C423D606C995
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C423D606C995
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIXZapDX
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so1588745c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533428; x=1798138228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zmSYOYYoWzOH7auSDB/u/83NYB2GQM9ODnJ8NGaaD3k=;
        b=YIXZapDXJkWsxOkwlB/jLkIXOYqihYNU43VKbS3nDT2nv1R3Im6zkrIbcGBB9mXCGf
         n+WCWU/anMbRZNmLpXCtxtq2vmX67kB/ToYXxNOv9bApCNwyKUoqI6DhPoDaWV+pDLW+
         2rz3vd7l7V592OhihBtfKmFvJLEjOVYUqZDajtQbUfAX/aZrbMBKaOmV5IRLCjmsZxyh
         OiPFdL6q84Hmx/M/649dF2ZQOwA1sgOSDfh91pbIsRFLCXjFECb7SE4gS3OU539jXkbQ
         Fc3MhgwBAL/RbZTQfnvKQW2zsX9ebL3nbyZwy87fUprMmhUUsi6VVq/dkpXHdMXFTi3r
         WE7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533428; x=1798138228;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmSYOYYoWzOH7auSDB/u/83NYB2GQM9ODnJ8NGaaD3k=;
        b=Qi2w4RN3jq52HwL/jYQsxbifggBsHdA5GcJOy++ezhlPNks93yVLVhaTIayjTsJdlQ
         ZI5im2+0VCkCO/l6v/IiqhjlNJZ8uPrD4QdCIBYkQFXVtRtAWQIcCgWFhLKCwuIi3n40
         WNK4vGnjIqvlXlb3Pj89wgld4U4v1e8GBmyQC8Nw0k42/8W8xWb8otPoC57LYzCRduUW
         LSb8aezZhFRp8dRBGz3zPEsEA+yHniA+4FKXVQW4QTzzbI4bV0hZ4VXUST0kVhMtCLYx
         GwkK9LjC43Zxfac0LDoplExZJAL/K650FJXmojBQ9OT3rx91e/2ppTjS6LpFl3QESquh
         Is9A==
X-Forwarded-Encrypted: i=1; AL+hErH1sp5P3TujvnbIeEqGjfQAZ6/4wL16CkGGGlYI8BJYthtM+0W7GEifzvOgnsA0dmT/M6tkzy09mI8Z4i4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3OeIJWWcMhQ4Gbf3KxELPAMMTuBwdZ9bTsOXKqgAtg5q3HPfS
	sCMcm8VZF2NMw7+eZJcWy5u6z4JvWv2UBZcCHz6bFHyw9F2iUowtZSC1
X-Gm-Gg: AZFdTZeg6TTOLQPRuMH4KNKqHtxW1iJ/dKSnd44fkJbIr5kgwvUSQot44ubFRpPJ4jE
	np/3xTG2jAagW9n6nrtz31MSLk5J24vKLmOxvgPcvAPkKp3YA2PrBUAk0jxxoJffW0BfCK5dpUQ
	dSQUnomBYinD7Xm+dlR6C1ISQ5IAqY0gJTkiN5AnqbkvxoD0KqkFZ1mERkP40HHk5NAH51UDyq6
	KtFDoBYSPeMWxPeOqQQEhxIptQtxWqaxb9vAYxYIY9B1rw4MsLUwc+VZ3/xrVCBnNJv76OhNbCp
	co6qxEtlo/mGJNaW9ciBKgfiMr5gwYersIUimL8SRpkBnLLyd2B9ycqUvDKyGS9m1tXs2/R8dYi
	hMPzBCsm++cYDM+ETgad71s+pPYEeJguuB6/xwOP/LkjaDO+k8sRwIqcE7BHhfX6GAvKL0g9TrU
	9MI4ObdlkRqEKeAo3Q7LESDEwCSfr/JSQADJIVoXt9gIvA9dz4AbcBcebyf8699UAeThZJ+xE8M
	pGhYi7gaNZak02XUgIAyyv0EncLtf3kXc0hjjkl3tBzKMT+uPxr5ZkEsxzXJZOUPDMg4lJGAcgQ
	BtjfeYiSaF7+7QC3O4xHumYclOFsVRmfNxiJJ8zF8z2dHxG/T5fPyFYn8dbofpIoSkq06cVs4M3
	OqKLlK6r06wpFbVJzyh5j1qLCTERUVpSqZkUqIBDDvv8=
X-Received: by 2002:a05:7023:d209:10b0:1b7:7e58:263f with SMTP id a92af1059eb24-1bc0c20428amr2348852c88.31.1797533427682;
        Thu, 17 Dec 2026 10:50:27 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm19310635c88.5.2026.12.17.10.50.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:50:27 -0800 (PST)
Message-ID: <105cd079-efe2-4a60-ac67-12296245c27c@gmail.com>
Date: Thu, 17 Dec 2026 10:50:26 -0800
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
Subject: Re: [PATCH net-next v3 03/11] selftests: drv-net: tc_flower_police:
 Test that rules do not leak
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-4-mohsin.bashr@gmail.com>
 <179751860732.3147.3052125380687529423@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751860732.3147.3052125380687529423@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/17/26 6:43 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] police_no_leak() sends bulk hardware-offload work through the
>    shared cmd()/tc() helpers and never raises their fixed 20 s timeout.
> 
> --
> 

As responded on v1, any value we select would be arbitrary and hard to 
justify across the variety of devices. IMHO we should use the default 
and circle back if a device needs more. So far I have tested the series 
on two different devices, and both finish well within the 20 s limit.
