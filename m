Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249831;
	b=siMp4rNQu6S5pwT2mImc8HeLeqAWwaAIK69PMRMJRY6vlDbDoWxo0whO6dfx6N22irwL
	 2DFEICqIU9hvSxSgtUwaTKu9QEBEr6h6deqruP0fNxTGaBNUOd/xWZR3ipplI3ZdhewNx
	 W51rLSjLJRS8vqfHApOLE82ZQbYSPeg+wReglpquibXbF84KGb8tCuYvAjXR3Nv5KvftK
	 3RFoRIdIcFzaCbwIheGgKqoG5JTReeV/EItcspTVeGYPGF5GO4SyDM8zPuPtqamkLqrD6
	 Eo8BmZuFkuSI5YWxcqsslg0A70UZ3krOrqvJgJr+ml6a2Q+5+sDWTtU7ICOhau8JnXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BxyOKOtKhFfwDIZSeW+oC7iOXWK64wC44x//Azwuhqo=;
	b=TpP/ZBcZApyg7xm7xbEYW8TH1LdNdy7eCB9eQwvjlXw839UvROfL289JvnXClG9GJxNm
	 mG/7nlKKw8oaGzJ3pd5EY3cvaMJmbJygz08GQRvfhpuCG5ZaNB/y5uNgrQCqT38xo0rM8
	 PnHSoLnMlLt3X0RQ14apoqHffp6theFM4/N/DVIrEjUKg261l39W9P/h7RWbChxJTOJJT
	 kILXV3XoeFrx34PLi8dwU8fQLLPjtPmcoTpVsqpI27qyGVuiKeXHw7lYa9j510gvb2xXO
	 tJ6d7VXx8k/9Koyuv2erFSuZvA1seI6/nyLtDAs3ZxFw9RmucOyx8eL33PV2B6P9zgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EtRY9meK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JmFEPJpP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842DD606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EtRY9meK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JmFEPJpP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LGuYY1854492
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 22:17:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BxyOKOtKhFfwDIZSeW+oC7iOXWK64wC44x//Azwuhqo=; b=EtRY9meKGOv1/s/U
	WGBcHMPOfzYVyxBXOFlHWveCtTKto9hx126xfqLoj5wNPVHfonGwP/edYf2PDLro
	1A/iBzNP2j99z36LZj62IsveWR4ohMfBZF1SzVYfE2yGAyZd+R3WHcE1IJMwxcOY
	i48sG6sxtfg1bnANasvOTYeOlCywg6Fa75qhSeN1v+el03/EXmN/YDmpP+SV37mS
	zxi5V2zQ1PNpOkrLMYZoNf/SlNPudI+2RF9i0XQMvVsbL7buv+9+jkWyeQqV8OCZ
	hRHxyb0bxGsolErKRvnZHpzPBqAjdi8I3KY5GAEKiMTV9KFo/yYI8sTEn6gKj8CS
	dqyTMw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjtnm3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:17:09 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3854627c1c8so17630950eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796249829; x=1796854629; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BxyOKOtKhFfwDIZSeW+oC7iOXWK64wC44x//Azwuhqo=;
        b=JmFEPJpP88NKS92ZkivBMBxx6dz7XlhWBO+oNhOBDKtu2DHkmbKdBk9SwfLMe6QhVB
         qb8i0ibwodnDl5zEwx1YtD3PtYqloHbI0Jk9s0IHwLA2I2oFrBYj6DpPndeCFf8sSELL
         yhRLpaEZtQBeB0npx6ony7hJ6OFVyNlgy0Hm4/OfZ+JmpYW60WkowpQ2Ri1rbwmPIW2N
         FkgII2fGczWtAZ6qFkAEog66bNaHpI131Zc44k+VRcj9bt0RJUGNa8qLEVJ9FVHEaFhx
         gDnLB20+5b65DWwXtE075LXfL1w7xOURDUHQY9IhFzrTX39WpqY/SOIjm2vukU6zvFFW
         uxtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796249829; x=1796854629;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BxyOKOtKhFfwDIZSeW+oC7iOXWK64wC44x//Azwuhqo=;
        b=0rDKMEclSDeif7O5rl1VfMeT9qqDiJAeCETxyanfE44SncBxp+PQKdhVLQXel+jq2x
         +wC6RZC3GoAMX1p24nLIYYimWg6MmU3yp5xwSRjp80BIcze4sReBOLo8l/cxcgYd0erv
         8Ek34M8RUaJxm/YjsYWiEsSEFcGRzDZI3qLwwMyXjt4I341608itg8YY0YYj4pZqRSaX
         NoJJ9mwDfLoc/tZvJ25JzXzw1xBdZqVgPTCIqcn3x0Y6DYcFU+36Xe98PMAz95g7DT+8
         rOtJ3HeEQXma2ZQDB0BKDIx24XGowCoQyNds0Vr4XwQd67IOjVZ4YmajnnDXECi4Sx3e
         jJ8g==
X-Gm-Message-State: APuU4Z+uzJ4z3LQ5P/oISJJRX9Wk5DegvMbeY2if0A3bVqi8o5gdFZjf
	NTiITlvQVdXXOZxwztdz7vJjaLZDTp4zqyF0YjhWexaETDuX6uPeC8BDw7wUpQyKKkoMeIlTEhs
	/NE+9bcAcPm9bojDTuiDyr1AYXNnHe/+TCfK8vP78ZSdvIM/euiCE/McZAZyipfsDHrQ=
