Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628497;
	b=q3cNnpufEU3X+onLsrKit5K2J5KRmDZityTIwEGEKRB5X1eq1ajygtgKjN698CN2iddE
	 tIvLcryiw/Y5WmhOgrCxXn6oa0QYS2xh7Qi+sel3iAm6/HeWcqZbNs+Tgyb1b8Ql9ivgI
	 EmjRHcPzKtoDdvll3rn++w2kA4jlZniQYy9wm3fJe5A9WgDuzrmewQYeEjzhItojy7wvp
	 0Y67+0CP4MQG1Twotn2ui/e8SBptsAVbjUEeOJjUlH2OSn6YQwxEYyOZcfxD0R3xsa0QP
	 XxRgi23lmY7K7TpGAcs20EP7G+0H71dstuxTcLfkZ7iNzdDELSL4Aj6VJ79JBaWuktw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Sv9AA3zhy0VZZS7zFlnjAzFpibxrC3UId54H8SuPjgE=;
	b=Va7/Spv8e6RzIs9J5q9JrurT9lFPOCbdLMfDThaKbYIuEBbj7T9rHMamdJBRxc9v0pPI
	 YRxADS6VMSmuPQf/EG8eMihqwxxtSzxta9nBjLFF+ysnzPOqvDYeG5hbGtdAF6QMZ9uzh
	 aktnfiFmVi53Ief8CUqKJ58gDGqRXA8q3q8irh7D81/nHljk9MSZVOokbHbhLm2axP6iV
	 jRP4g4dBsHYVy015yDjTBoNCVNHu1pMmWEm+eNeIOZwoDYuXGUtef5RSlMQ9IflQiKtAV
	 nr+gX9Sw2BRdfggoab4OO3guuxI2v8glKByRm9gSneOCBivKcBMCl/mGYnO2pUgdSmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNz4XRNn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZAUTt7O4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F20606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F20606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNz4XRNn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZAUTt7O4
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kdMf334065
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 07:28:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Sv9AA3zhy0VZZS7zFlnjAzFp
	ibxrC3UId54H8SuPjgE=; b=UNz4XRNneQBi8G5qlQ5fc57Y49qG35IM03p40GAC
	ukqfFQua/rnHAqDYEGvrLubaklZwtQ2cXISPynZcHaZLKBXbniNt8y/XSegnA7Ho
	OWe+xLMxXlgGAvxvt13TaCdRWDdV2M22AqxHgYZtHCuvluQ4EnqgsMIBeHsitYqm
	75BBE40oh8HZEzp+oZFDJBI4anMwzCG9z5H8YM9F38nBdZnCiRLzQ3EsFbFP2gMe
	HlRX0eWpQLco0o2iqZPgTnsbv9pfF+NA3GH6RvbWJsFyw0BjppYl/8NsriQcA4PU
	EepCpQE5zCjmsJq9nrp0JaJD1FQOAHWUtiMe3BtMdVFcgQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9gark-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:28:15 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3875029077eso9690751eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796628495; x=1797233295; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sv9AA3zhy0VZZS7zFlnjAzFpibxrC3UId54H8SuPjgE=;
        b=ZAUTt7O4yLA0l9ms8qHKq3ldDJTn9tC91bgT6OovxQuQhk0pLQ0ispNSAn1vKLJuIn
         Vp8PLukvwnodQzVBV8FSb6gHOZUQwR3YB5GN0nAxtehIHtogbzEFIfIcuI9l7gC1GVrR
         1DkF8N3wOv4MnD1iLsNMNA/CvB2zrdA6mXt1DWPBXDyhtrlqS6gkFeXBx+3e/At5Qv8g
         vZOsnhpNyLE+jCBL3KU2fvN234kZ1B1DCMZoA7y9Rs86/sTX+z9vk//U+E4VhvyvHXQP
         lCMDN88SsHYyioM3fAL9CUrzxupUwOWSWwiOjPDCOrIEWJoA4QX6WWnmyc9OMIq5D8M4
         u+Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628495; x=1797233295;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sv9AA3zhy0VZZS7zFlnjAzFpibxrC3UId54H8SuPjgE=;
        b=b/IOzi52lLTxwI4/iGS+XfBGPWBByc6YzT8YB0HbB1ur82DoBmYd7wb/OpJ6Vrk8YY
         2QqgQcrCKtGIoeTGp/MlJ+f2z3v5iJ8DdrRAZJUYQGAniKAKiVeUzBSOqhDNZcTHjyy9
         T8JTUINXpZ9Iv5DqgBtShzqPF2FXMoiT2vxWp+aQJLGS8mLWWB/zbQLSDuj36KrS+07v
         UdwgksgKYg98seVRTq9f+KDA+VDLuKkTJwngHzSfKHfllSp9/6UBE8VtvFUIKtcBOGd3
         ET8nnsuxMH3Q1qY/Jm6mGbyTv9Gz4meCOoy/r2LYsrkoaAjl4UJS+L0BZczdJ28zxW9g
         67mg==
X-Forwarded-Encrypted: i=1; AL+hErG3rRwmdnKux6B1Hv0Ys8WhOkPwbpgkTXQD6e3deNFG9HfTyukMrQD6fCHzKiH+pzZTYMQU0OJjkgcuReU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMsNlnnrPBChYhIlHmb0jm/KNJjjOoTfSEuNa7ikQpKi3c0Kc7
	u7t+oZTZr/wf8Voc1Wt2puiiTFpl7VQhGAxfMoWQH0YbBATgTyS3RipLA014bxcFuvmBca8iofd
	vEIx5QF7IHD1HEPVTBrYx040+k/NmJtTLi5erXcHWScUf0ZOEyfcoEzmgx9GaErR5TmQ=
