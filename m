Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243563;
	b=jOBxJhkCzrAq1qRKrFTN4Uf41AhNolHe45nPPSQtc53rZtmxVThUJg7y/Sn4f4jltknt
	 LP4nEJiO5VDX6oYwGNvUDHkp1mdJN7AXR63zzmnH/XhhVwJX9EEh1txI/HFS6EIIa/bEP
	 vxlPZYPuq+bJUjLCf7kkVaSDBzx9rBTr69eCLCmQzZudlh/9m1cOPU4om9ynFgLn8Z/Jb
	 C32T6/8M8kXrV08FW2NEw+JgYqaTwhs67clsjtLAP/Xhg7Gl3ezISNBYno/wcpYBXJZN5
	 wYcmkVWinwxihujy520yBcdUFr9OsYd0k7clI9yA+5lKURL59PoC5IPjpFH7o3GUFhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243563;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mSfD+GmcAD5DFvUEJWulba3/JXR6B/oyuPu6JtQ4Yjw=;
	b=PjBXIVEt9o4WFen2xJ9XAS7gVt6znYXN4xC+Y2Bgx4daVBptlU/VkYW5JjOCeDheSAGa
	 EqBYhc/JSD9pWEqcuwczey3va4i5NNV/345+wGS1EvVS0dye5kYC3A8RPYEsHrP2loDFB
	 g4pS71LI0FrqV9FURIufqrl8qUtKsFq1YZGERJuG3uQePOTS7UQ66vuvLBgpTP4R6qS9W
	 TBG4mjtv9v1xeeN82psPROgwWQk34GgtKSfH9SDlOmYGxHduJdK0RWcwYx5ks89/qMVD5
	 bPcqn7zr7RnAsySqFlDpm14yS/Gmvp2qShR6HtCX5htz5O6Z29U9GkSwFqRCmd6gHBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aq3dJ0sC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cx8+PhP5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D3D606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D3D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aq3dJ0sC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cx8+PhP5
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8oQYG3893155
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:19:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mSfD+GmcAD5DFvUEJWulba3/JXR6B/oyuPu6JtQ4Yjw=; b=aq3dJ0sC95VEy9Wx
	7OXxFzeIA3hIL7q4OszodccC9FlSwTKe3Bu1K6B7wJVarRwtFrd2kaw+c/AqdO6z
	Kj7GyKMXU8Kza79wARwDpcQc9hgukg4WPgQAjJmA39wI3JjO5BpRB4IR+yMQ0r+f
	nkEuwZU7eyzxtj0sAdmNIUZCv3hpvhBkYQo30sG3EKwzv+0Ve5FqGQhmOwcZYwLq
	X8ZsGQvB8OeYRaTj2eWqBm9zdwTiXTlung+T6YO4zIv3RgqGwUmQk96ylgWlTIJT
	d+UbROncHs+KzEsJr6oyTuhZqLQRuVxv6nqh/g8gFmUp7BLjaBWE1Cb6XcThI2tc
	689wOg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gbtk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:19:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4255fe98dso913614a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797243561; x=1797848361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSfD+GmcAD5DFvUEJWulba3/JXR6B/oyuPu6JtQ4Yjw=;
        b=Cx8+PhP5onJVT1gnVW774KB9dv9FW6QbfS2JuiJkOUMR9GIjTLy3NL1z7Z6x2Ty5E3
         JCL6Ky2FJdf8MLNfMs20Eqw6GcrjpoD2lVWWVV+hfukc5ANDzSgrnWRN+vB1zZfG0zM+
         hMq2bsLNG9em5OGLOR/4EuXfVd6NGIsV/5Cu5ml+YVAvPfeaE9YhaJIjGaGsqz37nIHl
         XcmmGnl7toDqeD2YjDNe/pKXaoy48J8SFbQGwYC6/KwVhnQoBj0Quk5cPZcGkJDdBS3I
         tjBC/dIWtlv5cTNhzrFCVLjoVxcwI3/Q1oSy+wiyXpJCE0Wx+xgvgIGLG1GvSkivsMuD
         aR9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243561; x=1797848361;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSfD+GmcAD5DFvUEJWulba3/JXR6B/oyuPu6JtQ4Yjw=;
        b=sRD/3H4E/1pqHnim4alEkzOZMi9BcQBTbEFQZp2IciE6/RLmpFdAJ7W7g/QkUi9qhm
         Xq/fW6UQSwqsd4N7gYxqCNYe71fgJG9M2huxkhI0QKQMWaSmHWMR8G1Az+GZbSsuo3WC
         enGxow79ShkEXwlIbDoyqcPnnoNUvlZAYl2EiPXRHihe3TALUZ88zoP3XgZDtjvJSYgZ
         086+pP1ZgJyv40hX5ilwaeq9Uf93i34eukCcCfc9TTfrEHsw+lq5WiaHQJJaT2T92Ee7
         Ub1MvTmHD+veu+CTDLtc6RqfYzLK1QR4lRTwTWIhwNKYQfUsyQTDI+HWPyTYkXNGRuEa
         Z/5w==