X-Gm-Gg: AZFdTZe2qLneOWWUVMlnxkqdOkDfV5zz9UtNEADyii/1k310Rvw0Obpp+oXZyxA2/I9
	G5IqoeGu9xSi3cV5GeER4UklKlVX4Ypkk7h+v8YlDOKGFMjsDrvp9TdjY4zlXpASijWVtesuUbq
	RHpEQMCJ3quE/rW5PdwESQBRw1Ug8NcTqh+uZ7YszTytmmcc4WFpClG6QSs22/34aj//LzyAAkD
	fZX9NKF7GOx+oNS0+2JGviRwizZugA6/LCLxmWWm7NEA/cVfP154Rd3/7zHuj4KbgYhdGHtYbsX
	9TmJ2jzuaqqMgxH/Iomvx79NxMtdyxc6EN+gVLpdSmIx/6nFV1ge1ZxtgjZ6f9eF7HD9ZTFxHVO
	n7sYs7Kk0XSUGbvt33BNN5XZ4POn41dm3Hsxnc1DsG9t/LbYx2DmxT81/7xUu5awLYcAVByxIUV
	1Paom03sWGN/YiKKCy5VFH2GunxA==
X-Received: by 2002:a05:7300:c7c4:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-3856c4b839cmr38767815eec.3.1796249828792;
        Wed, 02 Dec 2026 14:17:08 -0800 (PST)
X-Received: by 2002:a05:7300:c7c4:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-3856c4b839cmr38767785eec.3.1796249828048;
        Wed, 02 Dec 2026 14:17:08 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm150545833eec.10.2026.12.02.14.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:17:07 -0800 (PST)
Date: Wed, 2 Dec 2026 14:17:04 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Suzuki Poulose <suzuki.poulose@arm.com>,
        Steven
 Price <steven.price@arm.com>,
        Sami Mujawar <sami.mujawar@arm.com>,
        "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>,
        Jiri Pirko <jiri@resnulli.us>, GONG
 Ruiqi <gongruiqi1@huawei.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Mark Brown
 <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 1/6] firmware: arm-smccc: introduce match
 function
Message-ID: <20261202141704.00003432@oss.qualcomm.com>
In-Reply-To: <20261127-firme_interface-v2-1-ab88b2d0b4e0@arm.com>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
	<20261127-firme_interface-v2-1-ab88b2d0b4e0@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: eDB7zF0DQb9shHUnQFCgLadpbPSOkDSn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4OCBTYWx0ZWRfX1gpa3FcVSTr/
 0Qn/kYO5VilloSgKqZysLN459oGuTQXFIrysyIaysLPNVwLsUEQlix8asHcPczkGgfvFCq/lMSv
 09ZBW6WHZzGSd9jqQOMr5JKVMGbmYt0=
X-Proofpoint-GUID: eDB7zF0DQb9shHUnQFCgLadpbPSOkDSn
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b1098e5 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=cgkqXNNdIHdLa1chNI4A:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4OCBTYWx0ZWRfXwit3IXiX9ajH
 VZeSSKyHtt8D85c8KAV7g2ZkvANmSy7qQqgbYtjNUQ2N58JwA+ZMYFkTcZzoUkHXtyO7zi6jdkg
 aTfHoIx8zZTKeZIQ37kQ3FmdF3E4d8JKCVAfoRxa/TH33gx9hEmJ4awC+GZFuymICN6yYoT7WNO
 +jIoGSYqlHZtbsYbt/dMuqHZhN6Efl4i142j9//aM7J1ia3bfV6CQ46A93uK3Z/34mghaRtuh1R
 fWi4BJiSv+omdia8yKe1r0YukmzKfdFxXBDo+XtIVEmyENAKylwHszxZGvQKx2y0gGldgJpd/pC
 aXcNCNgS9df2RTwCvM9tM2jPVPOI76buZZgu/6z3FcaOCkMi3ygttKx3FrjmsRhptDRgrmi0p0h
 e4q98VDtb+S4Z2kJdYIMFeDOwFbvi4JCZY2dhTGvRFX7p5HVMynNcn+jYFm/cYOod4KkUy1hTsS
 8P+zOi0cnxsy0ERXYpQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020088

On Fri, 27 Nov 2026 15:28:31 +0000
Yeoreum Yun <yeoreum.yun@arm.com> wrote:

> Somce of protocol based on the smc is not enough to match smccc-device
> and smccc-driver with func_id only.
> 
> For example, firme interface will create smccc-device per service
> and this requires to chech whether firme smccc-device is for each
> service.
> 
> To resolve this, add match function and match parameter for device
> which is set at the time of smccc-device creation so that smccc-driver
> could match proper smccc-device with match parameter and driver specific
> match function.
> 
> This match parameter is defined under smc func-id. IOW, devices which
> share the func-id should have the same type for module parameter so
> that each driver under the same func-id can check extra one with
> match parameter type.
That last sentence doesn't quite work.   Perhaps

each driver can filter first on func-id before evaluating the
match function.

> 
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
Other than that this is a reasonably neat solution.  Whether
it ends up flexible enough in the long run for all the crazy stuff
that gets added to the spec remains to be seen, but for now
LGTM

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