X-Gm-Gg: AZFdTZdUQSmDiPb3ObGUGxpoRHa+wsD+kDf0HiL+Ydjtt+UgcsRPz3byhBK4XMiGBLd
	j19tzLhEgIS2bMLVdBvxQqOAuA7d+raPBm5pcSNewf1JzZnjgqRvTjd7GlbVw2FPnrX9qbhTOxS
	+DgN/DIIE+FsIehJiBRpCmkURGqA/bQXv+g1DZgEMSRvkhANBX8+UEQOPB2m0uxMcnAVLiFEO+p
	YyPLFjiFpYHscAoFi8Eezx4vhLtEQ7ZpKb5oWhvRKlNlcz1MqBRIXhSn+1riYqLs5P0q6jj3rJu
	0zhNd0J1BtDYzdKdAENkv4MTNn54mO+6m0Iq2iqlm1vWx0sH9ny6ljUsclpFgAO9B0AB1sP5iiF
	UMncRdR8SVMVhs0EbohAnQSKD2HpmU1wUzgkqkD9pT3afJAB+4DLvxXWto+Cdu5W62Upb4S4Vpy
	wYG8Bo9t6uZZfq1oBtuULcoJn6f1OWCtU8Nry6EYCZRiv3XjRH6c25Y3NZhw6fNhP6YUwF4NMYO
	Cying==
X-Received: by 2002:a05:693c:41d6:10b0:387:4fda:8134 with SMTP id 5a478bee46e88-387521b1308mr9891595eec.39.1796628494735;
        Sun, 06 Dec 2026 23:28:14 -0800 (PST)
X-Received: by 2002:a05:693c:41d6:10b0:387:4fda:8134 with SMTP id 5a478bee46e88-387521b1308mr9891573eec.39.1796628494102;
        Sun, 06 Dec 2026 23:28:14 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm45779844eec.21.2026.12.06.23.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:13 -0800 (PST)
Date: Mon, 7 Dec 2026 12:58:07 +0530
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 06/11] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
Message-ID: <axZgB0dpQwCL7/vr@hu-varada-blr.qualcomm.com>
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
 <cd7ac742-3493-401d-848a-774a6dabd916@oss.qualcomm.com>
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
In-Reply-To: <cd7ac742-3493-401d-848a-774a6dabd916@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfXzjSxv21Gh3tB
 l22adSeMW/D9IRR9tomRKyLI3Dv5qUQ8Rmer4hmu7oP4muArubUauWyYePUxVI3mYQSejdXTIcr
 aQV5vd25+1IM5PjEX6CGj3+cOS7zZDSdWcXeM5G7GKmDCNajM5lRJwhw7xxwB1tVam7BOcPnhO7
 RIyMY0CJMRvfhPQEEk6XRirwgDkqJLJ3vWRgrNu672wea1LTuhe9ClZy2j/gvo0R5VwamIqDFb2
 loqRnUoqXsev45ET35lruSUEMx6nj6fzgM6IgjEXupdISNg2EPPsZt3goGTriDR4wIIUGVYNf/e
 fum+5Cz6LV9QGfN+NOxwO48d8gLPYzNMTyh4r+ws9BC/moNfkdnq0b9+VyJLFLzZ1+xglxsJVlO
 7N4EZ9vz75GmLKR1Yr14tEs+rRiYrSq3gm21wJNqNpKLtODeaYJ4K5/qwa04DOSXANBrE2jyjJ4
 9biHjKgbL4ELiIeeYjg==
X-Proofpoint-ORIG-GUID: wgEiTncngr335d7MfrMnDvV6CxgkUnFA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX61oGtqc3QU6D
 HzaZkEgiGBjajiJWTfYZXy6dWQx4muBdacvhmFwg+PYlX7Ody4any30Rn+tAskW9KDsaDeAmnHV
 4jraDlX6Y48c77Ycw832oGZHyw2Mk8I=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16600f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=3BPsebmTSuYZv4fleqEA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: wgEiTncngr335d7MfrMnDvV6CxgkUnFA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070019

On Thu, Dec 03, 2026 at 03:01:57PM +0100, Konrad Dybcio wrote:
> On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> > Describe the SDHCI ICE register region and clock, and enable CQE support
> > for the IPQ5210 SDHCI controller.
> >
> > Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts |  4 ++++
> >  arch/arm64/boot/dts/qcom/ipq5210.dtsi       | 26 ++++++++++++++++++++++++++
> >  2 files changed, 30 insertions(+)
> >
> > diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> > index 43cdb981a4ba..aa8b37d837ec 100644
> > --- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> > +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> > @@ -22,3 +22,7 @@ &sdhc {
> >
> >  	status = "okay";
> >  };
> > +
> > +&sdhc_ice {
> > +	status = "okay";
> > +};
> > diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> > index f3d688fded80..267255d2980a 100644
> > --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> > @@ -164,6 +164,14 @@ opp-1416000000 {
> >  		};
> >  	};
> >
> > +	sdhc_opp_table_300mhz: opp-table-300mhz {
>
> Please put the opp table node inside the ice node, as a child, so

dtbs_check fails if we do that with the following error:-

arch/arm64/boot/dts/qcom/ipq5210-rdp504.dtb: crypto@7808000 (qcom,ipq5210-inline-crypto-engine): 'opp-table-300mhz' does not match any of the regexes: '^pinctrl-[0-9]+$'

> that it's clear where it belongs and doesn't pollute the global
> namespace

Shall I rename sdhc_opp_table_300mhz to sdhci_ice_opp_table_330mhz to
clarify where it belongs?

Thanks
Varada
