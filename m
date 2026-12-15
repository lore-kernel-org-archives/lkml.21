Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325904;
	b=MyxAoe+VKzk948bLnOrSnv30nMCBB+tR/CY+541eUG1ewedjshSaOZuv8088pUn3R3k4
	 lcTFUqjorNDgl8hxHxC5bZ4CbbHW57h2gpdGO5bTj3mP1kvnkXVLyXy0XBzhCbZfHelNd
	 dhi2mHWd17hFYfeXAW7BTqb2ahMGKju/UvxfBBYSFiDnyLCxWF13bTkrkItre6bVURR+s
	 7ZxpvzmHuMD21c9Cv2eu+lG0kXT/0BGd9LBP3winxlrXAZcihcM93Y+VMIgEbgKXDBqTK
	 HIHEaojQcKRCwswPdYr0A6lqaR6y9YSKcHs0+necWP3WnJVpRQaPuy665oAaxfrE1UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=;
	b=BGyxuz4B/gF6FzbQPL2J+3hSIVyDMsVbfpNObRh3Z8jfTetaG8ommpIoEvvrOvL1NqG1
	 gtzml7mOV2dOc5AmTXE8/E8bp2YkjwjT2IPOW+jzSZSY9aPgC3fMklh4fPG0M+jwCZRvy
	 lMUgPAQhz8H5UkrtDlMImBiQPqymU2WnRiaP1o7tq0NKdsKfnSLuXC1fnWt46dzrDPwMh
	 2GFxNj4yf0yfK1fAGhhRRjLV+PXJT12W+tPByNZ2t4eGVhPy4mzsJ+NLjvH7v7FSam7fa
	 It1iNWc6f0PbRIA/zyuT/wowkHKEDj6QvZkxHCsh8OcoqSTpsSh4pSFyVD+GCsBGgZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pK0mlYSO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb4beonH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2171F606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2171F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pK0mlYSO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb4beonH
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tpEs1465285
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:11:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=; b=pK0mlYSOAPOwljh+
	PxHgtJGQ3SdmYG1H7g66ISAo7DznufKWlk4ulhPs8dkdLviK/CdspmB4sMOpS5hk
	EbNUSuFGMWcctUziABfyj2LLSOq+IenbcFsZzqHg6CwmO7glKKvOTv/hglNDj0M0
	aQLcdlB3M4XYXQPt/vUaBtO/pQPzEqTQ98FBxxtFHwIlLJmU8j+jEi9Zn6UOZzN7
	fovjPlItUUgCdUMQmBE7JAJ+ODlTjAknIARMKr0FpOE/KDvN84HnAHZ4iDEJQAHX
	N2+todaVTuGWipP+Y0PV+vdTyahT8hyw+/wgOzflSVPbFc4mbxn1S9+vtMdJyBoN
	gUJ19g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40xrh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:11:43 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eac84f7b7so1253531cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325902; x=1797930702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=;
        b=eb4beonH8rrMwEHd66oDr0t6vbZkHGNR8hmqxdqSWpG/C8pcABUa04rn6d2HE1jVd5
         bM/bR7Ly56Og+vHfrE2OrgHeykvIF0xQ7WugkoFaMuB1dK+gNIl2hdnFZP0vsvfuG75d
         cBA1cQWhVIoaSmKNON3ow5+iuoQGO+wBkyCpXIC/S/q0irpPkvc+52RvWHsmf+egXM4j
         XqL0qIZXjRL5WSbZH0EkjfX/NTU4rjdp0y84qkWyqGRHl1Uap1CGNexcov7vEPDlv+iw
         4LQFT3uqnZXZu7XAvPjjZpcDG/ykawlsR77tqhjqohnZdZa3Tb1AiSjfr2ciIyy3VhNF
         FpPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325902; x=1797930702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=;
        b=B/0KfH+qvIzZVUNZYogrMg8LO1LpihnO2Z0eRYrAYG2NuE5WV5QBH47i4hEpr8TASW
         WNgd/vdq31G0cyzfC5LIN25ySj34auJfK8907aOUc7OBSeZLbWUio9nwfKKBunuNNCXU
         SEOr/COGh708LgFzf4eIfp+fetdDOoLg1HhoX7IYubE2Q/pZfRAUoCr+P/WNm3wXI4UK
         ToX3SGwjSbu4/FihtcETthomOxT+Y4XlVS/Asj52PYmWWYsyaItvVYDWO88br1+XzRCb
         7YXFIzhe2Qw27wkRwtXfXHGsFV0EqwkuT8DLy0JKoO7nMJG+RlLjIcF88dGVBYEJJeBq
         VWqQ==
X-Forwarded-Encrypted: i=1; AL+hErEWITTd7PNvvNrA7gBhDWCVgnd+fRnFJD0n232gMieFCrRefjEwYWZpBP0pJRu/4fU9wiDFx+4fuEfod80=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tSsPgObds9sV8ikOqxjajv5c0sNugaYWyg/lquRLVRlmc4uJu
	MZEALkY+zx08l7X6ea8RPm+52pN9NEQznVDJXTBWvJeTBlaiUFdM3Gix01yC/s99bCU3G4FzSFI
	Gn4unM/9a8V9PR6teHBTP8zPhib+e0F6P6E72JldvKaLsqTRBUAVhdY8eAbvEBpSKdhA=