X-Forwarded-Encrypted: i=1; AL+hErG8C077Sv48t5gaVgc3xZch/nYESHOh2X9JYMHhIz+6qsL8Np1FLOew9TS0j9mX+4HqtKtr7SGzuCFbpe4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXCHLA4AKQ34xNRMXS8j1d1/lLirMsI18wblPzm5wJMX1SqGLj
	ACEjzPczLaDICNzndiKel5Dl4gLGirNZFRUOHFVV8ToDcj6UkgQOL4dPYAurSo3ypt170koyOSQ
	oQVZLuXix2HP+H91PTzFXJOhKUeOq6UUOaGS0YgZOOR1hCPD358Ub88P+ClgkGc9rANY=
X-Gm-Gg: AZFdTZff175Voi0g1wz52mfrxpxjySXkW305R6Og4vQooXaA3tQH0CZaxnCVg2atlyX
	EDPy3fBko0Z7BsGQ+xfs42092KNc1uUmQlqHq7hzlPx6PuJdTnt7QzROPZKE6Xc0fRsaJyDSkgV
	CfJr5kEeoWAjSjaJLgJ7ThPpZQ4vX68QHajXYdpB9uEBU6hL2x+YrsoNXDRCclhYcNQc4uVh5zN
	47LQuaXcQZaF95qq789YDVD4uOwSUnOqDb1PKVor3IpH9OAYB5J7XcK6qO9DYeQM7tYO2Rr/SMj
	hlvYEsfoawWjD++Q6Cel8/I42UMinldsekDijpQ5JD1LQmqb5VuQFn3epCEjEDs0LOeT9YdsV65
	Rp/TEF6dFeuML9f6IIKNddV5xERwK4jE48HOQnM4C/KHVm2spAjSzfGXOAQnqmQB9Owo5G1Up
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr126086851cf.2.1797243120587;
        Mon, 14 Dec 2026 02:12:00 -0800 (PST)
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr126086541cf.2.1797243120094;
        Mon, 14 Dec 2026 02:12:00 -0800 (PST)
Received: from [192.168.226.133] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fe364sm156993266b.76.2026.12.14.02.11.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:11:59 -0800 (PST)
Message-ID: <f2165cb6-61a4-4387-94ac-023eb2e61082@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:11:55 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: hamoa-advantech-som-db5830: Enable
 eDP
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, dianders@chromium.org,
        neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        tingwei.zhang@oss.qualcomm.com
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fc2aa cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=G49hyfSoZsOx8YbeFBUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: wFkZVjZI-b9VLkAmgn1IjrDdyFV7IaFt
X-Proofpoint-GUID: wFkZVjZI-b9VLkAmgn1IjrDdyFV7IaFt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX4+OHFamEYZ9q
 izUsQUXKRt3ujT0q0vHC42XW9D1ToAT1GLRUOJO0+TBJoN/v3IhpZdbSzbCLPVbZbT7qtXn91Tn
 ZPOUqIjSantVEiRC86ZRnFhQk6MCymMDsokizS0GHs9/LkF2Rz7FhMTRuRxEPMBr0yQo1zMLbbV
 TaoYArzbCcIF+plaMT89oXqJ7AlRbqp6/tv7HdGcmC8D78wN1RWBBGJLtrTTcEi+ZEDxDteEqcb
 vBUR5134gsi0VH7LsXPlgCY686ImyjBMO4/4/eSQxwNNGL92foF8brtvoctCo73eKpzrvZVrp4a
 sGkn59fyPEMh8BDRbT/CW3zgfCzStN43XAgFcqKr2DoBldxnF3QXrQpK6wLS/FlESQmUhmeZ6cN
 +C52oxPb2B3JizKOZ3cOJgLkWk2yLxf0KzK+ZcpPL6z31WxUXpbM9xyrvqf+A3KwYV0Z1CmXjsQ
 sT/i6BgAmIcHCzgXACg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfXzihduzTJrt9a
 NtFGDeRAdUNfkgUV6FTBmyza6Jq9l4Rcbbiqi62944OZyxXFrCfk7+tLM21JnuRjU4gx5vP+wQ3
 gJBKLlkFVa1KFmGZvrrXwX/WiRBb0NE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140040

On 12/14/26 8:17 AM, Yuanjie Yang wrote:
> The Advantech SOM-6820 routes eDP0 (EDP0_TX0/TX1 only) to a Chrontel
> CH7513 eDP-to-LVDS bridge, which feeds the LVDS port of the COMe
> connector on the SOM-DB5830 carrier board. The bridge is not described
> as a bridge node, since it is controlled over the AUX channel like an
> eDP panel and is handled by the generic edp-panel driver.
> 
> Enable the eDP0 controller and PHY, describe the panel limited to two
> lanes at up to HBR, and add the supply regulator and the PWM backlight
> used for the LVDS panel.
> 
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
