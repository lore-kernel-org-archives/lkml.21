Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025039;
	b=o/RXfNWUe7lyDysasc2tSs3Kjm7cOhSQhtUjfDL/TPKoAy20FwxfsvafcL9ewtGPEuHR
	 wtoHbVfWdzyp9cohqRi2rUkfuAiRFsQMwWXGavpiTW/GDQH+JBLf3WHP+hMt073kVlJMo
	 VTkP0zA0UjBwCzNNvJ+CDTFFUeLo9Sypvckbe0ljV3+w2/SU4EHadg6x7bfbHlGKjxwtj
	 pyKh6cBVc95IaE0JsEPr9lbze2lM5llJ8hQMAWNbH119yOB2j21W1lHfQmyKUQp9X2KP9
	 XC07UtamYVolL5Qff8Rhqm47U7ktCTM1H/oiiszOYk3Fj9yuBU4rAnmtgwTsIHwUKDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qwVjEJHDHuzaW8pHNI76FeTBSoxl5vqR56TwzOH6WgE=;
	b=WYdI/8LxZCMRr1DwypNqmi5e6zJZrGa8h+JttaHpFAdCxKMX8xAecVyN69ylnUhcNcrp
	 KQFtEBy7ik6KKU25gWgvtxtbSo8CupPWby7aVQYQ1hepb+T4EEiwL+IfXN3WP56TtpW3Z
	 NBU8KN17RSkdyt5+X3T8y34vs7vmjN7Oev53mNFhCwhBNnjb2Ko6c+LYRIgjBykZ7r34Q
	 UNaVnxt554+5/1QU1+o7qoWJ2D2kT7D7TtRqzv4XHQ3hWK+l7IzQQrwiQTzSUoEksz8ZF
	 mdo1/AxOJILgYMMI2IiL9oGUaMV/C/NfFvYHXEWB98ptQUEWVsNTAGKiDzH7A74i1Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NfPugMZu;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E516606A33E
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E516606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NfPugMZu
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so13210415e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798025037; x=1798629837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qwVjEJHDHuzaW8pHNI76FeTBSoxl5vqR56TwzOH6WgE=;
        b=NfPugMZujkD/dlSsJcDRz1awVsW2gTMSRvxF3boRcoYQPxp41nANC/ySCruhmi9+bM
         zPVh/loMPN5WWvXclmyHHZQEZzaQpSCxe/6CYGwv1d6XczE++ke80HCor9ARozwspL/P
         RzkA5lTkKoRoqKRbYaa3pluuvubHU283Ot0HOjh3NHuFXjPvUXk9MFLOK3xKAoyEALTr
         B5Zkw+L1SJYTUDh5YW/WmdoMBHIhbNPj2I0M816TU3P+IOdrsBedPqxH0yN7YFBmyx+1
         3uqnAC9R7reRF9XrVuOlaNpXOQNAb4iaWBOCBsQchvqi5lIkFW6y/5uLZVQ/XZFVxmxs
         xQEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025037; x=1798629837;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qwVjEJHDHuzaW8pHNI76FeTBSoxl5vqR56TwzOH6WgE=;
        b=Iz9JYLddZG+HmHT1EJNh9alO46eWFBlEs4alqcMfEYcQkO3jXtB9T1jzKR/4+KiW/+
         5mEtT/GE0MIebkonqZ5ncuRCGS8ci7S2Zbn5MEUmAxzDAgDhcxBsDfnZuAdyQoXI5Cfk
         m7Wk486yxogoBHgqRWK2f5YnkM0he/zyGHpYK0IL+9ODzRqLDbzQmKQW9pqLebyQ8Upd
         xTtWBX27TtUJJvfzzNxFRPTWoAsA8bjnxDWh2U5mwiZ27pgN4XgcEreBEExSrN10YI2B
         276dLNyjUhFVqSEMaeg4M0hMeuk7lNN+cpGCW5089LbkRsoRdm6DQ7QZsy/2kagoQsey
         oAGQ==
