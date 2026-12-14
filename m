Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260770;
	b=wFeHArsvBt39WeJW8iWPh+to7DBqqegR6nyf3y92QVfkexOhoN2Yu1HElyvWZo63Zz6U
	 ZSKfVvxPau9EMKIzumHibPkXTglmOpPPk4hxuO4IW1Hn7YRF5Wk/3ZzGuIcT/HKszN6xJ
	 fWbcIUlFi3ggSR5UhF+O3ly0kdqNG2ho/E2da4OPkwGgv74JM4xpcHjAfNJ/d5o97Z7NK
	 KflumV7kJtKcr0M6WUqk34S54xpawHbDjDGVp5xt4o8NKA1bItTjjJUIRD6ZCyHhL/lkg
	 oJCv1ceabIp4whzflXFZFkx73XsxCoIHxiQIDd8oz3VqHobKM+OUQ8oeK2JtyEflcgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2fvxJvVcK6T+9QPvv1RpW6045pbW8t6kJ7ZT3s2g++s=;
	b=LhPR2tvdg40V9Haz/A/gqhxjGI73T02vrJhjhF+63tqZLadUwr2TUwaoh3SC5oC8BcK1
	 hLbhzb+mCvl6lp+B/2KbZswB4s8iGD5+VtE1+WtAewFfV9fTNyvsqPFSEulbRiSiRdgyG
	 51D6Hmyh0K2V0Ttw9v1YIVpnlpkcY1VeONAC85Syh7OPbWEGu2Nu1KZZmXupA7JI1LKrW
	 1Aow/5Ue1uQrRNen2ieoed1HHbM+5XvDqMvJ+Dr7w9G1uY9cXjE2b/XUo3J/lVEPQz9AO
	 ItM5RDRTSNzpqUUxQu/1U37Hysyf7H2WoIazKrTgk4SSDc7ookDqsC1Rww6waKJK0UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4pwWk2N;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C60C606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C60C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4pwWk2N
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f49818eafcso15659935ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260769; x=1797865569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2fvxJvVcK6T+9QPvv1RpW6045pbW8t6kJ7ZT3s2g++s=;
        b=E4pwWk2Nri/XihPNNwdjLN8nGjY/JvF+FYHUETdq4w1nntDi8n80k0Hp3QsxLy2Lmw
         AnxEeiYS7J7ZGlbG8/5H64lp4RLyGAiuYunzKLcKRLhen6GhIkviZdQDkknI2ny77bc5
         bT7yiKLcFJcjp5aLBc2DQF5OvlKlfEx3M5rxfSk/zcoHmwIEXZK/8ytgYE3+rMLuiulw
         hvcKYrX2MIhP3LnhCSN20oMmQuwPfzA81OYnfMIn0saXBOjp7z5ztQqRHI7wlg107Qe0
         5h4gFEeCQALLqMD1/GwhEH/TM48bpXt0hpypqwrriHkAfrvMxoFAm0QUSH49nbnYOQvd
         2q7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260769; x=1797865569;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2fvxJvVcK6T+9QPvv1RpW6045pbW8t6kJ7ZT3s2g++s=;
        b=x/EhlBfMkMHtB/xEOLjKykAUaSP8X/gHBKCk0s9t/oXqy4Tg061CnE64D58rdPjUgP
         jooHAjuLzjMiGv9f9rF2WcqaBTKkdN0bdptUvgVMUsFjEsRbdAnTXqVuu0Cfa8Q7qmCB
         ZwTx1Cr6Kl7NDq2aekoAeYgsB5Cx+pmhJejQroFLqQyrJMDSGcdmgydoj5CSxe9JWrbd
         Zi2YQv9b0SlFDzBMpuLdSCe230/DYpF0nFbX2cDDeNOlT0WxN5ududFUTLjY8jPvp7AF
         AYCGrL5HlGvg2aY0NjkML3G6E6TLflUWgCfpl557/ivbCu5jW6+3BD3p1tyPz22Qb6/1
         fyFg==
