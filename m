Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363915;
	b=pgvUkYUC9jYQHniVYfj+Rp8XODcY78UhgN0nOwTte9hPcH67CxMWKutJ7UN2VQBY/MR5
	 daVSNQx2CsQqT8GQGefQXzS8w4LraklBmt1nb1VEsdlxyMXHyUwrEqW7uLPqAbwZYEl3j
	 oUCBLlT0xEy8jwuNy+4KtWQwjJlFg/mk1XLnQH1R8q69gKUT1+dhNvJMznbk0hPZmLbSW
	 JPMNCPG9xjhyEHiWQNQyUada7KQcTk7raL8FdWDX5nPTIA8uDPCnA/f59dzCTjAG/uCWf
	 +crtZhfLN1u/hFEfQ26+szRfaL6Cga6+O2rYAZPRKG3lbWgR7kUtXCMBgA3APijL6Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363915;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=P3rRIdBEzdfL4bK5TAGHail0hoXPaQY4ZAgi4rsZtZo=;
	b=kfdy0C9YbUa3/T3LVsX7GTZV8j9rAqcD5qO5YwgjT4It5ZtbHdpYvuKxw0h0UNvO9mqC
	 uY0OwRn2w6DegTmAKS4SYddq4n6dCBOTXP8hVx2Qx9LJvABRMxDYZmXoxbBfvlx7SZQOn
	 v1cmOxU+kdgQ7p1VQkSKFeXJ5SN9U0sOey7up/6X7l3OsDvRNqh7cRntueium3ZHoFoEf
	 Yj8ioUU1RSzYchDZ702ipG7uLQw0RuV9eKOLWmfpnBiQHUmYia8orh+MpLDS2cPpINK9N
	 zxFiTZTX+HoPvJCYnnA+eI+cqg5ZOqDEeH6R1VbwbURd0u72LQpEJJ24jMtNBzKKgIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jf0lJGoI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DMyxnro3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD6E606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD6E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jf0lJGoI;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DMyxnro3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFIe3Ow2028584
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:45:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P3rRIdBEzdfL4bK5TAGHail0hoXPaQY4ZAgi4rsZtZo=; b=jf0lJGoIkLPyBRFc
	NWPwHe5Y5ByqhGv7jxposHUOAlzrpmz9tPcX09rqNFruyhO6ZWsgjYp/3HwT1KDn
	ChbZvFwPlpZetmEgm99VvJE2brS6KNG3gpLYy0LSUcf33N22jBs3z0CbQSFvdwmA
	ZhxT2uaC+Bd5J4RCpQA9oMeUNu5vFnA43PxCrv27BYhMSRG21qrvPs47rY2mX0+1
	+PeFmJ5aw5Ca2UOsj4A69+V/VscYdsS3svRyhl7HnthBCD/kljwkzwkE6QwA6XQz
	aBKkWI+7bWIA6qvTQr1bvPLlVGXC7q88Z1Wx/sVhQ9hwXrOd1yOBAMhaabB/T3TV
	SGGpNg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f07yj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:45:13 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso1559428eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797363913; x=1797968713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P3rRIdBEzdfL4bK5TAGHail0hoXPaQY4ZAgi4rsZtZo=;
        b=DMyxnro3SgBzuScK6okK0xFPRQn1ApK/j4yI8cFHRfzFohmhkQheyB3/lieWFFVUEg
         j2B+Pz/YpLpIaBEBWKVIR2RFTnfK7+Slcwh6VwwkVgfEkBZ12vA99ws5XCLEI8ti8BOz
         C8ZFE7L1nMVSgM6e6GuOvbi5pRcEmDwym8WTzx4C+Mu/Sd7YsQvNuOro5E+dEUXAyfQF
         q8uNjKSpoOWCYqa7uX84aS/6RQKaX4A4g4T6L7oFftSbrfO18Rs1H2nZH6ZEki2MWnbM
         5XVBAwZYha7kON+wZUx0p3VRWNGf9DkqUWtAcnftvOe+7c8CjivDxMl7CWXD1OWM4mrH
         2naw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363913; x=1797968713;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P3rRIdBEzdfL4bK5TAGHail0hoXPaQY4ZAgi4rsZtZo=;
        b=R2j9g0ifOgM8VM/Sz6RaWpbjYB9H0UtrWqCHwrctePOPZzbNG61bVMRh/zodaPzyA0
         gkFBC9U91wmqm5XAd/0bgzKriq/DxTKiGqgwO1oQlujwmWiGOgpau2+xW3q/xKDBQabD
         fqdIrHDJBp5r1poLnahQ+kfFVvsZM4nVm+XBKd+4gfo33fESGQparqwO095OyJYaoefM
         fmvwEPj0gtNW3Gm3chf1IuCLUUuTibQmhQurit1ueyM2LVxcdj91GS9aNOwVghXMW3Xk
         +BBbflL23qIR+jF2Yy2qERlAQRn/SF88J0F7WgghM4JMZvnE5cqe2CRzPnoQFU49hxub
         en7Q==
X-Forwarded-Encrypted: i=1; AL+hErESu6qKD20wU2Sj3ubsnNiaDe4+OiP6TT2iN/WpP3OGGZ6IiOqEW8/yktukSdI77gEDzhn9dckX+BaWE+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfGi6jf4KyCI8V2s0a+H/gaP0AyWV/QAVqlYCPxXuCgSeeU40d
	1Qghqdy+hfSHpeBIuoWH8UzPROB8Eg5RHKQTQ0uHmfAOzw4avWbcmAQuBPenC3QLQLvyuBbV/WH
	f2prhRepOZYKCthSF9GL3gznL8ZG21oCUQjeM9Wy1E1F7LjVgtcJm3SZQ9MhuQLMYiRs=
