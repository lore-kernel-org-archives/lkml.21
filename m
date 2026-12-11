Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994560;
	b=VXPvROJiyUKwHpa8EqmdwD/uRt1QEvk7UY7/xZvEsloNoCsKS6d+pt7J/2MuLRIQeYve
	 K4BnlV15l2dgiDSb9xHMhvFC2E+htfzNOoiulZGTG99oTJpu9CxOoBrjrZmabPmliMj2L
	 8dk1whKTZQKG1S5S2Plgk4S6exYyj0EZmUUtMO06mElxmfIJ6sACVDvALPRsX6t6Futmo
	 YfYz/BMnQrFyM0V4OCPHzBm52JQkQ8vqHihWd296QPHMl3gzC1dgd4Bt5JqLamDvCN2vI
	 tZqD6v83F2LYxX+Qf5egI96MMJsH/wQ8g4kRL2BJLfHqhrRP1QjILTcnD/W4VnsUWkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QgumG3i18VDD4u+zebLmGwXEGsvHJYiuVZtq9A0V2aY=;
	b=q3xUcQa3BWtCNcoCcdmXQABXuMV723OlDzIlOtjEYrc1WMeFCx2i7NOEj4PQ5x/EQR7f
	 rA0rod+BI+FIuRl/73ZwdD9tEDe+n+n23fvNve3yTSn+EH6RqZjKubqpLBmnz6CX/Gifi
	 JDW5QzEPYrcORheqbYwloSYfI7A91qd8B9fAfGC2Jr5MYoX/s4vbetCVXY25VvhzK+wNq
	 2mqd/Ec7J6bgAio0u8LAMskVRTzpgnwO9fG42epx91PqYw8mKJ4KjI73Oh4I/UMn3dG9d
	 STDVsfkDG8z0mG62gw/BxwB4UeskVW6F4/izl1Ugu/loGHH9sZHCOdrWA2ics06KZUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Iv7yZrJ/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A77kgI43;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F2F606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F2F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iv7yZrJ/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A77kgI43
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qDNY3115250
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=QgumG3i18VDD4u+zebLmGwXE
	GsvHJYiuVZtq9A0V2aY=; b=Iv7yZrJ/zAt6PE426IRJ1BLa83MI9qSJbx7OBaom
	w6gzu3+X/hgiVw/N7FWG+uWwpSLDxhycjcMV8PWn/3zl88jox5xoeNQjSo1OuZOm
	A6EwPkf0mGWqaQZ5XuwrOYMF/iRypBc4/T6oN70R5MBcIGXN0KoKi4SqmQZTggwm
	5bD2iOi1KB6ZSKdFYqGeIigqdPD10YBcFPPVJv3tLkc8XANXSAEfPrO1FVfMzxg5
	I2CNB6uFVQseQXpiqxQANCLKmC+6Mt1mDUFA9EtdPPZ085hTgJdqLO2bdpNS4Fre
	6X0Y2PPnaS4ocmbOTDYBUmcG0rVE3SunV5FqwDPXrfeeRg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk3ac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:09:18 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso265597137.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994557; x=1797599357; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QgumG3i18VDD4u+zebLmGwXEGsvHJYiuVZtq9A0V2aY=;
        b=A77kgI43Tckt+Lt+v0C0pFP+S25RtN1BxUhm2xahfWjFH3vfXifNimofRQ3yGnLF0j
         L8TRZwUPdkRjEnxLqaCLy/xRMalxTJ0tOcEAhN3Kxo3WUpWy9bcH1GxSyLkFgUpDIKt4
         L3B7n2JgaeIYrLRjVi2t00+OOrUhxtKveSr8pvE4awwVbdkjr29hdrtWk9pZbC69ABUQ
         huvDaa8NJiaYI7tGdvov2PeCEZYDuNPN5/37CbECjkEjUlIy8nRDLGgFqO2Ow6ubX3CX
         YUE3YMId2ZmE+DSLOw0q/hzxP7WYViWpNhug3W7Is/AWBEjrZ4BuEXCK+pJvmhLthU+g
         W4Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994557; x=1797599357;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QgumG3i18VDD4u+zebLmGwXEGsvHJYiuVZtq9A0V2aY=;
        b=2B9RCxMGVojlN6R0R9Famt+XuLY+bnxlHVcXmKLxMbD/M8e0YYrCCIm4tk1xPEgFjC
         6cmSI/zokY8S+3PFdy98Vedxe/9O+Sg/hJ0p6aflD4v1Oy47+B2PGVs6r123Tjyv/P8p
         JYaH/upaxC+VjYLPVfEOcH7jz8+NttxMjWoEP+Ggk6o4aUnb1LhZMHHW69Yi22hkhRx2
         Br//B4tVoQ49F4zFSsysq5yUB9T+2r22CEAtQ4WLb5z6dfU7n9IF+x8tT5ceRqef5U0A
         FrWOycLP7zdPQT0d0h1eQ7GwFpc3AY68AIgXFwiM0ZLA5YhLHEJ6aPcZEGepCkDfJlR+
         /RkA==
