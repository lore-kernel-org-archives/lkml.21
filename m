Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819543;
	b=P8GgqHqgBnhpDNou9X1SIROxY+/fvsg2GCH+olLlsaDu82DzjbiZq/J3Fi/HqVEVV87B
	 4La+w4Yy+HPeTmDJGIUBL47JTf840ySdURoTyiscUuL3xiFC9ceehgE+SHNv8sPu/WenO
	 Tdvzk1qsURUpNJIbZ6KBHrmxL4TSp8spXlKnxYgKW1UFlDmOQjYnTXqLpKrpZtW1HFSRt
	 mcScCpJuIWcr2KBfdN5dEKgy9jMDkPnnoU6edX4fw4PgAtdFF0yJhuMAt97g6b4lw2Xk7
	 mlmYJgBxC5x+DvQzOw0DCsDKgDNwVrhM6BmlsW0n/pywHc83e/IaSCF+9yb5jLUImaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MDZkZicScC3u6/czLJkJr7uZKx5CVdsNcZK0x9pgj9o=;
	b=HG/O7YwHARdsUD8vk+06eYqlBJERE9IJmWwOxvuNxhrKO24WB+7hiuwXguyY5hk30A1Q
	 NH+FxfrvxwCubGTUeGFhz+ZNaDJABxH2zOSQ0mliLI1JoZT/AgbIXQB70Bkhnb5Erl5jg
	 Q1ALv7jDDhFp83w/yGLlX2W/GSd8NuYWiYDCP03u8w6dAa5jSgJWyaVsfAnBwbLP/VKkv
	 7vXMffRz8d3RQ1xNbCOrQNv3oqm+hf/8Cry3qEJYLx1O4rQez1XTKhCaNXB1Ccp73DvyR
	 MgarDA6JXRiAJcbbeWEtqoNWw7DZ58298mVAQFVeMYvEg3TcknGw2bGux9xUqJQnL8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIFtFZkO;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A64606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A64606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIFtFZkO
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc0b0c5eefso6577735e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819542; x=1797424342; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDZkZicScC3u6/czLJkJr7uZKx5CVdsNcZK0x9pgj9o=;
        b=jIFtFZkO+IT/L9i4pRrPcj2v+QAXHgnp7ATb1Tdc1NMOCsHiCkR5cRGFFpS34LoBSi
         cN9rMHqP45IdvQ214XtIxYqZSD+Gv75LPfsQA8nyqh+gQxYNAdD2JRhCcTCKB3N5kqRG
         LLlLO+M/sPClq/zAo62NUwLWnmbpACrQ+uzgFgV2DRqYAhc7/agLCWxvj7MOaxMtYnMW
         su8CxSinW9BsCVB6zqcHJWdiSIkJZwWl/uCL4If/qMRAhjieGXy1GafWOvsYN4M1m4cK
         etU/1M/QJV0Wyu21mIoZ5SkdH8Eybj8WQVmE6OKtr3+GVwKGPp+Z62Ai0NOtfRA9X+wd
         wcOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819542; x=1797424342;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDZkZicScC3u6/czLJkJr7uZKx5CVdsNcZK0x9pgj9o=;
        b=R5AZpjCNha+tmPSNsfgLqMCMeDgAT2lGdRStcMygPkBWPqR9ulvzfCvLn6tHYEqj6L
         6y2H/R6ckieN6M7sJNi2a6B9Xf9wiBsy0HxzGdK+xx1skaGuWoONHACPmLN1ftTnT6x5
         7xdMhqO+CUQj1wP3sh4ZJ/iFxlYJDB6/aEM8b4Igw0ACHoKqSMZ/y1xZ2nTGcOJP2iud
         IEX7G8LRKolHy0APWgEaA1JbtdGax3xbnNjcXpRSSlf1zHPvoyyM0DVYDWY55gDpy3/u
         opXK9Zx/0ODNjOD3dj8g4yJcUZsoz7IrG6UKVR1HrPxxmevYXWAmmNN2dqXjLyXkKGEH
         4biA==
