Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720912;
	b=bHgEKBHAak57T9UD8wWdaxEPylKD9bC8h8GHPMx/0eHqMJgupb4ZXgt5Q7kJg2obScIv
	 EAhXUdI3qz0qC3p2PF5cPyLE/PIYnYkvkQ3WzGHdr+SPzCmu/KaRwWKakX1WUmsb5MLbG
	 +3rYvpe61HbLE/Tj9YxLdj9yi1EqQ9B8TfyDHEXdFPu0dBL7XDhui4wa3dyWUn0f3UXTd
	 iz+zMcIr+ZdNRkbPrAc//w7MHX4KI6d4cV5wiAFDVn6gMP6GUu4GTp1qNA6JdVHJL20jq
	 Eu8eO+F4TmvNgp6AE0i33IfvFWwX7KeLXz2KCASx8myhwcNLw4iIF0haAxub9o98p5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nZrcyvzZ5DpFH6f59nVxUC/POzLRqxpM0Emaythlb7U=;
	b=XEJMVPG8YEoyCPqnvPSl2AiMVx8wPFrg037GVDsrm4NUnT+SPFKhem+w7uDvu5fxsxoQ
	 12tYtv2oUe/RrU6Wd8nr7U5x4oJQJNzpZ1f3ExliF5G2huWTcBKmUjE+7L3MQQTpnb1OO
	 nWVOIrjyWbmryGOGBYT5mjC58lYjvYJkVEXNe5wbvn3AY4XNSIlvsD3iHI01PWkm9rZ5B
	 XnMur9Lqa0fwO2DIEGBEuszkCQdANrQE4Qr11K5rWyulwPX/+Tx80kln22VPWCyxtWxb/
	 APkNdJFySLFy1TJgCgbEPD77jNzSIVDjSBv3SiDcYlo6DtpSt3OVvzO2PNWQTl1sHfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oa1nli8N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuytK2dk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC85F606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC85F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oa1nli8N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuytK2dk
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88R9FS2100598
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 09:08:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nZrcyvzZ5DpFH6f59nVxUC/P
	OzLRqxpM0Emaythlb7U=; b=Oa1nli8NmpmZs8056MZ4LSg404CVgSUfeKCUQREG
	1q1F+pi0yZDWhQ3jjLe9j9W/2PFMqayOKXeYV7n8DS3u1+GJ/UX53h8fw7kxphVM
	Khl4G9FI7KDl3aCRJLS4l44L0UR9HBoHpTWEiBHZtgM321OwWLWxYw0Vyz7mZUu8
	KVY1YON9IJZW4QxEGAZnRITb45z0dvIoZzgQ7NdOf/2G1jnMDJyAfCkt8YQ+0Btr
	v9f8wYGEMXma0yhLOC5P3XCX9XMGbAgjdIXUGTQN+1ZwrxBOJUpUOmN+gvRGpTB7
	8TzrkAoBgbycaucEUkF334+56CewXnYAw7wkOz7m9sEPmA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4g56x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:08:30 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495a1f5e47so622446185a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720910; x=1797325710; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nZrcyvzZ5DpFH6f59nVxUC/POzLRqxpM0Emaythlb7U=;
        b=DuytK2dkKF899zT0khJUzdQyeWsxdHwm+x/2umTb4pJKxiAPuVj3yX34JtLrMC7d/U
         dgeGYvYbl4g2mW2OkyWGSoOyb3RlpklnOt15svNxpWsdX1YlcvVWtQnhncfaAIz4upQJ
         +dh8GPh9hqfxSNQZKZHVG0rTsmSx8FeNdSUYvOXfpb7zJe9ynutsv6ChY95n2Tlhc1DQ
         jLXyT1Q4/5getkNCGZSMdYWNLHg6CScSmFR0GgPpWRdajTuH6Ty0hjk/26ctJOBEJnUD
         T4XtSwnktg4ri/hwrFhDfFCymE3IJkM2ZgfnxRajUHQJulKcdZ5OyngS+d+NR6hDKRAn
         x05g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720910; x=1797325710;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nZrcyvzZ5DpFH6f59nVxUC/POzLRqxpM0Emaythlb7U=;
        b=O3vOpzIx2stvZCuOTH3MYjegCfQK3bQGxc8+MOdtipIkKC+2spwuoCXCorYwP0BtnB
         ravo9DTJwoIO2TmENt9TrbU/HbrBX6jGlfhml3lkPmXKQ7SHWHFkYsvTZpsQ3bUuSyC2
         2OT0FHjyXaz1SDFgYKyD8VPCjQc/1jPohGt4dfTddinupqEKg8jBzMoWHya3olDm1IcC
         YuQxiYJ2LHGeDQgjLblTw1nHuDoB6xhoXacvd/4afpK+iohJyg+6xD88L1i4EzzXRwx/
         Nkw4GkPogZADo8KQFxrDLR5NN9DWdQpwAegxNOj+XVNXiBiv9Y8JNWxFg2MZqL7wR3M8
         D14g==
