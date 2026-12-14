Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235208;
	b=c1Hi0zLFtP3VDWKcaaH4UXnEHKZ3EuL4VpDWhzEhLtebyDnt8eBcFjdYGpnz02dMojSS
	 COY2XHRaglu+eG81u03TitdvoL3Hs5YttI0yS+/QxZb+/ZGXIqVipTu9Mzfbpwilc+FR6
	 PzCf2aHr1IHi30k5yx93rFqH3MK+EVvfVGHaM7FBgamW/3/1OMcSOIbsPu0Kqk6/HmsOz
	 gjMV9g6ozsx5oTpT4ZGdhkjjoPFIyPRBgpbS8tBWdB3DH0/2a0URCqYeaSflAXWAOwnqs
	 tg2si2c7oqjOurKIyVQ5JfHbVJIQyOkdBaoSiVl8mYCoHBhdQzR/WpgjO7Ci7X0GAEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235208;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XJa4AnZ5d4hqiA7D1MIVvLmKeDOjqhLDi4Doae1dl1Y=;
	b=kUYs72b6GYBwDYA1lf5o8Rsln9VqH8dBMZB1H+bAsp9xuexAYBZfNugqBiTilyv0WGyZ
	 L05mGA1TpzL2fGcr9yTOheNzxEkSRUFb3m8YFXwCa4Lx5vuTzxO6j9ifxHMgpsqAFgkqq
	 Mlkyilg13NXFknBHgc9x3eYEe+SA37LYnPVz9sCl3Whj0mITU/OrKiDuTfdfYqAMLbcyZ
	 efAQm3z2ksuveLUmOhqbs3LwEVEMsUstl53tS+YAy2Ga/y3Bt1q7NZ7P6N3ABohjU/bXG
	 sQiEp3sfpazyzTH8KFEyd3MMrNWie6hAgcrh5LC+CDUpAc0zJijOkrMPvVHavmhKPPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PiPF0kkX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IV1W8A6x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48750606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48750606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PiPF0kkX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IV1W8A6x
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V9CB681535
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:00:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XJa4AnZ5d4hqiA7D1MIVvLmKeDOjqhLDi4Doae1dl1Y=; b=PiPF0kkXTrAs0RER
	jfIzLpbEskwvyZ4Xam/+LZgqtYDf4obkfJuESgZqD2B8YYnmQv/bUs3LqiR/PTcS
	zmxHYYUbKojMAJAl/pk6dGDYE0TwRg06e7Hp57gYZmZkiT2GbR7bzG50pHDonsk2
	pJRgyBqqtk+ANwGCpkdMdlEOQQH87h/OEyGuxFa77dfKbbCSgye8km5VUE3uMvLs
	fu+TyEZtCoApu3OoAvnLpZkHiBpcDg4rsXEBpI11OVhe5qd1uW6uoM2Q7aKmy9sU
	otKuyk1kt2IopaTF1fCoa2ESpxl/4BxuwTwhAMBYcIcUSBw+RuMp7yBdW4iJDnVb
	YXGEGA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkvy60-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:00:06 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04046f427so3253635ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797235206; x=1797840006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJa4AnZ5d4hqiA7D1MIVvLmKeDOjqhLDi4Doae1dl1Y=;
        b=IV1W8A6xi/GvYZ2Mgm0TyborIZiSxCxM+fmV4zRP0CjBq29rDj0pushD4R+xuhmob/
         aC0jSu1guoMhEOPjXToM4dcAAMW7o60TrcA/gvu7bFewPLEbZi2jyVUySOI+gtZ8pcvv
         wi8nNGBY3QuwWGX2XDVDOYo+cn98B8bTz85+t3bR81UnZz1fILaOQJa9LXzkmobkNcCt
         311T6wCfhBWbSspI7/DTvFXBnhitWW57vu4hxul1WZd5/CdjyN825PD/z3IonB1/ql9M
         Yc44w+BDLB8Tjtiy9BVuWQwbcQjrLNVyxuXWcZ4/PRW12m+Ju5yBadnONX5TBzGx6Uam
         oP3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235206; x=1797840006;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJa4AnZ5d4hqiA7D1MIVvLmKeDOjqhLDi4Doae1dl1Y=;
        b=tDLQHCCNPcvrKDsxrFJyDOwEZW+k2EOopTjWij05VTXvl6Q/3/Kr1yskB6vxyEsicF
         5ClluGhqv72avSxOZYMNncE1XAD9PQHnDqtwZNUfFsSEcd0BrTrxPgz/g/hjE03Qj/TK
         uYiC6OO9bFHXmwxx8jm/bVJe+ZXGyYxgJ7KaiTpSOlWVwv1rvdMoiprg6bmiG3LtQoCD
         a+tsf8LXEbJRlx7wT21IiRzz0Nfh+AebavfWAxNzEe4wFofFKpc9zgIJ1VBr3gkZpvjr
         qLV74FCAZrTnEjHVB9Qk3BEk1iOgkrUrzKpkXx6JmHE8YNyAYeqoqNXux44fFvML86Uo
         +Kzg==
