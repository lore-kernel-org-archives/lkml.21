Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244143;
	b=sfW+yn6z/BtuSi8Zm/a5zK24i3QYIghoJOOI+nicJC6toJJxKFc8eArrB7XYq2Wshlb3
	 K+F02FQLvi0x1NtI+IVHdrpCsXroGpIFKeS6OhEO/Yu3iYaWs201UPe5jaRcX69cc3cen
	 0+ARZF0m75+cHSBNqW9e9iMnl2pkOThbDGMrE3aIYI5E1gktcZzE0XmM8m7gbTRgaH7MT
	 OPbYDDdm+vifmbUArJIJHF1Bm9GcpZLxG1g6b76cNnu0nf1ATHHTnDObKNtmKNU1y8Osj
	 9T433g3/uDSMpQRILyIVpitlJ4C8nFK/5oAUUPiVQSI0Pjl2xZSEX2z7y/h8RPrhcpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244143;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+ImtnYU+BTHvfp8wsepsQ9J/tH/I4s90rmjJFn60NnM=;
	b=LLhtPceCtgwiW1k2KIcqfTF30n9yt7jQfyluPcH/dauBRLibCyCyJV8QWzgvM5VseCO8
	 BvRLA8TPzxxpgCK5sKYgDzwH4lcfXyGjeKt1jVWXu+mPve/0pj1X5KxMGCPZS2iXzsVsw
	 bs7VT8JVVhXRrXOsbK+5sOKEOvShnEnhNiuaRd6tVLz31KN3JY7DZGGwCO1h5aGIdzZQB
	 00MAfp8nL2kGUeUUJA2WcqmBi6HbXY/JQjYfiVOCnTgsKqPy5jT9cA+8VMajJoh1h9rK1
	 Ud/nVaNlfGpU2Vr1lQf0yDgMIQBMaudRvwJo//3YmhZfgBQLq+THLa/JbD9VtGYh0EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CyzjuD7q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S9XpYGAE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2384606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2384606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CyzjuD7q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S9XpYGAE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VIOW2269096
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:29:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+ImtnYU+BTHvfp8wsepsQ9J/tH/I4s90rmjJFn60NnM=; b=CyzjuD7q797DkPyy
	UE+75p+E8ypqwwsNR1jI0F6XClIiWa/9l0bEK0x7JFGPYz/U03u8g+7hRYZm96Tr
	jyx+SYZBEFM4umIq8WqzkRfChEdKDX4nHPrKd73jB3H8K2bazPlpEmmWp8j4UIAg
	KdbmLN8SNtBiH5j4cmAMKn+lsLLPpjhFSXBw6eGWSlQb56r8L/yZ++ZEyFArdSOJ
	Ze4nvBlzwGrrdrhlulKHvV96oKE5WoaGqrZZ3KWP8Y/+wLVEhJmMYgcO8blLx0aW
	APldmpauhw7wHIjAWlAADox/J70tf3H6OSGIg0ga0TiRj06QRRVo6VghzomXI9I0
	F0zMlA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gs3du-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:29:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so10689091cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797244140; x=1797848940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ImtnYU+BTHvfp8wsepsQ9J/tH/I4s90rmjJFn60NnM=;
        b=S9XpYGAEw21/T5e7dHfFU6BT4ZrCu3u6YfffkFBT1xREF//zBB+jcut8KZsRFAKYEU
         eQlYeb/4Uj6AHxOr+FQwfmSrPBavMx2spj68l5iheXQbMZEyZYzfUZXv0Dok3gLrRiZT
         3TYFDUTygbOgoaWLM3kPpb54UFQPH6zjd2gJu69dz3/z1RT43nURc958Y8nb7wDz7Nt/
         DHaychatC6rt9YaPlRSDlw+OrkLGcNcKWZH2CR2dG8Mj3CUzk13qk8qPFEZO1DMJIZyw
         whXEcJGMgEZtwU+zsgzRh2DVgZs2+QgN29YBori6m3PDAV/lG2PtOQI8aVh+O9qhA8rU
         w3bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244140; x=1797848940;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ImtnYU+BTHvfp8wsepsQ9J/tH/I4s90rmjJFn60NnM=;
        b=blKe2U7XQ9FG/JJwF/8r7aA29d8Y1RISnE+amsb1VbY4apcmSUZFsUcrhk1R3h+amZ
         EMYVaMtxyIB7FcPi3bpa/4v0ORSGc/4htbx8jBT934j2nDbGivW01E0Wlj/hHDTlDfVP
         aWn9JX5fO1LGTHQIzkeXziQW0p3nuAkj0MCuyxuBcADDZBGl3HX34wOfDLMXeAJMW0dU
         8NGmgDQi69+7vvqNeQVp07KxJyvQbhgGZTU+GFcE9GBKkOGaQ1fnGi0sOSNfevOx41ho
         8xFD62YPeU9yBjHedKKgWijqMHON59NNGqmHlE/3FUm3uW6QCdbjmEMf1lGDfG3VcTVt
         28fw==