X-Forwarded-Encrypted: i=1; AL+hErHvRSa255TmuPfyUs2rzFdIEOik0qOg8iE+pbVg/Xx8AO77H6Dj9hh77bujLf/pHv0ZJ2M6rTiHaCkSuHc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ywiyptWIFa941byOne2QcNwDYDA8q1QLqjeId8DcrTBaYlqpy
	hBALzB6q888kwT/JAeDHqSqif6M4pnoqgnzSgGoQ2AmZl8H51kYUHSx6p1ipkq6kYbUTOOlKTmC
	d/21VfwF8p1pudRvMefBBsxoTvD/qOQXtAM7n+kQ333lKeD/mueED/QIrVfrxBIpTn7Q=
X-Gm-Gg: AZFdTZcfcaNZch2hFBXqeC9B7/vTVeIa+kG+mS5aQqN9ediMnkfAB7gWeINLT5hKZ1V
	dZkd4CCMC7S8wLY5d7WlVOgrC1vUzwqzbIn7e6kdSZDs/ZcBhNhkRSk2RNNE0F8V2oK9QQGr33G
	6N5NpSteOXS3p5dMKV5hQPc2FxgSyQ4LKyvZicqtzrqHtZLC0/gzbuNDxXo39ipyo7lADwcjYs8
	tlIdQar2H8wk3kTLRjcWFZnSoeS6uxVnR2iQgDuWXnCSg9ojEY/SOxOi+lOCGmwaMad7cW61fhA
	AKn7HushmMp1UpMQBRP58HOfsDlY3HxFsM8jYndFxpgPNFaubukGeDQBQJppZKElAILuyhNCnAE
	8+4uHZ+yzoeoHT1c7D39/X17rRIjuwr42zVfPxvnFZ+OcyXmpK/AsL9qUfqVOvA==
X-Received: by 2002:a05:620a:4384:b0:94a:7665:6ea3 with SMTP id af79cd13be357-94a82dec604mr1758442185a.48.1796720909614;
        Tue, 08 Dec 2026 01:08:29 -0800 (PST)
X-Received: by 2002:a05:620a:4384:b0:94a:7665:6ea3 with SMTP id af79cd13be357-94a82dec604mr1758438985a.48.1796720908984;
        Tue, 08 Dec 2026 01:08:28 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c4d1bcsm57077795e9.11.2026.12.08.01.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:08:28 -0800 (PST)
Date: Tue, 8 Dec 2026 11:08:27 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: rpmh-rsc: Write the sleep and wake sets again
 after hibernation
Message-ID: <ga2ebvhnw3jo5wmkjz5voz4faxtw3unfxe3nkoaf3pi3v4wkyf@52524xm5t3hs>
References: <20261120-soc-qcom-rpmh-rsc-restore-hibernation-v1-1-3ffd45c9c55a@oss.qualcomm.com>
 <72c567ad-d321-42ca-8b7a-f6be442daefa@oss.qualcomm.com>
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
In-Reply-To: <72c567ad-d321-42ca-8b7a-f6be442daefa@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX0ee5TkiHIkkD
 5+fUQpoC5h7905omoHIGOEHL6LtK5zCOzXcZgm4HAkeLYBlh/rIqAkx46B98nCXQPpTwXuOU7n4
 6ciHJaM/pUFIPBNrh91ZzkOgrmx48bM=
