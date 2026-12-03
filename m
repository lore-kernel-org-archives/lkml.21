Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323687;
	b=sxdFTgos6T+6r7YJziYnJvv9xGK56/81SZawsvAHNNWSVUyDqujHotAVakHjcX91e6Sd
	 O/dkakMcpTlr5hXCACY3yjf2+UjiE9gw3rpEHu0A4+5tmjpt55+HvCpgO4npufmRs7h/a
	 R5dzNYLCyy223/GOOr4eprz/izL6wRiankISlRpJd8n+kacOjOnoBkQ7pme5/TOw1VhT8
	 /nrZPTMoi/gADL/tnLM9rynR1pp2Kcis5hVdgQRShR8iTCABO53+HUQ0V8ab1RtZB23yA
	 uvganjOCvJh1rVwDpHw8LCLlJ+yadDGeBKpTYaXf2rQFHGjkKuWXd5l9L+Qpn2M/Ltg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323687;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GXVKKVh6saivyfD1mncKBJ6/qffI2NdbxzhK1X+ixc4=;
	b=c0HU3AALf2p6g29iEEvmZtnTwACpOddV9WSARr+tdRIdulgNDmFuJYDncdt/bbltmXCC
	 I45Ccr4WBHaI/AhFdBan/IL0/n/jS3r7G7okXoG6MjK9ScDkKaL8Acqbtz4bB3SLGTWIc
	 qGtSd29n7kOc8mlswOGlvhHos5nLA33qvYLWkcbDPWlWsP0BzPgw1vFACusJzgbGvEkp1
	 L+D2p2dKORSNKOu1PgN6wPQANcZ97CHI5GY3ux8pbziZpvC7t0XYsLT+3a2sZngxmnwRi
	 dBXOd//wZzsK2DdkBufbMU7oZOei0OVDqL78oWXKlgsuIR/D+aGejvWEM/kri5b3YPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I23HeLhC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RAcCpCWB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31399606A33D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31399606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I23HeLhC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RAcCpCWB
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3ILAdv239065
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 18:48:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GXVKKVh6saivyfD1mncKBJ6/qffI2NdbxzhK1X+ixc4=; b=I23HeLhCdlZWaDjQ
	IBo9wh8/VxCUMg5hG5X9b8SzXiEGPvO1b/hSHQ7IOCsz71ROY2HFT8yh/7ITDM0G
	Rk806icvJXeAlpyQ0axbJ9VFjkam0V6ylgFOz30PGcoRhsvviY4O8iGBUoDoalED
	XzCOtVN3qsZfCbaFwDbJPntpF7Kn7oM8Z1TlTA1yNXCx6i+O3iXPVBP/NxBFodpx
	qVzftxC202VQ6WSIUAub3g1n0/9Awg5zyNVQAx60CY+MGo+RuXUSapkGalhDe1Ll
	esxt1c7hX5wTbi//Jplfp9JZJSU2Pm1E4Nt5DpXoODnW0Ud6GYQPUt43Q8kFKOdu
	AtH+Bw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7bj8b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:48:05 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a65fca25so104724eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796323685; x=1796928485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GXVKKVh6saivyfD1mncKBJ6/qffI2NdbxzhK1X+ixc4=;
        b=RAcCpCWBDrCYKGD0nMF6FCJ8hSlPM4sTxqwZBgTv9UrGJ/nd1hjli2gDOD2N3nhArO
         KSgOoLQx0uPResY0rLXjZVwq6BB/6gGXo13hR5/RXgD3hM+zxROnXFynJKuIOiIhAbOa
         12owk1lyDmtXIEeJ3VgmCCfRHCcbA2GdenVxu/PwwGMtrsEDgJj6u26EW4IlItjAylHe
         tVRUTTBZ5ia81povmssMYdIH/7wg23DW5RV/zmIHjGzhW75WBnXJ8IRdryeDzRSc8Cts
         4E3E4acZacgPlq68MLSWcVT1Sqz02SRaQ2UwJdKoicm7bNvTfx7iohVPVtrz18T1mEHi
         9C2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323685; x=1796928485;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXVKKVh6saivyfD1mncKBJ6/qffI2NdbxzhK1X+ixc4=;
        b=N7nUlWLADSwVZaDAt05sSVIaAzoT4WKXKfvH5Z4aFqmP9nlgeYNrKQDAqgZQDVRl7a
         Dw3oLWNp7cHjn8cRdNX/GvwOxdz9OWc2h4Xx2Fvv2yCeOY5lR7QtGwmbcZPNO5j4zHGV
         GtL1AQ1sW2cVjfUnodjjxOKD1+20FsOxGvPeY6gv+UYcP0PHWidEg7EI1oJjkmTuDg9A
         /bXY1/AoAtDDMwaALMA0yAfqBGJu2xT6vgmh+WaqdKtjwd++XF269YnXS6O/JEDw2Cg9
         1qC1PFO5ScRUPx6tbWt/IuUDtdfbmBrLkZGHJACs/Ms5fdRVVm6u38AgfnmIMozP0KOl
         YUUA==