X-Gm-Gg: AZFdTZegSn66sGlUagGtOtMNdRdm+/WgipOkKbb+AIT/Yt8/hrKdmRAkYfTO4Q6Tq9m
	rAq4/wUG4C+k2BatTydelixEAcRYw+vSGMIf29QcIKjZfXvnrs6i42W+GYcMeImzeY4y8mIqByZ
	ygspOfZCkBfpPhvBZaOlO63YqYJMnRPF5bl7dj7wKpSa27KZr8S1UE7smZtBR926mwT3YIfp+bz
	7SZ2aSgLpSMFM6AkOM1RcfC2krz/34BPxx6eL3LLUdyHVS2CXuUaVZy6OQD2DtNn1Qmkzvw8YaC
	mnkuXiRmAVQQPTt7mwx5an+JhU92gK81xlB65CUgWK1YDLDEKqT1sWtXjTjYoyHi5paC7F3p+wv
	3r34OKJjV+vln60EuxcbBYy17vufTTBEAjowc2/5OH34pqUo+xmnpC+rIJ9Ntlw2+o23Qq3Y=
X-Received: by 2002:ac8:44da:0:b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-560301b6f5bmr25450331cf.2.1797325902158;
        Tue, 15 Dec 2026 01:11:42 -0800 (PST)
X-Received: by 2002:ac8:44da:0:b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-560301b6f5bmr25450041cf.2.1797325901534;
        Tue, 15 Dec 2026 01:11:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8005cb5d7sm493871a12.0.2026.12.15.01.11.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:11:40 -0800 (PST)
Message-ID: <95e5ed9f-e28f-4621-8dd2-375342e67616@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:11:37 +0100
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
Subject: Re: [PATCH v8 6/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm)
 support
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org,
        dri-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
        Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
 <20261215042726.73674-7-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215042726.73674-7-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21044f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=eIDo9fWw65TlsUhpDnQA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: GmkdGn9CTL-vnEFMewEFMf2lQ8lC2NKa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX//S9SBuL+qbz
 BvBh2N7qrqBcbtGtcAY0njbC1q58wqtUiXd+r68DjjV6qTbU1Q1Pg6CZaMpBv7UfDncpihz8hDt
 k58RMbKdcOy7Cv6G6o6mCBYL22js9WnJQ8q22eEFncWZDdrfBPzBhlZGBn2iYOru8sjjfVKi8ZQ
 nFOke5Q8Bvwcrhx/EzdVE6L/o04phOVoWRqlgmAncikJ4Dut765L5e7GhCpDaqx6ItqCY8JttIS
 5psz8pk7MtZeHZzIEV0MmRVvpXHiJO1n7TehFAspdzGoTh2r0s5CIkOcD4sU+p1Aa/WBzzWWyq8
 fSW1XGuh/ZEJUfjl2oXe2zDXDq+izEZ4HOnXKlsPQ7YBIYYupFbmCWpoCdOgqqO8IpLYcGnJSqV
 dK7tYf4jROZU0/BgWtwBKpMlDC6SPfuvzkkhTYzfCGS775BBzr3mX8muFXSSUKrNJYTcttw6vYv
 IHl9LiNk9gjapMzBadQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX+7Jfe+rvNNfS
 BzM7jinVP50pVe3+J3eABXbln/03wkC6KbiRz/O/Nkpbyg08GEDZfW/f6MvH/jMK/i9bTMIwVzv
 sK9e0VGSrjF2M613ps1LDtF4r/O94hA=
X-Proofpoint-GUID: GmkdGn9CTL-vnEFMewEFMf2lQ8lC2NKa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

On 12/15/26 5:27 AM, Abdur Rofik wrote:
> Add device tree for the LG V60 ThinQ 5G (timelm), an SM8250-based
> smartphone released in 2020.

[...]


> +		framebuffer@9c000000 {
> +			compatible = "simple-framebuffer";
> +			reg = <0x0 0x9c000000 0x0 (1080 * 2460 * 4)>;

Use memory-region instead of 'reg' (you'll need to drop the unit
address too)

[...]


> +	gpio-keys {
> +		compatible = "gpio-keys";
> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&volume_down_state>, <&assist_state>;

property-n
property-names

in this order, please, file-wide

[...]


> +&cdsp {
> +	firmware-name = "qcom/sm8250/LG/timelm/cdsp.mbn";
> +	status = "okay";
> +};

Please keep a \n before 'status' uniformly across the whole file

[...]



> +&pon_resin {
> +	status = "okay";
> +	linux,code = <KEY_VOLUMEUP>;
> +};

And please keep 'status' as the last property

[...]


> +&tlmm {
> +	gpio-reserved-ranges = <40 4>, <52 4>;

Do we know what they are connected to? Usually that' FP
scanner and/or NFC eSE over SPI.


> +
> +	bt_en_state: bt-enable-state {
> +		pins = "gpio21";

Please sort the pin state nodes by pin index

https://docs.kernel.org/devicetree/bindings/dts-coding-style.html

[...]

> +&usb_1_dwc3 {
> +	dr_mode = "otg";

This is the default, you can drop it

> +	usb-role-switch;

This should be the in sm8250.dtsi

Konrad
