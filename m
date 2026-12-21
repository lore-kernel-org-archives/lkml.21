Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856950;
	b=DZeFtEFthOG5TEyEhaGQatKfTWEJFEIuV2JCAxq08h2oId5ppXy2AfzmuDcyZPyOFsVG
	 q7HZwjOvY9CoxwgGQKlRpANenHGeEfHPGbDZFRa4I3Gj4KMTvCGgDzGSz03o9X+5T1VpI
	 MriHr/eyo7LR2C3TcAdbDTEy1Kx/NcEl8aT+kIm2JHApYBRl38Kaqm0VDSOYq6fC4sgj6
	 hGrP7y5GJ6zuBtxE3CZa31J0h1PViDz2Fztd2oXVCEaErJcV2Ct144ejfw1JnGamhoXPL
	 SU3lU3qUpKKOuP8H8bvWuPWsGTzzftTE8qWFmgvyfqJ/z57XtHtfFXzgfS7t/xP1QFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=L2TSrF2lukQxCFD2kXwCdfm/TKYlzU/tiuHz/8Cules=;
	b=15ycMa0nTEM87psDUIe8fZWWyswG2wxOXw71dStcbprpADtjwzOarfB9wRLAFDAlN34O
	 JnLvdQBFl2ZjOqzelBFyk/wLgWnzh7PlV9s4BAR1bJZN6rSSEBBFt+04EdQPmSMxBtq2B
	 /FoAPizB2G+JayKBQ365Q+wuajjzZGRKlsYYuA2AxHWGK/sJLPrc+jYwMcscWbA+Ngz6k
	 d5qxkMnO6rq5KknJiR23HAAL8OkWwFtZMsTiFXLb5/GEB6cHxlfE6aDgWLKw81iUvb9MF
	 xDJis6TgKakZRNf8HAsMBU41cGvO8K4zZraUKd8bHZ18+lH9BXQpGGa2BV6PcPWpK2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J8Md3yH5;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4C4606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D4C4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J8Md3yH5
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef23c94113so69799f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797856948; x=1798461748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L2TSrF2lukQxCFD2kXwCdfm/TKYlzU/tiuHz/8Cules=;
        b=J8Md3yH5OIs/q3k5bwD49jiAKBttk9N3bJ3nPErjqK5ipcvsKggz/AVxVxUo5EeJ6v
         hvMPsE/hdckK7Gt8csznswpGfXBzo34bL9Xeii0sylgnPqidYgGO4OPU8wv7ZCNpCE6J
         hTIGFznba1tseiGf66MLMBJ0xpUv1+Zff28K0yERtb4zmQaYlWZz9bHOJpgvD2F2xp11
         lGeaSGCnyyYC8sTa65s7jcd3xF/R5H21oqO3cIFtMrRkxPNWCKivuPxL/8JAJxuau1bg
         jgPysQR/fxirvyQKKNcxVbs6RHAbKIGdp+1XutCaiMyRaKkRH4WFvH+Wa/xJwHlpfqXc
         GM6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856948; x=1798461748;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L2TSrF2lukQxCFD2kXwCdfm/TKYlzU/tiuHz/8Cules=;
        b=egNL584eTHcqDtc67boQn1pcZPj5ntY3iQzcnV3oR5Zor2ypenpVoph0aEdjLXb5Fg
         gPrO0jl+1sy/yMwr/523fgLzFtW7N8nQiVLyB2YbVwGwxM+ClMp26RumBfJD8W5+GM+/
         SZHdYXS/tD/5XGmIup9uIMQ+yvwv6s4HNudTfrsaMNNK1oqehSnUGVCrwryto45hv0zR
         cI1zrLAq498+tdj2tPK8BBC8l46KsVbSQwo5jKGCqzmmXAKvaLpOuaT6EszkP4v8CmAD
         WJhVvx0ZIQlQV1JVXXDjplsgif3p+5jYXP8+Ov04jlxNLaqO4tK8t1HnNIFp6LUsspfp
         UNyQ==
X-Forwarded-Encrypted: i=1; AL+hErHFfCJcP2HggYc++zAVo8kceFCszdeOpdcMxKR41Zg7woCJjASuGmZvCh/xmWJmEISk/7KdFHAgtPP8dIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+sA3A+++jrMZ9S2LGU/LM6Rn21JaV8dPX+kncbFE6Yvi/8Kgh
	2ozOyPec+CbdveSGgLqQPKSmxLYixYWwBw8sNzIqJUJ00eXpwPq3B6yYhHEn/Oae95E=
X-Gm-Gg: AZFdTZeGIcy4u4VLMJD5LxwY0nEaRPZqh/pw3a19o/p3iuUUPCpkLv+gqR0saD/YEQT
	KAEOA5W00G+4IBerceK6KrVEU/qNLy9j83UtpcrIP/C/tHjbzuFMo/bwNR7TUmWGLJtsIhpVuKY
	7xtSsFF6cq7S5fTNEUuvKpkqnWG8RpXmkowU1pAWzlIRkMy5mcbA9rjQ7NbE/OTl+cxskZTDt6w
	h61FOFM2doxYhim+r32AebjiPMNCDgDUYbsMK62rbUWwZ4TzsNGvASBgHGzdbDJPFYh0BDqZuRv
	x0RE6YG7luOsRR4lbNuHJIEok7yAMzHHvSD39XILGVZvh/cG3PJLx8WIVt42qMzC6HntRF+rGhI
	o5s4kDq865o12hOdgooN3xPDRNdSR/miXRnUShW2zbTcUpMDLx1aQhSLQF7d/ZEWj1Q8SzwdIdP
	ax8DmS1bBkSdS5/VDMgIMbZwg0h47WHTebGCwhlHBthP2TQFvcM2SZsWmOkdGUnC+aOl0b5lXJC
	cSZiRejcyXYTFpTEDneRNkGCCUQ4txZ7/4wvflbpwFyPp+hxcCmKWiUvopcZJyvy4C2AjX5mZZU
	DvQp2crGkPMFugB5w9pImWg+vg3qd8HZdn77WK44NrFNdsomPzj9Kp/5IrsvUA==
X-Received: by 2002:a05:6000:4912:b0:4e9:e0df:4262 with SMTP id ffacd0b85a97d-4ee52cae8e7mr14615355f8f.16.1797856947927;
        Mon, 21 Dec 2026 04:42:27 -0800 (PST)
Received: from [192.168.0.167] ([64.43.146.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09ecdsm16962090f8f.4.2026.12.21.04.42.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:42:27 -0800 (PST)
Message-ID: <e3936850-0db1-4cf0-a666-1a7cf013c4b5@linaro.org>
Date: Mon, 21 Dec 2026 12:42:25 +0000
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
Subject: Re: [PATCH 1/9] arm64: dts: qcom: hawi: Add CAMSS and CSIPHY nodes
 for Hawi
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Suresh Vankadara <svankada@qti.qualcomm.com>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <nmWoHaHcSiws9rGpmgg47PDtPFyefxEyARxTbI_mo4Mb03SqQ9VZOzsescnGKU1odAGSgb9YvBtm0YKhOD1ytw==@protonmail.internalid>
 <20261215-hawi-maili-camss-dts-v1-1-7ab989575adb@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-1-7ab989575adb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 12:08, Nihal Kumar Gupta wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Add dtsi to describe the Hawi CAMSS and CSIPHY block
> 
> 3 x TPG
> 3 x CSID
> 2 x CSID Lite
> 3 x IFE
> 2 x IFE Lite
> 6 x CSIPHY
> 
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Co-developed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