X-Forwarded-Encrypted: i=1; AL+hErHJc7Sgi2bR/vzbI2CA/feUuiTbUwZX9juRJFBc6tOsQe50rXTrHdUDscFrwsf5pvMLvpRgVQi2M/pQGGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2LKAdrCMsBQxYwzkowrcjTt5xtVGY6g9WewUhALx/rV7C2fpe
	vO2eA+bdIy+y1/UriITCg5j4TsdgO/X+xtJuEaehnZTFP6ArjJb17M+89inlajIbK8M=
X-Gm-Gg: AZFdTZeuQ1+Bj7x3JwgXrZrfJdemEXdzdmiWJbeidg0cRzOwX/a1D9baagbc31RqV5F
	reAy3nSP8tpqhOuJBb1kUyxx23Lv2pszv9V20GROvRwzUHRJoaOoy3M+Bx17fMgBbqZpCJJ8XVf
	fQuw2Py66Xwb1HLbdBf3QR6NuQgkYoyknzc0ZRIhrcTEAe3iSlnHVerzUFt3a1fLBynBMkrfIwC
	eVLH65toU/Zvh18Uo1EG0UuSuzhCBbC+7uKX+vSWOCykyFdU3i+b1jN5lyg/PmbUgWX7svLyVUm
	3+3ZbrcUrgxgV/qUTxMRCdrV+7S+mUqTc+4Be5rHZX70Jrf7dQqNDuegvWoTiAcEsSOOx9BQL7F
	aE5IkAHhayMhX5tnQbGHvoMYjx76km1HD9qJMQPKpEOVPe9YJsvX/XTuroEsMZdBmQJCw/BpdqT
	O9MLlXYZLQfQIaMFeL1rUYyqjrHmCt76+M3d1Rk+NwxFig0XNTbqBBOpPzG4UcytLaRskm0D79Z
	wqOMRpVUDEY1kN8/gax9TlG/SEe7OfqgAQO3PUq+/+32X71GWJaA9axxhNtY9EP44tpXtKc5iEt
	p3gzf94Gb1+nU6kOZNLzNFMGiBMC4oiFyJcBxfgwh4MdTsctWhrLUYegQ6g2juk9
X-Received: by 2002:a05:600c:638f:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bdcf8e76fbmr93841265e9.32.1798025036710;
        Wed, 23 Dec 2026 03:23:56 -0800 (PST)
Received: from [192.168.0.163] ([51.37.213.121])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm242807135e9.5.2026.12.23.03.23.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 03:23:56 -0800 (PST)
Message-ID: <0be5af49-92ec-4baa-afd0-d152a11fbca5@linaro.org>
Date: Wed, 23 Dec 2026 11:23:55 +0000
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
Subject: Re: [PATCH v2 3/4] media: venus: add MSM8937 resources
To: devopenm@proton.me, Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>
References: <20261223-b4-msm8937-venus-v2-0-f29e4eb6e7ec@proton.me>
 <uN3aHCaVpd4EODS4PGJCDwhVYEJw-L3KSkPEv5nB7htLrO1znH2sjPSx8L5URboCP5tgZHy2zYWvIhuJlpJL7g==@protonmail.internalid>
 <20261223-b4-msm8937-venus-v2-3-f29e4eb6e7ec@proton.me>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261223-b4-msm8937-venus-v2-3-f29e4eb6e7ec@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23/12/2026 11:13, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim<devopenm@proton.me>
> 
> Add MSM8937 frequency table matching ftbl_vcodec0_clk_src_msm8937 with
> worst-case encoding loads derived as floor(freq / 2316) from downstream
> qcom,profile-enc (cycles-per-mb = 2316), downstream bandwidth tables for
> encode and decode sorted descending with 10-bit columns zeroed (10-bit
> is unsupported on MSM8937), and msm8937_res using HFI_VERSION_3XX, the
> cx OPP power domain, and qcom/venus-3.0/venus.mbn, then register
> qcom,msm8937-venus in venus_dt_match[].
> 
> Signed-off-by: Devon Openheim<devopenm@proton.me>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
