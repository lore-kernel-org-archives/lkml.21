Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687532;
	b=4LXc8nMxIfv2aVvcR8LjNC3pOBYGCIKVjiKYJ08w2hXPnCjRW53cZyCYalfXadkoAFq/
	 u8x2kIJT8beSozgUUKiIknpKnzLJZur1sAe+6lwfbkA2VqPI/tYphawqQ6alf72ZoDJsl
	 bk8Nt1JNiNuHDNl7byLza23IQOk49ko23mEPZvOmS5lL1u3eeMDcDgy3hGujDXf/42RCS
	 byOFl6gUag95ZK6Fsb1eGlVTG3Gqp4DSgZsL95oG7vLpXeMO8m//M+Lps0IH6DSA2TiQB
	 a53Sq/Ri6i4ovhPHzqkZFUO+YqRbh1nCdj5uT5FCt9oux855M1i9rF05tpyxkpG4u6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=keiK1Gr4QSOefWHxCf0aHuyW2DG9emDQyGDDMKQ3LX0=;
	b=SCqqvUi5ZwoysrBo8apKf74AlQdL0PHxD1ZkvmSC2UJaORaGSDygtQuNK+d9ncGHX0Ld
	 b/JZTE243jBrcMvxRn8xNoPMUbaqY/JoJZCll4MmBsW/Qc7mh+O0agZIgmnzWm2P/56k2
	 hTfoA6+jgTwZcbQ4xDIa4yBCzALaFaXY9ePX+5ChSyCgLD5yck1FAPIuGEZDq/xZlgFAa
	 LC4E4Y+U2TPRR86a/T3nMhPcwGPcJQx5HIfR45LA2dQ/ekCSmZMlJGNMjs0EVCl9328Ve
	 ut7VKkgvxVkKzzuKnD7D4PoFqYPEZnnvkYASPCSxtWKrDA4l9qQUy0oAU6/Z1oqfWHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="vTY6li/x";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE02606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE02606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vTY6li/x
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so4350081c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797687530; x=1798292330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=keiK1Gr4QSOefWHxCf0aHuyW2DG9emDQyGDDMKQ3LX0=;
        b=vTY6li/x7cWZx6ohgtAwslkEnaUDAS7mdbvP5OfFUSmN5zVu2qZx3Q/+SFKWPoB430
         ps4PFcSulbybV1wiLx5sc65l0BMhju1uC55c8Rit5tplKs9y6IfRwaprFHA4goZ5Niyy
         SfDe/vtRdYAXPKPjepTYqNm3maQzLpO75vKaf8QUBG6PsEDcFSDzbV6okQh6g84mfgzV
         fESXaKdTUCTYuZKsvYZaAHvM+0AOHYFp4LlYbOr5qsTonAb10uRlxTXqVYPVgG7McvJz
         w/FlaA0pu33nMcQSvlgHFiyjSVQCXOf5Nk38EV8M5yPGLFo3El9TMvwfcXHi6WiLPI4n
         FZDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687530; x=1798292330;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=keiK1Gr4QSOefWHxCf0aHuyW2DG9emDQyGDDMKQ3LX0=;
        b=GIdBYgUmZlZF42NdUnNSGcgFBmsHRVNKyEtcOLxhyUEAxK0EegTk42E/UgqmsnBL7W
         8fulJTnw9mwP35U6zMf4V16P11U+JXUmlAL5ZsjUNq5cW583RtIULgJADMM5UkIKUCoc
         fd6k/HNYm/Lb6lc2HjU3RNc+Bqm4yTHZjhlVJ/AU9CFpBEHlq9KcqUKJ7KU7lRD6v9na
         wSKRUC6QfqlkzgJ+Vo9FB5ah9AToYmAeGC5nXBNGRJc5V5dJc1AQ/vYhP3M7POnfx3Q9
         alanrgd6IeSnR3UsSr9eXXcQ3kzXLVq1/PnZ1Wt/ltY3DlPGowiyILMVo7NflVuDKxcQ
         Mr+g==
