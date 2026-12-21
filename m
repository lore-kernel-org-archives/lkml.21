Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861147;
	b=xCuymJ51tsaFYtSONkXGsak86YfBVjZBkPJDJEkFVA18drH+EqaqabUMUkIMS5tomZC5
	 oUNuVGiQEKC2Uo1UCTUOpllTjBWEX42gQqRidknS2I8FVTbmFPbe4tCB6xckWVAHKa+JX
	 BGf5BNk12mrTqfF2lGIGEcpPDo7H3JhLefOLIDuY+/p1zbpM5cdtjk1NrTYQQwMp7jY8I
	 pC170WqH+wQ2U6jDPSHqq9g7xuqxCmjX4wSZNTyUVpwb1sezLhjvwSezgLKI08BPetUl8
	 d0fWyKvrZzXV6aSeEcfEevIdVm4ZpVnPdQ+WSm53WgwKEActp2nYXU9TYhU7qn7kUXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yZE/Ksx9XzM3wwseACDtSQsEeboiUl4jk/Tc8+CxL7A=;
	b=SKrFrI1z2z6whG/IfuII4BsfTH7wqeOfeZM2cFoPYh+IaTQ7s2HQgc87YGPddMhZyPTX
	 yy8LMyUeLU1k1h9IZIEPcEgleWaS3Y0gPxFb/5kRvs/13c+IXPMw5Jv8+Z0ghfwa777Uk
	 Gluy1YyOHRkAbTkHF7CrSDlSSi+B+rAn8IP1qpNbc+Fbj2UM6BCrUN/c0Km8G1YfHwHgX
	 LXOb5Exw3nhVE0orlGDUg9LINoK67imZMt2LLmc7YA19VL2MZ2DtnPPX2pkZdsRNaauWJ
	 0BE08v9JfWif6+5e2e4ioHrQJ67tKFK25A4Pyh2DHUqIWmz2nmTVuPZOBjPZX2wRInA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fqpyb4Sp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=goU8nLvl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94143606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94143606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fqpyb4Sp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=goU8nLvl
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV94r1289378
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:52:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yZE/Ksx9XzM3wwseACDtSQsEeboiUl4jk/Tc8+CxL7A=; b=Fqpyb4Sp91PfQFW3
	seBU0Q4Enkh84r95wopEILx53VsoRPzHuuTNX7sMpl0c7xif3DNQWIvEU1ZF0nPS
	t5Hyru+XRkse5fQCWQh6FD0JK9rP6fVpoSXWg3S5FI6iiHvASVmg3kJSIveZ+H3R
	A3zDzYfaZ2KfgI07nJG0Rb5fmlNKnaqNWVa87Ga2aMEpnIy4ilFZkp72L/6qrK8s
	LOYKYQeQzZ9xJOF+qQ20wDkE9JF/TgmmSKY3B0Tze+mHb7PRziQzQ9pVRXTqzFWF
	dkM8leeTvze0tKLDmAde1tOAe6dJulPGe/mRLuAFWlWB3CPhdDLi5Ru8MijnxRsN
	i8bQ1Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx909f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:52:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9531089004bso31971685a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861145; x=1798465945; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yZE/Ksx9XzM3wwseACDtSQsEeboiUl4jk/Tc8+CxL7A=;
        b=goU8nLvlaKyTKkV2gnxWiiFMRZy1T0Nmd1aYyKxC36ziN/sFsNRXscdTo2QZBaBJSR
         6+0MABueAGestaTRNKfWWwtsb99AFa0klvuwfVNQwJEcPjRk5L2XTglWkp9zSrAB7FKH
         DUj10lCVGLTscFXSh3uU9DcuKXgEpCMput/6/if/Iqeik1vFgA+Se+bnq+qOUJXAT3PK
         jIcirIKYp28O8LDbisRmZ/cbzi3F1i8/qMhi8IMiQzHmQo8omPaJookiI6IU0VHHgDUK
         fp6lu8gJvnzXHG1d8N9TqmEShzW3TRn+JW7T3+zyUByxLBOtY6Ldiv+B2aBHBNzXNyRi
         vkCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861145; x=1798465945;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yZE/Ksx9XzM3wwseACDtSQsEeboiUl4jk/Tc8+CxL7A=;
        b=GC5rdPRsastEtfXP/SnFLBnoviQtOeF5tT4jWjrVomtVjq8AlHvG3DOtDqpBhm9+ib
         RO3FL33qjG8fg7S9vKP7GjS6B0L1aDcYglYF5z0svfv8fG2ZWHZGUBCTbmZvMG6BkdNT
         9Kt7NPrx2GjAs/l4ZmGyyQYNWh79L0b0ZOB3Osfy5EriLKDa6vdxmBJeFzvUTYwTxYcs
         Sy3ws5sPRxx+LtZU0MhU/u5wxaD80uSq2ohZdAnmrwjylrmaQJN7ZAwE0MJ4qGNryYZD
         og4SUe9kLkfRPk8vieWIJPXeWMl/YnHECz/76JsLiV3LejsIf4Jvd1Iyz0/DNNMXbMbR
         CSiA==