X-Forwarded-Encrypted: i=1; AL+hErFzQdiSYUr2Rz8uPrMUiSt9RUsBu+5MeF3+aB5mPo4WyS0J1pZYgC2WLSrDo7DetXDmMpav70G1Zl8Wqbg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVyDuqpZ0F5He6GPoU+skisvmtJp+mMvZLZbtnp3rjUPjSY6ff
	9eBk2hrt4Y20et8g/TzCnZts+LITjxcACg3LXWRV/XpWKEpXd5uKvrm0Djupx+xDzQXZueNGXer
	dhJlACfKsRUw3pzVKi5cgUbzVUP7VtZDujSaOWVjCOHYTT8VgxTbOmjkiE9waVNmt/0g=
X-Gm-Gg: AZFdTZd5VuagF0GIzpDOi2E2QItHqxD9dkrQm9pcUEMKG5ozdchz5SHVbeidxTza+iy
	28rhGOK8naxDMW6Q0fpO37nvBCXJwN18yJGtyU8L5pLzPKFH3w6M+UASBLsmnH4i8r5QOKdZbev
	EgCjInVkS5fvZPWqo4+lBGC74PyfR7aQX8oGha53G7C0Eydih1NpldeGdRr4xXKHk5GWsr5iIAD
	uIOhvlquatkX4bpBgHsjsgghZqnwwYLvFum0r46J/RTwmYxbDh8lZ5CJ0CBkZpShyE9GvsqAJVd
	I/H2p6TmNGkLgM/houHUQtNUcre3WQ1uY4APkEZywCefFwbRi+FawhRnzZzZq++zpw77fUTPOwT
	i1sQbpA1c/JuVU5gUrcZrwOqrmb1rJ9+mOYehoMcwrqTVhzj8MubZhpk9rXy5Glhc0NSPTg/g46
	tL6HaagHnMGZ2rHv+XMIfQUkVbKA==
X-Received: by 2002:a17:903:28c:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f49a7ffde8mr90280785ad.1.1797235205950;
        Mon, 14 Dec 2026 00:00:05 -0800 (PST)
X-Received: by 2002:a17:903:28c:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f49a7ffde8mr90280255ad.1.1797235205394;
        Mon, 14 Dec 2026 00:00:05 -0800 (PST)
