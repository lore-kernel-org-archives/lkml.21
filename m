Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900124;
	b=RriDdtJTpH9aB4+pvxfmho48Hr8cf/wlWcTY8ms6/h5+aXIJ82m1sR5ePqPKCNbPTnG0
	 9hQJm0T51NBjKFUoMPupcotp3sxX59hfnPDr3D/LZF2nTLaeBsTmQIyenqfHcSi51e9Xb
	 rtwGNF8cGQCptg3fT8HxZHIuP4B8n0sDtYB9rj0xFTMlSil4nf84rDIkOG0khR6szoYR0
	 vbnRXNQO8nBMuzOQCYGcdHuRmhsb0KFuXLC7nBUozux7lM5XhsNgjCWS2B/pgxk7CYWIB
	 NrQOKETnpeevYfo3ztKwADTagJf4M0uybCzD8nHdVOYKufZkS78MpvHAFHte9PiKJeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pmm0so2ejWWU2o3kQniSaSrmTzg5kaALUKaBKl+EpnM=;
	b=3k9YVyLPhPvf3JhFGnFvXZm84Z0a2X5x8h7i1IlGvnkvR/tzNkbd5/I5cvABjDKILkbk
	 Oge8F2Y8X4H5v9vDnVbmfNGLyajhSVmdvcMvQ1FofwT3SD2PhZ2jO/VTq6xG12/L6BRiK
	 dsYQuPF5ip19C72QN/omDkj3HO+oLUw0prqEZAiDVblX7PjtFlA0tes2AAqLBqAcpoDWv
	 u6ImIIEVB1A59qesft5Sm15oWThmMzHb2Js0I8cEeV1rn3AEcsPJwtVuVfg5/Z8idW2oe
	 fb2niZsqWdH7cQKVifkMIreeTE22AJl9UZvMMidYOhFVho2+35u+RhScoIc8J57cWnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QhG2JQWQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuwbnQth;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E87E606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E87E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QhG2JQWQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuwbnQth
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAK1192669097
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:55:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pmm0so2ejWWU2o3kQniSaSrm
	Tzg5kaALUKaBKl+EpnM=; b=QhG2JQWQRusUFFK5LoSLQhNF1zZ1eU5ryH7xm4t6
	oIFc5Kfmf+oontxa/A/yLMm9M64IiW5BHRIgHVdo6q7+xCYgiTarPemDwgKoLlq6
	4vuJQ5IqhJRxiHnyY35oJ8Qr92C6Mn+5IHtfXFdhqi4cmWZqK8LBJxvn7xj4xv/W
	QjoNP5mc5KGBGhbrXlHkjsQQcR7VZV0qxw0zcpaLJLxVZ9aflEc6iWmG5I+Unw87
	r6YMOUU7VD+CrXW34PWwoLVon5yQKctrhHJIquRHBrFo2G9AAF3k59LPXNuydehB
	U8lqEQooCLAEzt9LdqcT9X3Topz3W031/+9jNFr66UmDyA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s03p0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:55:23 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d32f54d21so9789731cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900122; x=1797504922; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pmm0so2ejWWU2o3kQniSaSrmTzg5kaALUKaBKl+EpnM=;
        b=AuwbnQthdlI1TQStnUkwOTFpaaGjn2f8LJi51lOedvYXFPBXSeJqafj5T30gWo9fYR
         fWPwkOXQhzOTebyYnG+hxSJ6CYu/Rry68SFkjghgzDpmo7U9152QY/sIeMANveic5SAJ
         WhcBIK7TJJX9u2BM4PMtYg/y+3fvv7wmVMiJoTaaJLK4XCz9hgARf2mgWDJSavjVbTZy
         sNcM9CRBwCMHHhf397Xu3Iw4swYNnTzz0pQhdIHgdWouv92a0j2ScAPgLuAUAC2+Dp5r
         th3ThU3gPLC1iL45ra5tKn7QT3AlqgpOzeBwVLPA9PII3+oJIugkAzSxBboABNCZtuAI
         VLLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900122; x=1797504922;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pmm0so2ejWWU2o3kQniSaSrmTzg5kaALUKaBKl+EpnM=;
        b=GWHCl9j3kZmM0Tt7GTa+m1qRGHTJduy3zhq9dl7dv9erVPV4yItVIB8rFLgQ0ET9Of
         icC75pfqH1SUlQ95lMO/QLzNkI4hVBTr+i+ByzsfbUBoGjp/5+jHX2Jz06GO+aLBVmR+
         Ah9x3yh1qkYpncwf32c+6qmLjzP0hQFTmeVEC4Lr8jnRLPRYlmgxq9QoyhP1ezI/u2Iu
         Zh4dyLtv6xkRgoWN41i6c83sqjkK8AaCyiF/MvfqmmMYna2VZ6C/hPubxjePVULtPIez
         J2q2CO8gqcPWxYxCcdIDYngfk1lLZgfYAwxnUmWoG8IPmFPzB9I25bNrL4nU4cIVxruL
         3EIQ==
