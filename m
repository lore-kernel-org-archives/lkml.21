Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393845;
	b=y3ChO4DfZ6OmiyLrvcNQjApu0ms/BzV6dixPFlwWnYmrhyq7zclPRM5kAs0TsYqdJqc1
	 88eq+lezvv/9WyppG9JZqu7dz7WEvLHxkwUu4FJJnKfkvOmJlGhJhU/BkkMhdix+E4DUU
	 XYyjkqvBo9ZHFIqgsl0k6U8BnhYfvzB+FKb3ZyQe2Jq1NOO+hF1zJJHctRgO/GHmsXZVI
	 szdvJYWVDn6Xkhf0v1KX4NVZlchjw3nyQzAeO9CzAtR9n67Elki+7Ha1SQGtQjYNSD7hC
	 74WxRNTceo1zey/8wvboE8JrdDglLjit2IHB6pSaYi8oBRRfbv8mlQX9WoHG/RKM7tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=;
	b=4vtVP4EtjKq+qP5075cUwidiKwLMWlGJvUXh22EFLjYn8VshstEzI4cGireoVMoM4Pml
	 dIAu/avM3+gRNgOCEKesQ/ZpyICTLJgokT4iMArcrDWw7c4Fg+e2nyNYjOmUzMuQQI+lR
	 Rys3L8BF9ZytL/kD7BSXo4ETvKwtXz5j6n0t0PtQTv3ahaheuEy6+xUNKuafJ7Dpb6e0q
	 3BjnZPf142KJtC4E/USThfHyCvfFasKy0FxFNDzNUcqP7I073K9OUcCsquEIWyJTb3CRu
	 I2poOszengcG2Hn06OtXDtSoAVLor2zjwn7D0JKsQU2Mx4vKeQ4eYNfRQQCqRdKkDhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJciBczI;
	arc=none smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94418606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94418606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJciBczI
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-462dec1c4c5so679900fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393844; x=1797998644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=;
        b=GJciBczIfoWFcJYa+8wQHsjzskumGzXj0UTaiw+AxmvYwAAtRPNGtKyUwy5h9z8FDa
         iwHhqbh6l7KVryfOUGJqNlDJ3rYj/KZwBeN7eb/lxNlUd54xcODIwJXz3crC2rMi07xY
         ysRpv68qCctEKcxT/K9i2WZnj+29YQ3VA4C9jnRnXOONsDvTvwNhSwYbB2yGpyjWbhuT
         Z9hF2zpaoAK9Bi7uHrvIdrl348mOxeJs/88WlD7w4LymTC4fiCn0DlyW8F3nkOJRoRhH
         Q2FArlIaiexIKxmCHq1CGfZdNsYQh95Xh1V0ZrBX8UIOshVGTmeeMxq4OmRMIfb144pQ
         z5kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393844; x=1797998644;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=;
        b=m+468AiqtHqjtkIpXibhMz3qFWhcKYuUnCMuTX7GL/lF9f7pI9jMbm35SnWOv0SlmL
         GnF67RCWyjurUG3fkgQ/AUf5bvyvo5tqgJCAvJdUiTv3ZCuL0ugndd98on64OxA40p1l
         owezDlvNtDvPU8kwgmpOsrwVgl6063rcRq8wZnpgxLJ2g6ahsEO0cYrjsMU/XfB4PMKM
         y+ar/aRuFW8Ip7KTMXcOZ7N9Jxd/Iei+vGdueisOK5mtyFyLMAdxUvptySKBPEP0BAPw
         zZWKPX4O/ohVTjjrNbInZF1AC/bBpczHIRLABQIjmIoRkNZIyQ+oDKSJ4T0dB01elD+h
         2Hbw==