Received: from [10.249.17.92] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9d805sm35442705ad.70.2026.12.14.00.00.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:00:04 -0800 (PST)
Message-ID: <77355ad3-f2ba-4bbc-b590-764cfe46f3e0@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:00:01 +0800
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
Subject: Re: [PATCH] Bluetooth: hci_qca: Break endless crash and recovery loop
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Matthias Kaehlcke <mka@chromium.org>
Cc: Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213-fix_qca-v1-1-d19d2caf9d39@oss.qualcomm.com>
Content-Language: en-US
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
In-Reply-To: <20261213-fix_qca-v1-1-d19d2caf9d39@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMSBTYWx0ZWRfXy0hoc1mQxdVH
 7DfgWAk6Q+8su1MibBxmwdL9r0hEsA2IhUmOmEGgQ5mTNnizQed9znhYSdbYS9qsomB/ph1PCUm
 W4+4ehyOAc1Nfsagf6t9oOl12AKxXZw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMSBTYWx0ZWRfX1ogk1cmHHAJT
 eKlJJPYQhuw/umT8NLXmGhtD7/p4izwg9j5aMoPLmYqY+4IpVEtnF7BWKbB9OMk+KDbumIkJ/eG
 XfcsLSsXdb9feI9rHPuJ2muXgO4G83TYVhoFNfJsoroO4OMbRkHg0uTTklXDtTgYGxgEP46QQMr
 5PntzCkETqqkfnNp6TE/NaYZREEfDWHhtI2gfCfjgiBczl4Q0iPg7aXDnP41ggPTC3gKnv+O9t4
 w1W3VHOnzYt35CHXKu+HnTusRnvF5kc+oA5xlKgI3hf/rI75Xh0HwYqQoJ0i+NzVt3HrI+cZrYo
 qST0GjfZGdH8JPaRPBZe2FjSmZM/UCz4S2q+IsM+jk0v2eHPC4+kUwzpdVNrXQ/HJ1IxYrzfGJ+
 MTrbTy09kYVUQwpFY6JEAFfGLZUnKVMedqagPOCSIZXmqwh9UTfVynJCADMXl612PYBKw7+lxVn
 F0MgvFL+cJ3czbnPRoQ==
X-Proofpoint-GUID: vFnskOfpF7zV1SPi3XWyaQY8m-avgXxl
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1fa207 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=AWwWYmYysjlfrShHN6gA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: vFnskOfpF7zV1SPi3XWyaQY8m-avgXxl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140031

On 12/14/2026 3:50 PM, Zijun Hu wrote:
> A critical issue is easy to hit on the Glymur CRD with WCN7850:

