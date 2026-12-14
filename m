Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265315;
	b=a5I+ZrzklqCa6FK+1nw3HuFaxJEQep9Ig+DRAjDf5184pHTCPN6ncm0ANiVfB2Syr6yQ
	 bqOQ3Lck4PZ6D80k+zg/GJhGeRR5Wpj1I8UcHUzaaUFx4pDgYPIF4UlcBIBqHX3+1ZpX0
	 ktOWzmYmOtDdEUsRzR+P08lf7XUaW0aqZJAfWdI0xV2AfR1zfD3xesyZ+BTiPfCeLqDL8
	 sJ2v6TkTzzsQ8iiQ37jksoDG2Wd0mJpQjACL48J/XKR2wmhQeUjpW6OqT4tNN65SiYKmQ
	 4LdWyC7Wo7RPDV8vVsO9qL7C8OfCvOWGIz1rzzyDB8BVYOOKV1RbAk2CLhZo7uCcwRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=;
	b=TOYY/SQeKdokJRUcR5FIvNjL6sqkhZ7225lwUBC/+wvBVLvrBMPAYLjWePoZl2BVZymN
	 F6CmVnkCcabUSTgaI5B4DW0zrdFcOz1LQXPMfYJof7Yh9gdc5i+iRzw9/jisrrYORgEc7
	 E56AcXXrWE5mzU+Az6dk1ouJRs95KKSQvNYGtQVkx160zr7YyKmHkGYvbqOOr7X6uRcby
	 6Khwc2Yq9owkt/LSOdZA/Wikp4SXDXf9BMjKBUpXg+dpMIEhFiA+AcHhSPyZZysUX+8PW
	 8zocQwN8zGTJfWIJ8gvxeYlCSTsJSMSSje9HxjHD6Bt7kMT6Vni7b1cSnZ3b5mNr0xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gRCWaEyR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DvIrXsyF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF37606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gRCWaEyR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DvIrXsyF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGArSQ701534
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:21:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=; b=gRCWaEyRB25tVbs0
	UFvVRQ0o4CbOVl92Oh15iBg3TIXPnenPBTHzPn3AndVfGjLPZ9WQt9Ad+pv4jhg3
	/8oS6Nuf6tGko02NCpDhkjjxLkGr53HauhIbbr5OTjFGquTWox2KmJrnT6ey0yNs
	3Ig5Z3RbdMyo7s8uTqREDv+ykgaiKZMhaO/fy5h+FgEHzLF/sMkrL/uYCRuUpAUA
	RQXZ8+JgfR6XJAWgu/HWDCxmtwAKGrmNS88Ifyeikp9YCE+eLzGbQpUTiD1BPo/v
	ezoTlNd0HM2GOyw+U+cCwy5kiHNFEtGu54N9lYWNs/0T6CTgoocHncPJM+JmHXew
	xcFsSg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2hsyd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:21:54 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8df6e0c8d9bso2061789b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:21:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265314; cv=none;
        d=google.com; s=arc-20260327;
        b=YMARQ+KnZ1j8L+0FhaHFLzYtn+9zYPofkWvzTxEHKQkqANz40aaVn3myU14vjPp34E
         yGhISQ/Jbj7AFTfb4aJkAnmXxRghj46ICvxG9ZJaPV5ZRvmSu9rwrgvDD+9QHEmAmMw/
         9rzi873M8yyADZTb669KIzdIhnYSlCIb1h1BPkRPsb06iFMmxwZ5Cp+WZjI32LNDonTi
         WWHsnsszlJDutzm9mdcHcnt7WjTxYFeQ64BtiBPLlJzubbByDwOGCXIkGDKfnsyU96zU
         k/nHjhIAw47WSMGgiNRCw7AjgGwu603naGr9qySZeF3paYcc1yvVltMgmR0YVEfCMmrI
         nzMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=;
        fh=qda1otysZrr+d1VN8JOIMVjgXzInOJeoKgBgnlSaeTc=;
        b=h4KM6erBglXHyq6Rk+UZocczEIIiUsXYSdHDsxs5p4KdmY03bLlafRHAD6e2QzUXTX
         e7QMsSjlClNVA4xSB+Wt313gFgcD1XRdgfSgI/w+Y6uIPIZLJZkmgD96wd8v/4j6M/QH
         rVS2A8cJbb5CO1pE487qOOSxlYJ1qbu2HIZJbIqHZsJbVRwV5DQOgDWN3nVGNEE3aKJ+
         DhRje2xwppJFBKPqMg0N1+msCcSyKO6y6DkOER29ouyj6sT8nx3D41T+Y1dVL588eieZ
         8Cz5QSJMH8m4m86ozGkDAdgPCeAPvS8g+/KCHLIAJNYUf9zVuWwQGOxM5x+F89t9znL5
         Gn7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265314; x=1797870114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=;
        b=DvIrXsyF9z7/qf0OwTX920YrTJMYc4T1woZqH0UCJzYN/N2LsGERAiicm0AgkKese8
         witxMpH2YGBB2YV7nEicdjHY9I+aRXlwHJ8V472prfVhImdoQsnxHXzcCe5tbEb4Ngd/
         FT1+qjGEcZ35toy1x46t66Lydq4pIKSUyiU4ZiyGEfjQw8yioIhDu94/5dcLSwnELyfW
         whxAO1o4rBvqIOis3lTHPW+sIEjM1a/1eIYNdXrk6sqUIa9NBkmVj80orgrQtvr3zzZa
         fC13N/+jjXVlCh17bIj6AsNmxmjCSLPmmBGagjdwj83prjmjBjkHszJZWu7I8kBdXXS8
         1vXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265314; x=1797870114;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=;
        b=Q3zwY4786bRcOU6ys9WPmy0idiA+Rpiz6dRM8Tl4SSHrm/3avJDPP1aX5ucS/UC2KB
         GNIH3iCmaujYKqX23jdlFKEss3LrwMDkeDqZOPHP7LV+VDLwFt9g6t4z2SsWVDLjRh/j
         Bdfu077gmBdvaxWxCgRU/m0Bs/mzBEGI8ifRKjHUDZLTgCSBTUSfUySOIn+30EbEQlLm
         0PfSWAovYRWD3kwp/Hkc7EFiz9uAzllFKpHBJWXutYUtMcS6RZRyqYVQXZNnmtaiwucB
         x4C4pFQAusG8aXrXaq1dbRwFV91uLAB9IPMsMzvJwfQt0PuHGiG7Ixv7ddjtXMPpCO6o
         0KFQ==
