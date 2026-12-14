Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247118;
	b=2fNjZZ42EgwFUbT+K73nnd6Y39KmH4KX0fjvKMzICw+ui+y4yRAXmrsqXWU81mntAY42
	 BX8pSoX1I9xxix+9jMWwxZgTUbd4HCVATB7S5cWvBErE6ISJwc8JxAwduZZSPLLlAhVz6
	 CoCPKfQWlN4NfrD2fA2Lhcau88sRNqVl4svSC/3ATK077QVIJ78Nm9NuOnpabOROyasI9
	 BraA2HcJ/haWTaNSuJq9c8lUc04xHvbIR72ToemAz3LnTFC5Jovh2ej2NTrL6HImZ17JT
	 xDc4/BfUCV0w1xPACk+rNSZ98n1VsbV5oYe5PBVRbHrvsL3qBA7De72aL15tO/IrVlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xe7zcrGrS9oUDZwvIaw/idxb/vwfBUzXksw54xHsjtA=;
	b=vmcnBs3uYwNG7u5GL4Y0G0DYlHX88omSrFYvzh5NMZacmGY75GkztBNEhFLYuG3EUaob
	 ZR/XEBHuSxBNxbfBrtuz8ONFUZYzm59tGbnIbxuAWj66Dofamx19ej25d4HBRF+7p/xfB
	 lahea6rDm+hR4ZuorMueVOB9H3tVauhgzKJez3/ZvWw1qni/OxIHkVzmT+2XpU/640RtL
	 ZJkp+/CuYNfBkgfNTdEW2JZpT553wB7F716qpm2w6VmoPe8kZ4tLhFfq5C60Hidqk9wNt
	 n65rDY6TuNLtcFybhkYdiAXdhWJ3KrkA2cqg0cQFWWMiNQ0vKJUcevdY4DzdIF/Fhyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VCEht0o4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jyrBhePd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC1560A2615
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC1560A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VCEht0o4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jyrBhePd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHF1e1079022
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xe7zcrGrS9oUDZwvIaw/idxb/vwfBUzXksw54xHsjtA=; b=VCEht0o489qpthQg
	7SRqOYhdfoX8WlqUQ+Z5707v6qG8CxEXwVrephpRcuBhP6JniEPnLZq1zCF1XXPl
	W9+giiyrjAqYYavQMeES/rXgAFAaLwXLL41d+Li5WuL69sH0ODTY36PGaP08wKJb
	cIeS+bU/QDKrfQwqq0PIAVlsyrS8qOj6gxXpUvi+ro5aDwKSAk37tnXIthE1BJoT
	kxo2lpcT1qBAS9huJnry7AhMCgZrY5O7jc6Hv62tSoCQ0rsmMS7ZcJgyiC7z/XaQ
	MW2uW1xCoq3CS+wt8FpDHuwX70JTovn5OsoNFe9U0gkwCg8C6zqKtZmQV5DYo5HN
	O+magQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr20x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:37 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9907539aff7so2678272241.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247116; x=1797851916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xe7zcrGrS9oUDZwvIaw/idxb/vwfBUzXksw54xHsjtA=;
        b=jyrBhePdz4WEhzzUB911qTd3lKqj7lg15PafCLd0358SBE3ZN2QFJl6Rbkmeo2JW1w
         eVFX5y2UHnOQT8ep2P28+FZjx95oa/eXk7vWPb+mnNtBmiXGEeuj4Ncd0m4fuZgpplLU
         aRibGYxr23Z4tnimtMdrQi/SR3k5djfq3lRGzsJQZ9r4wWbHZ1G211UShLDrAnu/3vLj
         dkWivrjF8uC3RQ6pi9Ecvda24SuLwTcGkAzuP/cklljTM5Z3VzUQS626Y2WRzZbACqpI
         3DZUGlxMcaiX0zS0B/VfbIoKoqzbUsJF/f+twasXNXIDoU0WiykaEfJ7R35c8aPQHeQm
         laWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247116; x=1797851916;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xe7zcrGrS9oUDZwvIaw/idxb/vwfBUzXksw54xHsjtA=;
        b=OtYuO3+2KZMCyYlst8zAvh8htTqXwLIRfgLY7rqQ/suzNctz4xESuivl8SNAne8Fmv
         T/32SG6BNPkU9geAVooDVNDfltr/xcLdpD/uLfHXocCHSHfI/Eyvs4QGja5Um7VUD6+J
         R9XjZ6hfZzWFvBQz9Pc+9QUQ+4PykjQqyi/Ufqw07lXG4ABDQM6zeVqQvHCaGVKivXx9
         ndbVWCfV7WAuRQIJxEfQ6hTS2/zpava26QVeHtP5iuJ8ZF1UDp6pC6n2oxmdmChRVWys
         4weFfyXBL7ui/vrk4iSYveDuWmgVDcTN/QnEYBLCh0gnRP4dvlAElRaSWMYDyVKqOpGs
         ayXA==
X-Forwarded-Encrypted: i=1; AL+hErFWXdKeJrWcHpgB7I8/y3RlS8D38oYNu9/lfQjWBdc2SHYh77CwS6efMHBpX3AIpU+mfPtcxy/yvAa1y+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8hgm9NKJDPGxIiBiHfKHb+37OB8JUplVjuU+I1fMmskoDazvA
	dWkDomUtcGhYzGsQKBEuUKPL6fi84AImLGvQ0UiS3YZ4itfgvoGTrAdG/Ry7VG09VpMB31TKnSc
	k36E0isCS6hbB7+EeZA6scdydNAUrOpulUmLRh0XvhJ0MPomX6255gXUfamXuOQRE3Nk=
