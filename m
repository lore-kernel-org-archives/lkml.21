Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847348;
	b=kfwx4tCk7g3jh50e8lvE+0tDysnYO+G+nV0E83I7Gyp6KDXz8i76W+7hQEK1E0g6S++9
	 w7KG7HXO3udB3H2TkEwdCJIAx8708YnN2Qa4Q0yuUkjxWdcWMyxYMGHLi3bZA0dlyKelM
	 skWlLMks62Lu/2e/qUyB6NngfJ2C7y9SxC3+wjPbiN7Nhv989lssHX0Zf5DIldcKiIlEO
	 uKwLUrLLONUfncxkDTOVTSAHtQOW7EHYCSw4lW6khQHWLPyhw4okON1ZqVoBSwCcu4ycg
	 oCLvuaAlOaQrN+mzTeBX1k9qeSNMPcIBod9OhDnmsiHxblEIso6Eq/rxjoEzJquzqow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
	b=PyaI1f8OAO3TBDuajw5uS/ACRkxsIx5W5D82qP+dSR4nQWBv+KRPrNscnx6zK8hLlwzv
	 BCuIryAmMIQYtLkToi8oHONEf+RPXoeO3Bxyzv6qjunpph1ItL+qVOUN2A4/ltfQaIYrA
	 uUpBYSUgD6Wt2HToWZeHd4XgKnOKVzEU3f/Lz+ZCKiJ5c5+gWGgJX8rB26AM2ihIWK5+g
	 Ej9jjdU8d2WOVb7VCshM+G+lfnx6sv2desJQHyyOPjoZ9u+Atx8oGu9hhXQr35Fw15se7
	 oDYN0Ya2DPigohnPauMDF5qlDf8bdpWth4kAF3TrmA7d9ZddY1PNHxI99GzT8MwFeLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZDUVgZn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy84vHeH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D762606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D762606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZDUVgZn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy84vHeH
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9oois118779
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:02:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=0CNGDPWbCF8
	fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=; b=aZDUVgZnHLi6xdZtyzoROpyxJRh
	aeHeGt6zo0rXWPrYUEbJCtAc6+QhNisxLTmrpS7onfzgyQF1W1gbs/NQs7rsmNY3
	IAqbud/SjjUZI0yDLIwBUyQFqRf3jVOInVoKGvuCpX7tLwBORGXxdu94ECcCzlGD
	iwP5KlpJ4UDf4aNX7N0ghsJtDcKmCX5xpc2F5mclZE3mmpfgvBqIlTx50wq7iFNS
	fcBmuuKPUaGp2kdJgF3/8txrMd4+VPLDsAV13Gij4AlINoPbax9+3r3ujfPKmi/m
	FPdpKpO0ZmCyphJPzA/L6uBcQPoF3aiRW0+jkmNBzKzeHZyYoe77mK55yKg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k5jfp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:02:26 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa9a4b98fso214214eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797847346; x=1798452146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
        b=Dy84vHeHUFrmkqBAPIK3loulcUBaO1e42cg9EO3T8ILRQaLhiR95VXIYL58BXjbnSV
         Vojlx/ax5QmW7Y3C18B5PFt28Iad5cVWYotFLnXjMoNRS33+bvyLTmEzN87woGO65NpD
         nbJYk16BiDk8FJKJZG7oUZPInoB1CToka9jp8Q+cH7bSa8EyHXtq64xDDQTN7DJL/cGN
         UB2y4Xa+8O40M0e4YMQxu3aUtzz8GB8jjZOBF1uUmpyeoB9zJpfuUCnpdNkdHJpKXAKo
         v2xGgeEIbvgWPftyjPywYzLUU0bRV2gAeQzGSAXbUeWTHSeJk01o8juESEbBAVjEBo4V
         SHsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847346; x=1798452146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0CNGDPWbCF8fUKbK8gSRvC62bIHyujAld1Z6r8qbHHY=;
        b=Ro/0afTuqcsHe1omtAF8gnuFIBlOlPCSZdK9ZlXiPhI3emjHacjysXh9p3TXiGAFXp
         LcNpGWejnke8sJ9xw7qB89KlJ/V5JqkHrA89acYHPfnYfjPGnq8mk/5nM/z1Uc6FDyLW
         I6XvoXbfEkRaIicXyoQGLCe+Gvd8DlN/o40IQGp3FQsQBWhj6GNCscWG1cxG3+ZnwULS
         2Bt04rET1pODa/JHKMjnkjlSjku9LB/T0r9OJqiehugA5Gl8xeR47ZcpJIcg5yLp6ZHk
         DdIDQZNsZNehFMyhFY05vCNdP6Wa9FjdZxdmJFzTORcTJxr0ihiyFAXEBlSz6gz6duB7
         SYYQ==
X-Forwarded-Encrypted: i=1; AL+hErFdothuFmzVdh2W6SoRSsAMv/J0PutJMqE81TKPDheCU4iuEBSpcnMYOnaPbsW/s/s4bPQHGjIrR5EA/7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXZnHmDu9fNbl6CmsbX4rMgiCOmAOuxatjuoN/OVyddDneYOZn
	t4Tvdf9WXFpkNFIGruQuDeJlAB/DJ8fKLxWRscM15lumjEZLEDk6V8EPBIQskI6PTjEOFCcwE1n
	VR8AlOhWo6nJp2z1dMSnbsEagNLL0rWSdEDk7k/1k7Bq7J0P4li//xuvVnEMvpYaLt+E=
