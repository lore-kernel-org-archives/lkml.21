Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262417;
	b=Pumas+unjTXjwIZtG5iYGFanFkooRnaY3oIMj2tbjVq8DqfW42WRnye7aiN7o/flCAZh
	 4LmhIpproe2C0tVDdMT5maCNxc11ymWuhtMbnSNs4GbL1nbM8MJBkMFXlY5OhJMbitq3E
	 Wu2VWmdPuZ+to9ootW+9HbYHu+EDrBrQogdKNiIUP1MKFM5Ob9ycgF7pnkwrP6dcVD9aZ
	 oaR/jaHCFmxDKGBxGKIL/4/hcS0kcy6ss3YYdA+lYNmv1uXUmvfBQbpvptEASZHR8W+Co
	 Bg6BbT4A2zB4n8r+sbhTEGEI65dKfVJp6EWyKwMZo3VN7+O+ncnboh0/nlqPHMCaIJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=GL2hLhpMu8F2dWPjxVIKEI6V1XYxtUgKF82lgGZbCl0=;
	b=LTMWdxNvX/9zHF3lrCrRddcc2RDjsT/R8GbYVEVfl7A5vsBnwS1sLS7qzlvB2glHLwxn
	 lSL1AoZRNZEVJgIJK4E+VB8Np2SQpJP8nS51KPr3r6DkM/xYPRffZvZ+lcGzufHtqnbWQ
	 yujTc5DSOzlTCk/85V8Mdx/jKlQ31hiQpdbqr0q0PQ7H9RaM4V5m/I6AcUvHOnyq+nLtP
	 srTF0SVSSBCzy9OSuBSONQ7tT2d26NfqyFG/yMDUISEMWm8g+69zWlxbk4HBsf9uhqrt8
	 1sNfn9ADojTkNTPK8jvTvb/0XBRi9aRDfKhPEp+L3tP9fwktbrE8MFQpSl28USphLOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aLiMofx4;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BE8606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2BE8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aLiMofx4
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so35764655e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797262415; x=1797867215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GL2hLhpMu8F2dWPjxVIKEI6V1XYxtUgKF82lgGZbCl0=;
        b=aLiMofx49miJY6pbErkye4njdAQLSvMKK86uE7ReqrtzEa20/zQp74PgY40AmiggcY
         3c2Ppj+xlfw2PAukbrWWM8dtjYfix2CMa/cBaRs7sd225TeWEVG+ExSFESzOEGl7BKEL
         VTPnJICMA10IcoZcik0mZScH3y90Di8583ru2m0lQhN7eHhcHuLIs2UwVqplnlAuRMi6
         +NzYeRbObuWO5jFIk4DKp1LAGShXz7kQF8NhgoSYEyIF4JkR9TMc22uGFCoOUigZaSwp
         uik9qFiqjuCo9fHylmqrUtE6gHV55b4SI6BNUYJb4qzxpavUeuuQA9in4uqODQ2IfKEE
         IH/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262415; x=1797867215;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GL2hLhpMu8F2dWPjxVIKEI6V1XYxtUgKF82lgGZbCl0=;
        b=o0kG1iWMVPswhQbQ8M74IrTXS5A1y2Tt5D32b/F4/syqRHhzCB5aSeztHjyjok40hr
         6vmA+R22r6wXV31QNrhEUZj4kokGd99p4vi64ce+rlFLiy7WwYu9Lye0ikF9mVMnZu95
         RxJo76BhXCTUUB7qV/i42mMGVXDWKpwfjeGgxQEHDNvrmW03rHSB3CqjyK1PInBOMMYl
         omlvwZfdC5wLSqq+q1Kgo53WyKPkdHDI+VlEc828ZOrYT06WuAmHigwvEGTzyrdlKUyr
         Au/JH+2y5GBwLxBAS30/PZEb/QsNrXbCXf1P51rlnq0y7HBrR9fqg5fjrndISmuvLSvj
         nZPQ==
X-Forwarded-Encrypted: i=1; AL+hErEa003gG5Y0bUfQlOGNPzdS1kxvLs6BQgGfzpeGrVn9DnG2k+GGOwn4iVFOKDTR9iH0EIKh4uueXMR+OWA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TEB1BzN/EXW59LW1tDxT9/SRtaEjyNSasZLZ7MI86dHiudjPl
	OZcx1Vz2TwGmyxmgzKQeGRWl3AbuwJnOTx8h2m6H6YNTt9oilJ1XY3ENPsQVD2fhEIU=
X-Gm-Gg: AZFdTZfc6yC36DVvpgkQ9FFZ5MxSlJINjDOiwK/WepCn50XvQX1/Lc7Orh155f50QnB
	HnRYqT5fFUxbDep9MeZO+pTeZQDwjyIFG+VU28BIUStyKfiKKNDoEyE2NyIiyfAVlA5WbysEhtn
	jBz/yg+8kqmc//MnkixxmtbO6sEEc2on4KdyJYeyc2OtQ5oP2wUcZOb3HhBj9CCmWU3lxTT5iQY
	MpXFAO2SlsInNZcMYZTYKI8CqVA1o55xuLAVcKqPgzUiUFF0yBsjISFkpix6rS/ZKxs4LuFPde8
	jtpc6xsyvHO/S4S7mewtJlzNJqJBFqAuYHObstm/MJFXhA+0SwTCQCzyyPvC46FYVOgnP3tPdCI
	Fe52hjjHoOiBeGG8Z2KKShAox3gSUPu4MSE62M3LbkuI1Jx1kldQtTB/beTw7QSIjTFShsF2lHm
	ZVz5KUDsXaYSY/Ou4ckazkJC7MgHFxwIBcaw8KpUGdCTcjGGohwM0D1sdE1tdpIKXgcLFeqXxbt
	ZlzY8ovJEhhIqhrzxrKZyiRUyVSVRa8o55wk8Ru8iFLgu821WItxBmRreuQjC6O1zdE/zfQJBwi
	dOSkJQdhtPbe2VcaQ2ZhuV2Wi30eHeeXKzJ55JErKwzB5Mnf6A5hQ5/ul1L90lU=
X-Received: by 2002:a05:600c:a11b:b0:4bc:549a:d4b with SMTP id 5b1f17b1804b1-4bc549a0fe6mr79871415e9.14.1797262414842;
        Mon, 14 Dec 2026 07:33:34 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89709469sm6449855e9.2.2026.12.14.07.33.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:33:34 -0800 (PST)
Message-ID: <8d4971c2-370a-45a5-8d31-f951aaef3d1f@linaro.org>
Date: Mon, 14 Dec 2026 15:33:31 +0000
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
Subject: Re: [PATCH v2] media: qcom: camss: Revert to using sg buffers when
 IOMMU is available
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>, bod@kernel.org,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Allan Siriani <allan@fatecpompeia.edu.br>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>
References: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org>
 <068091e6-1b7e-4ff7-bcb8-c032ee7a5af3@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <068091e6-1b7e-4ff7-bcb8-c032ee7a5af3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 14/12/2026 15:01, Vijay Kumar Tumati wrote:
>> +    camss->has_iommu = of_property_present(dev->of_node, "iommus");
> Should we rely on iommu_get_domain_for_dev() -> IOMMU_DOMAIN_DMA 
> instead, in case the system disabled IOMMU using kernel configs like 
> iommu.passthrough=1 although the camss Device has iommus.

Sigh, I should have just reverted the other patch outright.

You're right simply having the IOMMU in the DT doesn't imply its used. 
I'll V3 this.

I was really hoping to fix this before -rc7 but too late.

---
bod