X-Forwarded-Encrypted: i=1; AL+hErE0aE9gZJhyqw5DKh9W95oZLTI13Wl/66TXKHnVL3gT+kHI2ERDEVWuol3ZyDi6gWPzNTw8ITVAsmBQLxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHip0x/lnipQAHQddlAMevWxHjwMRszYo2TMXOv7JmEVPeoxvUE
	NsCpS4ISX+Zm0bB/y22i6eJlG4YVSurVWfvP+eOz6KauuyVjzJ4RgwVEjrm8+S3Ahd6z2MNgKVE
	xHDZT5PIF54WFRJUBIfue+BkALhTdnlO3rFKZFJfelahiN/dD3tDbsQ3NHXoZLTUB49k=
X-Gm-Gg: AZFdTZdm49dd2OLSimdVNTfnxzhY7tqDKzJFwrzlB644ZZH5C1zGqEd58WYzc8yKiXA
	8gIf0lXR2+/oMtodanQbLO+WtUFKyZDffp+tPQG3f06f48OBYsIg5LFpyPg5r6dJlAE8xGnReuO
	kYT13tIyvPOBkGZH5bWEzh1oG+FIRK/n+999/mtzFw/0sicxr/tyz6pH9LjmnmcTrACpJshzMOW
	jSf4pP15wtbjGdiJTtpkFwyBskk7BSUtqdWUnoC80mR1HjN41bno74b6EGmSZO+R4BU3TqReBM6
	nhKfAC7ssryevZwGdcf7DVHP6QQHc3g0bu+I1Ar5rIbsz4JqtSBBsV0XxaJMR9MI4Fjuhth+M3X
	l51wHgfFIfnTy2MQBWC11YlxRPcdq/48/+cULozXjneCzb/eg5hYL6yEfdFKlXKnK3n7JZcxa0Z
	qF+IlEVvxaJzwKczJLVi1EEcl/6N6X1TKcaI0XGJjQr0zodOJEcs11uHIV3vJz21BfLD9b/AKC
X-Received: by 2002:a05:620a:2a05:b0:949:f8bf:b6e9 with SMTP id af79cd13be357-955a225818emr680385a.25.1797861143569;
        Mon, 21 Dec 2026 05:52:23 -0800 (PST)
X-Received: by 2002:a05:620a:2a05:b0:949:f8bf:b6e9 with SMTP id af79cd13be357-955a225818emr641285a.25.1797861138719;
        Mon, 21 Dec 2026 05:52:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a85bsm1446561e87.72.2026.12.21.05.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:52:17 -0800 (PST)
Date: Mon, 21 Dec 2026 15:52:15 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/6] drm/msm/dpu: rework layer mixer allocation and
 mode limits
