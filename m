Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711365;
	b=f/NNXSbDaclpnpVHLIi8vgsiXeLZb29UG5dQpC3gWYuiFcFeZH7nuoHzHiEt6Sy1wGjC
	 K5TLZommJozasqAwQPoZZHI3z6a4h7E50vfoN+kfx6X47YQ7LuR4HWER753S+oEaqJohR
	 13WHGjb1JVI4f34HDy/3Xglbr6KeXX1QxQGOaN/Sg/3ITJXtoDY5U0XjdxJNkmMPG8WMj
	 qKCH7exyxpvQCfVX0LBCsV8P/cTZb1o4QiHHUZAjvxViauPNxwGaP72xxR4trPnrRuQn/
	 FB1tULok8Om6etfX3qFaMiizWpeiokPiN4sFcSQjCtI5ZPSv8/6KNgOZuQ+1wIJ2DlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711365;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 References:In-Reply-To:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vthnvPq9wv98PfObqa8shFsuEg6t8EUr1t3Z25pU4g0=;
	b=i2y7fFx69iKDGeqRuWsOqhXldq9vfguXB679Ddjs/CJMvSfJ/AtpzAViZT6nTSO/QMN4
	 s4hfFVPMuk7nYzikl1Ocx+TzzDp2aV92fPzEt1fPy1NOlWejSSTCpJTY1Y1OuH7JH+nDv
	 ZO2UFH40mdJRqz4snfLjJEezX99d7oerXMff+jdOSRFW0GNhwsCQh+JEePVE1Pbdjdp02
	 h+F9DG/O3NJfzfUXVTIvuy4Nq/d35bWzVCX6euVZZEUhdizwOhSpZJzPBxeXlVCtyaRCE
	 LxCKASkvlTtlSwBOyo1rjAMfNlC6xlMUSt7DEyatzFYEqH+KZrFmtwiTGCVJrmq2vzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=temperror header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gMAlTLbo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLWjHS39;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A26E606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A26E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gMAlTLbo;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLWjHS39
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJJar0H133270
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:15:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vthnvPq9wv98PfObqa8shFsuEg6t8EUr1t3Z25pU4g0=; b=gMAlTLbovLTPxGvK
	1MaCWg7+CYvgtHyFa7ft02l6FVDIqVlcB54btfpAH6XImdv65p1HelB3mZGjuiCb
	F+yMQnPVX9Zss87PACcRORPLcwCViRnK2m9roVnDR0E2ERsNiDRCaFJKk1Bkqlzk
	sD5Y814/PLlMzlm99NDdQN7qsQq/bwJAX61K+JEH1oDo6ZkdPmYCxH64UBuFfIsY
	NVYBdghdM+MCa+X1P+YzuqZu6ihMj+iFl8e/185Gvt8exdUdIk0+H+xdOb2hLvC2
	vOCySL+LH1+doQn92V7abbx0yGPFjy2DZYeE4uZpS/evIIkO7kwfAU99Wmm7i2C8
	DN2ZFg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf9mrq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:15:47 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aad61c18cso341842eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797711347; x=1798316147; darn=vger.kernel.org;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vthnvPq9wv98PfObqa8shFsuEg6t8EUr1t3Z25pU4g0=;
        b=fLWjHS39+a7V1h6RtQ+n+E9OCK/sq8B5LF2Cg70zggjoS1HzrG6XHgSSIU0hA6NpRt
         iw8TSh4wZhYqPhtIlKuajCWSpnDdQ4l1foNl1tqf5REHwOlliCAskUmrF7HcY/9P4u/i
         UljTrPCK4rmjw9Q/LE7Oew78fI0wPLVE9wMGbfjzkDWUnJxGcKTv1w+PHygkeuK/+bnr
         a6uvLLsEbj1pzn9wQWb0PC/Rm5lXluRSNK5m6ApgCzGSb4dAMaY/GgBaOZicb6a8kT0V
         xIfRf9U/HEUuwilowh9T0ECmbTX0MzWHc8LOdEmXlymMBlSLr6c9v7qe5Sllf3EisWqW
         yJEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711347; x=1798316147;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vthnvPq9wv98PfObqa8shFsuEg6t8EUr1t3Z25pU4g0=;
        b=Hi6bTIOHM2cfWKkFWj2lszdEyycRXhSN8on/72N2BcAD1Aw61ifabv84E4dM9rGwCo
         177TII1TbUraxRvJnpFrKV4xIj19RFcaNViJJwRAoZ5eaQ4C5HUbWOWBCRvoJRcBcKaO
         p4Ypy8PcjjKRfE4bnU55z4GOiCxcx4wpQQ9zkXTgP8fgGVrioxvRHc3XQxypbhtuJ27s
         K5KgUfa/K51znqAaP8bvuc7N4TO7IsZmoI+cp++mmCru3+yDBHEZJTSjCDohBpxE9pbz
         z9+fGZ+I87VkPSBZ198bAmGg6b8ANnxp/b67YDMZinCCBeSErhaqehGjSYZE3RqukTyW
         XSrA==
