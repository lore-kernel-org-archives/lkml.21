Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900762;
	b=Z0jdotvo0ES+qnZ4+Tts+oM9ASmBzsHyNrjU/aisT6Cj7g8sO+7IiXe3JHTC9Fy3YnBY
	 q376oJrqa0suttQC/8F8BH2yZa5u1Xbh+dbI6cgcztCMwowXJRCLj4U3ngSV+ouxezZ3T
	 tZSVasZpOSLCNgnN4tk7LDlWTXCs4L6BRLiT4YjXuBjvCxxrchKCS2eVI9o74iXU4VOvQ
	 iULoaMaFHO4GBQ21t12cXSphjvTKpvQU+etKNnUs+ew+rbC1MNtIhja600MyERC0M0h0E
	 nG8ZCgUadCh6noeJJmHgfof0EyLqTocKJOCGraw+UTI/dmjakjOay7DBdb9hlfD55Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900762;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I1iM1FsK4Pf12bEp3odvjR/8Ivv06U8ASmXSn3UUIoA=;
	b=TvI9Ju4JLa2e9+FtTaC5GmBmk8moOL6M0LDRLlF3zktRKrC8gishLLhK1KnNltCW5MNN
	 DnNhNgxch2ej+U9leY8qVSz7vXjwkaNDnkOWCHPcNtZ249ccUu6s0+qXvnxsRz1OP8kMY
	 3ulEkLExt7T3qe+fU0BU6tFQZIn44mq8bM5Ujzr+iW1RFtwOE2t3GQOJ+62mBkDaLYOiB
	 0RdVqB4/ONwLAcc4maltFX4SsansTxSNdC55JxlF4INGSSi89Tl0H5401cyU3/SmQylLd
	 xx6u/9H1aKJRDuVPs8EmaQku8PXTXpgibkdFrJiY4IZlFPM6wgsPZhbTmHQBE8Du6ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KWkNsI+X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LWI08sdL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B55606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B55606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KWkNsI+X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LWI08sdL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJOMI2667847
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:06:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=I1iM1FsK4Pf12bEp3odvjR/8
	Ivv06U8ASmXSn3UUIoA=; b=KWkNsI+Xpl2JqDehOsjhBBq0myEVSVMYZ3bD+pE3
	OnL8FwOg1bE1KV0MnW1/XXpH1eC5S1WPvJDIi3Z8zfuZMjk9tVn7DMLJr5jsT8Bm
	6FMYbFtwOsuD33mjODenhzIw4jwospj0JV2OCizTUiTGebFj7fIcsUNSy2Znu8hT
	Od7WeKmCynUN/UZ16fMZ75xsQvrPTDsuh0a7W68tcx72Jg58lkNr2o7LhqecC8Vn
	MyFwSe6/1c67jIcVMMB7iPUS11uTU6qVTZIBqyoSMb0ixBAxqL7x1ANhHEi3Xuuh
	UOstZHLD3FEltxbW76O+HWQyacsrBBYvgmqHYRT/d3XkQg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s050h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:06:01 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5363b06bcb2so38779661cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900760; x=1797505560; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I1iM1FsK4Pf12bEp3odvjR/8Ivv06U8ASmXSn3UUIoA=;
        b=LWI08sdLtuKoETe/9XLNVSVWYqy+MUv5ULZx2YxhincmBhNL5wamAY6JlMTnP3Juln
         EY7I7SBb8mpWAJjdLmXKFVNj6VdKCq0E9rDDHhXSEjxZsqxK3I4xdyEp1cNySYvBvRre
         LqO1MIAU7oPcGpzFHGwGE0fBtRqnwFheI1ICn+9HXHoH7t0OWwGOZIXw8Zsi8kBNleYH
         GosZLzQ16/VPQXaaHTx7thZe+H3bIb6zYgCML23aj8cklahdOeCwwts3G3czwOF0gmLs
         Gc83aBOm6x36nbca94HoYfFDL44aFb/kwgCEK2969cqabhlwTzxkQFA27fr1JhYAPoiZ
         RHgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900760; x=1797505560;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I1iM1FsK4Pf12bEp3odvjR/8Ivv06U8ASmXSn3UUIoA=;
        b=ao/IOzasiH4Gls6+P2IQL++aUjeRvJ8cFHGLuOOHfHlIojEwccjLPqHsvyRAZUrm0X
         Vo49egJt/yJskLdO1HkQkwK8utAKymkSfwKd4HlkQ3Ab6uHqOFBotp4zO2AGNYPeH0JK
         ftVLRVkQKsa8X4uSg5R3yBmcAnly74RCFNMqVh2/uZS6PWUjn+qeopjrkdwO5NckWXRL
         VI6H9Cv0aZwDwMwcGmJsK7y0B2UkreR6ErBp9JBo2zEQ3DOmrHYPtzbpYhokeimMgXUe
         k1+JbOORbQxBd8v35ay858p/6Nyq4ydbaNRGmRA2NLhX5aoQLbd0ouEqJX+Z80xhyDfL
         4h4Q==
X-Forwarded-Encrypted: i=1; AL+hErFMhuUMri/gqgsuhptBnklcmpP/fi2ztUTIn2dJHt4rPQ8xIoYqoQwxTpT7YUjhRMOTbEbSK9wS5h1p17I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9I8Aq8NYAQolwOugu404qPLUMt/z1Vn1F/keHrzOV4TifUTUxO
	ctfNP75xgLyaKu3pvA8KZVt3Py2WgPmc2jeHBhkXny3/Jimlhnmh21Ajlz0kQmk07+NZPVpB5z+
	aoybyIdYw9/c33IXnyjjtHXvfwNmyxeeHKwVnYSkDXm1oRV5gpAtk8dfKNsQICGPBBEY=
