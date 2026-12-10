Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901801;
	b=kXkbzEFI+LS+39UIelJyihbuBuCEtTuc9pNcL124Cg/bCsz/W/m7z7y2IrPdcbBSwPmr
	 pDLtuMaL44UvyBQjNQ5Ng33wkR/Po3ChRUKq30EztpEFb6XxzLNYahDfl8MZOILOo0FOI
	 XiCDZ1k6h31Fnb+Ol3dPgxvkLZSHXZavexowrp/cBqtbzwQ0BAL0+YvQaurciIj1uVnA/
	 k8DNPdwpsUueQh3EKqvEVWCNMoV7Hid0pI9j0Tvl2/TmKs89OkV9asPUnLoi7P0LJ8ETN
	 eJRNl476t5vd6c8ibJYQXur8k7Ln+i+Q9wQlIeeSeN80F34CSex5S9hOD6MPv5x/P+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CNTpaLX6qN2P6Uen0HJQ9NGfJPkcszTcye2OpBpxDw0=;
	b=fat+Zc/B5CvJpv4Xc67kMg9V1xHFGRIIqqKcjwXqEinLHZ2mldUf1DoQI7fgrYow7TlZ
	 VM7tfV7l8lrpuOt+k39OtItzSJqJTXTFfGPVC188Z9qZ9bOOgzuVKdrn88+9lVbwhHFCZ
	 gUSNxURKcSJTLtRpIsLXU7rWh7gsMqFdJZAYHsMyZEaLdZDBJ08lag+ClXW4dWNuVEGpb
	 rgDfWw35E2mo9cyOYyIkR4rFl6NE4WrwcoKwNEK0a6tS8e/nvHPKPl3E4mmFHZ/iMKVSL
	 fj4I0HZhBfUxiSpaP7HI8iCnDb/Z2q0sowC8lnZA/VdO6bUmvcJxnTzPjBRacKsn6jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k711260g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQTtB75R;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A373606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A373606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k711260g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQTtB75R
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8iSTa008384
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:23:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CNTpaLX6qN2P6Uen0HJQ9NGfJPkcszTcye2OpBpxDw0=; b=k711260gmdh5GXZB
	WnTTLxexvuTznf+KlHN2f+KPUBclU0eI8kSDoDu7HEFGn3Xdu9egcU3tDULRz4oS
	zsEI8sRgSY73VJDiN8nQxqaZ/RD9JoVk4bfD99qYUzAM8mhMZpYLHwz0tcxr2QZQ
	NWll1k1FYAhQMfGtbYOFA9U1nLJW2D0Gi29689k2bGIIRG9D4YQuNY8qmJRy/B0h
	O4VDNP0VQQCYT+BeJYmkruMIZ0WdvX3vjY4iQP0503Ar5O8jkTLIqe8J8K8ZPXkL
	ecsSsEuRBtUIhDIL2CQAPHeXvH4AMPGWBz8g3thkT20MqC7undelkGEUgtpZQhBm
	ADXIkQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg03ae3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:23:19 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2d54356fso5062721cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901799; x=1797506599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CNTpaLX6qN2P6Uen0HJQ9NGfJPkcszTcye2OpBpxDw0=;
        b=AQTtB75RHbyQeW5pmotRDHd8hg6gASXdfA94jU3ANGvsb7TBhr5Yu8nSfP16bkwmwr
         fGoroJGzxglxhOm6E3+XuakeOHu1z1ermRPzEbdOiQLXiGVa3fdRfxWVct02Xy4b8Bzo
         gbxdaCfEi+LCggCe+wwbDkRMSckobBU2XfMtb48cM8ydb82cFdJ4IROQuTwsdX0nZuUG
         K8Ec9hrqJxc7x0r0TLJzI7vVGV6UWqlh9D/iqOgtxd5S9xP12PXehGBD1G0g9dFzxi2t
         TtX56Tl+socRzGwoMrhxb4afuYZg1DXMzRUtt8DqRevefPEh6620YWgY2PnqEkkpVZwq
         a7yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901799; x=1797506599;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CNTpaLX6qN2P6Uen0HJQ9NGfJPkcszTcye2OpBpxDw0=;
        b=h79VhCDdm16DiwFGj+sWOwkRdmXx30LqlpGGgB4bNrdd9r8GjQIsFivKnKgf3paKZS
         efcii0Td+AuSKXiiy3xcuc+qZyP4G5WY6mvAa5TISPmEqveJX146PLfjyatVU+2vWLff
         uO4ZhDSmoDxe5cdhRC0Rg2MhLupyKIfG1P6zM0iyHdWHopqvZ0mvO0yKdHlsLXq0fdJX
         ICiBPFWBBNqELG1s4OjbatPTdlF6nyZCgpNsDxzdj8NEDMiZylYQUwLSkMVMkUfmrLwL
         VJ3+26U51EgWkV0o1jbkGzThpdWw8On65bGQbbNgsFpFTB77qiUnjw3chQwWeHxogFoS
         AUzg==