X-Forwarded-Encrypted: i=1; AL+hErGwmYBqUJ+ve9MYfhRO5949R1w4C8JtyvIhvmZj8buXPt0g+cF/dL1Wtutzlhauz1sdPoKwpmvj2ZwLmWY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+ZccndrveZ9Wqz8HWjTFxr6Rw3JO7z3QgafdCnizhkAl6v9aO
	ZNrYldSJZ2BfcPdLQtgcJYKaNFLYYG3qbHcaoC/ezgKDrV3fqd++Dv19ZFXiTKPGOoQYcmazwGh
	7IWUm5tdZlHf//aFr+278NEuguJ/DFZd5kr4Nd4xEhonXaCnVpKszEiUXOkTFhL+0lA4=
X-Gm-Gg: AZFdTZc1tuk7Jaa28kpjn/zpOKfgBSTYnM+XQxUCAGl39cvpfdQhgSbH5Enncja0i45
	2NT5lrk0/v8FizBy0SRjKavHEFfHgL2fYJmLevE7NGZVloQ7v80miuxYz85PGs2KG+bBKM5D7j4
	KUgd/9RNOjsKBkGAWK3+lLIGdrSfaWHh5NqKzxevEjHFi8a0HrGi1tq3H3vNN0q+xq+8Rfg+cIr
	YddPuLYUMjTyRZcS9j8w6qSS1WulniecK/akSy71VGRPvuLgJvvdrMpjRDTIKeN3p58dXFXIkTy
	ffEsTvYYIcm2VqpJVJKziNvoT+4ta9tQ1r9urydj78oUcWriAgOBHB1Jjm+RTASEUUJbdxGdZyp
	C6WW7XvlOLQr3GbgaZ0xU1UX7maIw8rbcoFkEAinmPMcZyoT4Htycfv3TYT1Gg1AnpzBIqx3Y
X-Received: by 2002:a05:7022:b886:b0:19c:c396:37aa with SMTP id a92af1059eb24-1b5568e1d36mr38897063c88.22.1796323684920;
        Thu, 03 Dec 2026 10:48:04 -0800 (PST)
X-Received: by 2002:a05:7022:b886:b0:19c:c396:37aa with SMTP id a92af1059eb24-1b5568e1d36mr38897025c88.22.1796323684142;
        Thu, 03 Dec 2026 10:48:04 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm23222c88.3.2026.12.03.10.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:48:03 -0800 (PST)
Date: Thu, 3 Dec 2026 10:48:00 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Suzuki
 Poulose <suzuki.poulose@arm.com>,
        Steven Price <steven.price@arm.com>,
        Sami
 Mujawar <sami.mujawar@arm.com>,
        "Aneesh Kumar K.V"
 <aneesh.kumar@kernel.org>,
        Jiri Pirko <jiri@resnulli.us>, GONG Ruiqi
 <gongruiqi1@huawei.com>,
        Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 0/6] firmware: arm_firme: introduce FIRME support
 for host attestation