X-Gm-Gg: AZFdTZfaESJHMnLu7Eq+6zW4w4muKgxLJBTrJFomtkmIAJiM/oYLehpSOkij4JlnCH5
	4423BfMTLF8uJrXwle2Bo89EbUfyJbC95YS9PSmW+u8YU3vuRiBKQcY3kRbygTiEjBBheMet2nc
	fKDvraImBnNqUDhFvUtk5Dc3V5QlZyCHQ3+NcyiLJT1r3bdUwvCnokgtzkpdE0PTTh9eAJD1i4C
	iuzw1fF5zvyFIH15NtBMSqNEjD8XYyLopbf2ekTBFb9fukPYlnkdVQwMUmg+/JjpEnm10APcxnE
	BcyTAxGM6yD5KHJlmnhbmOsXlXaOcH8+9N8BctFZRa3+O15Wxgb67dcFaj8ovzOC1URn1aP55mU
	mXFnR1sGa6wcvoVxza/L/AtuSHS/AKEJqZ7t2itPQY8FoQJTuUq9bX90KBUlDxepEyFno7nb385
	NHwwlGOGw=
X-Received: by 2002:a05:701a:cb8a:10b0:1bb:9de0:25b5 with SMTP id a92af1059eb24-1c14e9cc84bmr8089915c88.2.1797847345945;
        Mon, 21 Dec 2026 02:02:25 -0800 (PST)
X-Received: by 2002:a05:701a:cb8a:10b0:1bb:9de0:25b5 with SMTP id a92af1059eb24-1c14e9cc84bmr8089866c88.2.1797847345333;
        Mon, 21 Dec 2026 02:02:25 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm22411882c88.13.2026.12.21.02.02.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:02:24 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        krishna.chundru@oss.qualcomm.com, rahul.samana@oss.qualcomm.com,
        yepuri.siddu@oss.qualcomm.com, vivek.sahu@oss.qualcomm.com,
        quic_chezhou@quicinc.com, cheng.jiang@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, jinwang.li@oss.qualcomm.com,
        xiuzhuo.shang@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com
Subject: Re: [PATCH 0/3] Bluetooth: qca: Add QCC2072 support over the M.2 auxiliary driver
Date: Mon, 21 Dec 2026 15:32:18 +0530
Message-Id: <20261221100218.2834257-1-wei.deng@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <trkehvcb3j6cjtkevr3b5ofscft5473i5m4mjavdot2kgln5pv@levjlu3ywxwy>
References: <trkehvcb3j6cjtkevr3b5ofscft5473i5m4mjavdot2kgln5pv@levjlu3ywxwy>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX8oBzaAvbP+EM
 JVQYf632L8oNcbt00fTUb6VkU4egE9OhUo/PAJ5uMc+mkycNebSswlPHcoHa2IwgaB78UsOkyPH
 +nb6iXrQQW96QtUIipngDvyKONyRxPQ=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28f932 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=9S7KtYqORQ4VMwPDD0IA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: oAt7AcBTQOEgN4IRMuf2FeOzSHZ09Vld
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX6wlGS7F1ckMu
 +J7OMvbwAnKSyq8CC3YRaab+RSGaX75h3/z4BX+gmfC87s2I9YmydlPYXUWDmMkiZNzRG4G/70r
 uk3KJbWVNUARJni7MgYyzxIs/1z9k77aZad2WbNhxRZtxwbFS3sO/P4k1LPbIRUYaDDotZvORNw
 mnLfUTRXyqVnMEwY9ycJpo4l+pbU+A314d9YSx24Z+vSjUk0Onawyc9oSjAPS/UnfLhzNdYasS8
 +biiipKk2DmtD5vemnyeZF3gSCUaFiMPqvHvSWEpuExsKhQmOa8ixb96oChgWoJar0UX360jRQi
 cAq/935rmGmHuOyM/3bjvSbg6KPxp1Gfl02g7K5IJhwAOU1q7yxVyRim4XE8NR+5yK09aOyXYdG
 hfoMTNXQ0yZxH+zwsQuB80nF5uF/Xm2FcrzGGgulVQaS89kfQJ0dGqYr8sa6tA/S+3OYy2Vdw8r
 WGwOlP9gbqaEBMMmejg==
X-Proofpoint-GUID: oAt7AcBTQOEgN4IRMuf2FeOzSHZ09Vld
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

Hi Bartosz,

On Wed, Dec 09, 2026 at 05:31:02PM +0100, Bartosz Golaszewski wrote:
> On Wed, Dec 02, 2026 at 11:44:02AM +0530, Wei Deng wrote:
> > The QCC2072 combo module is attached over PCIe and exposes Bluetooth over
> > UART. Like the other M.2 modules handled by the power sequencing driver, it
> > is not described in firmware and is discovered at runtime over PCIe.
> > 
> > This series adds QCC2072 on top of Manivannan's rework that instantiates
> > the M.2 Bluetooth interface as an auxiliary device, instead of creating a
> > devicetree node at runtime [1]. Since no devicetree node is involved any
> > more, there is no qcom,qcc2072-bt binding or compatible. Patch 2 uses a
> > plain auxiliary device name as the PCI ID driver data, and patch 3 matches
> > it in the hci_qca auxiliary driver.
> > 
> 
> Sashiko failed to apply this. Does the series have any dependencies?
> 
> Bart

Yes, it depends on Manivannan's auxiliary bus rework, which is not
merged yet. Patch 2 modifies the PCI ID table in pwrseq-pcie-m2.c and
patch 3 modifies the auxiliary ID table in hci_qca.c, both of which are
introduced by that series, so the series does not apply on top of
bluetooth-next/master by itself.

Also, the cover letter references v2 of Manivannan's series, which has
since been superseded by v3:

https://lore.kernel.org/r/20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com

I will rebase on top of v3 and resend, and make the dependency explicit
in the cover letter this time.

-- 
Best Regards,
Wei Deng