X-Forwarded-Encrypted: i=1; AL+hErHez05o5MS3/9dE2lMky1et5MBf4ueWTXW3QRJngbmF1ZW/c6fUdDui3wqIMFmx8cKEwR6MRps5UNHdoWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8hVg0J5wLDMUljH6lrP8CxgMIdXVoNhOGMU0omCJRP1zrG/IE
	RxZAf/8Fnl2JH48bcnmO3q0ABLEhrlHeZdMQ90yLotz4ItFKBeKUqRTiBD3UzaVPHYw=
X-Gm-Gg: AZFdTZcVwOslUpSf/tNrCZf1MVe9M10A00aFJhY1fLvt+fl6Kt/6oC3LM0tyj4bn+Qd
	HRDoSmMXo0CaaFMxGKICfUOJA9VK/g+nl1eEqhe9Jv+qqoE8bg3PT69PGVMqrchrtE4kFj3wOLq
	l3xaV5nnlMazNMbhYCUNueCoC37UV/DMY2/tpEaJeGp9TzVcyAtym6I7IAgCK/pvRfFMfWu+CTy
	Hfqz3JfbpnhehyBGV63+MWwULPBfJGjyKG+z6okWxeNR9/DDpljqG1VOMTSnbXxnQiI4t6N1+H7
	7P+PEKJfQJ9CGzTmNmkcWFUNaUVwigViQuKenkOZJ8Vj259kLCoNytepj2mx/j2G5I6O1gXWAPP
	/wOu4DOl/OKJFua3qHXZhUOcdTUSEftSf6XdI16SPPITstJVvR41K84N8uFS+tdG5cOaYW4c+AB
	Ac69mRt9VP1XNUXeyU0xQdGRUNbjlU2OzjU/28rZaPRvV6rIzvuljZdl4if8IkugiWWpZB1956X
	pH1iJ+xFhohJNGwC1aXGT+S8xoqRmC0vwktMXgT/k2kW2ZFl8CyITvLf7Cs1fgWHGfcR98PCc3C
	uIToNKC1AIFQQL/SAapB+v/sRwjYsMrXIW7y/vNMrksfjEasAT1sCPBbk4fANcVqGAAJUwlyKCT
	SBYa0GMQwzvbFli5b0/0kX55m5ciPf9FCH0YAomCekI9acPxRwCX68JSVr6AFZdozh3Aqow==
X-Received: by 2002:a05:7023:c9c7:10b0:1be:3e02:fe94 with SMTP id a92af1059eb24-1c1512497b1mr1722643c88.29.1797687529783;
        Sat, 19 Dec 2026 05:38:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm6330538c88.1.2026.12.19.05.38.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 05:38:49 -0800 (PST)
Message-ID: <efe495b0-2d97-4661-af92-a938316e1afc@kernel.dk>
Date: Sat, 19 Dec 2026 06:38:48 -0700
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
Subject: Re: [PATCH] block: count integrity segments across all cloned bios
To: Greg KH <gregkh@linuxfoundation.org>, l1za0.sec@gmail.com
Cc: cachen@purestorage.com, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>,
 stable@vger.kernel.org
References: <20261219132150.2175111-1-l1za0.sec@gmail.com>
 <2026121928-frying-sway-3d84@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121928-frying-sway-3d84@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/19/26 6:30 AM, Greg KH wrote:
> On Sat, Dec 19, 2026 at 09:21:50PM +0800, l1za0.sec@gmail.com wrote:
>> From: Haocheng Yu <l1za0.sec@gmail.com>
>>
>> The integrity scatterlist mapper traverses all bios in the request.
>> Counting only the first bio underestimates the required entries and can
>> trigger the segment-count assertion. Sum each bio against the lower
>> queue limits and check the full count before storing it.
>>
>> This issue was identified by a tool developed by our research group,
>> which combines static analysis with LLM-based analysis to identify
>> potential bugs in the Linux kernel.
>>
>> The issue was identified through analysis only and has not been
>> triggered or reproduced at runtime. The described failure scenario
>> and impact are theoretical; we have no observed runtime symptoms or
>> corresponding kernel logs to report.
> 
> You have done this for a LOT of patches right now.  Please slow down,
> reproduce the issue with a real test, and then consider sending the
> patch.  Otherwise maintainers are just going to delete all of these as
> you are are just throwing them at us with no feedback at all.

This patch is also garbage, so yes very close to just blocking this
sender.

-- 
Jens Axboe

