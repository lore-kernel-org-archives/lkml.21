Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111979;
	b=XdhoabOI/fIOKBjvSkUh+xF4jEWmYiufdM2T6xRaMLNMEHSBHSIblo9QvQjFIsC2sZUR
	 fFt9W2Ei3f1YHCDi0Geb4bb5Xo6ayvKYcLT/6mYyy0lYmVAA4CPD9LzB65oA1K/gJDxlA
	 eC38hh1Xus4lYRF8AmkxbD+xe/+nCZy1Mc8HBGjVeczRbMPcOVOLrKWJanPVY+daBLwsO
	 mEdoi+ivfJC96mYXdgJ/pxFL3cAZe9xjUWmMIwFnGrrBUlcZIXzswdR+B7P+skeG5ezSr
	 3207WcfYB1uwaeWlxVeUclzE7PGof9i0W+Lwm5ZvvlNBlqK9nkI9X5+XhwEqYGJW2Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IFDDIyiwauItd8QyAoDsWwwhx84PhlKHu9Hb7/Mr1Kw=;
	b=Omlvp+t6La1NUjnQZxnMoiA+qqPMxJ6bqxhqU+fQk6T7Kr3YL1QCt1GdI0RHlDmrSxJE
	 yqFpEdPJqjZ/l0QlM9xXH9/Qtv9FTuUksuLyRuU5xDnJv/2mYqfgIrup782bOvNjrfsP5
	 RQ/lD/41ieTPTeqMdUnxHY8NidvgZTtcBlu2wuAg94HUFgSUxyg4oU7T+OfOQYoTjUgqr
	 9Eto+NYBNdN9YaZMdsvVroQXNEMVctqOvbbBGfP+Rzy1kcJ45ONUXPsoUxYP/Yi2JP+XV
	 tf/mYHp+vau9x4q4yKzJtim9yxCXqSOFfe3qyRj+Uzdua1v8O3emleaHqmmqnoI49qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQtJaIVq;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7827606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7827606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQtJaIVq
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso3066105a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111977; x=1798716777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFDDIyiwauItd8QyAoDsWwwhx84PhlKHu9Hb7/Mr1Kw=;
        b=YQtJaIVq1lt+ajdV/F9fZwNlpBrasOqhFEtUKrXJ5woPyrGk7idBtNrVxJBMJVQd6z
         rT6p/PyCgNclSjtOBxm4mmeQIsMV8q7NWdyOvfICAo4kvEzjC4+9wEl2baD+K/EuvsDA
         80flyIYHutX8WASfOjiOhZdscfj+k32mLGpOm9hyCz5XFAzklkyGS9ZEVk8nF2HIJKim
         TogJxDKOPR496Krs4WVSweMccF0QQPTo3XmavotShNY8OyL/k6IQ8d7YxZz6jSa3mPxX
         lVirTOqqXTmXGE0sqOYcVp3ieYCvhNGvCTOmQ1rnFgQUwox8D0AqD35FQyf4bZQooAtk
         Ia2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111977; x=1798716777;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFDDIyiwauItd8QyAoDsWwwhx84PhlKHu9Hb7/Mr1Kw=;
        b=QFYr99UxbfPs6mpHQeLlVSBQn+VgXZM3xpVU2ZjgcZnTdwZ5Gh6yd6U5P4RXZ1TxVG
         D7eMk0swfaa5gjpBmojmCB0pCPNCWu20XXU3RQs2AmWTT6irqQZ/FdBkLSXTQpNPftgo
         ZiGGnknF/RdAKglENPiohajTYIKzcn9E2v94GDmoKx4KRCbXZllOIrt0oQtQFocftFIX
         v5u8roW5etKFPX3l6j5uF9VxZ+zDGf6WREJeaC5VWhfK7WBf6aayP2qDIy6q9fbExX2o
         gkRowrgFLh06plE4+kPIEeI9NX9PYeqH05YPAmPe/oHsC+n47RxuN6q5XH7/DhiBPiUa
         XiPA==
X-Forwarded-Encrypted: i=1; AL+hErEoRt+GNu5dL1KH5tzQQRQp/iw+UlxHGqkupjOSfGEzofi+c9VYWwygmiqrsUG5cNKlJjHZTFfeduKAlcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUxf6wWb7tqBEkfo6WH9rTRkuvqJxvG0FqWPtfn73c6XKaKzCB
	3mx62xhTuri5WYiDAZQ31MHYUsG7F7rxiZAi3e+leQb5URh+Fhe/HXcS