X-Forwarded-Encrypted: i=1; AL+hErGBJohyO5LZBTQlHT3VhCTtrTLm8+GVFTrGqHi+qP2R/LCCV2pX3vhrMGu0xXXSlqDBlFUJB7kYfbNKvmE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tZzxRKhVi+FCa+IIRK+08eXzjvcIcISz0Kc//AR1m8y+TPxbK
	vZ14aHCsXgyFHMhbBXrCrDTCepxgKvmAeVVjanFJmwuxokyvWAsaPi11sj+tZtU0pEu1pqjki37
	KQDwQOSnS5Y7wucgNmbDe51sl7CFJe7NgPCqHEcf9Glu1J7zgMZTfniZ/WAM8Zh3BP+k=
X-Gm-Gg: AZFdTZe9olwt53zpZfyC8bQlN3epft6fgvMdJ0JbX7IZMzEYIGnFTUOqiJTrjb5nC1W
	skK395uAEBhJHm0uaJV3FnO8BwOhEE0vyqBkHj4yimsOHyZo8n+Ash3eWMlTxBi0gIBuwawI6DG
	IKPO6ho4y5u+rPIghxeahJLXiVbUb1aLPmCcM03bhr2281WG3hfLhzkWyQHrINBWuj/KTs88sQf
	orRtDA+PznqX4ulj2PhSYqi7AUdmbVvHqgyBMD2MqWWSfGNHwEXoGGDER1ZifPyBYdOkFZg/KPs
	Ka1ufPdE+H1I7ePsjle89stevmxYvR0SkNWu+ZynmE9JcpJqh5HGFt1pp+sAF+PD/7Gn4V6kFd/
	glRgXf+NjCMGCc7068+nW9l5ANnYXowAi6GNx76xsC7EbWHjZrsYC7UZc529DeUY=
X-Received: by 2002:a05:622a:301:b0:55b:f621:e7ce with SMTP id d75a77b69052e-55e7da3b915mr81779041cf.25.1796900122204;
        Thu, 10 Dec 2026 02:55:22 -0800 (PST)
X-Received: by 2002:a05:622a:301:b0:55b:f621:e7ce with SMTP id d75a77b69052e-55e7da3b915mr81778871cf.25.1796900121672;
        Thu, 10 Dec 2026 02:55:21 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19de62e7sm49977035e9.1.2026.12.10.02.55.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:55:20 -0800 (PST)
Date: Thu, 10 Dec 2026 12:55:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Tobias Heider <tobias.heider@canonical.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] arm64: dts: qcom: Add Kalambo LCD variant of the HP
 EliteBook X G2q 14 AI
Message-ID: <7kldoyeygflkwu2vefzam4kufiae2gle7ecrz6edpuk3hw5vgb@z7s2mm2gttrd>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-5-6b44d2dde1a8@canonical.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-hp-elitebook-split-v1-5-6b44d2dde1a8@canonical.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX6G1UrxypJifg
 WYOpcyN2g0lrt+0LT9gfIFQJAOHCyX7IXx0ktdI2NxcV2qh3uWCqcuX4l2R1NZK6DWSkbkPLrxO
 3lB6FFooAgoJvvGsAipao9XfQ01W+9KCREmtzMc0SS7nSeZVLDkYDM2TrKtnKJ9Kfvqfm8cH4Nf
 2BXPgtxj5/Ift3v4OBvek19C+KpgjVQPlVhKEaqH/o24VAdsJv1CfFF02wx6c7dca4MEQjtbjla
 nTyTXWjMXoJhFSoMmWyg2fvTRBSV1DycI18jS0V/KaA/AsnTkrB543EBS8tp2aTAJMy9m/lZCT0
 nnipI/55JjIOxEY6HCwak+CDZ+gqz+ZBzcy4D5NilYY4pvVEOhXbW4edw+dVWcDXb/jd9d1i/3S
 ki5KaOYD9/h427cMdA0ALUYcWkyLVbaRqRwEq8T/jOaAv92+4ik/Tjgru+RcxxMAUUPYwwGd8vZ
 GSq23qe4zELDZD6C3ag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXzu77VAYqe0qe
 RZk9MBGbhAvcpbDM+7UXgF+ccAg2pmNVYsOcfCi5sIhAviLc/7CjLNSlJXfo+5QDosB4y65Q82Y
 10sPLl6wT/HrsBqMG4YK5zvOvMt+KzI=
X-Proofpoint-ORIG-GUID: h6i-QCeIjkgXbcXpTHShfQmMkbQKAlSs
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1a851b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=R-frHqJ3Gu4wm2PUEFQA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-GUID: h6i-QCeIjkgXbcXpTHShfQmMkbQKAlSs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 26-11-30 19:19:14, Tobias Heider wrote:
> The HP EliteBook X G2q 14 AI is also available with a Kalambo
> (X2P42100) SoC and an LCD panel. Add a new device tree variant
> reusing the shared x2-hp-elitebook-x-g2q.dtsi.
> This model ships with a 1920x1200 eDP LCD (AUO 0x9db9).
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
