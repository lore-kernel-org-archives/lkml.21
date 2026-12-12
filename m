Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071774;
	b=X2j8R+AsiH0Jhxo5Gm/fKfZjCLZax2mF7PPzUZvh9IgA1t7rXJZwJCqNV2pj8Aio/joR
	 2PY3eTwsRn6WCcc2tmVTBnw86V2fZUXpzyCc/Oo6rIOf1fSOpRO7EdnEaBazC+dIrZYfX
	 1r9ZFUwurh11x8sW9w/eDBULproFRU1/LIkCIFcOY6pKVh0nqGzEk0x+PVVRgoBVox7Y/
	 vjn03HF4OrjwcRolpbPZlToSz3hciLzGJP6YU+SXeWUrUlj4rAauGzRL17EO5WwN9rDeJ
	 ygozk0FC1Wm/VyOQ139juSYMf8LBqNe5lcBAG+kIHEsl2X2QRhHi8FzL5my3YsbH52Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071774;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Message-ID:Date:
	 MIME-Version:User-Agent:Reply-To:Subject:To:Cc:References:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=QLiO3EvJ3PtbsA74/99wbOIsOzn6f0k8iqfDcxhhOU4=;
	b=bH9x8+orgq7CTl5XdDsxPHMj+R51RzXFqF/vJL00R0W+sFdXmlWtc2oo1JDf82DTt6TZ
	 gHsHRrS6N/HsMQ1ULg8HAHq5W7X6v/Tlzfsp0kTmPCYr2deZjk4klOVZXqqgcWBh+5UfI
	 9dYxfan8PSt9+4glIsqhB4H35fkq8wJONBKfaGHA7STiklVZ2zTY/a4Td2ABmWG9XXJrD
	 Qoa1gYz4yUUypanrxHMlP1Zyr7LD76VEJfIyKcuPmYz/JCp05hNTfarGAlnWWnxHUvI1F
	 bzutWriC51FfngFpJmV++1AIi16F45CT/Kry/hJE6r/doDjeu7ld6bn0PsKU6Ib5zfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1C5606A31A;
	Sat, 12 Dec 2026 10:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A1C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: esmtpgz11t1797071757tc96d4961
X-QQ-Originating-IP: OzBAZtWw3gXVJ7YsDCoXs1W01pTULQCTJXRA5phj8sU=
Received: from [127.0.0.1] ( [180.159.160.209])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 12 Dec 2026 18:35:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16286496657125143798
EX-QQ-RecipientCnt: 13
Message-ID: <A7CA155581B3CC4D+0279f51d-31ac-4ef7-8195-a044bb8a6970@radxa.com>
Date: Sat, 12 Dec 2026 18:35:54 +0800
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
Reply-To: sophon@radxa.com
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a:
 Align reserved-memory with latest firmware map
To: Shigeaki Asai <asai.6265@gmail.com>
Cc: andersson@kernel.org, konradybcio@kernel.org,
 konrad.dybcio@oss.qualcomm.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, dmitry.baryshkov@oss.qualcomm.com, abelvesa@kernel.org,
 dragon@radxa.com, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
 <20261212074524.3544285-1-asai.6265@gmail.com>
From: Xilin Wu <sophon@radxa.com>
Organization: Radxa Computer (Shenzhen) Co., Ltd
In-Reply-To: <20261212074524.3544285-1-asai.6265@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MTGYztYhR5ETXAVJ785eEDVr1ZasgppqtGDTegajnxuuTi+2gvC9Fn6Q
	96u6TooZ2Awt3soMMWw1jvvfJ8ejzJDlQAQVDxpGKeWx/IBhakh8UJ00MHUiJGBFDF+wLA7
	v83v6AWivDHV6qxOnRmLfagUsxaOgNDzyhCj3K+dn8gdAkYVI/IGepl2x0RMHNh9FnpkcsT
	FLIx6SfM1BMZYu23puBlFMtytK4Qhk2Y36knb4VeyPdjk3aUcZ83QKgVJVsluTLiR8HJTNC
	+122wj7HdubBIF5UnQcmLXKlxvmusFjEP8BXEFNU44ZHMO9RDT4HC02fns8ohM2FKTRBQ2M
	TulI24Lx+cxaGwkxdelfHOYwZ9on8li0XCf2j+NjSQ6uyEV6RuKooAe7zoS9iKrdRdMQYEJ
	fxrVQm3PjOnZHrIT/zUmRuBR/uCSh66767StNoGibd5w/U9TmQlSeg3e1Tbg0An8HpUXj0U
	0PIn7f//vEvykcL0hxe5ICvG49bW4KWFWonXZvopVkkShpzFB1K1Yl6mFpzia4dvL68vhnq
	yEhw+z+S/0Sea+tKL/EDVfO4qLkfmhxEuP///qwi6kvrbmLAdBfp1QWx5PhXN5+wyNTwBxL
	JMLRzIg1zK33SyucCwYhp3hGJPPCpXRvkEeriiGg6lbsTr0jIM0AsYfOysfBJVzmVdB/H0a
	tqahquiVAcAsOw4pE+0suHNvY9DJNj/W/JpsJW51iuRPJfd8ib/6IBc7YIaigQUU1dTEvlY
	/KK6Fl2LHthvKC09t6sBHKotwKLX48I+XCoHjuEfcG8LUbQpt7plMNRGoCOQT5VIa7TdIQ5
	q84ZWwGK9iTj5ft149o9X/Zd7cCFgpTWNfISRdqsdEx1/pD93AJwuk8H9ZF/zrTozUtxKej
	4xGpUCpgJyKRja5ee+rbgcu0HVKvn2PnevIW9vnbbZ2JLWgfwgsy4QwdZwY5I9p1C5U292G
	nsNiJUaO/zNMBoeY9DjA7mi0dLT02/IgEyJdMPYIXRcsxK6ti4CQAaVvTZ7BPkm27XZYR8/
	8xJtyFFEhzZS7o58EhbCvK+Jf2KDGE+MDFc5r8Lg==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

On 12/12/2026 3:45 PM, Shigeaki Asai wrote:
>> -		video_mem: video@88e00000 {
>> -			reg = <0x0 0x88e00000 0x0 0x700000>;
> ...
>> +		video_mem: video@8fe00000 {
>> +			reg = <0x0 0x8fe00000 0x0 0x500000>;
> 
> This patch reduced video_mem from 7 MB to 5 MB.
> The iris Gen2 firmware (vpu20_p1_gen2_s6.mbn) requires 7 MB; since this
> is no longer available, the process fails with the error
> "firmware download failed -22."
> 
> If the Gen2 file is present, the system does not fall back to the Gen1
> version.
> 
> Removing the Gen2 file allowed iris to boot using the Gen1 firmware
> (vpu20_p1.mbn, 5 MB).
> 
> I tested the above three points on a Radxa Dragon Q6A (QCS6490) with
> Kodi on a 7.4-rc6 kernel with this patch series and the linux-firmware
> 20261124 version files.
> 
> The problem was investigated with the help of Claude (AI).

Yes you're right. I will fix it in v3. Thanks for testing and feedback!

-- 
Best regards,
Xilin Wu <sophon@radxa.com>
