Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727779;
	b=uqwMgU8fyW8y22idLCg1U5QvJxNTxN0GOZDrvyEeR4YFDDbOYTVTfqzFXBsxU/3Mqtxg
	 l60Cuj0K0jJZwgpUaWLI1Li2dFKod1Xe8MK3tWIXZLh216Xes7/+u0hwH48ezCf66aqDr
	 DfYZm2GnBKT91sjcKF/W4i+LlylPm+pnrfTonb+3HCv1MoNTh/NFt4UkEyQeDNqUAyEX0
	 Zo4hmyIxb4RdGgbHWjhryiR6XXbI4Nz0bP5s7KfELPVBTm5lwd7hCagaVUd9Py4GF5ljk
	 JJGdDWdI+HcuAS7RzrmvYvs/mV6bGnl7eUB4GcIW9IHtiGKbSTeP++t2AP0Z7rNBQ+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oqX1uYvz4566UH9NcTtEoUFIFayQnb68uT2nZPTFKGc=;
	b=pTgEuopUvsNNBiLYpJeYt8io6zoWjXzaoOrTdmZzoDyMuTfN43ppXHLtldwFho6Rwj7L
	 l0kZj0jPiLmkpqtMYzZ+eqCSQ89wwmPPi1vVH6VOE9FniVYQa9/xm/wFW0/JuiOVRkztq
	 y0MmvCnwaasg1Hv1Hc+rapEXjJNw3xNj/YC1uI+KfdQODuG7DfO2uvt5AMUuI3dbDO5M5
	 MwzmItRBL5sUsQBxJN5w+w9hcNTiRy4g01V7K7N5+KM06VrOqjammBvtP45L5h5dfymzL
	 liXtLTLtMjz3rDtp2omfeqp6SFXSjKhj4cGibAdKK5tgO9vJ+tXogeguFfgLt/YobWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XGkJLhmu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OK+D8eEA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A15A606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A15A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XGkJLhmu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OK+D8eEA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B863Cr51776063
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:02:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=oqX1uYvz4566UH9NcTtEoUFI
	FayQnb68uT2nZPTFKGc=; b=XGkJLhmuE4bOBgAkJSSKFtYIr1W2Ii6YfJGzDGNA
	JhUoukxYbl+gTdV6ASzawtfC39Lc2pnsbXy+ulZaYPCiswpjFEaJTtcxhfpR7rGd
	S9lmB0KOe3dMwJ0gmsJIG39w1hQDWGS71ChzcHthZe/jAXrYByTnEP+ch4M1sxmY
	tepjDZQ6hypJXyOOCaPW1pGSEI4CBOSDz+N2d+3gB+2urIGR1SyyFZZoJVfn1x+F
	BR6bI8IkUEd+PJMb1WrkALVd5J71OP1uIX2TzK0KvC6T+JVvLvbmfl/Jj3l5Z8lg
	BmL3X783ETGQNL5dad/R3mVWDakqkGpzRg74vXBVfkwoPg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hmasdh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:02:57 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99064f8c7efso2496070241.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727776; x=1797332576; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oqX1uYvz4566UH9NcTtEoUFIFayQnb68uT2nZPTFKGc=;
        b=OK+D8eEAbYWzFaVjWd9skeHuD3gizkrwy7qzeMWJpiZS3HO+wNmzrithBs1BUzBnTR
         /haeJ+nJAocataii8YdEUVUbvvNqbqgZcrJ5dWrOkjPXg9wI8iOeWuib+2umwGb0L192
         ehF0k7C5UU8GUPi7tYwxmykoRsM6+HRTv7jHA7AI+yzS0f3ta/dcPSSaHpLIxuHPWFuE
         tdIEpNb4SDdQ9A0XmsPZTNsk2aJMFVLzFuOQ3tJPR/hYwPw6o+xkPJXRpTL28e9V4+hO
         UEL/WPuCO5lkcinirWMSZEOifVbIn89Tv5C5mQmjWkOuBzcE8+mJgLz4sn9pHwj26nbu
         W4TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727776; x=1797332576;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqX1uYvz4566UH9NcTtEoUFIFayQnb68uT2nZPTFKGc=;
        b=ZJHci4hFFLQ9ubY/gjAz1Oydl2RNMG3NmPBfYkYQCapCP5s48bb98o06T0NRBqQfbF
         aG4TKJCX8TGcYLT/SS8MPuvWtc4M6ZLq2wbN6myYa/Vw6YOUlipl3ZVYCHsNLoRVNpys
         UGGJFqnPBvPPSm70Tnutd2wMcdi4MbGKtHvPScsmbMdc96sBXwwvetygsv2RmyYL3fqz
         0reGuCFhGOjIq2PuFJ35W68XkR/yO1GO2Ya17sEETjhbaRP34KfihMVeGN3tKEEkOht5
         TzEl72A7jrpUYqbh1UpUTwDH2d/4gospN7XcckBkPoif3DjhTLRwXdcqlNMWIc2CVgo6
         gR6g==
