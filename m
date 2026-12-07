Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638992;
	b=ZLUlUdFud5Dfhfdj4KZ5DNFyZDpwjtaNsEFK74puB0tRfg/ylaG/vyIvhPvAuMvRpfKl
	 3mcjcMCq9sBZKklaI3f1ZZ/+ONDx2gnXn9nnhFIdqgtZFVmsIAM0cGaWuJOsON5yLWhxj
	 x53ebohnHGbIorRK26abtHHlTamkv42x1WG3qUmdi3PLNs8uiaComa1B4+uJRQqZ+1Tgn
	 XioPZOU9WpbnY8QbJwjq8orK7Jys8YextivcgsVUzSMhEMI7Fe78xPXZm4VeOHEgKNUI2
	 eGDHg7v5tOSye3iujj3k+zBUcY2TLr0H7+5pBIZ5Yp5RrlpMJWR4MeYxwUyf2FGT0VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=75UyCF/bPpXiin0Yi+jlug4M2Kc2EtwLW5VZMS7Dy9g=;
	b=s2wqZA9KIAM1dHSSHT1i/G1BwWhE5SJMWDVgGYfHH34bYcCQnatIKPwjSMOR2/0LWU31
	 39CstP+3r//TeasyQmZav2PoltObq5+fZTsTPQSpz/MLG4v6IoNsRqZFC1Cko+pKviDRt
	 BQV0sREzgXlDWYDrK09YtOcdEe+k9v+r8SZMGU73y0bcJR+UD1rjSJJj2hoCTYN6A35gC
	 YlI1xkn8vVlxwO4T1t0SInKX9TM3CqepO6r8uFRCCLxaC/FsqipkDvzn8S+GiM/EyKbsJ
	 viuKsgnccupDMt2LhzJIsuvErGaYWVJ6ioKhDVoBehME3nZLiyFRKLD8l6Mhr/1A0Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jasPqO/9";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPCzv4Qc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C633C606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C633C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jasPqO/9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPCzv4Qc
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jrBr3274695
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 10:23:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	75UyCF/bPpXiin0Yi+jlug4M2Kc2EtwLW5VZMS7Dy9g=; b=jasPqO/92snkiJ1L
	4IsIWjWheTX337hTCbV1lPcMh5Co+TFpRC5WgCEFoCgHUUfstQKlkgn+t0iptXTU
	BRAffcDzZt2pGcCPLMq+7r2QaAk1rGxgjYZRFOq1SkeDfvkWCihNg/heJS/l3JdA
	N6AJNBLorEpMkVyuGipWvIyhllCnVdz+QXVeJ11q1QMIk6f+P0tjYPWmNQN51ZoA
	8ptL0KG9z+YkiPvJet8CoheH+vVTty1dF+SAXJxjT47oQlnsrpnHE5Vz1ClWxTXh
	GctTBbTs75rNW8wJnUmVx6vQbz9O+ESZTQjP75HN5Pa+8vc7V0VO99YR0wJQ8ky0
	uGoS7Q==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4y36a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:23:11 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9212747f4a4so5723026d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638990; x=1797243790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75UyCF/bPpXiin0Yi+jlug4M2Kc2EtwLW5VZMS7Dy9g=;
        b=YPCzv4QcCzPx5ZbPDOM60DJLg50wtRK7Wu9/8SJ62oMBtZWFl5JWgwI2bCXEM7g3pe
         rC6K7wzbf/j+/uR/Yx6+KBjBdBDdJQbm8HPKmNsFCfSinOHJ1GJ7+iq4EC8NZslT7wAI
         xWWqwrjFxULwInQKa0HclVUSaum+s9j/NUnzYRHVOVtidPXjg47WkQ+hZ9mRVbpCxU+/
         cbC1g8PdD4+B6h5abIMhls6DYKD/kj7mLWmAgbHAhLVlUE+3UaG+DS/oqwydQfbbAqsM
         +VHyX/715qABUJ1NXC8BT8Vm4Iz+4kZ28JcRIhgFIUJqHXkHXUUGgJDNEADHVHQi1+Mg
         5ZSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638990; x=1797243790;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=75UyCF/bPpXiin0Yi+jlug4M2Kc2EtwLW5VZMS7Dy9g=;
        b=O3wDhev8O2lWW7G274F5WdQIZgLSGiLaHNDaKPR9pOEJImlE7NeG72pneGL75jXAUp
         nbdD7QR0arhWyAc2yprLjwk/scqETC8pkrUiL9xi86BWtPP9G2+Wwn1qCnC4tbYORYjV
         27+h4MlGmVLOVG60Lc9Vl9DEGr1Xve1IknRS5iXsDBtWhPXrJ9cncVsKW6A5+KVzQ3fS
         ddCUOBwYlgmImgwbm5s5Z+rcbBg49waf9mvBt+CwWB36oMvj3sUYjiTzQ9CyDk3rZBS0
         hYBI4N+opnoRq+LGdWtNsfp7Oh6Y1rQufTNBtZoQJHqN3gg5t9Kj3vnhbNCmhSaOEHY8
         Ji7A==