X-Gm-Gg: AZFdTZfj/sAPv0j3T/P8/u/Q0DLd9teNefZ+tUQN4eoYRTGgyT4aq9lQiDOgKc5U3Id
	MKlDHLQ9NVlnjQYwUWzQ0IWxsMYUgbubc5t5r/xGOQ4SKR+S+vVCOJJX1T6+hLxUWXKE4QX7bWW
	UqBgLnGCDWPj045t8XmuVb9Jx9iqRtDMvrg7As3bUgSkJQGfv21vLwRA+wVohCY9niLq5LAfZPS
	qOwad3+X2y6WVCbpSLPQLxfA+6ZmUwHgXJGGmdLPPJvCZTGjWMss5e6pLJJL0XrGlYANsxnFEKk
	I5QkGj8jAxVb1Kr4mSNNoPtpTwJdLaJ/UHAJFxnGFBURKi7SpuSHfSXPGIBqlhWkWw1rQS47Ffw
	NIzCN0RGhYwUKbqbCIif55vJIU0FmV1XRFwTN5lcIgEqzDkqH5xkMP5G8/vtw44Lgf1+VcWYQw/
	SPB5HnRTxU
X-Received: by 2002:a05:6102:e09:b0:7c1:62d2:e18a with SMTP id ada2fe7eead31-7db8e1a2320mr3401689137.16.1797247116401;
        Mon, 14 Dec 2026 03:18:36 -0800 (PST)
X-Received: by 2002:a05:6102:e09:b0:7c1:62d2:e18a with SMTP id ada2fe7eead31-7db8e1a2320mr3401664137.16.1797247115709;
        Mon, 14 Dec 2026 03:18:35 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:35 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: abelvesa@kernel.org,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: sboyd@kernel.org, matthias.bgg@gmail.com, nfraprado@collabora.com,
        gregkh@linuxfoundation.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, kernel@collabora.com
Subject: Re: (subset) [PATCH 0/3] MediaTek SPMI 2.0 PMIF fixes and improvements for RCS
Date: Mon, 14 Dec 2026 13:18:19 +0200
Message-ID: <179724681408.601956.15794973031056793521.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX7doWh/j8sn4R
 m9wHQT5bwD37vl1Y9PPhoq+o6nxlNhAQaGiGBM5A6uth78+rCZNQjdb4VgsBDC/nJ/9Ndi0TYPo
 SantmbrgfbhAvb4bO2DoBUsfw12WlN+tD1yXYWFi/hsdrzKI5YVDP2ijOZIXkPWwhF5Kyl3wXGn
 2Q4LFhG06DNibmpJCNFpyb/QI/OyhYEOYHr6/C3lo36GXrOaG+vzYD27ActeiWsvA4FamhlK51G
 HpPzc2NSga4R2Icx25BCwNDNpXAhb/SrCyB0vBJFkJY9mO7WwvlUKQZX/g6RAPJUcIFw0XvzZ0l
 7uQwZwcWD/r1C2G0hkM4F2HRyC8fwwkORel6dSHsbvovhRpY1LDQtulbFNKlf1MnPsyPyGMOdYz
 PMC3JAOSXP0NmVQnk0AmBfcOmlviP1rAF2O5Gg6g3IlN2QrCJTQyaIgbj/CUaVOm3USulOF4iGI
 89jhcHgqzS/1CFz5Tuw==
X-Proofpoint-GUID: dfJTD7w6o2MNDE5oDszOddkjwDD8Qt9x
X-Proofpoint-ORIG-GUID: dfJTD7w6o2MNDE5oDszOddkjwDD8Qt9x
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fd08d cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=f6TrSyLo-NIX-eIAxNoA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX6UD812PhTy1y
 RocyL6/Nm8hbNADys29f+kwUsfRWJ+dJWAQDOUsrLeNfJ9/qfkJS1zCp48F3KNLgCyDu8zvd+Rj
 o49j4jdigftyPpY30HuIlyXBaA2RYiU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044


On Thu, 10 Dec 2026 11:34:37 +0100, AngeloGioacchino Del Regno wrote:
> This series performs a couple of fixes in the MediaTek SPMI 2.0
> controller driver.
> 
> Specifically, first of all, the bank register offset for the RCS
> interrupt was incorrectly calculated and would miss two interrupt
> bits (which never got fired in the tested platform - so that was
> caught by proof-reading the driver while doing other changes) due
> to a typo (7->8);
> 
> [...]

Applied, thanks!

[2/3] spmi: mtk-pmif: Convert RCS interrupt to threaded nested handler
      commit: b05a50e2bd26eee7d30de307231ef5a80fb473e6
[3/3] spmi: mtk-pmif: Set up the SWINF channel before adding the buses
      commit: 234647ecc92cd6bea7588105ca1009ef1b2d82fc

I dropped 1/3, since Haipeng Lin sent the exact same fix two days
earlier, with the correct Fixes tag:

https://lore.kernel.org/r/20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com

The bit / 7 was introduced by ab1b3469fc28 ("spmi: mtk-pmif: Implement
Request Capable Slave (RCS) interrupt"), not by the multi-bus support.

Also, 2/3 didn't apply cleanly on top of "spmi: mtk-pmif: retain
controllers for removal", so I fixed up the context. Please double
check the result.

Best regards,
-- 

Abel