X-Forwarded-Encrypted: i=1; AL+hErEiu51LA2L1qVrbdNOlLxyeH230qSVMQ9LOg2DcBfRmXibLo8ZumSkfa7Cihk/TuhAXBPVGLcbQbByfXHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE3qfnLHixrYs2drcIC6jWyYvoCzXW/qJ2Q8V7Ec68ebOV0TX9
	eVe5I2FdpayaS+CsD17Nhpn9M45LVlR+2BQGYNoH5PcVwW2ZFpNPbwqbA/4YIz6BxnjzZba4khb
	+278YlgbqWB1Ti+M7X3cl5mKLjp/1R9inykpYsnUzwW31KtaEzyupvHXhJVH9dFPLLHTkIo6YgU
	3eZRV+mQ0+XJzoRdbljQALQZDK2NqXX/Qd5shkjxSzBg==
X-Gm-Gg: AZFdTZcemANPYxbJNwip8z7SwTPQKr83mRfj+NHnMV0lLAPn1pG0XbHwQRfmMQTpfi2
	8wsARgvnOXOhCnWAb3bof89uK0NseLWXEQZl6yw9wCdSi5LEHSpGKyuB7dTW6huMaLIkF/s56rm
	OhoVVpA+dZ18W2PLRGpJXcuiIYeQTZLJX+jB0k2t5NokX+FEyARYblUkEAk0LYJBXMGhQ/
X-Received: by 2002:a17:90b:5348:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b8ea0242f3mr5461963a91.24.1797265313918;
        Mon, 14 Dec 2026 08:21:53 -0800 (PST)
