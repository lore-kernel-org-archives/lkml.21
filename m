Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244148;
	b=izp1HlK/W+078ji78svb97Vz1gSRQW6l6k8gbofQwJOupmGr9qhEUsEpngnNBS8sPp34
	 zbYQjseaqTQQ1ZKkL5E4VkQ1dSwtpIIEp5xUS6pkjyemBKs733YZxJLLjFs78aEhVAzXG
	 Uc0oc7My/dmRNRIoMW0AM7AAao/b22P9HqGjkrSQox0gZLqKwFza8xdLz1PjJpkdS6zXo
	 jkgG3IKIkSDiqx/RTOhHCTPfeqacUYnisrZoT8HNhKX2wvlNZ5XxMonCbbD6CPDsOkJOz
	 QLYcO1TFLsa+HdbFmYmMy0QQSzBReoZTMY9GtsLDjZVdq5g3nYkvMwXhbWcKOxZRfsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244148;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jML9VGfFOLbHUikkDVPsivO0Rh7uNeaRBuwN9kkSpqk=;
	b=enG6iDlyKaCr7WvwAU6FiVBESW1Z8LEi3IapWsBcjFz5ge4hrud7hoB3CWx4ye+qz/N7
	 DKp5iRbx5zx6f1Y98WUAT42y171NMmfcmKerGhh9C37IJZwXRT3MG4VKzQDPE8/uenZ3x
	 rJjyMyi3uq1fHMUxUrys7QQGTJtbJIFJYlqoBuA1GPt9KyGy1JDmFUeeKAREFvOT/V3uO
	 VDCUrEqzh5BNaJ5zPWyKwRrYW1XYwD4hm0u7qKYXJfqBdW/nLiv2PqdWsb8i3Qtk41FSn
	 ytDgTrlltu4dlcAFvgX2faaLCZMqrV91Vew2N0Rq7h2P6egsrOB5i8MjH6feCAtWR3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g3pNoBol;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VYHlcEUT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16BC606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E16BC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g3pNoBol;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VYHlcEUT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VIUb681887
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:29:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jML9VGfFOLbHUikkDVPsivO0Rh7uNeaRBuwN9kkSpqk=; b=g3pNoBol9lKQhmZJ
	MMr7NLYiUZQUBJTP0n9wTu2YJGm18p/Bh3ABf5cvl/bFnnhrjdjZMfDn+IYK8DHS
	c/LfSTK+LLZTlTHxlm+zQMjbsJ/CjJ0fW7kSyeHWNTpatk6YLhVsRDR2uI0wCH3x
	LBL++YXnZ3uS3ht+oPPpCmJfW3GyWmUlfUIWsdpzCZTY4um/DEeluxw4XdOkjVLm
	HZxUCsTEJ6Pd1X7jFOC9zYvlzO/9hhEUxU+BbUZOhc1a3V+fxLHsrbmHrwiTceRd
	A60Eg+s/JoylZDdRFP3w/qjT282+Qisp/7SyMp8LIb8Jatn2lDd1q1Bz+g6C3BLk
	X6SxIg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkwh22-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:29:05 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-945e8a244bfso12746085a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797244145; x=1797848945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jML9VGfFOLbHUikkDVPsivO0Rh7uNeaRBuwN9kkSpqk=;
        b=VYHlcEUT5ruYAKP6jfN8MUevSeegDR8OKZMzSZ8uiyrnJYTBzbcR8S5+gjwIcN/bQc
         /OqvA+J40VQ1ezoOsri0rADPiENy+1dXz1v8RYqnXp8Qo6RYMNHw6/8wemsp3xVLETed
         R/Wt7Q5n08+Q0czpLeooKMj366S0/2uCkUZWp4StsrnrIX3WykaWvZrgMEWv9Ea4CwYM
         mfevQSBOmF0yzMFQtrbtW3JgxYFJR08hfXNIe4QwUICmKVOrs+dT3jOyPpXpmGIeB1CM
         d28210X69nQ3UlW5CEyRLBymfehcds4ERy8h6MRip5Q6w+c9Kol1VL8lHZgehe+EJdCN
         koHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244145; x=1797848945;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jML9VGfFOLbHUikkDVPsivO0Rh7uNeaRBuwN9kkSpqk=;
        b=MXtujJNWtbEwfgYrYTBW/a7cSLTFa1ZO6q1SH7uFnst+9pCdhOPZVWyq4+rZDB3pqR
         0/a1Q9Xh6SZgTm95AdHGxKimuzejbMt3And0MKCf1yt8plpnpg3FQQTSISgsrWTDDaAU
         +A8jIgCGdLzI7jd5aXqHKgmvCd9fk1ZQudwZYGxIDFie3Wc4riNqvw5Urp/QIJ26TgHq
         ywGGK+k9Tv4QIc5Yeype6iQXjWcKDq6QRg539XwnF1mYZWIECPfUNJqomnqKQyt53HTQ
         Lhg7dzT2O7cgOqNjhsU4XsbOmw3l9MVHGf/XDOreQnjz5aeept6au19CxbUgJ2EW5EfD
         YlHQ==