X-Gm-Gg: AZFdTZew3iOeoNIUSaNlZsNV/tLgCTYOgBRNEjwI4IiMe9ZVPIp8AYuH5nPa+c3HJME
	DrBKIlglM4qE4fQLDDj2tIrjW4lYK14saZCze4zi/YNHhODxdeas2gq2I7EtFzKvB+psCL5vi/S
	WT62gdFl246qQHNM/TbjezCNkRFCHUAEk+MAMY4DC62RnCoRCjJCs0tSyz2r98xm/eIiIW9MkJf
	MyZmqfJVUnQ6Evbs370QuovoTBOwx0JuPVlYtcnXuzulYn2wpRkji5T+QeTyK7JZVB5DxEm9nPa
	Hh1YNFnxZLE3gLVCvMiStt+1WOn+RIb/J9d7WDwCbkHONHlnimD1xqt9M2FNA7DnyD2Fwjw7cUT
	lsNMxbJo6SAVQ9gsBtrBE5wbZ77e+Gw7DGZY4hHm2gl77IHac2NcsQBGVnCZsZEmgASj82y39jd
	SLbLsmSXrRFGxiM88Gt1L2qP1z2ReOkIrThcyUtwY=
X-Received: by 2002:a05:7301:1f06:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-38a543d5c6fmr490238eec.22.1797363912865;
        Tue, 15 Dec 2026 11:45:12 -0800 (PST)
X-Received: by 2002:a05:7301:1f06:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-38a543d5c6fmr490173eec.22.1797363912084;
        Tue, 15 Dec 2026 11:45:12 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm7236005eec.9.2026.12.15.11.45.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:45:11 -0800 (PST)
Message-ID: <9f5e052b-363d-473a-9263-cabcdddcd659@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:45:09 -0800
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
Subject: Re: [PATCH 1/4] wifi: ath12k: clamp HE and EHT PPE threshold numss_m1
 from firmware
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>, Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
 <20261215155950.95803-2-hujt25@mail2.sysu.edu.cn>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261215155950.95803-2-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: mYuHXjIJGDhOubf0PJMR2nzgLunH2bQu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3OCBTYWx0ZWRfX8KSfQuv+zWgc
 G8sVLwXNX5xySXyQZbk8Wbft9l7P7HV3XTfCZ7tydmurFVt8MQXpZ750aWHrQCOZ9MZQn9Zc5un
 dnMiyxrwB4surSxLR5e+jFrcTqWlW1zshA8Qdj6Sw7iB8yF2iAkQ6TVt/tlvLRs8icbl3eJoouN
 qw931IehK90+sE7JxES+ZStfnESouVXe+cZ16TyZTgY/b+GrTvHPBznOtQuuisrFF8r3TMVz2pz
 CyHt8n2qRk/6pi6n52OH5XhUgsyq1o9r0EVGCIClHeTBzdZTFcqhrL6wGNGieOHUn5OGeRgxvPF
 Jluj3+p5EN18qbFYUW/5w43J8T5UKr4wW4IT9Opu1n1SxrfSRRPjfN0MwAV1js+NxfkKeIZ3J98
 DfZvFjvb+6MY5h5wW5SZSKFZ1UjNSr1n2KD9gMtlNYr+qwSUg753UMVv2DAicGoYbwnamkZK45q
 2Gei2yPXWrtZLU9rskw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3OCBTYWx0ZWRfX78Rsrd5Jsc6X
 OcygbU5hGxE+G+gMBfJ159/KPhjlafLwuZoChuHgWtaG/Fzkh0VMFdkp/PoyjZVklz39vs/z9KI
 omliP1hM+CjFd4Qv87WZtIGOlAeHXd8=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b2198c9 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=BqvoM7BlXwY68YTemhsA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: mYuHXjIJGDhOubf0PJMR2nzgLunH2bQu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150078

On 12/15/2026 7:59 AM, Juntao Hu wrote:
> In ath12k_wmi_eht_caps_parse() and ath12k_wmi_mac_phy_caps_parse(),
> the firmware-supplied numss_m1 field is copied directly into
> cap_band->eht_ppet.numss_m1 and cap_band->he_ppet.numss_m1 without
> bounds checking.
> 
> Later during MAC band setup, ath12k_mac_copy_eht_ppe_thresh() and
> ath12k_gen_ppe_thresh() iterate from nss = 0 through fw_ppet->numss_m1,
> indexing fw_ppet->ppet16_ppet8_ru3_ru0[nss] (size WMI_MAX_NUM_SS, 8)
> and writing into cap->eht_ppe_thres[bit / 8] (32 bytes) or
> he_ppet[bit / 8] (25 bytes). A malformed or malicious firmware message
> with numss_m1 >= WMI_MAX_NUM_SS triggers both out-of-bounds slab reads
> on ppet16_ppet8_ru3_ru0[] and out-of-bounds writes past the PPE
> threshold arrays.
> 
> Clamp both he_ppet.numss_m1 and eht_ppet.numss_m1 to WMI_MAX_NUM_SS - 1
> when parsing WMI capabilities from firmware.
> 
> Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
> Cc: stable@vger.kernel.org

neither of these tags are appropriate.
we trust signed firmware.
any host change to harden the interface with trusted firmware is just a
cleanup, not a stability issue.

dropping all your changes in this series
Resubmit as a standard cleanup if you wish

/jeff
