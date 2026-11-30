Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058766;
	b=qj/azF0FbmN2XkoVK4JTAhR0G2jOmYSKaDTK8qIQoND6tJ3oN8BLZZKbVSJLaGuqdDYT
	 +ibuWac0af/4Bv6OhB16uUj0ZJuRfJp0gs+2qdCKCrU91J01llApRRljhMct4j2GWeWlq
	 LcKIBpXEw5JZO0bAKftsxvrzfzbmdU8Zhr+cHrRtKqXWmUKGw86ruN4aXYC/0n9VxuO7S
	 ksM5RxM1F6ryERDabaAIzxXYw6Ir3yVjeNeGkl3e6yQquZ53E6zYiPzE5nxqynAurVufH
	 9rcSeGAloCAlvfkkMfMb9M+3uQDvpK4ZGBQIPPBwoWswZtVgly4SKE2gQvXbJA0Ss9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Lu2VM0wnrODS5ulvZFlP77+slVIOtkqjOC15u1AUJdM=;
	b=jP06Gxt8dpOoxGSO/nWClhXfz/GvY58O47W4vTjewkuVqwVGW2ImcrchUub+qNh12/h5
	 s+znw6c+/lQ0s6gURL3bej+nE8odxF4oTVMlIudElFnlxTx5KRIfTBZVdA4DQj0Vx0wb8
	 fPgSw7lFheiled6nXNi2UeuavIApxbp1dXyXmkYhSK1cvq43CQQUW1YuTqZVLLpjekhXF
	 xPledFL93vJSRirzu5wL8LpJG9A/aI0As7jSlKjZ+GgAQ/CQXKmDUjFqKxXoa3XiZkplV
	 AoINwSK+p+48H/Yauhf4zZMiRaU2IrdvZCgv5ZhaY6mstLfUz+tQW6D/Btp1DARhVag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jbtWjcUm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BU9QxX/g";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BB7606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9BB7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jbtWjcUm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BU9QxX/g
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjrnQ3116114
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:12:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Lu2VM0wnrODS5ulvZFlP77+slVIOtkqjOC15u1AUJdM=; b=jbtWjcUmn877RBK/
	AwTlpsC8QqdICU6gGsf8+36ZjeJxNsdKn1gL5Ee7np6YV1fnu+e/jtZzwRVXy03k
	uBBu4A8l118qFWOBsQhhnbv9AOiSkFkuC9dtqEJJEeKGWvGP6awLgNbQeKnTMIA9
	kOoSgUY23OYvI/OHAA4TN8f4hO+sbuUTWHZuJYWDvW1XQ9ub3hQCdLrSBHDHofNl
	6uMQao2hruhAgcTYDN0dEYlafqeNEYVPYGJBZBIvnfIGZ17Wi1arbMYPkTn6eb6u
	DbmvyChnkJrQyXwmuzUwV3QlljzDOitTBz6E4fkxp8yL0lg4WVYkMP8S31CBMGfP
	zMO1Zw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndt4c7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:12:43 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2c7428eb2so1749964137.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:12:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058762; cv=none;
        d=google.com; s=arc-20260327;
        b=Il7QqGGKhvDu41LnHdo0pcs36zho/maK+ksnbOm3Y1ArWr6ycjq4pNGeCjx72GtAOz
         wfN+SK9yUbfgj07k3k+ZyeT6pteoWQDd8ZzAwtBnjQT9vlhMmzTlSv28B+M58buj1RHl
         B165ra9lvtQ8VwnXDG3eMlNN7iIgbA7JQ0Cw6RNBwl3vcVxolDMXBojbAk8l49hBtiLH
         EvExqKaAodkm+RQJa+VCLmtLRpyao3aWqe71lgWzmE0CSSknrmpaNanIObaaOpJBc+qG
         JCIHMomMnZ5JRYAQ9Fk2DTKT6GfiQsbP78GbDgbZGX/iOfpEGTDNYQToi9m2AJ0hwW3r
         ICXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lu2VM0wnrODS5ulvZFlP77+slVIOtkqjOC15u1AUJdM=;
        fh=uKchUPN/wct5nUtjPYkkQt7oRVstCU8hDmPDjvJ/HcE=;
        b=pZgrDFjYsWo9v2tbGgKtSEfpH06nz/Ha8EGIQckjkkSIgxcIq1UgwLOktTGUjP30S2
         vH6bZ2Noel3MgiFwO/UvDp5QOYW/kbt1WgMsafR2JGt1OCcwYhuiF71U03WY7p/NO6gy
         APfSJAwVL16cgjLjE4rO3/UPcDQliNIDh7O1cRFj5i5MV2a9kUSOqmM8f5VahTadUsRy
         zl+8xuyCNPoqdWvZEZ0xO4fkEHBoSXgWlrtip/9OYBnlkCBd+jtgqqKblhnEeDZyoHCo
         BmLmK646ZD17gQ752h1pV4Me+nDInQuU2D3VlxTf5t2VKs9CF2ImUjb2q+Sp9BuuaUs3
         r4fA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796058762; x=1796663562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lu2VM0wnrODS5ulvZFlP77+slVIOtkqjOC15u1AUJdM=;
        b=BU9QxX/gSp33xhIiQvMhYmsVaFFsbmWGvzcRhBvMWt58YWZ6dbxPKS3DNA+srqDWoJ
         EAyIi0KH2Bs//Vm1UffT/x/ZOLOILgmjMDgTP3U6nfOBsq5nLfpf3SRQNYcTh7O8nxLZ
         A7HngqN6y9u2XG0v+X+ckmDJI/Tafh1IMIithEKvd1ZrIftxu2BqwDAc8kE0HtDOjhT0
         HgV8U0YcrYztyNi+emKlAJNBWuLJnGT8P1+7ZU6RZnpHtcNWhx7m/mJtcZ8epZd7AhIF
         iMEwYPcYPFw5RuqlUskTokcs0SZox4bn7a2qDdp2+b5VLJ+AdWgqvU5qzLmUaFU/MpKS
         LV6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058762; x=1796663562;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lu2VM0wnrODS5ulvZFlP77+slVIOtkqjOC15u1AUJdM=;
        b=v+WfjUpzFRm3LZVEZ0j3ZB3HLaeK3te9sFy8936YFwj3rF8CHptk7VD56OflLh/bz2
         qJfp0sHHj6Hoz6Jt2tG1tHYfbSLThrQ/QZLg+IsUlsfMiPKQlbTD+zIC5lxTS8EcybOc
         ZTKtXQ2lcFO2XSeNxrsgrhOB+nsoDIgykgUOgreY/wBLcWU8KcaY9hotqTTOahdgJD57
         izv7e6z4yM13cj4JpfsOAMhYGyG7FOMmUWhGiVX4D2b5osEvdWsFlXKhLa5TUed4qBMV
         9RMtZ9EBeQseRm3LDLeIR7yNUhtRhUwrfN0cnUw/RnMLNRYkvAWHOdV6pX/C7wALVtm9
         nhWQ==