X-Forwarded-Encrypted: i=1; AL+hErGJFSKmQxRJebYpeGDNeebvTTWIlq8rXLTleBCHB+8yl0HOVqwJAUSHBP8yNlYaffbgoBKtvA20YT0CEEE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bY1PwDH6Fd+qIfSEuu1GzZlO5fuyh4LLy6EkvUyTKyRa8e8e4
	LQcW1oW2m7cHWwl6JvTUJgrHccQqCoSNt7QWICixdGq3Go7Y4UbtRkgjxGDfE46s3Z6jNoGeKdu
	f6oivMB1Pv3sjhqFjeankZ8hpOjO6zRFetz2K23732H3b74kMikgSfvKJz4Q0orsB75o=
X-Gm-Gg: AZFdTZcznqp/Bi90G/DGeceWuC/kGMA9W48I9TMI7vrZHRgidnbYfLNmMVG14fVt1tR
	qc/lN6K91wjg5VGNNB5jSSgK8yl00H6PRKjluiKlIpOw0uff5ZiZ3UUJdhF9q0BaI7AQn2u6Zqg
	p6Dmrvtl/LSfBDskRiUvCqeotiInUTYslHS4hR2KGqeuFT7MQ6Q3X9uYhlVJIaiNWut7PLtAX9+
	c92oAe1jYelYRhNre3NV7bIfrl0f9uwdWQGY3Fqs47aaMwIcFU6wRtTlbDP7t5Ws1KQT4qFfDwo
	fUxvEWOb9nixEILuiqA1BZX9+RL+IF8g6m6gPHIlmVpfw7WEy2+U6jpWkUPw6TppskzQdVBe8IX
	FAar1emwdhdeQE2ukmofd/UXZc8i3lCucgLv85B2Mjj9Q9KS4tdvVZUInOL8BcS3BEDR4/w==
X-Received: by 2002:a05:622b:25c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e46005685mr109442101cf.2.1796638989937;
        Mon, 07 Dec 2026 02:23:09 -0800 (PST)
X-Received: by 2002:a05:622b:25c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e46005685mr109441841cf.2.1796638989358;
        Mon, 07 Dec 2026 02:23:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5536c7e210sm205509466b.73.2026.12.07.02.23.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:23:08 -0800 (PST)
Message-ID: <a1d80aa2-aba0-494b-b506-5adda8b9a254@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:23:06 +0100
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
Subject: Re: [PATCH] drm/msm/dp: write the Qualcomm source OUI before eDP link
 bring-up
