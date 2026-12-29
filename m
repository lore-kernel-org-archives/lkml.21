Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548231;
	b=nVq5pBTvlt5TzQzPi9Ko5hJ6mdN+D8yUbPclPS8DNVcFGXre4EpvANHJZrwdF2lygOY2
	 aQopNFYJc4uBxSzwOdwh8tdiegqMIWps+6DY4AaZ06nsGOigOiWGzC4j0nl9mUODVLzF5
	 T9wm6o85ZFc2vIkiQeWeqyLoqxXjN7V869Zp+sJjMR7swGyetw+jr1aZK1c1tCAUeBTbx
	 Q9co6FhnE48tvZt40hi/AlnjLoqYSkLEQv1pwcDs5NZJ4fniGsos3HIlkMCxTEJ3LNKPt
	 bOotgHjG3WjCplOt6LpFFqP0BSrdx+/Hk/vIb5f65FyuMFwhZJ2DEQTSyfS1CylaMeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=;
	b=B58DBLPw2GhhM6oCRjXE/lNW7T7H2T2rfFnDQC62fOlwTEg4qUzxHtpbnrBT0cg/C60K
	 Wv4n51L/+6SnbdlGbXwGHQ0pduGmYJocYZKCTQPRz8DwD+4YEiwNplay2gSuT8/O0X9oD
	 KNBngy79RmkUiWdYUEk+neS5R6Bj3IMowXzjnVbtE1HXqb1llnfQZORGeFw6ptu2XJFzr
	 xnR940ZahlORhexYagAYHui8gzy0vDpp2+KTUi3nRp2WOIaS6sjSm/FzIr+b90uI0uV+m
	 vyZ/o7zJDNOnvO6RDNtSCJPWhUp+uQE3OOpPcDC0aUHjzn1cx4MkIcKZSlQHcuPQipg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EAnKzVH+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JTRN0vzo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB9D606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB9D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EAnKzVH+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JTRN0vzo
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkx8s4018643
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:43:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=; b=EAnKzVH+b7bGjyWk
	6ToXn33bwcq99AYFrGSRFbvQexe88lNoW9oiCpsZOQTmeNkrBAHp1BzNyELm+YJQ
	vxilny+34SMw9L6KwLllpW6B4FKEfCbRpX8xu+mPjqUpGi6dxl+oaObwT8tGC7sm
	O5YQs+d5cvRSbnirFGE8OLFpe7WY/JlI96qRP+znWe5bSasZW9jZMSY7Hb8MpdJX
	gdq9I4S/HtQF2eRFw03fIAI9U8B6Ldyf0+Ej8dJFEJJxCXlCoQUKO7/TSwXPGESJ
	iuWvtZXQ2yfo1LBWHls9Iob/eeTlea8jzAyITgLvrS3H4HV9c62C7OG49ZLf5MrU
	UF5GXA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justrbafx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:43:50 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8ea828e2415so3682286b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548229; x=1799153029; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=;
        b=JTRN0vzofxVHWwEY+UX6ZNOIMfJze6G7Z02KEV1x4NZnHeCfSQWf0NoJLBLqT6G5P7
         KUewnc5yKV+m8JkGs+F0gzBfYezxiBwj9q8kSdSr6d/GtmyivWMOB/iTS5mX9xmBFCQR
         4YciRLGQhitRwcUXiDSnEgL6WDM6+6c0eRiqVimbqVvT/KEBOGJbwcIhfiI8athxm4A6
         TDZ9fRg53hPv5DNtF6375dh42Ja1DR107GZXnPxIJ3a0vhBx8oaw0wxXzxJRSSkKQkWV
         kqwOJAV16/U92MZGXjfVxDyXfcGDrzm8IR5uK2BpUS2VRu0R5dgUKy7/sFDUULpgmTNL
         GgXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548229; x=1799153029;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=;
        b=YRysGuUI/nn0Kaw2c2jPzJC7nnGY50QlLmwGJW1w6SnsacmYOyPIsgkhRdlix2PKvY
         VlDPUpbHBgytlQwjdHs/mPm5I+uY4w506FcIcpp6c6qY1EO55Tt+o30SYWAW6Omb36Im
         kkG+8K2CCMJg6DvzKHXnXt/WhqZCUSRCdprNLJKanKci5+YhUym/XsFrsOlArlOjrJd9
         20IVWAeWZ0fUeVYpqqELAvVUgLuZWHMQRQOEiAzJWfACQxAz2sPduFjrzjiQZ/L7yQEQ
         cbto23o9wsJhW7hxtCoQ58ZAnsVIXDvfNFe71m4axVBT7NI9FNoMj1V/o3n0GA8WCGvc
         Mnpw==
X-Forwarded-Encrypted: i=1; AL+hErG1P/+irhRiSIn48HvYyw29vaDNdURamQ5kwes0tvUSMxIA22d8bUcpyrAQjqVpxOm91+UCnPFl5C9WyFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8w6UXt2mF3LV3WyAJtsB/+QL+Ix1dz/RGc06NdwNn2COYcYsc
	25qgR+AeQq08IstE9JEi8C2UHECTQ59LEbtqapsU3Icqk/QTcvtaBOHogDsrjb93ux5HlkxWUxa
	cm2T+GQjmfYbziEgUVDAcywuGqk53Rl10ZTRswbovmY4mOopeZ8Ynqyh9CLE7VBW3GGw=
