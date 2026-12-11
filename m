Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006134;
	b=2Yous3Dnp39slU2zU/MSpwgy3u647Y/G//v18kqlQFmeANZyKDOvmivNjhFFkrQhWbZt
	 4VrhB3pZMhtl/MEfXQXEZicKBOVCA/ISkKqfiZbvCaIGEfBWw4yLZ6cxKhYl1vUxa8/za
	 zHbMh3jtJQTJI6wWVmmQeAPkB2GtjvTO9dtFY3fX4FS37wRlzSzCHiVUFHpLcYTBnSfBF
	 qsNIO0xPpFqE40X2QH8LsJpewL0Um7aUvpb36PUeV8x9jIS9Y1r5aKUIoD5VcDFQhGNik
	 wJpygnBfMuvCgzJYfuVn6uWdsaRcfvxUS9fTzR6pwKPAqK1KAClo3nLYYmz9T+fohqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/zkSZ2VzutjEbzSyggEuSiMtJTGVaiKddWMBqHoEs2c=;
	b=wivGj16U7O/sAZUcvc0YoVosO3jEpb49MAE3LTWWa9nT6B5Fw0NFLmxEpJs2NXl4h5YM
	 U569GroWhQRfLTooDvtAcxaEJR6DGnyzWcVK2uVtBdg8AHgr1x1cQUDkBd0ZbrULtAV0D
	 PAkI/3l6jJ8gBJqV+o9tRbH6XDxZKSBt0v7BPHLyf++j0M6wyW7CJYo0vmzG6KK72OTDb
	 XzT3Kgn5TU8BlIBYIv9vTBufVyq1Voos+UN3Yw+oJNWRtOtU1J+w+/D7CzZQsgvLxvwwq
	 4ndc+Y+Slw+X+Pq/sZ3p/nYj/9cksJrAnu7RVO0ZM0XXL2ilcdRJ7ZA119SYggdxeeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NCEpK6aM;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BA2606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84BA2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NCEpK6aM
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso563925b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797006134; x=1797610934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/zkSZ2VzutjEbzSyggEuSiMtJTGVaiKddWMBqHoEs2c=;
        b=NCEpK6aMKGdVvK4YcNzOaliGZ5MydmDn9G89jimxMrI1K9TK6x/uT1py5hSVdoUnPs
         Wa7Pu5ODazemoSD37ZvbaMgDOVa74Q0htF2A43Vux1EoKvGtKBaMiDO33VNJq0ysJkaI
         IDQ2y2XWjSyzmXP0LqyIP6LKJcWUGI5uXneP5QKiMQtQioIzvwfxbTu5D8PQ0x17KPeg
         JdxhvaDb8wd2faTfJ581pJi8BPpEOFrSnMVaVDCGaP0/thw3qTAGcUBr24z+IzP47VMZ
         rWBStr8or9i90FqmASEDEBjRa3Z4m9lCcVgU+mTN6kRqZQ7UP0hcpFkYN35hOaSRqdt3
         jSug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006134; x=1797610934;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/zkSZ2VzutjEbzSyggEuSiMtJTGVaiKddWMBqHoEs2c=;
        b=RZSEx6dLKT5BalVpnS2Ey9wDlXLtrb21hepvYCoZ3DPtzNq7FBsVXel/zKyD2+bId4
         CBMumy9pKvNvOPDMRbSzquJNm9/+tB0khvKrps94wI5QCFLja0lClo7GkuTPbfmQLCso
         BMnuExPHVI2+Q23ZvzJu7j9gYHWEPV8elnRlOuAmRYEYWHemx52KyJ2iQOVY0y0bK+aW
         bxIfiYCUpsB5ih3R9rahOAQndNYKJD1T60wDmdOxrBTrW8GaEeAe0lRN3eG2Kd4j+Awe
         U1ecpaKcT3/zsS/nayOoa498FQTHhRQ6qSgLoX69JWBjHY6/FR/t5s3xCRDnYGyLDIXd
         FILw==