X-Gm-Gg: AZFdTZfqxlNo0g+5QciZWK86YZ+YmurFPqc6cHe2Ccbo95sh8363JNFMSkXEaICMieK
	44hHWWc2U2zcAl/ssSM95gcU9wna4KSkxjJivhHQT1b5wt92cdWv5dFxaAFSF10sf/x+gKMsvM4
	lxN/dMthsMrOoxLSDHo2pO9mowvqOxEsEoXxFDfslIr2/hsImx++1g5e84gNVjiGC4sLzvPRGtC
	1pbCZ5MkqnVf1Sm3j8fUXMlk9wkOCnZMqGtVRkhsQ9ecL4WbX0biOu/sB8JWHFXeK0M7SSTrbkj
	L2UQ5SQm0ueIbkvxtY4rtt8Fbdzm17dOciP5lX3dZW4fDKLlJxPsojCYFwI96wzsB0XLAR4fUzf
	f10y6pkN8RfXwapzHsGqt6maVV3fnt/whVAAeQ19/FXG1MTg6rkMSQN/R1aAhJxREgAyBFEPzSl
	ZXqueoPIxVoVK+1WBrqFIggio6TaBjgtr4OsocvCE/5RQZ4f4ush/YWsAXRzk0dsMFviKREpHEJ
	FOul92uc66ue3nvG6KFsDBJ5sxYjR/cf6go5NvSTC0OqBvvNqPaE0krVxYzDnhHMsCKog9TSr2l
	NXXNXpD/HQIM74HrHhvvUDpkD4gQqouvX59ru7jOTQhK5nbFa/owwJuk7zz+XA==
X-Received: by 2002:a05:6402:2809:b0:6c8:4b60:c848 with SMTP id 4fb4d7f45d1cf-6d2ff30023bmr4785422a12.9.1798111977014;
        Thu, 24 Dec 2026 03:32:57 -0800 (PST)
Received: from [192.168.0.193] ([194.183.54.57])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e686sm2580624a12.9.2026.12.24.03.32.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 03:32:55 -0800 (PST)
Message-ID: <d7552450-b92f-4cc1-b16e-bc91a879d7da@gmail.com>
Date: Thu, 24 Dec 2026 12:32:54 +0100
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
Subject: Re: [PATCH] media: s5p-jpeg: Do not read past the source buffer when
 parsing tables
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>,
 Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221054945.67284-1-hyeonjunhong330@gmail.com>
Content-Language: en-US
From: Jacek Anaszewski <jacek.anaszewski@gmail.com>
In-Reply-To: <20261221054945.67284-1-hyeonjunhong330@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Hyeonjun,

On 12/21/26 6:49 AM, Hyeonjun Hong wrote:
> On Exynos5433 the decoder reads the Huffman and quantisation tables and
> the SOF0 and SOS headers from the source buffer again in device_run(),
> at the positions that s5p_jpeg_parse_hdr() stored when the buffer was
> queued. Nothing limits these reads to the buffer:
> 
> - s5p_jpeg_parse_hdr() stops as soon as it has seen the SOS marker. If
>    the marker is in the last two bytes of the buffer,
>    exynos4_jpeg_parse_decode_h_tbl() reads the SOS header length, and
>    then up to that many bytes, from behind the buffer.
> - The SOF0 length is stored without checking that the segment fits in
>    the buffer, and exynos4_jpeg_parse_decode_q_tbl() takes the number of
>    components from the buffer again. The buffer is shared with
>    userspace, so that number can differ from the one that was checked
>    in s5p_jpeg_parse_hdr().
> 
> Add a helper that sets up the reader for a part of the source buffer
> and limits it to the payload, and use it in the four functions.
> 
> Fixes: 6c96dbbc2aa9 ("[media] s5p-jpeg: add support for 5433")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
> ---
> I do not have an Exynos5433 board, so this is not tested on a device.
> 
> What I did check:
> - A userspace model built from the unchanged function bodies with ASan.
>    With the SOS marker in the last two bytes of a 4096 byte buffer, and
>    with an SOF0 segment at the end of the buffer whose component count
>    is changed after s5p_jpeg_parse_hdr(), it reports a read behind the
>    buffer before this patch and none with it. A well-formed header gives
>    the same register writes before and after.
> - Compile-tested on arm64 with COMPILE_TEST and W=1.
> 
> Found and fixed with the help of an LLM (Claude) while reading how media
> drivers use the OUTPUT buffers they get from userspace. I went through
> the code and the results myself before sending.

I assume that this change wasn't tested on the target device.
I'd rather not merge this change until it is tested.
I will be able to test it no sooner than in a few weeks, though.

-- 
Best regards,
Jacek Anaszewski