X-Received: by 2002:a17:90b:5348:b0:3ab:36c4:b4ff with SMTP id
 98e67ed59e1d1-3b8ea0242f3mr5461939a91.24.1797265313344; Mon, 14 Dec 2026
 08:21:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127163447.238-1-shyckless@gmail.com> <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
 <95c1b75d-cc0a-4c2a-8ebf-f22cfbd0b858@oss.qualcomm.com>
In-Reply-To: <95c1b75d-cc0a-4c2a-8ebf-f22cfbd0b858@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:21:41 +0100
X-Gm-Features: Aa3M54qLK4I-H5YxHGSsKxlO_xwbuNv4_OjadZKIMZhBI4Cu1Ya5M8KfzIG987I
Message-ID: <CAPx+jO-VgPz8KsAVrpFmnFsRe-Q3uRUTwJsWiDhK1Acji+6PCg@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume fails
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Suyuan Wang <shyckless@gmail.com>, ulfh@kernel.org,
        adrian.hunter@intel.com, linux-arm-msm@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b2017a2 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=ODyHzLV1j5T7wX-j1DUA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: iAZPb-XAYeHGi9MhRmm0aXVWBl8YWvn1
X-Proofpoint-GUID: iAZPb-XAYeHGi9MhRmm0aXVWBl8YWvn1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXx9gGC4X/EaG/
 cRfIZFFtLpNS9JFoiLdxNE7cOye4tqNEpvz4l1tFflFUo6eov2PDaldYazgdFKNkRcnA3v5nlHy
 CnkAmGhugvKW+zm6H94rdBK/KUzhEWdlyoBrg7Bi1hwN1I7XIecn+Br2XngcmnIInNhxPZ8AN8A
 m439+9FX3PRhLcpyNKY8cZ/xhpVBAfD0IkbRthJt14xUPQGVliBakDDC1P6IUL+AbAZzg07r7Dq
 g5kgJ97i9CA55Ro/9nXMryTCmcosPgh+q9XCjK6ZeYon791vApl6FMVa0hl0cAQThaHMKmqtWjt
 CPJHAQVvxTlc/C2NxxZVkCTy/44xwgN2CQd8wr/qUl+VR5IzU8YwoxVMkWUu6bvtzRO/zLgLzMK
 TfAKfdw2ZvQgjjMrl1h2YFWFVqvPcqca98p5K4ZzP30yMuuijh4r+cD7lJ6psUGUTfC3xlns/om
 Ah0P04bchaNZ6lDN95w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX5WLfc29tvfvr
 XRfu6qT3MEesi72zc1/gtKYk4tEf0vSkYHkXMspi1QhK+oi55M7pqkcDFv7Ehxj8uOG6xUL773E
 VG46RzNXZg5MvwHhq0jFr1vOknKwDSY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140065

On Mon, Dec 14, 2026 at 4:47=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/14/26 4:16 PM, Ulf Hansson wrote:
> > On Fri, Nov 27, 2026 at 5:35=E2=80=AFPM Suyuan Wang <shyckless@gmail.co=
m> wrote:
> >>
> >> From: Suyuan Wang <stevewong@hust.edu.cn>
> >>
> >> sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
> >> the SDR DLL config or resuming the ICE fails after the clocks have bee=
n
> >> enabled, the callback returns the error without undoing the clock
> >> enable. On the ICE error path the OPP performance vote also stays in
> >> place.
>
> [...]
>
>
> >> +err_disable_clks:
> >> +       clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
> >> +                                  msm_host->bulk_clks);
> >> +       /* Only drop the performance vote once the clocks are off. */
> >> +       dev_pm_opp_set_opp(dev, NULL);
> >
> > Please use dev_pm_opp_set_rate() to be consistent with
> > sdhci_msm_runtime_suspend().
>
> No, please don't, that API is horrible and should be avoided, as
> set_rate(dev, 0) drops the OPP vote, keeping the clock ticking
> unpowered. Here it wouldn't hurt per se, but I want to get rid
> of it some day..
>

I totally agree, but I favor consistency in these kinds of cases.

That said, I am perfectly fine if there is a preceding patch that
moves away from the set_rate() API.

Kind regards
Uffe
