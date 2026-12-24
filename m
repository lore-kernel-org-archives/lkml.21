Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108409;
	b=Ks7eUHIUQfF/AdnkMteR94IBgUVAs6ea+tbCCixAWAC6BmJDHyTmf1mXsMAd7DE4YfdY
	 BsYeNNmn/Xv0b0kvn3P3E6Db51FMXs+9mSx908MWEZ9wo/MPTs2WFtljt8BXWWoh5IylA
	 pwFMnCu7xCKmzLmmztgAi7oYreQPhHJNeJIoG3etNPWRCxoUTxm5410QBEVWui2wKiFgw
	 1/waBz/GFriJXaJBgDHWpu69f3oOY/tl1GcOQbRudJGDlGWB0dKl+A801k+Jb8bpy2byS
	 5zFz+73Y4jIzV6On9+tfGIRGL/kJqzp8H+xYTvNhkbrtrDI6OPzqNCMN6c6YYlydu9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2tJvRt8krBbCCEAJJ0+0GN5E+cdAwHPk31OUIwN9aWE=;
	b=P0xlcDEF9TwpkCEbWEgWG8Ju1m9TK5jDB243iIJLAnipEOeT4kDTVUY6pBKpb1uPGYFf
	 tNqc3xk6bCgilo0ZbdoEg1aIWdcugedgZ3h5a+GvcM01rYDP9TLlnzGLaR0FsvZeIRhUx
	 S51j7EzzEGgt5tVFYZnEpQiT0OzKGE2cEyzV72lJKo1KCOyeDX3kydMq3j7+3GfLi3fbO
	 csaUlbZjvoz6tpVZS2HWStIgNiUz60WJS63kdKd+LnBd7NgACjs39W1ujvjEK14Ep7/7L
	 FBhvIqxCeVE466xvpzryPJituTVUi4DnMH4SWsFEe2r3Kmy82ppzRdcHF6oyWZ1uNLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iq2HaFj5;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CC5606A336
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02CC5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iq2HaFj5
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so1374462f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108407; x=1798713207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2tJvRt8krBbCCEAJJ0+0GN5E+cdAwHPk31OUIwN9aWE=;
        b=iq2HaFj5MfoPbcVllI8bqV6jgdQM9af0NuYk8t1pLDMynY+g19JMnr8DOfc17gOk5r
         d3JS7LHnuprvJBPfms/012M2Zlr8uqDWaF97nyvettZH2TH22McUY60CqGONl0eu1XDH
         7+9K0ntT1+Z9ClBKll8bGRajK6aKDHXNu85nST5/UHWO69Lg3PhjehYBR14kOlEc7NQq
         qRNfy89Nj54+LmfDyiiJo7O4gtM1Cc4aj3uWx1naxWMhYk/k9SBIQ8PrWWqLVEoLmxQV
         WS58iXbqk4HZGrLk4ebicKBilcXZl8l835AJ5E7tOak2ioXwZG3RNjnzLyGgP3xbwx05
         pctQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108407; x=1798713207;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2tJvRt8krBbCCEAJJ0+0GN5E+cdAwHPk31OUIwN9aWE=;
        b=uI+XDOb9PlTIpy579j2gMS2lpDC6hkpyLc+6NExJB+R7HEj/TbL75KhVq9OSt1Jqr0
         YcktFPJ4jKnzsgEOkSr1baC60nDhbjoia2kYl7x0XUbiTsjQScaz7+qGlkcWUJ59RNx3
         zY+8b2qHpwPG1E8e4tHOyLvBFGSjqhasViHVEYdmZew0CRVIVPTDkfvmXatOlfY0xpIq
         ev7OIaa3bYSh+3/Mf4heA6ShpqqZ1OhpWFDjK+85yf0ZrBxhIiqXOPlHqZywBNSemBgD
         7XYu9Hk1k5Ji1Gb6fPZ6DNc5HtBCE6C8jV9N323ML7e/TcHnNUbePD5O/1hhrTOQ1I71
         /rxg==
X-Forwarded-Encrypted: i=1; AL+hErG6DYviAywE5InwvChepVnfSfzy53KRtI8x5qqogxwIl+Qy+2JbWoY3cVda/pE5Psrswe21hu5wZWLBQ3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSu+1S22kx+pkA4J4ebxIz6RIBnsYT/EvV36dL92/7slc125XW
	9OA577flRhcpIWJe4/cNTCHHCHAR5A88AVzyEf5nH90hk4+7AfW+OewvFJwF5qVl8CE=
X-Gm-Gg: AZFdTZeLCnR8lzWyqouAueMU2xK1avMMCJ/2MJB7xtubN2ek9Gqnf7mKKYnR1TGOMan
	XIK35j6btpmkJlttq5RpVLyiiYPnXnciStbKrhrt0+5Kw6ddiKCsfoejclHHlRSXZ4tBOe/YSQO
	xe5UMsH0KaMEm0gI4Ng/t3lG1LjtnXBjrUuO3NDvQOExMKYpGmaKo1mzK9BtP2ZYWp5+25LVJrs
	58krzlOQzxL+CbGyIfd+v//TozGaVwDxcJeAsLfLxp8cq044VtXZ1/70HVxwbeUvc8SrGULtPWq
	vnFT/k2I0+x+a+pxdbwOVh5FSZK6+x1hVWsZZGVIFUzXVOOiDYAdMO/21m1X7A6UnLAswAMdjaF
	7nltZ8iZ0R37JaOZWPepRX554LRWJ2Q9qiZ7L8okvQqUkgeB8FVNvg2AqeXmWdJ2qBVz2lARFUk
	VoJG3p/AOo87HtYVi6RH6fJV6zK4oVDkCb9BrEHQy4WjRmYGqnGHKuVM78WURE4fuyznIASRGGV
	NzQEV4fAxEbc0m/mmFL0tBcbC1sVi8sr83QNmd2UYEmoUtruyutWaWL9Ew+FzCgs31bO97aQpH+
	J7IaTiXr8Df4b2Yp3USZVpEHelgtxrrBx7S7vI/cJ2Ntu26VZSLT3PZCpJUd5OsK
X-Received: by 2002:a05:6000:4510:b0:4f1:53c1:2c8f with SMTP id ffacd0b85a97d-4f153c13119mr384081f8f.8.1798108406867;
        Thu, 24 Dec 2026 02:33:26 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm11714960f8f.28.2026.12.24.02.33.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:33:26 -0800 (PST)
Message-ID: <e2ed5e88-6d2b-47d5-8b79-eedf370d2db4@linaro.org>
Date: Thu, 24 Dec 2026 10:33:25 +0000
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
Subject: Re: [PATCH v2 2/3] media: qcom: camss: Vote interconnect bandwidth on
 SDM845
To: emcp@enser.io, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Foss
 <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
 <20261224-b4-camss-sdm845-icc-v2-2-eecdfc9d4822@enser.io>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-2-eecdfc9d4822@enser.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 03:22, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson<emcp@enser.io>
> 
> sdm845_resources has no icc_res, so CAMSS on SDM845 never votes for
> memory bandwidth. Its camnoc masters get whatever other clients of the
> mmss_noc to mem_noc path hold, in practice the display, and with the
> display off capture stalls. On a OnePlus 6T (IMX519, 1920x1080 RAW10),
> ten 100-frame captures each:
> 
>    display on:   10 of 10 complete
>    display off:   2 of 10 complete, 8 stall after 0-1 frames
> 
> Vote on the AHB path and the first HF port, with the values sm6150 and
> sc7280 use.

Trim the commit log to here, the rest of the commit is just fluff.

Then.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
