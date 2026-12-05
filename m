Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508309;
	b=J0FTNV3TJDegS6L3dmdYZ0Q3i7u6bnX8pxEphFUsQ9RjATQBVxhhdrWw61635pQ1GuFY
	 QQDBXIwvfHUV8VKGDYA2lMxfjffR8mg+u+XQpJLY0Us/d33VrilxGIHl5e+uPkexIupni
	 3Gtly44XUKAvDs7jRInLC8ZT3VnqZQP7t4WNaRUvDGe0fCuyJqWi7EtckIJ/rNBOz/ykJ
	 9lVX1rKwQPoz/GiOM6N4wHU7cb0vpRETiQwNXJ67/QDMmEDmHPMiHxqB17XysTdiBmqf2
	 6JX7Eyg5tx4JiKnBzdqpiBl0emPdmgwe1HnoGlWD0ARv0lMfX7PeKNx4q6y+hB1F7bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=;
	b=j27twDoDxM3CSG/PSEXgAaS0uO2imuW4aFUTrG/kuq+mhHXeKqfCRu+j38kH0MzCtldF
	 zJu7JH7ilwBwZn0s0GQ5mFj++2wxJPVCIbUl21BZwE2x80m9CLFiQyifSRsALSESDnU92
	 14rqL2gnW8VTVXpx/yXuIzclBVAbFb8EeQaOaUa7GDU+ARBC0ayG2sscsj7LHA+juvCH5
	 TYSsd+hDokd87P30WhCrpZwPhXceIA7n6K7OCKyQ9CrupdcX0oC9iv6bhVcySTGwIyFTF
	 5yZYFTBBCM2CSi+1LEBFCMZVYhFnl3zB3JLqsL80WTYdBsrvvCZ0Hzw79a5Ln81YYxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYScxxBs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kriB5hpV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3667606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3667606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYScxxBs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kriB5hpV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K662m1784323
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 22:05:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=; b=XYScxxBs157pT0Cz
	IuYZ4INTKZAF+UeV2W/MoTScFlDcfnz4dBsZWhGSSq75r6M8HdpMvEpUpJ2vP/yI
	3inLXZNFX/9SFRN6+ldl8YFcgPdVz7W8DSGdeVrfpAaRZrdlQGqjUe1ZpBSpAgDI
	EWywbn6wfxx+OTNuvF4AMSFETafZWLd44xbSJa0+aEBz36z5O7oVP7kgfXag1PN4
	E7qYruZb9MvBgzo/j29FCjvh3f3O5L5vKcEIvOdlUH/tehr6iodDzo2fPlTyRE8t
	2HdaxvV1M/Z8+40G06MTHUNMy2FWLIgtrtL3JNfGCB1hQEmpVkPKGSxdMdZtiMLc
	RM/Acw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8a75e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 22:05:08 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e13604fb3so1478985241.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796508307; x=1797113107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=;
        b=kriB5hpVNoDYi+nxNsoKxDRIhfRIgniEwVm8ckLUrEtUcVcpaV52ggFwvViFcS0XjC
         JDcSauBrcHN79mR0pTZo+6XZ9z8m5uKgwZbYgNRBp4JSF6veposGxZ3JOxPH7c452ig1
         pMHUDiWd/Auy/Ai87zi2lluyP0VlAbP2BzxWRBaceFoUPyS4vpQ2lIwd6FGq7HIAZsIz
         084jBYM1QP806N/bn6ZTEYX7KYKDor2oLuuPkgMGhG4tfNJYUCdchVEK4MOg166BHmnK
         A6giougKUh5orInoX/RVFFoXvXAR1Z4jWjw2fqs2q9WIYeFxK9E9qb0xJofs6bfgtGi/
         HJlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508307; x=1797113107;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=;
        b=YYt60Hqf6JiMy3ZBdQXDv5i2/UD24jtaEmECJ539z0IHC9kWzEyQ7aORvbnRJjlFHR
         epon1WfEt67Q1Af3eIekbWRCPbKe6FH+MXx0l9A5oodes+EiBcYyC0ZDfD7Rqg2NT6Bg
         Wf3r6DwCL0Es39SQua2eGoeiwRHPBc7dU6KgkZjKKHw7TeSVNniQQjulUAIryAQe5uxY
         fEQoz8PE+rS79xXaCKpgI7LC7DQHpUOReSV4COjKbC8SOHZNYwho78j12o/kRJ2SuqM0
         rirgmyZ5DTZx+QoVLBkHjQEEfSqkeVVhLCeXpEabhGBYdYxOimSkjJENxmyS47J8Ym9d
         VNKw==