X-Forwarded-Encrypted: i=1; AL+hErELGp913yymR/lXUxXdMaC4jj5VoI3veIJlZfqMWSgVEwv7F53bukqjJkvPD1YeBSKRuLqTk/UMeMEKDFk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/I0cPFN1ColR5MRcYCOl4fN5l/X5kkyMn6s9u1rc4uxGMxdIY
	M0rvbXzvokdlWrPKb/Nk4DJjv0bX/GtNju3PJyTChrD/w+I+rkArrCC7xvak4YOJIJO/irS1CgY
	CyyxhihEzvDRoirYHqQdIqsM8lBKhXS8qRXwnkpjgYPhHvPpbXRwxxsSI55JJJTgcrzY=
X-Gm-Gg: AZFdTZcfXjAlPUHLI8VuzitwQOXdQ2XFStDNgfWLOC0yK56IcDYsGq6Nu81wHlQcN+b
	Fgwz6TxNlda0nYLZho5aAe+dBR1y4t1LbasCfXDJOyCnNyeofpHjw4J9A0aNZS1Q7TtekkkCdV8
	xGnqBwH7NhX60zR6cPkltYk47XPWVPtQ2ps5mVN/SevhVP1H4WHy5fjEEYigX0mdlEhwYztIBBu
	YKZ/iBkyTGZbabRnB2hoCUp3/N/BvKk9TwGF9yw0VaUxJU1jY0VfsrkFxlAGPpXcKYu1i0uXtMe
	eKuqPHWeRbjVFI6L7VQFzTawur3VIIwrd1JQz/FXNl3qFVUe8zpi6kwVcVFvvc/kIbGDLDP8ogK
	a+avObOse45raIonewYoBc0G0kyazocy9/MXur1DXlJVo3Qfi2wOZk2HvVV+MfQu3RUBFdzA=
X-Received: by 2002:a05:622a:4406:b0:55d:3123:cc62 with SMTP id d75a77b69052e-55ea6a765bemr133689341cf.1.1797244140109;
        Mon, 14 Dec 2026 02:29:00 -0800 (PST)
X-Received: by 2002:a05:622a:4406:b0:55d:3123:cc62 with SMTP id d75a77b69052e-55ea6a765bemr133689101cf.1.1797244139626;
        Mon, 14 Dec 2026 02:28:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681515sm162384266b.10.2026.12.14.02.28.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:28:58 -0800 (PST)
Message-ID: <5598a9d1-557a-47cc-a984-2dab188e29d1@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:28:56 +0100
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
Subject: Re: [PATCH v2 3/4] arm64: dts: qcom: Add Razer Edge 5G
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
 <20261207-razer-edge-v2-3-f45990f9d4f9@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-razer-edge-v2-3-f45990f9d4f9@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfXzA8dZ00+u2QJ
 IGY9Guc5VYrJVOnnigRDRI/yYgnzA0oYdX7qlmptK7zPiCuXh5R9NPPt0e+BTcs9HKWm/OXQoRV
 P5lzaG3qXVzTJOceVIWx9O/q8E6GZsNLMbiYAlf2/sks+I4mPSys2h5jLn9R6t8W6u/dAwoNfhm
 HtOyAKqMJ2d0sQCgRI8Ddrf4mKKUfdF+4jJAgDP9FXWxBerDOADeI+AIUQMG5Wqu1RN4P3tST5Y
 gMJfWx4HlNuOcd7IsynOgt3g80uCou5DIt2oXJHqkaPyqOxOAYeJwfC8FOQOMjXk+RLzzKpaa8Y
 N/CEUPFc58zEKloYAi5cpU/+n60cuY9kHLSOieMnKT4rN+QE/iQOTfTRiK9qVV0BSP1AD2Gk6e4
 87ZUUSsFxwTT3NKUft3vc1qVVCfvf2UBffEk9lP7GqYEWPr2EbC+yny8I92yBNjxSw2iI/LAh97
 ZYrnk65JQ6LpA4woR0Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX5/ZBUJCPRdLa
 xE1KlN25IOqolDCyJDy3fQqrVOWghpAqziGjKaT5z5VI6FikChANmYMJijf8PgQBlsRnIL5xJOh
 HlxZ4DVLnxB+6Ws83mxvVe90jwK1G1E=
X-Proofpoint-ORIG-GUID: 94AuVDIBhA7z-e6MjW9IoDSdRlG0NUlv
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fc4ed cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=Tt5JBQAfAAAA:8 a=EUspDBNiAAAA:8 a=nJGDQiZmoGDYGG0cc0EA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-GUID: 94AuVDIBhA7z-e6MjW9IoDSdRlG0NUlv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140041

On 12/8/26 12:34 AM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>

[...]


> +/ {
> +	chassis-type = "handset";

"handheld"?

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