Message-ID: <kbkhvvgmaruqouskodznwu64nyxhavwx3wjjfakpzglujotrn7@bkhh2uwjgm5k>
References: <20261008-lm_fixes_final-v4-0-fa986071c3c1@oss.qualcomm.com>
 <396781e8-8115-4524-87a8-ec989330ce4f@oss.qualcomm.com>
 <a768dfee-fcd9-4c67-892b-19c4f73817ad@oss.qualcomm.com>
 <m72q4tni424tkaxn53jqlhoq4kjgb5pwfpn575pkgpsm5v3kek@xvbktg2xca22>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <m72q4tni424tkaxn53jqlhoq4kjgb5pwfpn575pkgpsm5v3kek@xvbktg2xca22>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX4DjlUivTEnuS
 dbiGYqo8Lckbs91YQoTu6f4qOthcZfqRAtSMGHnAjlgCZ1fge8HkeBAmFZui9f8K73JMPLF8KiE
 vTRQNsAKEgaznhIGJJdIGwWTuat+9yk=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b292f19 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=eXM-KH-EJ40_54MY0-cA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: SqjhpjZvrfREUosnnQgkilfUL0sDWE3y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX49dJ2+8qGGBI
 t+MJSUViUCJMa7n54mLLHEltX4an5vRwzcDfSeVomAm5gLrmLxKZqlAmc5spLpdKX6/XoAdQ9yG
 UBGIXHs/0Gjd1/FMjJsK7LPLMP8tCiksOWHl6XgG9Ma+VbIxhEgrflTcN5YaM8Rz95aYlZE+IV6
 dn8dW3wAnZkcSFF+7b9fI1Ya8JTITrYsqcscN8DljB+UUyBPNEwZ2Uu8VnEiRJ1sELrYYqvXBKa
 79CByu0XVK2RstwXncjquF5Vusp2CsoxVUBJLzwW0jJRH5vuiXJeclioirnROby9UpeBGgjTiP5
 FhPkYaQ/59QeU7eByr/iUM1Fx0pxQ888LdSS3/DE0bSSkhzMaQPKaJeSEiwspq+9jFf/2gxOMwk
 yk7NzDUDFrnrR491vAxHCsaT/NkkE66KvsD7HCXU/YBGI4b/Nip1ZeeVx0ToejWpgpOa0vDoWP+
 sqEbzy6zgevx/Y6irtQ==
X-Proofpoint-ORIG-GUID: SqjhpjZvrfREUosnnQgkilfUL0sDWE3y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

On Mon, Dec 21, 2026 at 03:49:39PM +0200, Dmitry Baryshkov wrote:
> On Mon, Dec 21, 2026 at 05:35:33PM +0530, Jayant Shekhar wrote:
> > 
> > On 11-10-2026 01:22, Mahadevan P wrote:
> > > On 10/8/2026 10:53 PM, Mahadevan P wrote:
> > > 
> > > > Currently, the DPU driver bases LM reservation off of the maximum
> > > > supported width for the layer mixer and an arbitrary MAX_HDISPLAY_SPLIT.
> > > > However, these limits are not hardware limits meaning that a single LM
> > > > can support higher resolutions.
> > > > 
> > > > Switch to basing LM reservation off of PINGPONG and DSC encoder hardware
> > > > limits.
> > > > 
> > > > This revision also adds clock-based mixer selection and a source-pipe
> > > > width guard for mixers without source split.
> > > Hi Dmitry,
> > > 
> > > I missed the ongoing quad-pipe changes (https://lore.kernel.org/all/20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com/#t)
> > > when preparing this v4.
> > > I’ll rework my changes on top of your series, check the topology
> > > interactions, and resend an updated version.
> > > 
> > > Thanks, Mahadevan
> > > > 
> > 
> > Hi Mahadevan, Dmitry,
> > 
> > I think the LM refactor series should go in first, since it removes
> > max_mixer_width.
> >  The quad-pipe series currently uses max_mixer_width to calculate num_mixers
> > and num_dsc. That logic should be updated on top of the LM refactor series,
> > with the topology interactions checked.
> 
> I'm fine either way, but for this series I haven't seen an explanation,
> why v3 caused a regression for Xilin Wu and if it's fixed in this
> iteration.

And I was wrong, the explanation was there, I just forgot it. Sorry
about it.

Anyway, this series still had other valid review comments which should
be addressed first.

-- 
With best wishes
Dmitry