X-Forwarded-Encrypted: i=1; AL+hErHKwe9m1yxa8gkaefu3Njfnx1Yo5kH5DMFrr107QPJk5QMKgGTmxkHp0FiEWfQoZ/T9GK5DUnmHHOIV8sc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhqGanexrjvqJ7BqQIYN+EBHQ3PmJINoRrzT4L8IeLss0UOi/d
	XVmdKltASqCTe9q8fRCV/iNKVIDKLQ0m264SBOTcDxMBYXhRdBc87Q8FgwBhYv9ChcQodNIf3Du
	VmO5+DWDEO1pD6pnPBlvYBQlhmTYjZty8pc4JV/kodt57MnmAFGYHA6o7iVPgcqV9kr0=
X-Gm-Gg: AZFdTZcVCliz7o9CB9AW2ZOPXXU7ct4/RdqotZm1IHZFZcR3gKUhMD0mBXUwUigSqYC
	q0wOeTD2Is3szHp63xUUnYsQXFSY28gb4aCDWSx3+z2iVaK6bBg4fjS27OUfXzxuju17BGwHaMT
	ZoFEnrWJpri7naaJOafWM7VBfNo7NlpgwiG5n0YdtyJtgc7qrlmp2tLSWGHqGWdFis3CP6bfwoj
	a+MU3odD/xdiJSGK6W/EUgAV2f0HQcItVyoEUr/suxIbY2kx85814RbkCHdXwMiDIesCYj5YZ4f
	kD+tBPEEhjc3H11FpneGS3uebEllIuycCbA8rXs/EFHD146YbpuH6f++2R94WUEQJMFyLFmkb7R
	oLzCRlh9J6YzInCKTyvPKm6GqOvIJ1d6dRsT1OVVQdWJPNu/BxVZwBqFNsk+r3ixb2bV9pdA0aU
	4=
X-Received: by 2002:a05:6102:5121:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db10b17be9mr140253137.37.1796508307027;
        Sat, 05 Dec 2026 14:05:07 -0800 (PST)
X-Received: by 2002:a05:6102:5121:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db10b17be9mr140220137.37.1796508306453;
        Sat, 05 Dec 2026 14:05:06 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426821asm12998462f8f.45.2026.12.05.14.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:05:05 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: abelvesa@kernel.org, peng.fan@nxp.com, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, Frank.Li@nxp.com,
        s.hauer@pengutronix.de, daniel.baluta@nxp.com,
        Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: kernel@pengutronix.de, festevam@gmail.com, linux-clk@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Florin Pavelescu <florin.pavelescu@nxp.com>
Subject: Re: [PATCH v3] clk: imx: pll14xx: Fix potential integer overflow
Date: Sun,  6 Dec 2026 00:04:59 +0200
Message-ID: <179650806958.1763228.5699169277632432327.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261109134032.139050-1-stefan.ghetu@nxp.com>
References: <20261109134032.139050-1-stefan.ghetu@nxp.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX14INsD0Pn+aV
 7DXZ/35oofPWou9dH2sTr5nQ8dI1kX1kN5KUstO8YJfpjlh/GHcPrD4vQAaVH84Pbyn7swnFYXk
 caYPzgovYac7D5ou9AvcEBYI2JVGAYQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfXyNt9AhBF+dBf
 7XevAUVR6T1aVRkhIqeODAnIzil5Eo0V8XqunXE0kv4Y7pjWs6ZwIN3MNU3yl12S2j7uASxWDmp
 pUKQFUjOCthRFYV4YdZicCsLTEzsPh8NS5HDsRodlSORW0jNztS7KumnCN6MJW+T4tksDzlDZiU
 V67t0DpdnUADTNlXBYZPmtey8hpsemnBASpcX9Ka31wTzf1aM9Us7KWRT+hRphmaSXHY5Wptkru
 jL66v4mkZFwJZFQ0oyS9XP0LR8kdGpONRCgpSQJF2ZGfr0tREXzaN4A8ROVUyUg6WLmhAtIvRJm
 yz6ZUNtD248OiJ9lGD8lqfv0ZI/tQ/T/VcqgC9/f8FBflbFfR/lRfaMWczYwKLPFWDL3WUs6a5t
 OcLk9VdkEPdEllalWZa4kcWBmDU3Dg6ITKI2EFCcwPhe5IsILW6XyUpZwRVsmbeHarggDohRF/r
 OhNgOeAEAHQUzv63R0A==
X-Proofpoint-GUID: yD-_d-q2cW-xVH_0QFo_LiioOAljJ3Vr
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b148a94 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bNxPa79DB6-aC-XuIkIA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: yD-_d-q2cW-xVH_0QFo_LiioOAljJ3Vr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050087


On Mon, 9 Nov 2026 15:40:32 +0200, Stefan Ghetu wrote:
> Cast to u64, so that multiplications and additions will be done
> in 64-bit arithmetic and the possibility of integer overflow is eliminated.
> 
> To silence the Coverity warning.
> 
> 

Applied, thanks!

[1/1] clk: imx: pll14xx: Fix potential integer overflow
      commit: 79114a37ce4751d295d30d04121474fe36f019d7

Best regards,
-- 

Abel

