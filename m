Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880220;
	b=MNTZ9F8c64Y26SazWuJy5zq7pUmTQFR7mBNMISRulkM7Pgr1gCL0tlSNJ0MCSQr9F7Xc
	 ZVKFxLm0cTYEYIsj/WZwtZF6/0ciyvI4Vw+NapC2VOY2kC/Yp/SLu9X2DZh+WqISmOdBX
	 W0beGleY6upWmo/HdOH70h5mu6z4IHpqiaiQMSwPAK7GLvY7Fl1Yhq+8fyIRswsqg4ck7
	 +9QMWHIsENevvb1diC4+S0/+4vUtvw0ViQ66tPJ7wW+wJOBQD4/XCgk75LNzqQHqyQvH2
	 1cuokbuIoh0Bg5HKokbm8u1DDoailCb1WaetStyjeskxsrqFEp+W1cD0qKszWK9SnVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880220;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=;
	b=YdIo33yQCOgBcuD4qvgOpZvcaZrnNZaJBF/MBMLi/MJrLolYjnq1XlSqiGS+CCDv4WD7
	 /jZfpVovLk9i+2FxwSSMtqdNs/nDUObL1F50/IQgbNSTf8mH53mMfgLUpDxhPkM1+OaGa
	 T8JOQc3rer+Z2Q4IR3xeEfE0bE1GBivfxN2aBtiD1L5fQll+egpDSlGUWBtoV2zkLT4cc
	 vYq+ZuEMFZzP7Fut/Hh1AAvyr7W7CZugwtDd8fZIZkQImlKLt7GOv6LqRakhf9IaGzCdJ
	 bN7DSSGjqKiWzbRuxKsh/h+/nL2lDLGesWp0puGe5Tf8wRYZ9a/OPwRBS4rvc9cFshQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CBXsR2OT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QtL8jN01;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CE2606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2CE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CBXsR2OT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QtL8jN01
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LLSos2114847
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:23:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=; b=CBXsR2OTUfe60eNF
	muIG6woK9OGOmet2aunkEPwaaF7/xojEHQGmh7gKU4D5mt+vg/MPjCF2a+nO9Qs+
	lz8uckiKdQOUtyHTmc1Kc3PkXShIvij58K9ZK/jFxk5r1N59lDcE2vzbsux4i8ly
	4fbooKU2HI0e6ZbK5fB/CZJ0LFdfyh7Bav8DUXjcG/C/tnnLsf/dtABcsFATSY1O
	84g2ELcPvsLHm93bDNnAnWYPaWtqgznRysqItKnI3c0L0MSx/e5nkj2CYmWd8Jkj
	LXkslpBFyiEMk7aXWH/JfTv8IG7hmp1ryKSPhdD8JfUjkGnNNHBi7YWuz0dafgE3
	18Jx+w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8muk8ks-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:23:38 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so395936a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796880218; x=1797485018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=;
        b=QtL8jN01XRiX0KmydqAh1IuCt3XLNVeNgc2miOdf/Mf9tijRzw+J0QncKDZyejciWB
         zpRUdDPXqP9LJjAF2afu8mxS37+xJe7PgOGA3E3dcUo86P4rzszcaG7OSzb0S7ZVGGCV
         1eXS97jaGnqVJU6k/Lv98kn/LLf0UXFF1fC/C8cwjwLZJMYVsjybJ29fuBBep5bqZ/LY
         hUno+WT1vNFEHMDwxMPA6oDPUPDl8IENHqIZV9gXmfiW91H4z3b0Cuh6k6fAicvSdU08
         h1yUPBBo24NX6kK7O843cgOGzc7+9Ex2C3LGcFvF5b150akgCp3tBMvRD/XTxXMa12j4
         a8sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880218; x=1797485018;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=;
        b=e3Bw19gsav2mdxMjKa++ahTB4DyE+lN7rJnQKU2WVZBPONDP1Lx2hj8A9RZnC18QaM
         UiY0z8aaMDVXNHI4UK3MKchxIrNtE+nAgul1r6J0EXeJYct2a39qW703ds/u62DYuJsn
         HiF5x/+TJQZM9ddS57pg5MYH0CT1Ug4L4R6x3uWZWHLoxuPbUsWct0QWYqdczu1H4KG3
         Q3Inbx5ECwnBRyc/6pNq9RczxsDSsDhL4ROGQP/+3pXMA3bJaP2tuHDkUMP3vosiX5wr
         lDWuET3dER8JZZsbbJQJ4WXFTAlZRLGtdIWIjZhAhltTJwBbhTEI89zk0v1ZDh4/x2ZC
         zYtA==