More logs:
|      8.733380:   [  T397] Bluetooth: hci0: setting up wcn7850
|      8.892661:   [  T397] Bluetooth: hci0: QCA Product ID   :0x00000019
|      8.892672:   [  T397] Bluetooth: hci0: QCA SOC Version  :0x40170200
|      8.892678:   [  T397] Bluetooth: hci0: QCA ROM Version  :0x00000200
|      8.892683:   [  T397] Bluetooth: hci0: QCA Patch Version:0x000043fb
|      8.900143:   [  T397] Bluetooth: hci0: QCA controller version 0x02000200
|      8.900156:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtbtfw20.tlv
|     10.911913:   [  T831] Bluetooth: hci0: command 0xfc00 tx timeout
|     10.912045:   [  T397] Bluetooth: hci0: QCA Failed to send TLV segment (-110)
|     10.912058:   [  T397] Bluetooth: hci0: QCA Failed to request file: qca/hmtbtfw20.tlv (-110)
|     10.912178:   [  T397] Bluetooth: hci0: Retry BT power ON:0
|    104.030471:   [  T184] Bluetooth: hci0: command 0xfc00 tx timeout
|    104.030639:   [  T397] Bluetooth: hci0: Reading QCA version information failed (-110)
|    104.030674:   [  T397] Bluetooth: hci0: Retry BT power ON:1
|    104.095833:   [  T397] Bluetooth: hci0: QCA Product ID   :0x00000019
|    104.095857:   [  T397] Bluetooth: hci0: QCA SOC Version  :0x40170200
|    104.095860:   [  T397] Bluetooth: hci0: QCA ROM Version  :0x00000200
|    104.095862:   [  T397] Bluetooth: hci0: QCA Patch Version:0x000043fb
|    104.107419:   [  T397] Bluetooth: hci0: QCA controller version 0x02000200
|    104.107430:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtbtfw20.tlv
|    105.357337:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtnv20.b10f
|    105.650732:   [  T397] Bluetooth: hci0: QCA FW build version: BTFW.HAMILTON.2.0.1-00349-WOS_PATCHZ-2
|    105.651125:   [  T397] Bluetooth: hci0: QCA setup on UART is completed
|    105.651212:   [  T397] Bluetooth: hci0: HFP non-HCI data transport is supported
|    105.677499:   [  T397] Bluetooth: hci0: AOSP extensions version v0.98
|    105.677504:   [  T397] Bluetooth: hci0: AOSP quality report is supported
|    105.677538:   [  T397] Bluetooth: hci0: mem_dump_status: 0
|    105.677545:   [  T397] Bluetooth: hci0: crash the soc to collect controller dump
|    106.148784:   [ T1016] Bluetooth: hci0: hci_devcd_init Return:0
|    106.148809:   [ T1016] Bluetooth: hci0: QCA collecting dump of size:589824
|    108.125891:   [ T1016] Bluetooth: hci0: QCA memdump Done, received 589824, total 589824
|    108.130858:   [  T397] Bluetooth: hci0: setting up wcn7850
|    108.191216:   [  T397] Bluetooth: hci0: QCA Product ID   :0x00000019
|    108.191222:   [  T397] Bluetooth: hci0: QCA SOC Version  :0x40170200
|    108.191225:   [  T397] Bluetooth: hci0: QCA ROM Version  :0x00000200
|    108.191228:   [  T397] Bluetooth: hci0: QCA Patch Version:0x000043fb
|    108.198545:   [  T397] Bluetooth: hci0: QCA controller version 0x02000200
|    108.198551:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtbtfw20.tlv
|    108.199766:   [  T184] Bluetooth: hci0: unexpected event for opcode 0xfc48
|    109.379076:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtnv20.b10f
|    109.659799:   [  T397] Bluetooth: hci0: QCA FW build version: BTFW.HAMILTON.2.0.1-00349-WOS_PATCHZ-2
|    109.660188:   [  T397] Bluetooth: hci0: QCA setup on UART is completed
|    109.660194:   [  T397] Bluetooth: hci0: HFP non-HCI data transport is supported
|    109.686611:   [  T397] Bluetooth: hci0: AOSP extensions version v0.98
|    109.686616:   [  T397] Bluetooth: hci0: AOSP quality report is supported
|    109.687902:   [  T397] Bluetooth: hci0: mem_dump_status: 0
|    109.687911:   [  T397] Bluetooth: hci0: crash the soc to collect controller dump
|    110.160771:   [ T1016] Bluetooth: hci0: hci_devcd_init Return:0
|    110.160784:   [ T1016] Bluetooth: hci0: QCA collecting dump of size:589824
|    112.140129:   [ T1016] Bluetooth: hci0: QCA memdump Done, received 589824, total 589824
|    112.147450:   [  T397] Bluetooth: hci0: setting up wcn7850
|    112.207804:   [  T397] Bluetooth: hci0: QCA Product ID   :0x00000019
|    112.207812:   [  T397] Bluetooth: hci0: QCA SOC Version  :0x40170200
|    112.207815:   [  T397] Bluetooth: hci0: QCA ROM Version  :0x00000200
|    112.207818:   [  T397] Bluetooth: hci0: QCA Patch Version:0x000043fb
|    112.218707:   [  T397] Bluetooth: hci0: QCA controller version 0x02000200
|    112.218715:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtbtfw20.tlv
|    113.331049:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtnv20.b10f
|    113.611487:   [  T397] Bluetooth: hci0: QCA FW build version: BTFW.HAMILTON.2.0.1-00349-WOS_PATCHZ-2
|    113.611872:   [  T397] Bluetooth: hci0: QCA setup on UART is completed
|    113.611878:   [  T397] Bluetooth: hci0: HFP non-HCI data transport is supported
|    113.637719:   [  T397] Bluetooth: hci0: AOSP extensions version v0.98
|    113.637724:   [  T397] Bluetooth: hci0: AOSP quality report is supported
|    113.640154:   [  T397] Bluetooth: hci0: mem_dump_status: 0
|    113.640161:   [  T397] Bluetooth: hci0: crash the soc to collect controller dump
|    114.111435:   [ T1016] Bluetooth: hci0: hci_devcd_init Return:0
|    114.111461:   [ T1016] Bluetooth: hci0: QCA collecting dump of size:589824
|    116.088641:   [ T1016] Bluetooth: hci0: QCA memdump Done, received 589824, total 589824
|    116.095574:   [  T397] Bluetooth: hci0: setting up wcn7850
|    116.156056:   [  T397] Bluetooth: hci0: QCA Product ID   :0x00000019
|    116.156064:   [  T397] Bluetooth: hci0: QCA SOC Version  :0x40170200
|    116.156067:   [  T397] Bluetooth: hci0: QCA ROM Version  :0x00000200
|    116.156069:   [  T397] Bluetooth: hci0: QCA Patch Version:0x000043fb
|    116.166992:   [  T397] Bluetooth: hci0: QCA controller version 0x02000200
|    116.167003:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtbtfw20.tlv
|    117.382957:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtnv20.b10f
|    117.664289:   [  T397] Bluetooth: hci0: QCA FW build version: BTFW.HAMILTON.2.0.1-00349-WOS_PATCHZ-2
|    117.664676:   [  T397] Bluetooth: hci0: QCA setup on UART is completed
|    117.664681:   [  T397] Bluetooth: hci0: HFP non-HCI data transport is supported
|    117.690590:   [  T397] Bluetooth: hci0: AOSP extensions version v0.98
|    117.690595:   [  T397] Bluetooth: hci0: AOSP quality report is supported
|    117.693020:   [  T397] Bluetooth: hci0: mem_dump_status: 0
|    117.693027:   [  T397] Bluetooth: hci0: crash the soc to collect controller dump
|    118.166633:   [ T1016] Bluetooth: hci0: hci_devcd_init Return:0
|    118.166662:   [ T1016] Bluetooth: hci0: QCA collecting dump of size:589824
|    120.143309:   [ T1016] Bluetooth: hci0: QCA memdump Done, received 589824, total 589824
|    120.151516:   [  T397] Bluetooth: hci0: setting up wcn7850
|    120.212086:   [  T397] Bluetooth: hci0: QCA Product ID   :0x00000019
|    120.212110:   [  T397] Bluetooth: hci0: QCA SOC Version  :0x40170200
|    120.212113:   [  T397] Bluetooth: hci0: QCA ROM Version  :0x00000200
|    120.212115:   [  T397] Bluetooth: hci0: QCA Patch Version:0x000043fb
|    120.222926:   [  T397] Bluetooth: hci0: QCA controller version 0x02000200
|    120.222937:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtbtfw20.tlv
|    120.225150:   [  T184] Bluetooth: hci0: unexpected event for opcode 0xfc48
|    121.491051:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtnv20.b10f
|    121.771538:   [  T397] Bluetooth: hci0: QCA FW build version: BTFW.HAMILTON.2.0.1-00349-WOS_PATCHZ-2
|    121.771924:   [  T397] Bluetooth: hci0: QCA setup on UART is completed
|    121.771929:   [  T397] Bluetooth: hci0: HFP non-HCI data transport is supported
|    121.797792:   [  T397] Bluetooth: hci0: AOSP extensions version v0.98
|    121.797797:   [  T397] Bluetooth: hci0: AOSP quality report is supported
|    121.800221:   [  T397] Bluetooth: hci0: mem_dump_status: 0
|    121.800229:   [  T397] Bluetooth: hci0: crash the soc to collect controller dump
|    122.271501:   [  T210] Bluetooth: hci0: hci_devcd_init Return:0
|    122.271526:   [  T210] Bluetooth: hci0: QCA collecting dump of size:589824
|    124.248711:   [  T210] Bluetooth: hci0: QCA memdump Done, received 589824, total 589824
|    124.255496:   [  T397] Bluetooth: hci0: setting up wcn7850
|    124.315764:   [  T397] Bluetooth: hci0: QCA Product ID   :0x00000019
|    124.315772:   [  T397] Bluetooth: hci0: QCA SOC Version  :0x40170200
|    124.315775:   [  T397] Bluetooth: hci0: QCA ROM Version  :0x00000200
|    124.315778:   [  T397] Bluetooth: hci0: QCA Patch Version:0x000043fb
|    124.326721:   [  T397] Bluetooth: hci0: QCA controller version 0x02000200
|    124.326732:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtbtfw20.tlv
|    124.328822:   [  T184] Bluetooth: hci0: unexpected event for opcode 0xfc48
|    125.517312:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtnv20.b10f
|    125.802211:   [  T397] Bluetooth: hci0: QCA FW build version: BTFW.HAMILTON.2.0.1-00349-WOS_PATCHZ-2
|    125.802607:   [  T397] Bluetooth: hci0: QCA setup on UART is completed
|    125.802612:   [  T397] Bluetooth: hci0: HFP non-HCI data transport is supported
|    125.828521:   [  T397] Bluetooth: hci0: AOSP extensions version v0.98
|    125.828525:   [  T397] Bluetooth: hci0: AOSP quality report is supported
|    125.831322:   [  T397] Bluetooth: hci0: mem_dump_status: 0
|    125.831330:   [  T397] Bluetooth: hci0: crash the soc to collect controller dump
|    126.304904:   [  T210] Bluetooth: hci0: hci_devcd_init Return:0
|    126.304933:   [  T210] Bluetooth: hci0: QCA collecting dump of size:589824
|    128.293784:   [  T210] Bluetooth: hci0: QCA memdump Done, received 589824, total 589824
|    128.299350:   [  T397] Bluetooth: hci0: setting up wcn7850
|    128.359542:   [  T397] Bluetooth: hci0: QCA Product ID   :0x00000019
|    128.359548:   [  T397] Bluetooth: hci0: QCA SOC Version  :0x40170200
|    128.359552:   [  T397] Bluetooth: hci0: QCA ROM Version  :0x00000200
|    128.359554:   [  T397] Bluetooth: hci0: QCA Patch Version:0x000043fb
|    128.370849:   [  T397] Bluetooth: hci0: QCA controller version 0x02000200
|    128.370860:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtbtfw20.tlv
|    129.611088:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtnv20.b10f
|    129.894811:   [  T397] Bluetooth: hci0: QCA FW build version: BTFW.HAMILTON.2.0.1-00349-WOS_PATCHZ-2
|    129.895365:   [  T397] Bluetooth: hci0: QCA setup on UART is completed
|    129.895374:   [  T397] Bluetooth: hci0: HFP non-HCI data transport is supported
|    129.921764:   [  T397] Bluetooth: hci0: AOSP extensions version v0.98
|    129.921771:   [  T397] Bluetooth: hci0: AOSP quality report is supported
|    129.924572:   [  T397] Bluetooth: hci0: mem_dump_status: 0
|    129.924579:   [  T397] Bluetooth: hci0: crash the soc to collect controller dump
|    130.398146:   [  T210] Bluetooth: hci0: hci_devcd_init Return:0
|    130.398213:   [  T210] Bluetooth: hci0: QCA collecting dump of size:589824
|    132.471572:   [  T210] Bluetooth: hci0: QCA memdump Done, received 589824, total 589824
|    132.479553:   [  T397] Bluetooth: hci0: setting up wcn7850
|    132.539647:   [  T397] Bluetooth: hci0: QCA Product ID   :0x00000019
|    132.539673:   [  T397] Bluetooth: hci0: QCA SOC Version  :0x40170200
|    132.539676:   [  T397] Bluetooth: hci0: QCA ROM Version  :0x00000200
|    132.539679:   [  T397] Bluetooth: hci0: QCA Patch Version:0x000043fb
|    132.550708:   [  T397] Bluetooth: hci0: QCA controller version 0x02000200
|    132.550720:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtbtfw20.tlv
|    132.553015:   [  T184] Bluetooth: hci0: unexpected event for opcode 0xfc48
|    133.821338:   [  T397] Bluetooth: hci0: QCA Downloading qca/hmtnv20.b10f
|    134.133117:   [  T397] Bluetooth: hci0: QCA FW build version: BTFW.HAMILTON.2.0.1-00349-WOS_PATCHZ-2
......