X-Forwarded-Encrypted: i=1; AL+hErGYCStFmyRSQWL2D5WIfIcl+VdUMbDM4Zyra+z7GmGQfifRhHNQVycmSEiWkgJo+7qqsUxGCTkVTauWSmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG44FQ3thosdIugSgrMFKknbSNqc9GPZ+OODT2P/4+EaH66lSfU
	h475xVjN6L3hPpwTeADyM0LSjVsziYs0UU+MlcGZWSsSGcCcl56/rNxo
X-Gm-Gg: AZFdTZddfqxDnf82rPlkqfnfCyty4ghfigh28I4PZCKG/fAv+WSMw36+tLEHzfiJr3b
	LGtayg+PY4x4ki/hEk9QJY45lxLmOvKfS0AWVeIte24WIR8UYKGOuLqErPnTHDSZwF4HYDM8v27
	0Q8jiraGfn6IZmN1CP/nt8YhR3cFC7tJ/gqEQRuUqYQH/Nf7ucH/sAUD5pbPzqTk2rt9eRpYmEv
	u1bEy7+MyljAAbebM+RvKNFvpsUCpExpSYkalHErmV2ZfH3YG1pe1EcQp8NMrNJvgHerqqfOfQu
	D5jOrfuJnjqR848pfv8EKbiFo9TncskTHmJLGsFuY29yoWd65gOAzNuehqz2N/u0OM25ZV1Z0Dk
	CVAjLlb6gnTvhCMD9Ls/3wzO3fT1VldtH1syNXn2aYoy+KuJ/5Na2ZKEgIi3ZgA8YxXE8w3BVqr
	VkxRrPZC7v/+mQ7uyfVX+MXoesHWX2c03C0WbtI+wc9RhniqblW4xhE1Pd6F4iFirTmeX3hHzqn
	B0TABcsQNdw2v+lkYtDIG/tStkO5zyurJtyQxrLjATA5qZ7ADK4lNX2KvOoIez/xVcelwv1zjSl
	4uag/JiNE7JXeIB5mIUTWyrqHAnJCOnnlHSfKp0k8g4+blN9yD0LlbH4XsM3U2uffuo=
X-Received: by 2002:a4a:d84e:0:b0:6e5:5dc5:14e8 with SMTP id 006d021491bc7-71ff80b15bdmr647174eaf.86.1797393844434;
        Tue, 15 Dec 2026 20:04:04 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::d500? ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3571453fac.13.2026.12.15.20.04.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 20:04:03 -0800 (PST)
Message-ID: <42f6417c-112a-441c-bf78-bbdd91393b90@gmail.com>
Date: Tue, 15 Dec 2026 22:04:00 -0600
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
Subject: Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs
 after common probe migration
To: Akari Tsuyukusa <akkun11.open@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: bmasney+clk@redhat.com, conor+dt@kernel.org, devicetree@vger.kernel.org,
 jbrunet+clk@baylibre.com, krzk+dt@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org,
 matthias.bgg@gmail.com, miles.chen@mediatek.com, robh@kernel.org,
 sboyd@kernel.org, wenst@chromium.org
References: <20261129014745.3375923-15-akkun11.open@gmail.com>
 <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
 <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 12:10 PM, Akari Tsuyukusa wrote:
> Thank you very much!
> I've added your Tested-by tag to my tree for v2.
>
> Best regards,
> Akari

Thank you Akari. If you're not planning on changing this patch in your 
v2, I'd like to ask Angelo if they could take this [1] with the rest of 
the 7.5 clk changes, or as an early fix for -rc1.

The infracfg conversion it fixes is in clk-next through 
mtk-clk-for-v7.5-v2, but without this patch, every MT8173 board writes 
one entry past the clock array at boot (KASAN crashes it), and loses 
cpufreq entirely, on the A53s as well as the A72s, as in my test earlier 
in the thread [2].

(Link below for easier discovery, since I'm replying to a reply of a 
reply :p)

[1] 
https://lore.kernel.org/all/20261129014745.3375923-15-akkun11.open@gmail.com/
[2] 
https://lore.kernel.org/all/f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com/

Best regards,
Ryan Brue