Message-ID: <20261203104800.00005972@oss.qualcomm.com>
In-Reply-To: <20261203180347.GG1074888@ziepe.ca>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
	<20261202141657.000002ba@oss.qualcomm.com>
	<20261203154132.GC1074888@ziepe.ca>
	<axGeN1E1N0IpthrK@e129823.arm.com>
	<20261203180347.GG1074888@ziepe.ca>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3NCBTYWx0ZWRfX1RePsXbp76Rt
 kOkRqHk3SqlLy3BnWAERJl71IynvRJRDnjXuBotOZpNgYPYLiuy80TGgq64NK/7Oy+jA40lQPSA
 U5v7FtQrVw2ARt51PBGXy4FXiit9Vv4dylNv3TBqdUDvC7TfO8v3gujjI3lXobzCxAYlnd2F3oP
 7XtlHVUZcnndpnxSTYHZ03XDIsdkTnhgVpXQOgVoaczM0MGmDfP/W2iJc9+9Ui72pF7ZGoRnFI/
 k1E+nuli3S9sAAR1vNPC2+YH25KH7A8WZq+ra7bOu0U1INLf/yKCqOL0Zm7asp+k2CqHVm5k5Ph
 /iC9+Zc/9+PJZhK7nQ+kgXL3Tnhw25Ny8SJZHakLg2hZ1FfePP4pBVGZ9h2q6cegAY4YpYGI7WY
 KrhFpkERB48c98r2d6ki4MLLLTDadxZTYMuRKF1ALQ1pFG+IZLZumpXVjyTapUtjR2o4g/l2Idp
 I88kqRLkLVaZYmqtY2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3NCBTYWx0ZWRfX+fYQtpkfNeoM
 N3lSJmL8AKtsTVdGBHBDbPXDc9s6XIOXaSk3Ze7XXm503N0vzLNMtH65jWQG1dLsikPpNYO/2W0
 JBjiW3N9odEIuMSOHxUuaLCIx9I0YHk=
X-Proofpoint-ORIG-GUID: 4ISMtp5BdrrrHpI_-3l_AT3R24It9M0i
X-Proofpoint-GUID: 4ISMtp5BdrrrHpI_-3l_AT3R24It9M0i
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b11b966 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=9jRdOu3wAAAA:8 a=7SFKkZaxgTEaSfqRpCUA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=ZE6KLimJVUuLrTuGpvhn:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030074

On Thu, 3 Dec 2026 14:03:47 -0400
Jason Gunthorpe <jgg@ziepe.ca> wrote:

> On Thu, Dec 03, 2026 at 04:52:07PM +0000, Yeoreum Yun wrote:
> > On Thu, Dec 03, 2026 at 11:41:32AM -0400, Jason Gunthorpe wrote:  
> > > On Wed, Dec 02, 2026 at 02:16:57PM -0800, Jonathan Cameron wrote:  
> > > >   
> > > > > This RFC patch series introduces the arm_firme, which provides
> > > > > the common APIs used to firme service driver implementation.
> > > > > each firme service driver would be implmented based on the smccc-bus
> > > > > with common APIs and add firme attestation provider with smccc driver.  
> > > > 
> > > > Hi Yeoreum,
> > > > 
> > > > For an RFC I like to see something that tells me why you don't consider
> > > > it ready to merge.  Is it spec isn't finalized, or your have questions?  
> > > 
> > > I though the spec was still alpha? I know we are still having
> > > conversations about what should be written in it..  
> > 
> > Yes spec is still 1.0 alpha 4, But I think it wouldn't prevent this
> > series from being merged?  
> 
> Given ARM doesn't put any decent way to negotiate ABIs, it cannot be
> merged until ARM commits that the ABI is stable.
> 
> Even beta without that commitment is not enough to merge it.
> 

I was assuming this was where we were having looked at the spec.
Yeoreum, make sure next version has that as first sentence of the
cover letter. Something like

"RFC because the specification is currently at alpha and subject
to change."

There is a lot of stuff going on in the attestation space so fair
to let people know what the status of each component is so everyone can
focus on the right bits! 

That's not to say you can't flesh out the rest of what is defined
in the spec whilst keeping it RFC and those who want to ensure quick
progress can both ask Arm spec folk to hurry up and keep reviewing your
code so it is as ready as possible when all the ducks line up.

Thanks,

Jonathan

> Jason