X-Forwarded-Encrypted: i=1; AL+hErH3E9wN/KrvxDK+pW6Mo/BAPjaXuhFy+6IvmCXgEfYVFEh7DWaxZSYAc180ST9+i6kNWcP0z9C8z4cjasM=@vger.kernel.org
X-Gm-Message-State: AB4q+uECualZI5s3aq4e29goT9qZV335mwV2CUGD9TxU6hiVWvhPkxO0
	tMnVajo0zNSe7lQXlT6d8vqITEBlXk6V9Wz7CaG8wg6jREgg3awWMoymMzWfNJJDzfMEH3lTjxT
	hvnQpB7hGvPyAbpqGhNPr33oC/uS8Y0VYbUmraMKkiZjJ5IBDogi207eD/O/tWO7yzHg=
X-Gm-Gg: AZFdTZcmZ9lsyp1E7fwqaPS4fzpY2BgNdz07rnixCCRCxeGfybe8zPhUnykTv+y8D5L
	gcnWfX0isvRH9h2416qBcfKcPQrZh7Bz8KfWz7DPAkjKz+onNi+bUzb3MNskoSTbfTgxkHv4XtV
	FyhdhzBX6O4kwu4HgKMgTv8oVHvrhzGaAnhnoRysMMBosHeTSoUiOYrJZmxZk4mxSFaQ7prCA4T
	RiN4cFJCtFQv+BgoEbGjQIe8FiUzgb8xUbzSe7w88cG1Xl1gDof2YK9u8POPE3VpHt2S/lOhDpc
	LDiHryxsJDhnpejg5H1iVodgXEptLSyTgC/FUW1VmgbYcFMHoZUVqDKbwwefN6gvlBtE5TzT90p
	STwYkAeQG6TMG9kepmDQe4+P1x+qoD7InwweYfyUnjTGJzuic0kFN2A2sMgegm4RGvffV0ERFsQ
	==
X-Received: by 2002:a05:6102:a46:b0:7ae:c2ca:8e1 with SMTP id ada2fe7eead31-7db731efd86mr1894162137.11.1796994557176;
        Fri, 11 Dec 2026 05:09:17 -0800 (PST)
X-Received: by 2002:a05:6102:a46:b0:7ae:c2ca:8e1 with SMTP id ada2fe7eead31-7db731efd86mr1894127137.11.1796994556549;
        Fri, 11 Dec 2026 05:09:16 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774f7dsm48365165e9.3.2026.12.11.05.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:09:15 -0800 (PST)
Date: Fri, 11 Dec 2026 15:09:14 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Jason A. Donenfeld" <Jason@zx2c4.com>,
        Matthias Schiffer <matthias.schiffer@ew.tq-group.com>,
        Vincent Huang <vincent.huang@tw.synaptics.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-input@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Shujath Mohd <shujath@outlook.in>
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sdm845-tama: Declare
 touchscreen as a panel follower
Message-ID: <tuhvlres4ybzkhk2xdlnu7gqdjmzz757xokvrcyj7tdbcxzsqy@tvcdpbn7qhnz>
References: <20261209-topic-rmi4_panel_follower-v2-0-726a9bfd2041@oss.qualcomm.com>
 <20261209-topic-rmi4_panel_follower-v2-3-726a9bfd2041@oss.qualcomm.com>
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
In-Reply-To: <20261209-topic-rmi4_panel_follower-v2-3-726a9bfd2041@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX7m/A41RGUlRU
 DgFc0/rlRJ1O1M91J5xcOtfcYVaONRk3S9WrTEoTEtGoGTZ06QfkhB53DYyyQY4q0/y98MeDz2V
 RgmW8ZejCT/P9yRTYvkks+MK0qwK526wOC5Lg8lcpUOvcRY9l0VshO+4hMV5jaZjAS5VTi+a3fM
 Ut3ovQyVuO9uLUBGcLiSb6kOEm8MDsa1KVePe6TRCSDWfP0xJpTU0uoppKSbvwVCAS/nD1uALxU
 XFMQWuovJyV+wFGz0ARaL3hOoO5gNw8rqjXo+9QDLJE0MhSJK+FdqK2YHZC1IgWni1Utird6bF8
 c8DGNxi3c+I4j23OpClcCOrP7rSrQjuMw+L1advQfePRD3EE7zWyNDeHpG1pqm27Qukkq0WcZNK
 PdL/IbLvQEg90KXKYOsZGg8bnEhWBclpILLroJ+g2iafutdNsVyt/8/gLcrEeCXAovFj75idZKL
 Aynryv2MARtrZ9Z4l5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX89Yb3sDIDsoz
 C1SJzy8Qvbprjpj1hEnXkv/NNsa0NUkgONyNJ99Ued9DHjH4ELh/PuqzI/Qzn/Rv/L53S5iZ74T
 byZKkK84ov/3mPWJfjYzNHnxE7OLkGU=
X-Proofpoint-ORIG-GUID: 0ueWw8O8kkSJalWn0TQQ1FFSlv9uVYGI
X-Proofpoint-GUID: 0ueWw8O8kkSJalWn0TQQ1FFSlv9uVYGI
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bf5fe cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=HB5U5TJZTutK8p45CLwA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052

On 26-12-09 18:01:48, Konrad Dybcio wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Currently, the touchscreen relies on the idiosyncracies of Linux and
> fw_devlink, wired up via a totally fake supply reference to keep the
> driver probe order in check.
> 
> Resolve that properly by declaring the touchscreen as a panel follower
> of the in-cell display panel.
> 
> Fixes: 3ab8216de2fa ("arm64: dts: qcom: sdm845-tama: Add Synaptics Touchscreen")
> Tested-by: Shujath Mohd <shujath@outlook.in>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