X-Forwarded-Encrypted: i=1; AL+hErE7an6Ny+PnOKBTCM9kqSRNIwzFefbpAcypPZeYKrQIuB1MPYGUWqK155AKdyRd+AObXzEn6KWXnXMATvA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WCqZOouLvpKZ4g+78z7tC7h0ucMNpiMj3xiOy+IGOYjdsyC7d
	hOPHVn7p5/qL/linauBTFPvI/k2dtMh8tuoibG3MNc6Z99IatWPpPaYcFIcDp+ERIZfgXj2uamB
	JAd1k5Z0nb70PYIEH3XvT3hgVDDquDTP35Ezgo4ADw/zi9hGfuvRS8euQTpvRCRuAqx+Cd3Dig0
	wRdJliQclVgpcCvXFhzzMrB1VJ+Hb0KQVT4MR/hTQZ2A==
X-Gm-Gg: AZFdTZcTWBLrByewGUbSS1DGmMnVoFDi4qJfZ7QHrz4C5fgIysw9DkPzMLM5/DLzGuV
	NlHrNipmFqxqKI5wT+MNfyVV8ssLk3qiGsnNv8CqvRBK2Kh5tkNxVCmQWsxT8rTo24fQS/rUrtE
	cAckU1fQN/Sm6S75AKXd6ygDOwYXvJKkeoc34y2W+UoQI/9bKGpnkAfyxuSw==
X-Received: by 2002:a05:6102:604c:b0:7c1:5862:a97c with SMTP id ada2fe7eead31-7d739703879mr17336367137.37.1796058761798;
        Mon, 30 Nov 2026 09:12:41 -0800 (PST)
X-Received: by 2002:a05:6102:604c:b0:7c1:5862:a97c with SMTP id
 ada2fe7eead31-7d739703879mr17336314137.37.1796058761318; Mon, 30 Nov 2026
 09:12:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109153510.7161-1-hjf3108@gmail.com> <20261109153832.7377-4-hjf3108@gmail.com>
 <CAPx+jO__nDQsK8wQecJ1A0q9aBUifptVQb4r0pRdT-vL9KG-Jg@mail.gmail.com> <CABOQOSWk=zN=s7XbocKCV7=_Am=Qbh3Mh5OSKeC025ZRZ6M-=A@mail.gmail.com>