To: jens.glathe@oldschoolsolutions.biz,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261205-dp_send_qcom_oui-v1-1-b0b2332dd226@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205-dp_send_qcom_oui-v1-1-b0b2332dd226@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Hph7EHR4cACvz0NfiHQpvJ0FwTHMQUYv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX9tjCoCRLTyP/
 LhHj65HGb9n33Zyf2lUKZgnoKSZOb3uLWvgTEReHUUJ+jcU7QtoCdjPObykERZVR1PPCeDvF9NG
 1F6fN8DI6roKMdTsDQpnLLbiTUa79n4=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b16890f cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=NEAV23lmAAAA:8 a=gxl3bz0cAAAA:8 a=kH18mjVpHRyMZDmqRbUA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-GUID: Hph7EHR4cACvz0NfiHQpvJ0FwTHMQUYv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfXyCWjqpa8KxiC
 suboUrt9DNSieu050WL9BtY7rFJJxiH8pLLy/3dVrALkpJSMOEKh3XrCCZEZSNo1DkjTkKNdM3B
 k5+ifhmKlwBu6dRdtQAZ/l/Tc0wzfvlQFHwEePju/P1wWkhlv6nciBhq5lXXFbJb1NRZ686h4BP
 tYtIH7mJwH8pN0oU1yaRkGJeS4s/QGh/JlBT5oodUY8wiHveNY5Me3SdZgQ5PfOPvRsPrxvN15X
 G9Hn0b9tdtVr1O94UZebW3WXK5VL/U60Zr94C4yk1+ILmWZAiIL5DLckAbJc73RGsDir9spl/3Z
 vMPsKV1QzEaZ61flpCByF1Yz1so23qJCjOE6ds0rFYzm+v7dY+z8WInqcd6PfVEaBup6MHF/c3/
 iAA2llFNU5NTmrzrES3qy62zJLrEFmzlxqN3oIMhkukXkMFblVRAKpa6nArYaBTzqv5YZ4HQv0G
 zy5MhRds4CfFxGk1Vjw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030

On 12/5/26 10:55 AM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> Some eDP panels, e.g. the Samsung ATNA40CT01 OLED on the Lenovo IdeaPad
> Slim 5x, only accept DPCD backlight writes once the source has identified
> itself through DP_SOURCE_OUI. The UEFI GOP writes the Qualcomm OUI
> (8c:fd:f0) on a cold boot, but the panel forgets it when its supply rail
> is switched off, e.g. across s2idle. The panel then ignores the backlight
> brightness writes and stays stuck at maximum brightness after resume.
> 
> Write the OUI for eDP sinks from msm_dp_display_prepare_link(), right
> after the PHY is up and AUX is usable and before link training, which is
> also where the panel has already been prepared by the panel bridge's
> pre_enable and the backlight is not enabled yet. Like i915 does for the
> Intel OUI, read DP_SOURCE_OUI first and only write it if the read failed
> or the value differs, to avoid clearing any sink state by accident.
> 
> Use drm_dp_dpcd_write_data() to check the transfer size as well as the
> return code.
> 
> Root cause found by Stewings, who diffed the panel's DPCD between a cold
> boot and a resume from s2idle [1].
> 
> [1]: https://github.com/jglathe/linux_ms_dev_kit/issues/102
> 
> Assisted-by: Grok Bot

This tag has been deprecated for a while, checkpatch points that out

[...]

> +/**
> + * msm_dp_display_write_source_oui() - tell an eDP sink who the source is
> + * @dp: main display data structure
> + *
> + * Some eDP panels only honour their vendor specific DPCD backlight controls
> + * once the source has identified itself via DP_SOURCE_OUI, and forget the OUI
> + * whenever the panel is power cycled. Write it before the link is brought up,
> + * like i915 does, but leave it alone if the sink already has the value we
> + * want, so that no sink state is cleared by accident.
> + */

I don't think any of these is useful as a comment in practice.. this
function just becomes part of the init sequence and the commit
message carries the backstory

Konrad