X-Forwarded-Encrypted: i=1; AL+hErElQtWPAWQt1h6I23JzzMuK1hilfUKKjKrP7uI8DqxyHcY2cXqfruLZScFNoXswEWmPqjgaY/lkMsKE/00=@vger.kernel.org
X-Gm-Message-State: APuU4Z+G0Ag7G1ok7/c+Wmc9wQJp11HVhbChzMxSa1Hzva+fnen/2fH2
	KKIr/sqjSq9HoE6iTu42vlaNKk1aPkSGHobeozU4iM5GPBYm/zuNdfjMxvetM14NQkVwo270pad
	WjAVl94gzxdMwTAxia+tUHJ/34sUU98P9RXLG+hjY0lbUjzWO0ReOCkp0vRKgd+dmGlM=
X-Gm-Gg: AZFdTZds15i8F1f4QTDRiUlmS8e092bMmXiYiSrmvyXPonnIk1UtPqAQgAzIHPJ2gHj
	SwZ12CCsk6xoz7Jw1WLjxoosvmNP+7fj6Fj9C+ZtbzfUG6lkBnyrBye5aaGfkjjyFiL+VDXZyE3
	A/TY5vDjAsxj/XO1u8oY/Dpst2W48SbQoqOlqyN1ODEmrYrbXwOSLXJVmuy4XDMIZ6XufjWfcYl
	5jZdEK9nhcZUh3OyQivDKM6Wg/nO17CPyIiUtFhLSMC3AwH5dHkoJh+/6rUA323H+/RLTyNInPo
	WB8dOn3XsIhr+moLET+Bd3rH4e94PGW9rEdeSStZ+kOsqGfbqPUbqWa2DfuscMWQvAUG6ia2MCP
	pu9YND6+MaFvp6G8JmvdwUQX+btdfh3cXrt99rRIW+BNDbhHgwaBjmo4Z5aUI3bfCHf8/TxY=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr197006891cf.0.1797244145110;
        Mon, 14 Dec 2026 02:29:05 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr197006491cf.0.1797244144687;
        Mon, 14 Dec 2026 02:29:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681515sm162384266b.10.2026.12.14.02.29.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:29:04 -0800 (PST)
Message-ID: <a533fe7f-0c16-4493-ab6b-344f7b4a50be@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:29:02 +0100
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
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: Add Razer Edge Wi-Fi
To: me@fromdisposition.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-razer-edge-v2-0-f45990f9d4f9@fromdisposition.org>
 <20261207-razer-edge-v2-4-f45990f9d4f9@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-razer-edge-v2-4-f45990f9d4f9@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfXzhwn9EelzfpH
 HyyqMWstDx35TQ2us4m79Gc2vmFTP7W3hiaVYaZIqJBDEeE47Gev/rcqOnE236/C0hiZNcTwD4A
 KR1stnv7DQhJELTDrbwyKhTbby6/+Eo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX4huA6EERM1uB
 69K1ZUMzBwLJ27f6Cs9BQlJ4wnoMrnqxrXwy+rTGVSrNUWhWhymZgkM2MHCiS03RtVR8oje48vQ
 toTuDpMvIdReeFGEcjX5McC8qo0Fb2iT08R3A4MFRBiMDvCApgCX6TBCw5tdqZX2rQ1zVDxIXvO
 I1n91/GdIEeZRyjBfAzVmVBFbM0NCXTycSQ+ufSf+9iKP8m1t1+dUEMTuE8iwsUxnJmErhiWAwc
 nHBEehUih5Yyj+bYw5xZzbUEFZLpjjsbLDHKl3Ue/oltjV1uIhSWttcOI3Njn0PCookw6UNPWHG
 SFesMzWSNkKurlwnc+WACWKDVIdjttHOlp97OQq01WPCWHtg64Au/2HaHglk7zXsr6az7dx5n8P
 KXEETfat2LlIoMC1hfw366XkDVE1pECSo/CvRGrhwrjkvdAMXogpH04Z3y+oqsdqfkklXwfyb4/
 YiXWk7ncuX3Zv0wpwGw==
X-Proofpoint-GUID: Rq7Pjp75hHUyT43QBqai-ZlpJoLbDk-0
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1fc4f1 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=Tt5JBQAfAAAA:8 a=EUspDBNiAAAA:8 a=jTPh-tEl6ofEGjcJrwIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-ORIG-GUID: Rq7Pjp75hHUyT43QBqai-ZlpJoLbDk-0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041

On 12/8/26 12:34 AM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> The Wi-Fi model of the Razer Edge (RZ45-0461) is built on the PCB of the
> 5G model. It has no 5G module, no M.2 socket for it and no cellular
> antennas; everything else is the same, so its devicetree is the common
> part alone.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