X-Forwarded-Encrypted: i=1; AL+hErHz8EwgmXa7CvYXGICB+IrniR63luNWLWRejZjCqqdCjZGBWzuBrLj3gOc10P9bNo/oVgebMZTfgguajV4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OJEKJe4CQICdMPP1z7CYfCmiTXUolmIZixkcY0xOPK0OntRjl
	XkC7tz/4dkcWEL7eOfkvMnvXCKBax1Da6q4Q8OALSpROCxRZLEXrpFnx8stb/JVc7dMuo2M0Jw4
	4k6VO0g0FKpvtkt70Mz2+6EJDzkxNvuqvhA5Sh3D8JVpkAjZslZOSdI8qWpqV1dpeYdQ=
X-Gm-Gg: AZFdTZe/oa9V7fXQYNOo5i9oyx0zGTDH8ND+hRqUGa0H0xdBNYgZumdPmYn2zQAI1y8
	IA1/BKX9m8jHcn814Zj3y59gBjXh6wzLLrJjIooROB1VFs+IXTh8mhD2vhP/tpMpDoXJa3xYhaC
	pEO4nWlqWhXxEdOHdNaLTX8zfQUVKdWXPk6GmSwWOCEFo1l5+d50fYHQjOcN/7IJwxZdZOdRrOO
	3XCv5jev+NshN7y5a3Ytq64gh9op1+nxYLA5M5yTYUYprEsZbneYH0qt5yQxuc2cZxxkN2gpZYU
	YiVS38TwMK2XU9sSgOue0O2vn0DebyxfLU9NdKkCoLXmjeEdQ++4cXUjrx6sckBX4oLpzyFpMdz
	JL6XkTL5cPFaXERTULDcALupn/D3RMu9l/RQoPmeC90uxtlsLykcEzCXA2IQrabvNUCQ6lO0=
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr77062621cf.5.1796901798616;
        Thu, 10 Dec 2026 03:23:18 -0800 (PST)
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr77062301cf.5.1796901798005;
        Thu, 10 Dec 2026 03:23:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9984fsm172416366b.83.2026.12.10.03.23.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:23:17 -0800 (PST)
Message-ID: <37e2a58b-5504-4fe9-ab69-e1844a1ef6bf@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:23:15 +0100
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
Subject: Re: [PATCH 1/5] arm64: dts: qcom: Split HP EliteBook X G2q into a
 common dtsi
To: Tobias Heider <tobias.heider@canonical.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-1-6b44d2dde1a8@canonical.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-1-6b44d2dde1a8@canonical.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JdpIDn5FFyxCjz00vwID0T_PHSFcUgF6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX6iuvyTM1Foi6
 +GvuyOX8QmZGUQBuIrRllOUXWZKT5uqDfk9guAdm/jFNbGxi/feAKlISxDBd3t0b9xjyTmzM8ku
 /qj48J2R/kJO/CoeQaIN9A63kzjBBcVIQso3cqgSRnyeMSDFS8N+USquMo7fJp5POt0bHBQGL2U
 Ya1tdt/wdmlgB3Sm6BE7+curOJQf/Wf3tDFeee038CoE+rVQ2Kolido2vIEKxbZRfy08elkMnj5
 l0xqUg+unIJOd3Siy5BxCw1impmmYek+nxiz69BPSQ/pbb370AviU5XGQ3VrVXhuTqzSYRMjV/n
 j3D0kXeBjQjhmpBMkDyeJfGlVuKIqbeHG/yKTP/B3MmBURKlnbZ+nfQwsDaCAf1TuvbqSJ/0vAP
 fbDlIR17PKRuU8ghMFvcJ3t4yBZF9bMSNYu9UK5SIoCoNEoO5vscK9N8OPBxTfi1ycKSzWNZDaP
 Nui89zMnLmOWrWJUDwA==
X-Proofpoint-ORIG-GUID: JdpIDn5FFyxCjz00vwID0T_PHSFcUgF6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX0wHNOkgEm6dq
 +saLCsUk305kvOM9++pbgeBwImflA6RJ6RdwUS2hLtslSNc0H8LF4pBqh5z4huyE+DLvQTG1gEZ
 uwtMQ3TLrVwbahA0tKl2pNeNKxqsOUc=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a8ba7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=UZVSjtFwbi6gqcbjNN8A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100045

On 11/30/26 7:19 PM, Tobias Heider wrote:
> The HP EliteBook X G2q 14 AI will also be available with the Kalambo
> (X2P42100) SoC, which shares the same board design.  Move all
> SoC-independent description into a new x2-hp-elitebook-x-g2q.dtsi,
> leaving only the SoC include, model and compatible string in the board
> file.  Label the panel node so the per-variant files can override it.
> 
> No functional change.
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