X-Forwarded-Encrypted: i=1; AL+hErFXK3oHrhwxdRPqFIyfgV3v45bOuXYuhOIHUrrDSUfz+RUtAkob3PtzIBAZbAq8r31SLe1yWapLKEePeqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7xjvOripFSgTxCeolbD7Tyn6Kbco5C0do1szwnmmdPAJMGiIT
	55Dwq001xsFxqTGyrrA/2ZjqdszfxCLlGt2MfKvpLR0WhCNgQgGeLgxH5TdDHQpHx9mHhph+c39
	KkbHwa58EzmL6C4DD486r0fHjRNxIqYg9iui2t6G6pqcbNV4v2FZenqoU1EvDnZQnd1c=
X-Gm-Gg: AZFdTZcna7MjW+DaKDX4y4YCeAtefYC9Z/M0zCTofj69s5/0bZNhzUy3G3RiZcEpAo7
	dYS2rzx5FzajkA+GBTPd3mqf0NOyxx/ZDrxHLDxrEGyBKZAdn8ByHMsjCuymYZ5agykAnCFE+0H
	5hbVv28kkmLPOJuYCHJzbE7Qb1OcnIRgFO9Otbaun0pz292Zd9wKeBeMGTmG7MlMFelVZ8FxUjV
	U0KHTxujviy8iGZX3BEeVlzlU6zbqC1t8JGhEqF1iakpepQaMil/UyS3b2hjBgY+BdzjEGmCb/j
	oDlml8aUZ0Gache6ZSBxf8O/vg+M0q8m9m593axmXUZk8WZ3qqbQA7rA8iWcHp50w6rNQQKXlnb
	yLOj6+X63GEbSj+GuO8K8OrbFdsywfI42zIRFy8XdgKOkzWVD6QbFi6kA4Y3Q1GKAM1kr5zsm/x
	F50Ru9skSskLyyod6yuGTmRvehOwbuU5SQhldAFdmWnf/TOAOJgBfWj/tWvD3yu66AO2SK
X-Received: by 2002:a05:7300:7245:b0:387:48ee:d9e with SMTP id 5a478bee46e88-38a9a33e697mr3879639eec.6.1797711346964;
        Sat, 19 Dec 2026 12:15:46 -0800 (PST)
X-Received: by 2002:a05:7300:7245:b0:387:48ee:d9e with SMTP id 5a478bee46e88-38a9a33e697mr3879610eec.6.1797711346554;
        Sat, 19 Dec 2026 12:15:46 -0800 (PST)
Received: from QCOMk1gASIiYhG (66-33-8-210.colorado.intrepidfiber.us. [66.33.8.210])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm8831190eec.1.2026.12.19.12.15.45
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 19 Dec 2026 12:15:46 -0800 (PST)
From: <subash.a.kasiviswanathan@oss.qualcomm.com>
To: "'Jakub Kicinski'" <kuba@kernel.org>
Cc: <netdev-bot+sinfo@kernel.org>, <sean.tranchetti@oss.qualcomm.com>,
        <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <pabeni@redhat.com>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <horms@kernel.org>,
        <willemb@google.com>