X-Gm-Gg: AZFdTZfWqcMZyEiP7RKn1eyZ9ctVJ30+wHvfdSPVuAFQpH/Vbw84ABBNnIhFua7EDfb
	Uj5CpFetda7RYHTR6jaoTTSWjRaE+GlylMOGYN5lhc3mJObIGkW3eQWRWB5qzve76/Ug1FW/hxT
	2LY+rZFaZ7NhRhQlvodLjxi/MtdHGWF9h6pJrnHrPhUJQBWGsgfHYoaQvBYiuiBJl8LMOmndkUP
	AVFqhqfL3P6r+yKXAjyeRzhGXoK2/JF4RNvHd/K98ZwapXkpW4xuqFeXP5BN+YmAH1x8FpHV+Mm
	yBiAceYIcmeAinZVFbhGkrc21nK+zKV7XcoXIIyA4dPBCjK4bx330yk2aMfuPRUzGTaCvahE+BA
	y87HC9+NyeKP57gqIwsIWJPfePVlrMd+UC0tJz0BcYtpg0LPDChNSdNZ2kFAir5g=
X-Received: by 2002:a05:622a:e4db:10b0:545:de78:a6f0 with SMTP id d75a77b69052e-55e7da31b14mr61755231cf.41.1796900759985;
        Thu, 10 Dec 2026 03:05:59 -0800 (PST)
X-Received: by 2002:a05:622a:e4db:10b0:545:de78:a6f0 with SMTP id d75a77b69052e-55e7da31b14mr61754751cf.41.1796900759292;
        Thu, 10 Dec 2026 03:05:59 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm70935425e9.15.2026.12.10.03.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:05:58 -0800 (PST)
Date: Thu, 10 Dec 2026 13:05:57 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: abelvesa@kernel.org, sboyd@kernel.org, matthias.bgg@gmail.com,
        nfraprado@collabora.com, gregkh@linuxfoundation.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, kernel@collabora.com,
        Chris Chen <chris-qj.chen@mediatek.com>
Subject: Re: [PATCH 3/3] spmi: mtk-pmif: Set up the SWINF channel before
 adding the buses
Message-ID: <ztxdcxg6kjh4oamlvllt2bwap22ssld7ryopplnjszq2jkpxbu@do47w2rpmj3a>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
 <20261210103440.11083-4-angelogioacchino.delregno@collabora.com>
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
In-Reply-To: <20261210103440.11083-4-angelogioacchino.delregno@collabora.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX9loDcny2+Y/8
 88cCreSntMpXI4vVUosUvr1oZYuJjE0uDXH7vqfthpyxC1VQoYZtMg4bK3XmZC+cDegwet0KfLE
 7s7rMpyDYPO5w08tRE+xocKus0XlPXyLS95iVGicApGCWgn7jQZgKKRuFqcJaTBUJUjzqPDuRtV
 D+j6o99G54fYYRihwXf2XeFXJkg44H0WpzJ5ALls6JWusgtlvfcizHlmVwYatjqNVT2UbOzjOsH
 gFY8ZalYtce8ZUGNK5903xXO8mg4F9gburLXP/r1/VJP/BHC4wpDUkUhfgmZahYJdGkjIrO0DOL
 Mlp9AnXY6U0jLx5qZ2T2xpKXySAvg+ui8mTa4I9C2u2w+dg25jXU7dybAdoNSrWLSqDLEIysjU+
 crPtod7P1KXIkpvtey41XHIO30t0FK6hh3ycIv5Fb6HvUUxTOmEwxqWsfBpTBqkGcBHCheAousU
 Y38j8NTxYkjsASrqvJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX5g5BM/uZbyeP
 Xi4GcMMqgr3qak0zFts2XsBrDzoNeXilLqwLxy8iH0ckorwezXavQQHi9FMcZ0m9EFxqXhfhED3
 eMpjht74wvJWHz70BH/FN2T/VvGDUc0=
X-Proofpoint-ORIG-GUID: ueXHUiN0ZTdRBdy3rZLSXXNASBMwSCNE
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1a8799 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=mpaa-ttXAAAA:8 a=QX4gbG5DAAAA:8 a=EUspDBNiAAAA:8 a=4eqBgZVIpIwkXIvt8FcA:9
 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-GUID: ueXHUiN0ZTdRBdy3rZLSXXNASBMwSCNE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044

On 26-12-10 11:34:40, AngeloGioacchino Del Regno wrote:
> From: Chris Chen <chris-qj.chen@mediatek.com>
> 
> The SWINF channel registers are only filled in once all the buses have
> been added, but spmi_controller_add() already probes the slave devices.
> Until then the channel offsets are all zero, so the slave drivers that
> probe from there poll PMIF_INIT_DONE for the FSM state and write their
> commands to it: the reads time out with "failed to wait for
> SWINF_WFVLDCLR" and the writes are silently lost.
> 
> On MT8894 this drops the RCS ack and the IRQ setup of the MT6363 PMIC,
> which then never reports the power key.
> 
> Set up the channel before adding the buses.
> 
> Fixes: 078117963b2c ("spmi: mtk-pmif: Add multi-bus support for SPMI 2.0")
> Signed-off-by: Chris Chen <chris-qj.chen@mediatek.com>
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
