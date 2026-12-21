Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856288;
	b=BBvDw7L8dF0Fj7zyxq0l+Q/iwwpUFPsCnB0I8rwIm0HuC8SFEdZLkCRQbek1m49T6phR
	 voIaFzlfG0rcYjyVu7tgqejWSHfjXMXYt/6NS9ifi849yTHTsjPO/z9xhiIGl6OqnG74m
	 vAfTkmtzOYt2PpOGF/zqD6fOGshdHval6V9qA0Pb0gNpfcQd7Zdt2/+Nv2yF4liNIjs3h
	 GNmC20+guEYbrIJ2yaYY8OrDDw4xCHV3arDLwqrVjmEhD78TGCE/+DetAxxQFFLmKdZfW
	 6QPbNt5zjHZlQ0NUwdjr0I6Gr1xgNWxFTRgtw9ium6F9ZdEe24KnPEK9Ls+k2y76eog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
	b=moD/RqIrqOeRKPGdGCBVAtnbp087hpNN/DDXBKohgf0ROyCg14GmoPKSZW0ZVJ1fpzXP
	 M2V4/OWuy5RoYyRsoZzh4ggwDiSrkldiycimcehTEj5iuaNgTVQsaCNi05oh/qSdtMArg
	 1vHXmUCsHkdS0YeODhUfqmf+FbUzV/dn1uIT64/CgBvmadRODluZLSvziPoJ/ULkoiXlS
	 CQ+/BNVUoQQfCs3PNUDUhqcoLdfHw8seDtUH8QgOeuXKEWpGFj08sIp56IKrl+CspknQC
	 w4aAf2XLdpnI2LWWj2HwDAYBAifGQXDnJpnskGeUIUTlgBL+uRGVAvJKfQtIGo3pa/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLL4cfEH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmOEHKq0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23300606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23300606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLL4cfEH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmOEHKq0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVAOO3464478
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:31:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=; b=YLL4cfEHjzsk5xRN
	xPDMB3kT/KJB94BUrdFYR9Ydtqq+Fgf4IldSBtB4YbIbvJgeIOq6twotI38zy/yc
	tpgGXwfwz7qFYepU2XvwjPV9oDP8eJ09KUiTLPccmAA0ENNtNRRO2mZBhDbYOzIq
	msx7dRzJpC/07NOJZGcquw/49NnRszIAkGw5d8ENgS+9SpGC/UU01ZEFBcpr/mwg
	Ry6hG7vLPllpMAPJWVtpKBeS9kAZbHRKEEmXuoSHfOZEnz35/ciLXgzDrPFsMaMa
	lDtq7LgXpcKTzpK9GZQ4FbrxTvxrOeP+HV8K6xA80ZUTXmrotG22d/1JCBfiKAlQ
	Rq9bhA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyg8c0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:31:27 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1a52f8cd1so169197e0c.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856286; x=1798461086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
        b=NmOEHKq0ofOW6XWk28Bm8uSHfsJmEJpJqrzfMwoluZD59uTKepx4me29IGRPuBosMO
         BnxK5bp7KxBGCqGALjACOD/FzAdstEumVKr+qBKyebsoq8/c80xOF/LPOqxzVGh2weok
         jJb0gAFgw7aC3vuPPA3gnKSqPBQjqbXEXXNY9FFyjUFJjlHoydtHtw76qt5UftXSW4Z+
         yKU6WnOG1FJsb5F2TVr4A6rSSgwEWXAciCR+RCVOWEjHTHtZAAPV1aoRD/Ga5ku3NmDw
         ugNmZ131hlQnhVezmo+TxR5bw2CrosjPwVmyLID0DzGxPpfRefwFXctsW02gGynVdlR7
         A09Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856286; x=1798461086;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
        b=szOvUoNVpD78UV5m5Da/JRmCqfaQGkR20yK/jlDiPsoB/dfnHzV7ofOGlzziGknShh
         7jvKyD6SCwsRwaAo1ArrmOBM+6vV5hAEnhyH+LY3UwvgGJtZvj2uEkj9iTX1LODQncf4
         zbR7iqq/rU6nYCinfkUmDfJlTF60k8BeD/FmZyxbp1S8Y3OPboN9WgRuYcnhgumIKG0n
         hAKZr7k6NfgIsHQb2J4kr8d8SIuFUju5v3v6n/M9935SQ6QcPcYRKdup15ZvMvXcNZGK
         XcJ24omWOyzHlbHKZTFNw347uofvTwSQz/2YG67bgbc2IxJHAmj/tEsHH4Q67jd05R9v
         tM0Q==