X-Forwarded-Encrypted: i=1; AL+hErFdVZ32dP8DC693IAZfGSknsNkPh1gLK5nqP9rAeYrINTd5UaVD1vz8xn6atv5kvq7EaoZ51toHvjmUiPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfruMlUydc9Gv482AjFulIfHBGXIb3Gxf3kllJ+1ck4RtB32Op
	58CCALZEXGJ4D5aE3A35wrs+J8WEuIu9pjNEv2E3ym+753P25n2ehZkgSqlmZiuwKK+0xlPmWVM
	oHg3kdWOnrUuFIxind6ujmWUwq9emMCySplpyDxOCzUoeVWMzqc9l7yrwNaY2Pnta5KU=
X-Gm-Gg: AZFdTZcf8MrhAxygLs1OlnPk2fZrKJO82nz4Rq232kA2sDHo/gaM9QUabEhPocmgHKi
	YRp5mWp9PUb2whWGOegQxSScnxD06BuYU5+w7MoVK9c+0ipN0oh29GFClt9GYqUn99hqU2dh2Rl
	tRde0LsW1QTKxaEe8ops1MU4v6yir0msVI8L+T2kUwnqKwneMETK4DdOMOyGyCmNp/ujI2pX4ZN
	M/nu1Ucv5sHWYp68P7B5Z5oxZf1BOb9EEGLVUxS8bW+pi0P+2ROLpc52/GHiqaXdKV4pKEarNIl
	M8qa9rKLYrC4/oFrFXtZ1AnnvAgwbDOcyCQOsxi4M4JkXekdojDvlIfX+nrdthlFvsZ8z4dgSSo
	+B2jzczwZ9MAUh9C9eHidLZZGg1yoRW3Ea7/uAeshtSYszRj7EA2IoWzJpu0L5D1FB5mjmnW0ct
	H6ipy93+g2zrho8g==
X-Received: by 2002:a17:90a:38e2:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b890a5bdfemr1909394a91.15.1796880218301;
        Wed, 09 Dec 2026 21:23:38 -0800 (PST)
X-Received: by 2002:a17:90a:38e2:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b890a5bdfemr1909378a91.15.1796880217787;
        Wed, 09 Dec 2026 21:23:37 -0800 (PST)
Received: from [192.168.1.15] ([203.212.209.163])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f803978sm1054562a91.2.2026.12.09.21.23.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:23:37 -0800 (PST)
Message-ID: <f4da159c-ea4d-40f3-a35e-fa6afb1725fa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:53:33 +0530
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
Subject: Re: [PATCH] remoteproc: qcom: pas: Release DTB firmware after load
To: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b1a375b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=VoKiTeCIJavVAOBWSpAthg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OpgpJtwNEdfdaaOfhYsA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: oxdOUetzIp4H8sPGcdetULjGA4iepCdf
X-Proofpoint-ORIG-GUID: oxdOUetzIp4H8sPGcdetULjGA4iepCdf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfXwpZdFXY8iijP
 NLva0X6h8/9YNTTtfac3NezT3pmAUCjKpZeHe9p6Ogbt2YSGNWudUqlywfxUF9ZE3CF3/Ym/g+i
 70xKRsYgTYjGhz0cDPQj3mshRXQ8plM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX/vKizx8ELNpf
 30cr2xal+ZoSec+/8MP892vqS0QjdzBx3qbs2OIwislOW25qjFfWphw0rpYkB8RFxhBqSZlNDci
 r9G2SvinOSJrs2U81kvP627TNWSR0oUB7yiTVck5p2IEFUhBpIYisc7L9APTKJyrxbzta82SZJx
 G7FHR+GC3EfbIvTupfDUHn9JUADOK3Yh3v2nEe5MnvopHi51rvDi7/XIJvjC41HOGpsrlCunMOM
 GCMI+Ux1ApeGqqTFUA7JsnUdfgd8eHp0vnB6molGwiSQ4QOVBrxgCEGE43mba/fwe8E5RvYUbpq
 PmKDuzbiWX0w4XQoyK8I9CotZRuazlrA4e8NYMzspvgRksbc4W3MFmER+vJ99P3T9L6xOzCKzKj
 BJ8uivDYvYb5n2htTKYPEzfYYxz5Yabt7aSWzaf2n3Z1fjNSWLhjOAsb0DC31XHRT6SE5GIBY88
 YEv9adCkA4rWs0IfgYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100021

On 10/22/2026 8:24 PM, Anup Vishwakarma wrote:
> qcom_pas_load() releases the DTB firmware only when
> qcom_mdt_pas_load() fails. On success the firmware is never released,
> so the DTB image stays allocated, and each later load leaks another
> struct firmware and an extra reference to the shared firmware buffer.
> 
> The firmware is not needed once qcom_mdt_pas_load() returns, since the
> metadata and segments have already been copied. Release it right after
> the call, on both paths, and clear the pointer.
> 
> Fixes: 29814986b82e ("remoteproc: qcom_q6v5_pas: add support for dtb co-firmware loading")
> Cc: stable@vger.kernel.org
> Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
> ---

Reviewed-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

Thanks,
Gopikrishna