In-Reply-To: <CABOQOSWk=zN=s7XbocKCV7=_Am=Qbh3Mh5OSKeC025ZRZ6M-=A@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:12:29 +0100
X-Gm-Features: Aa3M54oE7-MCHc-83Pi7WMVNlqiA5pUPXKkYRqz15TXVm0O_9rC9kyIPR0xzWUA
Message-ID: <CAPx+jO_WrOqwxNx42FsR1pMOgTQFZunjgR0i+G0dthoLW3DqxQ@mail.gmail.com>
Subject: Re: [PATCH 4/5] memstick: ms_block: keep the power off during a full msb_reset()
To: Jie Feng <hjf3108@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Maxim Levitsky <maximlevitsky@gmail.com>,
        Alex Dubov <oakad@yahoo.com>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Hemanth Selam <hemanth.selam@gmail.com>,
        Yifei Gao <gyf161023@gmail.com>, Maoyi Xie <maoyixie.tju@gmail.com>,
        Andrew Morton <akpm@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0dae8b cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=dfHkaX_EcPEH1Bns:21 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=P-IC7800AAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=nrcx6x4xxuXeDNrXjJAA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: LreBoMEM0xCEGA30wDuJkDn1TTAwZXPk
X-Proofpoint-ORIG-GUID: LreBoMEM0xCEGA30wDuJkDn1TTAwZXPk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX1u0WBrLDQpPW
 rSc+DIWfwv829oUqNPnmxeXPwulfDGhdyCMPs/tSL7amTkCpbLzBbNnIdzzti60bbR2CIgTIQ5e
 a7S0P9rOIrw0rNBpHZZx2+74jYXxr/0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfXzm88JiRXD86M
 j9AMIsbf2xP2sDnHZNjcUXBfIGYie79YQjLsXa9fQNCf1kEuUloEVWX8mEH+PqVZf7Qe+lM08AP
 kzfOL4meINhaRHDS+DkTzw6bz2BO628g86CQF10hnmmmJZQScESpHG8KBVCMpz3xPGU0oEv2Kvr
 jwTXXBvownZRaAPqj3vvmQzdxZw5Mk3wNN4mCdZ6+5XRKIo6dJtYi3EUCFwWLHUFXNxcponyyDG
 ExKEFJMnvES2qnlKxtH5K7Ymy17o73vfmObsetHOyTnSVSpjvrBCv17Qw/YIF4oLDCTkVPVvvHG
 zO5i8IsJzzIGOfZbZETHZk8o2J5t2s1hyLhBZ125sPbo4J7TbMkxKMYnOCX0jvWL2G9cmYSn+r9
 VTMOpHzApTaJLDyhZXNZANEh7SAvKf6MHRYKlX2CWtMizo/ZqvnBJRbE2lYP9mfSwpzztNLpVH6
 f/LQpOmal5ObyBfC2Pw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300068

On Mon, Nov 30, 2026 at 5:58=E2=80=AFPM Jie Feng <hjf3108@gmail.com> wrote:
>
> On Mon, 30 Nov 2026 at 18:49, Ulf Hansson <ulf.hansson@oss.qualcomm.com> =
wrote:
> >
> > On Mon, Nov 9, 2026 at 4:39=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> =
wrote:
> > >
> > > Keep the power off for long enough so that the card properly
> > > power cycles.
> > >
> > > Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
> > > Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> > > ---
> > >  drivers/memstick/core/ms_block.c | 3 +++
> > >  1 file changed, 3 insertions(+)
> > >
> > > diff --git a/drivers/memstick/core/ms_block.c b/drivers/memstick/core=
/ms_block.c
> > > index e373eaf92530f..66672235a4584 100644
> > > --- a/drivers/memstick/core/ms_block.c
> > > +++ b/drivers/memstick/core/ms_block.c
> > > @@ -740,6 +740,9 @@ static int msb_reset(struct msb_data *msb, bool f=
ull)
> > >
> > >                 msb_invalidate_reg_window(msb);
> > >
> > > +               /* Allow enough time for the card to fully power off =
*/
> > > +               msleep(20);
> > > +
> >
> > Why 20ms?
> It is just a random number I picked. I can change it to mspro_block.c 10m=
s:
> https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/memstick/core/ms=
pro_block.c#L867

Okay, in that case let's at least make it a define, so it can be used
at both places.

>
> > >                 error =3D host->set_param(host,
> > >                                         MEMSTICK_POWER, MEMSTICK_POWE=
R_ON);
> > >                 if (error)
> > > --
> > > 2.56.0
> > >

Kind regards
Uffe