X-Proofpoint-ORIG-GUID: IK4a2C-GTfe1DJpBhI_v_9q7V1WwVt2g
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17c90e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=qaD7yu-DMg9Lnh0QsysA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: IK4a2C-GTfe1DJpBhI_v_9q7V1WwVt2g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXzYiNOa2B1F/V
 Aa1VgARm7p21Lijv9szZl45bzucjjH0Qo1gGsCCld4Lh1GLwg2nmWkzb24C5eGSlJPr/sXmOB2A
 ivTdRGKidTwvC8HrhubKwsJmK4zYnK/jxt6Os10FOe7Zcke2Ae38hJ09cKhF1uHOwwK3tIArflr
 hT2pCaAA1jqw/HerENDMW18SjoBMsXIs4Ir1gmjX/3QmzgCwo9JwzCCqR0brEDmQfC7Dt8W8y2Z
 7GZzPo+72TlPRzN2By4PJ8Ujs+1pz18mHiNljbOZ+7MjSg/PpFZB9x+kkE0AYfNDSoO52bMcfB0
 7MD/uYY7kGfmlE72jcNZRzIPNWCZMuot54VX3+7lLDtCKFc5ohQT0qtkyHyOR4R9wO3zuIT3uNF
 gzo1yOy8UbOwizsrXzzpI36RSt9eQvveNWFW1WWiv+9VzWKXZdFWUf4TAuyq30pS89uQZfe+V3I
 TodqPv56fhDGBc9k89A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 26-11-26 15:39:07, Konrad Dybcio wrote:
> On 11/20/26 4:08 PM, Abel Vesa wrote:
> > The sleep and wake TCSes are written by rpmh_flush() right before the
> > last CPU of the RSC power domain goes down, but only when the cached
> > votes changed since the last flush. A hibernation image is restored by
> > another kernel, which used the TCSes for its own votes. The cache of the
> > restored kernel still says the TCSes hold its votes, so it never writes
> > them again and every power collapse after the restore applies the sleep
> > and wake votes of the kernel that loaded the image, until one of the
> > cached votes happens to change.
> > 
> > Mark the cache dirty when restoring from hibernation, so that the next
> > power collapse writes the sleep and wake sets of the restored kernel.
> > 
> > Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> > ---
> >  drivers/soc/qcom/rpmh-rsc.c | 23 +++++++++++++++++++++++
> >  1 file changed, 23 insertions(+)
> > 
> > diff --git a/drivers/soc/qcom/rpmh-rsc.c b/drivers/soc/qcom/rpmh-rsc.c
> > index 02b74c510c3f..3f89857d9d22 100644
> > --- a/drivers/soc/qcom/rpmh-rsc.c
> > +++ b/drivers/soc/qcom/rpmh-rsc.c
> > @@ -1169,12 +1169,35 @@ static const struct of_device_id rpmh_drv_match[] = {
> >  };
> >  MODULE_DEVICE_TABLE(of, rpmh_drv_match);
> >  
> > +/*
> > + * A hibernation image is restored by another kernel, which filled the sleep
> > + * and wake TCSes with its own votes. Our cache still says they hold ours, so
> > + * rpmh_flush() would never write them again and the next power collapse would
> > + * use what the other kernel left behind. Write them again before that.
> 
> Should we fully drop that cache as we go towards hibernation?
> (perhaps at a point when we're sure it isn't going to fail..)
> 
> IIUC we're going to have some votes that have been cast by drivers
> that need them and then some leftover ones

The cache is part of the image, so it holds exactly the votes of the
drivers in the restored kernel, which is what we want for the TCSes.
Only the TCS contents are stale.

What does remain are active votes the loader kernel cast for resources
the restored kernel never votes on. Nothing on our side knows about
those, so neither this nor dropping the cache would clear them.

I'll mention it in the commit message.