References: <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>	<179705745664.3307.12556074402269185082@kernel.org>	<000701dd8a04$c353bc50$49fb34f0$@oss.qualcomm.com> <20261219121151.5aa1f7b7@kernel.org>
In-Reply-To: <20261219121151.5aa1f7b7@kernel.org>
Subject: RE: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU handling during format changes
Date: Sat, 19 Dec 2026 13:15:45 -0700
Message-ID: <000201dd8ff5$bb27cc50$317764f0$@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQFZu7p3DCBC2Gyv1Q8fICZG0eplMgKlZBmhAgYosHcBDzC08rg+nb5Q
Content-Language: en-us
X-Proofpoint-ORIG-GUID: exCEBdVYzRwfj_PqOexDjLwhSyBDK-Ko
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA4MCBTYWx0ZWRfX75z8dkQf0SpG
 4RFUs7iMlVCekxMQNS3PNX2Sakd4DQOYhXTm1n9q7t+ftZrkaiqq98QRz4yZG1K7d7w6lHLTOir
 Xa//grl0UiI/5PQ4wNQqC9KGrMYU8sY=
X-Proofpoint-GUID: exCEBdVYzRwfj_PqOexDjLwhSyBDK-Ko
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA4MCBTYWx0ZWRfX4q8Y3anCamiO
 BCkvzPz9HkRME27DTA1Fa9EHT1yYzKw8NxM3EXAVp9Gjc4/uB7fosqqbVCBbEtRvJr6abakZ55a
 cRjw1wZO5hDryKgzNkf9N58+Sf/e7m5HolCm/x0e7UtDANCDU87zbc4OcFxCpWISrGLdvDQ19vf
 uAgpUDJphQ4HcGbHZ8arHnZrxG30Bwa5Fm6r0rcyyb7q27/tJwqbgvhdDux/gEe+Paen5TAhkCm
 cOtU54/uipY1lvvrc3dtbbOQsfwJOZAhDCswKPa+uudZJQmOzl1d3bWCWnFowu1vuILL8b0nNRn
 lkbk8WOYDrDaigRn6tPWqggCsRbEsncWw6a9D4B/twgLw3tVu7cAFuPPs7CfjZHjY57zEOA6Qa2
 A+raMJxTX34qDi8U0Tgloc8PcmS3QShaQ9vjHXiJxRtMlovUGhCGw4tXIju7/JAl5lr59Kb1+x1
 Gor5VRc5vzPmKCLN+iA==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b26e5f3 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=OltkOWFNRHEXGe+8VJKHzA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=J1Y8HTJGAAAA:8 a=20KFwNOVAAAA:8
 a=1XWaLZrsAAAA:8 a=Be_NAGHY_JtC8-4gDOMA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=y1Q9-5lHfBjTkpIzbSAN:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190080

> -----Original Message-----
> From: Jakub Kicinski <kuba@kernel.org>
> Sent: Saturday, December 19, 2026 1:12 PM
> To: subash.a.kasiviswanathan@oss.qualcomm.com
> Cc: netdev-bot+sinfo@kernel.org; sean.tranchetti@oss.qualcomm.com;
> andrew+netdev@lunn.ch; davem@davemloft.net; edumazet@kernel.org;
> pabeni@redhat.com; netdev@vger.kernel.org; linux-kernel@vger.kernel.org;
> horms@kernel.org; willemb@google.com
> Subject: Re: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU
> handling during format changes
> 
> On Fri, 11 Dec 2026 23:48:14 -0700
> subash.a.kasiviswanathan@oss.qualcomm.com wrote:
> > >  - Whether the issue was actually triggered, or is only theoretical
> > >    (e.g. found by LLM and not proven at runtime). If it was triggered
> > >    please include the symptoms, like the stack trace or kernel
messages.
> > >
> > > Please do not repost the series just to address the above. Instead,
reply to
> this
> > > email with the missing information, so that reviewers can take it into
> account.
> > >
> > > *IMPORTANT*: If you do repost (for other reasons) - please include the
> > > relevant info in the cover letter or commit messages.
> > > --
> > > The evaluation is done by an LLM so it may be wrong, if you think that
is
> the
> > > case please reply and explain.
> >
> > The cover letter has this information already. Pasting the first two
lines below
> for reference -
> >
> > "This patch series addresses the code review comments raised by Sashiko
> > as part of the rmnet coalescing series. Changes were tested on QEMU only
> > and not on real hardware."
> 
> And which part of this quote answers the question "[was] the issue was
> actually triggered" ? "Tested" means you checked for regressions, not
> that the corner cases fixed by the series were exercised.

The patch high level description in the cover level and the individual
commit texts list out the issues and corner cases fixed.