X-Forwarded-Encrypted: i=1; AL+hErFc42UoyA1cThU+FKAgyLYQ4Nj6arGb+UvBqeAnyy/4N/B4ZGD02QVNsjAbGVeIG4/e53EU+rsnvewz76s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkn7HAM3q2z/HcoNUJXPsGFGklukh3cUQ1veitSYydteZmoI9F
	JaTx+7QKnJXkJBRJxAg+nLZrB03oxoXg8+i/aGgz2it7ghfLmsCphEpPUzAKNvzpoNwjFqQRpPy
	Wa/uBSQCb4EPfG7tQ4rs1XRBUZg7BcY7DrQ/8cYaflhOfaxgij4zmW6vOo1RT+tkfZUs=
X-Gm-Gg: AZFdTZeHtKW+2IricoYX/6yZtbNVl0pkSgo/Fuil/qHRf2TUsig5CEPzyGfMi9wW1ZK
	J+HW4RWrUCi4YVy7mn+3C4Pu3nfE6BH0CJMSYdCMpMSzhP2qQllnmJhoKpQdRmo4DJoY65VKAgi
	nP2zuXu0zY9+qgQsPklAk58KptnczcmQHs0a7X7zPKpcew2qPzKPRI2C8TQsevDGTblhs4HTEa0
	d1OlXT6YwOoIpZoLjalegssrnDtiiofOT8B5daLGswFLi5PMYsxvZzL0JG3ZsxLbYTBWp7nzh4k
	GFctP2H7XRBrSvqyVHh82qPvYir8LSBhjTWw9P7Siwf6T7NqaUGAOo/7aW71Q8JLAnaXTd8gmTS
	RENC7u1jeAFfFfChRAKZhtw+tUsqoLJqLYaKtOCNVyeULe1CCsLDlHMAGcklVwA==
X-Received: by 2002:a05:6102:a52:b0:7db:2005:4c17 with SMTP id ada2fe7eead31-7db2005523fmr5196491137.31.1796727775338;
        Tue, 08 Dec 2026 03:02:55 -0800 (PST)
X-Received: by 2002:a05:6102:a52:b0:7db:2005:4c17 with SMTP id ada2fe7eead31-7db2005523fmr5196466137.31.1796727774713;
        Tue, 08 Dec 2026 03:02:54 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm29140176f8f.28.2026.12.08.03.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:02:54 -0800 (PST)
Date: Tue, 8 Dec 2026 13:02:52 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/4] arm64: dts: qcom: hamoa: Add CoreSight nodes for
 APSS debug block
Message-ID: <5mskb7u4kupakqvk7ngislxyj47waibi4mczolz7bedvpz3rao@5dhvv4elbjut>
References: <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-0-0037736dfbc1@qti.qualcomm.com>
 <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-1-0037736dfbc1@qti.qualcomm.com>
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
In-Reply-To: <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-1-0037736dfbc1@qti.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17e3e1 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=c9dJ-nUg5-Qf0WhNYyIA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX/yfVBfWUrM4B
 rSrhSPDhdtiQDuuoIvHZno/MF6f3ZdgOGhizBbQ+QMbsHZRpjyCzO3enFHlEld0a8ZjCmSTeeHk
 +0I03467Y3SNbDYlkd1h2MRRIz1uSLI=
X-Proofpoint-GUID: SC_3U8daV0xmcXcj53911GSAzJe20Em2
X-Proofpoint-ORIG-GUID: SC_3U8daV0xmcXcj53911GSAzJe20Em2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX87c/YYnLPOvw
 6ZUonhVxQk/gbIn/bt9KwpTGtDq/+Uw2i3P5GAwGU6s0zTz5PK0vI5vUz53skXUyRpTeYKAXstd
 /D0U9l7+MeK2KQ9Ll++ymT4mntt8nil3P3V5H2Buz1WWVzS+79VXOuLiPv4aii29ifTigdmzkCU
 UrpQT9arEQTaF8kEo+M6BM2HTyfTfJWnXFKzjXfdseonTMnqIqbnA61k545OmOmWGyODxvaA266
 Xg2grXflF2w2V85PlsrC9T1IBcuF9wmw3tlvutTZhatkAvyUmUO7A8GiIR7BAcMXXalG6QdXwcL
 4Skznm6yKGLUyBbCpYhCvLCyIYyvVgmMVpGIesoMdozLo9YQEVb0dtLNzL0p/Aewt4YhxmfbfIr
 8RMK1dZayQ6s4W8LevxDwq6Zmfllk7c0F4eTz4aL5g2gmd/x1+GBj6mfkkcupDT78F3Z10BiNuh
 D4+4EmMfifjI3ZB745Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036

On 26-11-27 12:37:34, Jie Gan wrote:
> The APSS debug block is built with CoreSight devices like ETM,
> replicator, funnel and TMC ETF. Add dt nodes for these devices to enable
> ETM trace.
> 
> The replicator, funnel and TMC ETF nodes in this block are physically
> powered by the CPU cluster power rail rather than by a dedicated always-on
> rail. Add a power-domains property referencing the corresponding
> cluster_pdN domain to each of these nodes, so their power state is
> tied to the CPU cluster domain and the runtime PM core can power the
> domain on before the devices are accessed and let it be powered off
> otherwise.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
