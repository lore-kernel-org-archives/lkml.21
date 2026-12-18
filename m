Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594912;
	b=wXU54Jp3FT1ZcX+5LJq8P6X6DYumepRCDpltnLzeWsZqr9NJ98/KphhmmzoyCR+6TuIv
	 fKQHPT+cXpW63EM4uATNDnTfjArAA1C5QMq4fb1wIXWhM/vcQs3dxjxy6xj9B8LThijMN
	 6JspycIYnPoODq+u70QzpI4AXsANfOSkKyvS00zP6Kq0ktbWRa+PBvRzc/vQSorBCGZzb
	 xyHa09QsHeGWqxXax5GAfoDLo65oLxO6UwugYx89pYEZHcFqDlKMnmk6cLfPpIbiPxenR
	 gwZHFTXOwtTGnRBw4GnJ8obXE+a8s1+q8MqvSPOTgz6IozK6KQilKn4fT3vpQCtbY6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HMZr1m3GlbcLByE5J/hVhsWH82SJVJPtg3xugaka0aA=;
	b=m/HPyrKdFGeZ4Yr+i4K0/kMjQ2mUODFstJEoP67cFO1RWARwNp+KBaWj71wWqKOeAgzT
	 1vj/p+Ps6YHlRRlyySaZeQO5nj2ha2VXsdlXKnxhH0czMjTrILqC9epSzAz0oqZJsAAx3
	 l8oZ0WcMqHcPrjXHiykw/W0nI1s6295ETKQBsgPbqrG7Tc0w1uVGiw5IfwkDrHaOgIyyE
	 ghz+vhuLe+/fd8q6U3fnkK1zpI1rh1IIns2lR33TF8WJCzYOwlt0xp0xSBq9pUCgccBla
	 92a9CHLHK7q0+BDLduMs39m7wMJf2FJWS0bTuTbTuJRTow5yqal/UR0LEG3WfH1rTkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNDZdRNC;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7100E606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7100E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNDZdRNC
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c598afac7ebso17999666b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594911; x=1798199711; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HMZr1m3GlbcLByE5J/hVhsWH82SJVJPtg3xugaka0aA=;
        b=oNDZdRNCY6g8NikNitIhKX7JUcG1/KpoRKxzmSNPTzqkYmgg/0CYlrNWtn66m/o4s+
         QsiI9VfWD1R731cBwI5yoI3HSWF5BaXYAaL+Qx5c+eCXnsdH4rdC3FL9O726yY0rZIZX
         3mQWmb8k04omBw/t9IcV9g37uiVax1S7Uu+d6+pXcy2VVNn2v7c6Gr3vGhUgweOCacRO
         Sa5P18ccMhuyauzn2J6kycwlx9l/xrCh+bLJlfc9QMMY6ifkZD+di/tp9uxc6yRuPzGR
         A+Bjk+Q9nWRaQwlBLQE2YJ8b0UMqKTbnEEPX9IsaXunYdpo6ItrOvZeZWhiR17zR5fsB
         1+yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594911; x=1798199711;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HMZr1m3GlbcLByE5J/hVhsWH82SJVJPtg3xugaka0aA=;
        b=Yu80fT1A4d/EFpyDWExzu0rFIyqdB2tRj7pNvnakspldLn9BX8GDJHqgCm94lJWL9H
         9WtTxY9w3h7Za6oZzX2HiYqqWaWp4AYOZcViS9o7e8jkvr7Ftisoiss7UThDA2Bh8pvJ
         d93Ia6D+rCSJs41rquaCnb+HvisyNqMJIR9ww4C1jwNUQcxkPoZTB/8lGKP/2+7i1+hy
         mBIsv60aKcfUB2wbw4GYYpur/2KLqwVfCgq5ygfei2EIV7nLkkP7JvlBESjkt3d2I4V3
         nJ2WkhkJJjMN1z+7RYXifG06cEKIL7doxDvyHPFvDCV+fYDHWIIO2RmXknmUERrSQDfd
         vGkQ==
X-Forwarded-Encrypted: i=1; AL+hErHTbJG7+ZtM/VSxD7vLLDL6jtluv3gr/+oFerupk3Z940ucaxFllZhlCZJktJOf9CzedBJNvXt8d+qIJKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSR9cClNovdlp/tg2vhzq57q5n3ytAmLPHI+Km4/LxBkuIh/fj
	C+49L25sKJCJUMlWCQ7VwEmZO7aF20WX84R0TErXkcJ/Al4SLUIyyOHf