X-Gm-Gg: AZFdTZfiwDM/GkJQvGqHOLXcIbhCM/OIjg0geXwvadDLJONnKdwmIEFB6WViewfUiqd
	Z5W0rmd2w3aCrYORj1ulG9YgA9ZewCyNim5p0jlcgRxTMpXWn+/4w+Be8dpq6B2eYsaRc3NeFfD
	svJP9jxzYRaNSPAU3cyaNvkxb/W3awspVcXog/T9ywrQPXTgD+cLZlhzptEjZOfbZVTGqJQvjiI
	2+JdCBvq9Qi0qkgcUpvVZngO4d4BBY7UwiIcsKzvXPgpgDTFUSx34aljeXWvl5Q3nHGM/YyT4Ch
	vN4DhEWeLpbYIHS0fPsaLRpQ0vY8cKh2H6zAn2f3goygvHwTvfKnLI2GrFN3GVXnCWhz08wvvrI
	is8L5t8vYibMxl0gCUQIT5Yg/CXHJtQ94if+R7D0dln9LmMMWUILfR8xwSISwllkZYHfh4eUw69
	7UkHLwzyIiqa+hLw==
X-Received: by 2002:a17:902:e80a:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f771d47d60mr186340055ad.3.1798548229434;
        Tue, 29 Dec 2026 04:43:49 -0800 (PST)
X-Received: by 2002:a17:902:e80a:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f771d47d60mr186339885ad.3.1798548228947;
        Tue, 29 Dec 2026 04:43:48 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm196147625ad.28.2026.12.29.04.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:43:48 -0800 (PST)
Date: Tue, 29 Dec 2026 18:13:42 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v9 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
Message-ID: <kzjnt3f2ucbflmjpszsuchb2tlh34ucwjheastxihrg3pdn7eg@rnbjo7o5bli3>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
 <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
 <azOQDCIs3PovUFo4@tern>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <azOQDCIs3PovUFo4@tern>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXxJUiYzPNkPOZ
 GnDmakrLPrG4SdTrWDjlx7wHr5WSUE2oRX1MjB2HbHuLLRckISTDW6Qpa20IvScYgQHuH6OaFXj
 Bp9TLZe+sWYDZQoFEbXej3pkaIgwxh0=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b33ab06 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=byeC8nSCOf91uNi9PnQA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: hXKhEl9_YCibvcReQGkUKOXgf-8ICN6x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX9ABJaRfQVA+z
 FZErOaTmf3O/GgmQ9yF6YKVSv76Kia5CZrzrzB5kI+2DER9G1ELZrkpc4CP2h/8Mn43vY/5IsXa
 /3a9RlrGJjlDeCEzH/HStLla0rfwLzqqLwM5Dqux/VpVPE5Au+2AfjbTsv0sGsTTULtF8Zd5wmN
 kwg40MH6vaRokFmw685DbGnFC0KxtHhRT9hgig0SW+PsMIiXfs0nyoVtbJNxMPAsiP6k+JDyFgF
 kiX5xgfsTFBFcYJp66VNXp4ZJ1oiQqZ12UHO6sQyP5emfAriz8l7hdhxNPWpcSgtTAlNoCu0FyT
 xu/TM0EmYghA59ulr3pnUfqPDLQYDTjE8KqpadIrDmkAQXr/bXm8FebuByiCodOB+wDTg1Awby3
 yfJ9ha1r6GvOHtb0PTk8cSp1l/7qw7CaSarHGFC5fwO5hf8axcGE64i4S2MzGc+/a/MJtZHdFoV
 GlEr/TBCMC5zUDUNmsA==
X-Proofpoint-GUID: hXKhEl9_YCibvcReQGkUKOXgf-8ICN6x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

On Tue, Dec 29, 2026 at 11:48:44AM +0100, Loïc Minier wrote:
> On Fri, Dec 18, 2026 at 05:14:05PM +0530, Kamal Wadhwa wrote:
> > @@ -113,7 +113,6 @@ properties:
> >  required:
> >    - compatible
> >    - reg
> > -  - interrupts
> >    - vdd-l1-l2-supply
> >    - vdd-l3-l4-supply
> >    - vdd-l5-supply
> 
> Along the same lines as the interrupt pin, could vdd-l1-l2-supply be
> made optional in v10 as well?
> 
> On the Glymur-based ASUS Zenbook A14 (UX3407NA) and A16 (UX3607OA),
> LDO1 and LDO2 of the PM8010 are unused and their shared input is tied
> to ground, so there is no supply to point vdd-l1-l2-supply at. I'd like
> to send patches to A14 DT for the PM8010 that would omit it, and
> dtbs_check flags it as a missing required property with the proposed
> bindings.
> 
> Something like:
> 
> --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> @@ -113,7 +113,6 @@ properties:
>  required:
>    - compatible
>    - reg
> -  - vdd-l1-l2-supply
>    - vdd-l3-l4-supply
>    - vdd-l5-supply
>    - vdd-l6-supply
> 
> The driver is unaffected: it registers all LDOs regardless, and the
> regulator core only resolves the input supply of an LDO when it gets
> used. On the A14, the PM8010 probes and registers all its LDOs without
> vdd-l1-l2-supply, and both cameras work.

ACK. Will add this change, and make the vdd-l1-l2-supply as optional - needed
only when ldo1 or/and ldo2 are defined.

> 
> Thanks,
> - Loïc