X-Forwarded-Encrypted: i=1; AL+hErEZI63srLE7Z88z2KdFwg2r54XaNmfmj0+ZZfLFiYhlvavKHPBJa45sraeaL8NuAHOpVYXzEStJALNMYjA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2Vi76JvNIupsMtS4cL1Uhrvx4U5PkfppzMqonfxMRfeGsGlpC
	I/iAeXWZ4/DgC6UishRBnZbYH+O21C5QNxpNePAHGD8wA9uP+3oID8M=
X-Gm-Gg: AZFdTZcjBtzb7zsNaUFJog/Efgsregqik9roIdWEy0lDA6uAINuYwKZ7D0Q/zdxWAZC
	GtR+8J7oiEa8VlP8x8Zldh2sucYsyZagDx8K05pT+OhbJ0JnqUezYlQPXoZh86AT1eAT7iGb8dg
	JnqsFtUAZPcL38fIuQ9jGOvMydxwDBMHZPZIn3+mAOgASJxUtwzIi4dPG5sc08kQX0oLbfbpo3G
	Xoq+l+fPQWOSPEMTpq+OmDFSh2QH1mS3XtaC/m67uxdcwofWstRFJMB4lx4ZrOdsQl4HDlB41op
	KOAaiXbEVBlURQXM6LBAo5TgT/p69r2DuYsxjvrhuQEnrZNQQRa4FdzOTvLWTU00LRMQVvpH3Rg
	YDSx7+SPm3WybDZcr+1DLqIIU4a2Qk0UDCSIKJm1kmuD6Wf57W1+28uRvH0sm5ZlLx+EGvA9N/m
	ue4c3YHVpefTnFI4mil4wBOwrivZVZmbH4DZWek0gYd7giQ7V0MzBe9DzFu/roGvOZXKTo8AnRL
	cF2FHjTJ6hXm5fmzq53X2vhS98bbJHLCgErzK/XkcN9AMgpZKirl34/gUPm3p3Sw34dZyTcRv95
	ZdcON2axq87TBmwjwOvQl0Ha1Og/tfar+yRMntDUKW1Bgzuc+x6769j3ZwPVc/92LwLsfX7BF6i
	JweRrGCYq
X-Received: by 2002:a05:600c:3b04:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bc0ed66394mr47380795e9.33.1796819541479;
        Wed, 09 Dec 2026 04:32:21 -0800 (PST)
Received: from ?IPV6:2001:b07:2ec:601d:4b26:1672:75c7:805a? ([2001:b07:2ec:601d:4b26:1672:75c7:805a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm47266095e9.5.2026.12.09.04.32.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:32:21 -0800 (PST)
Message-ID: <c4965e0c-c5e9-4cc1-aaf8-04423dd58fbc@gmail.com>
Date: Wed, 9 Dec 2026 13:32:19 +0100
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
Subject: Re: [PATCH v4 1/2] drm/msm: Add an helper to trigger recovery
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261205-preemption_aware_hangcheck-v4-0-1df0153b07c2@gmail.com>
 <20261205-preemption_aware_hangcheck-v4-1-1df0153b07c2@gmail.com>
 <20b83406-51b6-4c83-b3ea-325c6aca0f81@oss.qualcomm.com>
Content-Language: en-US
From: Anna Maniscalco <anna.maniscalco2000@gmail.com>
In-Reply-To: <20b83406-51b6-4c83-b3ea-325c6aca0f81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 10:04 AM, Konrad Dybcio wrote:
> On 12/5/26 5:01 PM, Anna Maniscalco wrote:
>> Move the code to reset the timer and queue recovery to an helper to make
>> a subsequent change cleaner.
>> ---
> No s-o-b?
Ah I forgot, it should be

Signed-off-by: Anna Maniscalco<anna.maniscalco2000@gmail.com>

Do I need to send a v5 to fix this or can it be added when it's pulled?

>
> Konrad


Best regards,
-- 
Anna Maniscalco <anna.maniscalco2000@gmail.com>

