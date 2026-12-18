Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593584;
	b=NG+OIeeUNrET9iBSmggnGGy2T6r+zZ9GhQXJMroN3ZqAXdKfEcdeNwjW7+yCmldCP77Q
	 i8r5IFyBjZyraMYZ59rxz4EHKsNxJOoiNtcMHC641Joterq+Ktka0ZCZioyl7Ypxx3izX
	 aMJaR2+N5sJeyRQDeGuPwUwXIiABOZnmBx8NuhjPm/soJ/TlUvuREz5OnUj6j41BBKSpr
	 hu6/GkeTjfDnPzWoGOe2gjJwj0LwBL2WSHrN4BlGoDIEBs8tJqu+lWOleP1TK74j/s5D9
	 gytlMMEFqjz56ewO0dJ+mMRuPJyFpJOOuXCDrzzQhO8SHhsR2VUqmAv7VMGvT44qhVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0N85l5NOTrehTH9kfxDwYvSdQKcWlgE42RmZKaP7pb4=;
	b=xmNUkxDaNcolHYu25k73dq6SXbrfABqJoX+yXhAeVDDXUpHmkWk/QuG9PjEL8UwPQuOj
	 /9RoLdrItQKUxOqYtSeut+QHWHB/+wlg5BBoth44EzWMj931Vi4NXITe92ICxSQZGebOf
	 WQ5SL/aPHEtjtKo8aZZON5SFbPuWBGg0rI5oj6d7JcxV0Z5TAufZgntFsUqQEgUPi3bax
	 /TLWnxTqQfrTrzU/FtxzYu4YUPXUXndwEJ0MArhgyICMUNCS4Muf9k4itr0OTZL83h2Zd
	 QJgKzA9x1/DD/UzHTYRbDy+eKPluCiLwnmfHyp+Kzc2SF1mlp8BDhoyMgmFWLINVE/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X562lsvN;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F9D606A695
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F9D606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X562lsvN
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso4723335e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797593582; x=1798198382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0N85l5NOTrehTH9kfxDwYvSdQKcWlgE42RmZKaP7pb4=;
        b=X562lsvNuA9b/5C8UJOwZRKDLPRLZ05tXyQSOPbr4+kx9Lk2teyi6+8WnJrmzKTeEP
         CeA5zzR+tN765MgxoQfLd6PAi3rKZddbGVBUE4ZeGd0HjKOwuNAvLOzi/7EPQ7avnyIG
         4DDoYPw/ECjgjoU4pk46mAOHbyezKUxltvsP8v22sCxK6hYNJkcSVEsn6Zi8+vZLXWal
         nxQ5mKd2Z8SOVHpCjVHa8hJUp8x/13ygSjZf/MV3++oZLxDTTB8NLx0lA+1Etp0OH2sN
         qsUANfleOLkf3aoDUNqiqPLz8OT9ltRSmLGMQwy8ZetXeeZND5Ho4WXFeGl9LtKeL2Wh
         lbSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593582; x=1798198382;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0N85l5NOTrehTH9kfxDwYvSdQKcWlgE42RmZKaP7pb4=;
        b=zLSO50vlSyoeGAzZPMZAyK2a+hBS8ZWygEdq6DHtJm0YjDFdHg97IrTfKB/a2Y7hTU
         Uzr0ptXMyQ20ud7ZMKaDSB6AUfobx8YYRea8i51ozsaMljI8M1ln/UKOZDy3LGaFC62j
         sdPlXG3CBIZZHuiKqornWUVDw2C1uK3Md+nRBdvyalhgtULNhnEgup+neubKCvv+O6ck
         1Cr1kJkKwiBMx8IWYqmhaYB8+an4qvNdZwRdquBucvzShwjbIkNXaHwhbP6/trpmdTPz
         dGUYb9swouEaShSuuTK7uTKTsNtA4D2eSdiE6JtNftU88Ln0NJRO6AI3Ofvwhb5czqB+
         ddTA==
X-Forwarded-Encrypted: i=1; AL+hErHSmuW2VqFTi4IsalGufD7sTdIvekO/VNAbPsli42zjWK+gAr6Tw0dJIWFq1+wN/boxfdpNrvmgSphQ2hY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLniv1LoPO2P0T5g/ngW4cV+YWYEArv56Qo1Afp4RJ2YWZPEXA
	bli/wJn8wjGW3IUlWASx42cdF3GqZeVmyRJo76uZ8OEtLED4i4276mHVGlmJQedGGhk=
X-Gm-Gg: AZFdTZduHO8eqDpQhSEd7agvRSmAjAiTkZ9P9yJi8GCuY+ySUY4T9MG2Z9SZ/RXS1G+
	RcsfrQP+rInmfR3ItgRTU3DwotbpsyAnAho/7VaRoDJvcOfLH/BWwBUqykGp0rubtSneYhGNPJ7
	iwEhW3vIynewdP3IPknHwnOA4/imGZM4EuHkBRL3toyYPFNsd6VY8qme71ojNdN1KdUrIvm2TNO
	OwGl93sL+zTGsQL6DadHJXxACzISwMiKBcWmteRrb++eHqRpRB9gAXHdVlL9Jc6ppsj0CWQXoNk
	1GumcUeBxvInp1r6P6PdPdQZdqAdFfkYOcqQZdt7euSWsCtlDStJvbrMMIMYL23LDsl3S5sV0KR
	q3lTfrPXXdbWQy6yBoOceiPYODvGFapyZeDYLnjRDEduzMkbLBEYfZC6FjBPY6sbvl77qeM2su1
	YfCd4TPRa2CLLhprgmLnAP9C7lYyjb3VoJVsKOxFnLS41hUjtdz6fVk5rRSNtr5THDvdV9pyzoN
	hsRE30EQI2lBFxHe3VgSHDJjVm5DbRP8vh6QFXgbramUQD8Y95keXIGVzyrPeIK6QoZoJxD2Te5
	YTNF2JLOvYcA3aHdRa4Gybpwd40KBrOPZaZcSOw+d9Hoyg/rwNbn2jKifQK3Qg==
X-Received: by 2002:a05:600c:3f0b:b0:4bd:87f3:b2c9 with SMTP id 5b1f17b1804b1-4bd9e0f3097mr65421115e9.3.1797593582104;
        Fri, 18 Dec 2026 03:33:02 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm261089145e9.3.2026.12.18.03.32.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:33:01 -0800 (PST)
Message-ID: <50a39b83-ba63-4037-accc-ffea6489af2f@linaro.org>
Date: Fri, 18 Dec 2026 11:32:53 +0000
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
Subject: Re: [PATCH v4 3/3] media: iris: Use firmware reported count for
 output buffers
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vedang Nagar <quic_vnagar@quicinc.com>, Hans Verkuil <hverkuil@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Shigeaki Asai <asai.6265@gmail.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
 <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 09:57, Vishnu Reddy wrote:
> Once the firmware reports its minimum output buffer count, the driver
> caps it at 4 for VP9 and AV1. The firmware reported count can be
> greater than 4 after a seek. The driver then reports a lower minimum
> output buffer count than the firmware needs, the firmware reports
> insufficient output buffers and the seek fails.
> 
> Use the firmware reported minimum count without capping it.
> 
> Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
> Cc: stable@vger.kernel.org
> Tested-by: Shigeaki Asai <asai.6265@gmail.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