X-Forwarded-Encrypted: i=1; AL+hErFYB3zVLku17ZCjDm9WL2tKhwrjCuv4hpyJ0q7mfoTl2Q9CmCcb6e2d4sdgksvESXpKVvMQG5zhA7VqtP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmNfdOE8XkA7wyEpuza3yTLAJ28rswnEtdbToxmhsfOjQBKdSC
	qu/7PswKWSKORjLGU+sMtNY6bp4J8RnAizcXqPYhCpOlSrQP4SHBUNXJ+fVwJ+w2NOyqKs0uDL3
	imXbGU7iKVPYK0sizPh/iB94Yqi/+dn8FRzKiLDqEobjCP7PY4GQQ4eOHaTDLAuLYnxk=
X-Gm-Gg: AZFdTZevcx1X8uTHJBb6ZuOmSEWenFUF8VYANTAn6Ub91rnPVWQaDVzTIcLv1YzIwow
	Fa+cUnR3PA2qjbInIEd1twaIuM4ZfU2Msx6D2d4kFLCtyRFTVwsMSiVOV0p1caC/N1sRVgUrqlr
	tb9lEix8mKdxVaFPvzjx/mFGnsvoMxfh2HQk0Ftb9M2hiu7eFA20/65qYSTDVkx87FKV91JhlPw
	YCZk3PKyun6qzMNHcoJ3UNWHYyCU8h5p4uyF3TxQHyhJT3DO5IIRvir8s63CWyp79wCoKCMVhYC
	8os6sFqLcJGlXkqL7EzOstb/Z70KljoEoUw/cmGdoPXZLXVElZvCEWbXzImJuN5Ydh9ELenr8vF
	Ejp9LmH0IuDHqJ4esL5wO3iKci0Go0ziWCdx3au6tDtHEbVsP/RhW3CEcQz6EB/dCLajmpOx1CY
	eeOwuj/g==
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1483597e0c.2.1797856286452;
        Mon, 21 Dec 2026 04:31:26 -0800 (PST)
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1483538e0c.2.1797856285942;
        Mon, 21 Dec 2026 04:31:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm164757366b.80.2026.12.21.04.31.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:31:25 -0800 (PST)
Message-ID: <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:31:21 +0100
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
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: Luca Weiss <luca.weiss@fairphone.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX6J2XLevXEWyw
 RnhSVXawyajO30jvCSBZpZB340Ga5eERbC+ElKdm7RRm4krnUsihtNOnfLlYFRze89BdxoJZfls
 SuVkKPwR/Vb+QdAYhQlxfPrvKNvLpt8=
X-Proofpoint-GUID: nrkUQraikrXupyufPRy9bvtp9V4TTghP
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b291c1f cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=6H0WHjuAAAAA:8 a=5r7Jmcao08ynBwTH8FQA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX+owACg+oEa/L
 G50CDJOBJjOqtCIqwAQZ+g48SQ0U1ckBQqL+ObSi7NzAkXK5995f929oJXgCI3nsbTo5OukrHtw
 PgvzvmKoTCLZApzethylfUS/pvoAuMFUR3C3De0JK4jefezFxpwU5cmAsKgvF+SfMdli0GdNQbp
 Nq6ZKsQJz0yaXPXsNpevZllXxK45wYstACRPZ9L0yeRUaVaffE6sjsN95DMcMzHI9tJIN3tqTVd
 rPtWhRcaeWxkq/YV5nKF6EoRYzaSZjByoOUWOnnLL4McH2IvDziq6fyzDWUJak0RJcKb4o/YfvM
 lTa2Klps8VjTeNBYwAnhPiWmedEt4wgJuC8GENZCw5lTQuRGVr92a3VNqftYRe18JPEhoF5TxPT
 rPbkwWNMuZx4oQo1rSuGPv2He6MZl212yWma8WBPmE3bhJ7FU4WfCHYJqXkqYk3wrgRuFX++7S7
 iSIG3toWxN3JymCe9qA==
X-Proofpoint-ORIG-GUID: nrkUQraikrXupyufPRy9bvtp9V4TTghP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/21/26 1:29 PM, Konrad Dybcio wrote:
> On 12/18/26 5:39 PM, Luca Weiss wrote:
>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>> function 2).
>>
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> index 565752af2204..b846af3f5ec3 100644
>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>  			status = "disabled";
>>  		};
>>  
>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>> +			compatible = "qcom,spmi-clkdiv";
>> +			reg = <0x5e00>;
>> +			#clock-cells = <1>;
>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>> +			clock-names = "xo";
> 
> I think we can skip the -names here in bindings
> 
>> +			qcom,num-clkdivs = <1>;
> 
> This should be a hardware fact (# of instances of this block)

Or put another way, we could do it like SDAM and have a number of
node like this, perhaps

Konrad