X-Forwarded-Encrypted: i=1; AL+hErEIBUJas15c7NAYJQ7nLfnLPIeP8+VusswPtjd9ayWwaBaD6uAKS/JWvngSg//w4WtZIVvyY6V6BwnRaqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIqrKP6M3Dcr/ds6/fG9aNG0mdMkRzFcRMqlfl69AdYHlRi3md
	0f0UZkEjKPn0t0BDSaTlbzzSWenQBeBY95DoXJGJFeO4wo5CTYuqFWDhJWs6EitSoMM=
X-Gm-Gg: AZFdTZd+G1aRWc3OHqvmjwcQdZ1KqqX7IDONiU5wXkTkWj32WlYTN3M5pfbTUNHYV8K
	n//L887OmfiqD9FVezAsr/4IvaaN9huKlBbGa5ml53+eY3VBrOUQ2I/4OPFmgQqIpQB09Mrz2qx
	FQaOZau/Ce6vb7TYvt8ObzaqJ4+ZiwyaeS04xYna1HKbGAGZogjSyuSrZkmaYIA3VkwH5k5H+h/
	PtVzyYRcGf36OqVgR+RH8qLAJLleaSzkWp6lIyWH4Zq0zTqv0F0LF60VYLeWS4l33T/IdAOEYod
	zto5zIPQ0ECa+KFzdralJXC3n3kQviphFXLdfZJ1I6QKYEz5zXLWAPOEFyn12GshYT2WMWoPbGa
	LOUugvqXpwW7WkmbKWs0uafDDBmUgLXlRoL89ekP1wS4EEtmLKL0AhSZJJIOT31LuljZGsglq2J
	N4IQuK/AJt2I6R6IKRlaZAasOhIR59eGPgS4+wR+K5+PdLQzi8CZlr9I1+tl4BVrh8tqGykmwkj
	VB5Ioo/suFgGgtozZ19zQYY03iHhMTC+JzMU0UE/gv9FCQhoY6tYCcMTEBHDJ4i11kNkdHavzqM
	9Wfv95tKSaNRZeTgh9Mx6A2oqemiC91JLB+3mInkty5pATJvasTJ08Vh9o/M5g2xF+UdLeSNf1E
	FkDtKPyTlogS09TTMi6ms1rQ0RkFAIsnlCcScCdyfTfHnuGz/
X-Received: by 2002:a17:90b:2886:b0:3b8:a67f:995e with SMTP id 98e67ed59e1d1-3b8ba1c5554mr2792079a91.1.1797006133612;
        Fri, 11 Dec 2026 08:22:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm4369147a91.7.2026.12.11.08.22.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:22:13 -0800 (PST)
Message-ID: <7d4b258d-9d2b-4e78-a8f1-5c74cf2f9a03@kernel.dk>
Date: Fri, 11 Dec 2026 09:22:12 -0700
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
Subject: Re: [PATCH 0/5] DRBD fixes for 7.5
To: =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>,
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh,
 Yehyeong Lee <yhlee@isslab.korea.ac.kr>, Bin Luo <luob87709@gmail.com>,
 Wentao Liang <vulab@iscas.ac.cn>, Linmao Li <lilinmao@kylinos.cn>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/11/26 7:46 AM, Christoph Böhmwalder wrote:
> Hi Jens,
> 
> here are some old DRBD fixes from the list that were never reviewed
> and/or applied, collected into a single series.
> They fix the in-tree (8.4) driver and are based on for-7.5/block.
> 
> These will conflict with the DRBD 9 series currently in for-next.
> In each case the resolution is to take the for-next version.
> The next revision of the DRBD 9 series will be based on a tree
> that contains these patches, so the conflicts will go away then.

I'll just drop the for-7.5/drbd branch, send me a new one
based on the updated for-7.5/block branch and we can stage
it again for test purposes.

-- 
Jens Axboe