X-Gm-Message-State: AB4q+uFmuO5GNRF44wP8d6n5WFu0B1Nbkq3dJ51sp8WWbGgdA7tSiEI1
	EuKUG3FUDLmi7ysy2FsD7MVU4H1vEuGOoknVr4Jz3gwoJ2JIWW56O1Q9+t2+Cg==
X-Gm-Gg: AZFdTZd97rdpeMJhGsIyV0EAOwol2i2+dymsESiqSvKXkuKGEyOWONZXzy7g3lKOVRN
	e+i+RF7RMA0+8ntoi7P0SvdGAHkRkhhbvWVEbNQPvHtZn+PhVHn+WUZZNvKTLj3Ac/V4fpFHrj9
	Th6XUibMC0mYsKMlp/+KRKUpQVo/hvOrk9vO3dLnxDn9LRg0ZCRBRe6oZcDPxsPG0rnsJLgQGYz
	CmFPDAX4w3fiMfUDSKwIwVRU9dxnNeNldrZZuFH8hyqJTpLLZlfMkxuAuBNim9M/gD1e7EktIrz
	AiPtulCtCS7J26ztmybw0nKKApJv+MvqPjx6HEc1rOy56vXZklHPaA/Yph4/S4sjfvEY+wQ2LvU
	XvRV52PlmD40y4bofxz+81qga1EUraSgeCuZPaWEVY6dJ3A1JtlprWQQJyFzuvbiY18STVeYQ+P
	D/MWV7y6gTbO7+lBXSGkgrDstT8mWz/2oAYveXJbPyWv2JqJfA4PdSyhlOLH4j5y89nhVbfp7Ps
	tGKzG4kPf1j1oQRMKkCixGN/wwLc5cP1D9lNP0ltxjVoUu1ZzS+E9W3iV+u+NTo1LYQ0AvFtBYI
	xUXuTyLXH9xPhxEyJhNmHMTKCwCvWtY7euiqb5cF3AbqOvStdDLvoLnTNFsYab5UDrFsKR25OlT
	56aDMa6C8
X-Received: by 2002:a17:902:ec84:b0:2f4:2506:fc60 with SMTP id d9443c01a7336-2f4a92b78d8mr55968405ad.32.1797260769220;
        Mon, 14 Dec 2026 07:06:09 -0800 (PST)
Received: from ?IPV6:2409:40e2:1a6:f1b7:68d4:9ba9:241e:fa09? ([2409:40e2:1a6:f1b7:68d4:9ba9:241e:fa09])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b2031sm45301685ad.30.2026.12.14.07.06.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:06:08 -0800 (PST)
Message-ID: <3c1f0fec-3bd9-42eb-bba6-44c27f98b5c5@gmail.com>
Date: Mon, 14 Dec 2026 20:36:03 +0530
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
Subject: Re: [PATCH v5 1/4] platform/x86: hp-wmi: fix platform profile values
 for Victus 15-fb0xxx (8A3D)
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: LKML <linux-kernel@vger.kernel.org>, platform-driver-x86@vger.kernel.org
References: <20261123152917.14260-3-nonameblank007@gmail.com>
 <20261212174803.19785-1-nonameblank007@gmail.com>
 <20261212174803.19785-2-nonameblank007@gmail.com>
 <eb885cfc-26b0-338a-90bd-9188983d0944@linux.intel.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <eb885cfc-26b0-338a-90bd-9188983d0944@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/14/26 4:37 PM, Ilpo Järvinen wrote:
> On Sat, 12 Dec 2026, Sourav Nayak wrote:
>
>>  
>> +	/*
>> +	 * Boards like 8A3D, Uses distinct EC thermal profile values
> Misplaced comma and capital letter.
>
>> +	 * (0x00, 0x01, 0x03) without sharing balanced/low-power
>> +	 * via GPU CTGP/PPAB states don't need comparison on them.
>> +	 */
> Can you check the grammar, I cannot seem to parse this sentence.
>
Thanks, I'll send corrected patch with V6.

Regards,
Sourav