X-Gm-Gg: AZFdTZdQgeba//vQGM7JJAIjxoi9r8aeibkatPvvgQmulRndg7G+y3iookebVk8cml2
	jgjO1dXWD0zQx7ABfs7w5OL5pJA0qOY29gkPrrZQ07ha6QRyVWl4iWTGsrBP961iJwgo17TcqTR
	SP18MY6u6hxnT+XvPE+PiRIQLGaldbCoxdhYQ9+FeyvlQrI2PvapziuRWtfTgq6Yhsn+wkvFncg
	Ik7fJHejxOJFcq8JsCoZ6IeEFpo9RvV1ROUsVe25Q61y0d5aqDKOTZI3X+VkF8Nuu/6YUCQlitE
	X+M0QpOQ9SJetpWMVEFeZh5yxZDFBxgf1AAmCnalaaHTYPfK/oJo+JbpAuqjFDOWjtUMAjJ1A4I
	iRkUUPRLlPRU80srBZrwMt87XH2G8P/iXvvtQxCzC694s+nl2cQDftoRqV7BifPtOYnsBKB+ora
	WXmbYWrXPNuCtI0BM+NtBgqY2hn+mCKRL7hBSDHuavmZIMyIsHME9G4Xe8oeTg35qt/evyhcR7T
	Cc7BRZsBv3coMHNomloPgBsN5KeirCEhhecgjeHK9WRqSKbU/Yiqn+HTVYT9Bo10XXPzY2Rx5yY
	uHhVYaaWXcAEqZ6AbvORtf8gwfXj/0YZKLE0stjKbgqPZ5Z752NdynUMKLTFIQ==
X-Received: by 2002:a17:906:4fcb:b0:c55:90dd:4aae with SMTP id a640c23a62f3a-c56a3278da3mr361778566b.5.1797594910559;
        Fri, 18 Dec 2026 03:55:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567078191fsm260962366b.0.2026.12.18.03.55.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:55:10 -0800 (PST)
Message-ID: <31ed6eab-d237-4233-9fb4-5d7a3f2be71c@gmail.com>
Date: Fri, 18 Dec 2026 12:55:08 +0100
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
Subject: Re: [PATCH] iommu/arm-smmu: Work around Qualcomm SMMU-500 TLBIVAL
 granule issue
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
 will@kernel.org, robin.murphy@arm.com
Cc: joro@8bytes.org, kees+treewide@kernel.org, gregkh@linuxfoundation.org,
 dakr@kernel.org, panchuang@vivo.com, prakash.gupta@oss.qualcomm.com,
 akaieurus@gmail.com, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261109222214.3988154-1-sibi.sankar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konradybcio@gmail.com>
In-Reply-To: <20261109222214.3988154-1-sibi.sankar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/9/26 11:22 PM, Sibi Sankar wrote:
> From: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
> 
> Qualcomm SMMU-500 has an issue with TLBIVA/TLBIVAL where only the
> base-page-size entry at the base IOVA is invalidated, leaving stale
> TLB entries for the rest of the range.

[...]

> +static const char * const qcom_smmu_500_tlbival_errata[] = {
> +	"qcom,eliza-smmu-500",
> +	"qcom,glymur-smmu-500",
> +	"qcom,hawi-smmu-500",
> +	"qcom,ipq9650-smmu-500",
> +	"qcom,kaanapali-smmu-500",
> +	"qcom,maili-smmu-500",
> +	"qcom,milos-smmu-500",
> +	"qcom,nord-smmu-500",
> +	"qcom,sdx75-smmu-500",
> +	"qcom,shikra-smmu-500",
> +	"qcom,sm8550-smmu-500",
> +	"qcom,sm8650-smmu-500",
> +	"qcom,sm8750-smmu-500",
> +	"qcom,x1e80100-smmu-500",
> +	NULL,
> +};

It's not inconceivable that this list is mightily incomplete and
finding out whether a device is affected is difficult, or at least
very non-obvious..

Is there a chance we should simply apply this workaround to all
qcom platforms?

Konrad
