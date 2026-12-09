Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805496;
	b=Hg28mE1dcmqyN3wB1OfZbGqHXyxDZyy1qViRleKbv8AzfPRF/mJKQgyRfowl8/pyvZdz
	 gR4j8yZwxZ75pzJNufTSNDhOqNrt2ACeOp/rZQdXFjjm2mrt4kryhzqslnaYobSFOcj9b
	 i5F1vYC6I968UJ/6MYeqServJ2HEVZy5hhcE4CIZ2KKxpa1xMdZSxQ5HRYMjv1c99FhTE
	 LRQIy0KYGJXIBK2kkLa7wXKaNu7bCNE+5BO6kXPh0GJWD4/pD8Km3Oz4l/SzuX2vBSWBR
	 uA83ueI89DiMqAwzrHGlVEZbYB8NcUULCdTQDf5e+nQa95sCrAyjL9WCymbHKABtpSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8f03ImnVypuUT1TlYkjmHUv3MpcrCdmaUF2nUkuC8rg=;
	b=PDPAB6pDw4p5I1SjA1CHJ6mWY88lCXOPaRf/hiNxx8a+6cj6iORkEIXiMlxX+7a4Opc/
	 HqAcwCksLGB7K5xwxRyLFXKVCTbfAOPeubvHB3prW+fS0g51GoJZBIRZKgmSh1k1USEHk
	 TQwlyE2v1uMg2/cgm9N7NjyaKqrBzr8G+5noec2ZImT7SxKkWn7UvPizB6WQ+LyNmAkW/
	 JLFcY+1g7eocjzXIkUkNHqA9ssexQiTdR4ZgP0QuielnmDqcblYhbnfR2rBIj/wvq5gy+
	 Cu3kgYK3+qbDTu6jYjDxh6i6qmiAgznkAJyBjHu2wmbzZV553ZxPzIMZT81AG6GSMaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0NJptmZs;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5485F606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5485F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0NJptmZs
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04b676219so4967035ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805496; x=1797410296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8f03ImnVypuUT1TlYkjmHUv3MpcrCdmaUF2nUkuC8rg=;
        b=0NJptmZsHFRA2TqPDEI3T1atDzT8ZoK2Zafp5c9YVOZXBKoywPQM0WXUJIG7e+WN5S
         NBasAyIQ9nfL7jex8hbS5h4GoSoHWkuBZbn7Ks68d+l/9o9uxIWPy++kzgQx+6c/2ii8
         Jywx7M3GRiKy0MEq8lIEQXNva6X8l5fKTwmL8YueiPeeIMzKJaB2FX9WqHstvvbrEwaG
         IKNvaPI7nxQbNKIFsVwCvkEs9irnsOuylkEdzC9YpcEGVfu7tihuJfV5NmKZQFnghVkc
         HypKWZNInRsB5kBxhIUC46b4a574/Kr+nNgV3HRV7UWmEwgFiH5Zp2FpEbk0dYOlld0e
         E6DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805496; x=1797410296;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8f03ImnVypuUT1TlYkjmHUv3MpcrCdmaUF2nUkuC8rg=;
        b=xLCTZrz1EmLwQTpWORaD4EiPkEkzsGjAIxZwRKJcGZa0trMFXFpQK+haNR+mWUM1e3
         6R+AoLfaGfl+ZfefR7Af2jFEaRVUBiGgFotP11n/FSU3HUomRoV1OdFKq5t74pB7aql0
         QVwoEhsEsKXV/q4OwpHCteFuUG+X68GERyslva27DdwxiyWAoFkP5+yrguc36vIDxL+r
         hfDrZBcui+vyI1zCBgEVe1im2a73p+Er8znus07AlkkBLUOwr3RRWS65WnaqW56DjmJv
         D7VNLaJBVXV214s9ThjnQXqBI6Mzux+2lDhxpp1WU2YEXpBn++9QwX+/dKCKB8dp7JIW
         2QVw==
X-Forwarded-Encrypted: i=1; AL+hErEYwPowlOidmH9Xfabz0QZzB4zenEG4QjwN7vcI+Ax6edKggHEqMCehVRjLSZGPJuDN6vbmKc4jBaiMNQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLU5eaEnXuxpppDzHk3KqPQ2fN8qI705eRBpYiJ6Dwsb53OMr2
	fbqEKScZ0FvcdJV4qvW8M5h4tctJ09KEIwFhh5ainyeUqWCCwvYtEqFM
X-Gm-Gg: AZFdTZdqtCB2lSDA7eDgH0w2NEgKsy4VF7vBuHCKD+ixBmZwxt5DMMJNMEeCampKm2w
	QEtmcVs4UlC1UDvkXnpLyFO9YiVFVizBqbe2oJ0cUtdSE+TO0DJgjLU6yvJNeS71vd7bMYET6D6
	ImRW+Bw3023yQWiinfFH3N2htuOnQiln6DhbSp12kASefkomaeQGF9ZH0dQkD9cYxyrKatds5+8
	jnsAhvgP1V+taNQ1RYIUTXjepBoLQsC/Sar3eNbSKUrH1ysLIxYOB8pTStwVLQ1EeYvsGv4G2wu
	ogWPcX85IaGLeF8OZysaHF4Q+0WLuAsRc78n1DhDWY/GzEZIGHJUIsAZ7sRHmnQy1xGhKpaTmTS
	Jdm6ajDX0zLwjEFk5q8hKbQd2o1lL9hehG5c/MYPvrZoj1De+hTzGJeaYqF8/eICIiPYyP0tvgC
	YEKDRkn3d0W/IP8vJSAQcy+puXmxD3suJJeivjFqIo5J6SEUi5SXZ1qsNyfVuYJdr+FljsZG5Jd
	wAbkxCgpqdjxHHASrcMeJ/cD5bEASlX3CFzZo2JERRPnf/QIkXYjNYotnmUboHtS9wQH0b/fhdJ
	dzVZyCwypDD7A0+2lSzY7Ad+LDwRZI2Dvi2dj603S7qsgf60Mn/ug44qujU1sOjzA/0NIGdZIhU
	7sDRh
X-Received: by 2002:a17:903:4b07:b0:2ed:38c0:3328 with SMTP id d9443c01a7336-2f42c5725fdmr18141175ad.28.1796805495582;
        Wed, 09 Dec 2026 00:38:15 -0800 (PST)
Received: from [192.168.1.81] (cwgw.codeweavers.com. [4.36.164.2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c334798sm11739045ad.5.2026.12.09.00.38.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:38:15 -0800 (PST)
Message-ID: <6fefb016-d6bf-4a4c-a767-7a9333e44a77@gmail.com>
Date: Wed, 9 Dec 2026 16:38:06 +0800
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
To: chris.obbard@oss.qualcomm.com
Cc: abelvesa@kernel.org, andersson@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, konrad.dybcio@oss.qualcomm.com,
 konradybcio@kernel.org, krzk+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, robh@kernel.org,
 srinivas.kandagatla@oss.qualcomm.com
References: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
Subject: Re: [PATCH] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Drop
 serial stdout-path
Content-Language: en-US
From: Kaipeng Zeng <kaipeng94@gmail.com>
In-Reply-To: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Christopher,

I have tested dropping the serial stdout-path from the Acer Swift Go Pro AI
(SFA14-11).
The device has no user-accessible UART, and I can't see any issues after
removing the node.
Without removing stdout-path, booting with init=/bin/sh leaves the console
unusable on the panel, and removing it fixes that.

Feel free to let me know if you need any other tests, or if I should
send a separate patch for x1e78100-acer-sfa14-11.dts.

