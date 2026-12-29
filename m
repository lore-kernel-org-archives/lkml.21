Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558524;
	b=ZTaskVO1OwJ5xGPnXPZnyVQQziCh6oawmxqUAAnVmzdCsLiaTQ25Qjux+xvGzaaDf5B2
	 tMrE5a+lShU7JoYY7FOQpzDkZ2ZfkIIPCh/O6lPfPosq6nRUEYwS+LKjkG88MGfGZWCPT
	 Pmn1zBaH2iNmPa1juRrLLMEC2epYFXzhGCBclgGmpf0HC3fTlwiOiu5uNOarYpddxHWff
	 50r57A1i1OH6UDx4vzjnO1KXk+C1W7xAILnNDYzPDjbcEArLUg1cfIf9ULwWP35M1lADU
	 hR8d6NmtcZwb7Cn5vDPkKb0ax1rVlvMCNPFqy7vUykTYX+xypTtuvH2D6x4SEhOq8IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558524;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
	b=kA4HyVywueS3gj/MZXJ04TntgXSrMfKZov6rvDmOoupDjbWer9LewRYTbKxYa9/PqsA9
	 SS3579C4Qs3cvxgGHHbENlBZ18YadVxPO9knJvaHLsQLNyXUe1euPQHlSPh/m7AocELbr
	 9HcmmtEOHYOXnPYnPeQAc+l2Xbk7LrNOhpnmA4UGq9jxwf9hzTEQA/IV0RoSHJ2OFicWc
	 WQ1pw97zkM4shWALIvAgSkOcU8F8op8d7G39gA8tD24h0dvjMGSuA9aBv1bzWIt/cGuCM
	 zlnVH0+BYo5UcKnVpJEB8YzSak2xiO5Pg4vBG3vpnFOpBFcaRP4SWWECzElE7ck2/3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNdRlXcd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0FC606A689
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E0FC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNdRlXcd
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFVNR91334277
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:35:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=; b=NDEtWHr3ZwdZ6cTa
	8n+aq7IfDb8NTb1KPYUQaNXRe3ICyuxLtp44WJi4jGf0KhdhKIzWmlDg+pew5Kmo
	g2/mTb3Fwu4u+I6YwP2QmGXdHukvkGuolz8xa3KusoOkHTqL/WP1gcD6X+zc+3JW
	n0zLPq2iE304T58VvICSgadEvbsf7IWvqd/YA1ChtVQDcCXCPp0HsfaNCJo/Ay8V
	DhhqJc5TYZdJKqL6/l7LIBvPVcawqfxx5fxZiQ/FQisLM9yVN6WMIWfdhQ2MQGsw
	5Fe1XHifxvNK0MTeU0YwUh46smiqzI8+Pa+obQs/7r7QEreIKoh0AnLTRRFTgw5k
	nKBBkg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs3jbs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:35:22 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f712ccdbd2so48861335ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558521; cv=none;
        d=google.com; s=arc-20260327;
        b=eQqIKfj9QVVZDGT5vLVLhCIrOlvMIk5+QxY6LVeuMYs74EJrxZDHvld68Gv/AIxcy3
         N9N60nZQFMtmLUycKlVLqFO4jxgFT16Tt/IGTlR+OyVMugmPJgeZDk9reXJeKoUwIfWO
         MkO1/4ZSy0P+QxKh/mlNxHCvalGJcXBaQscVBvKKi9xFTHidZzilVjYkIcOJYs0FSF3h
         oTrr32buS2Q7KhiweT8tSGD/cvVgmAtLl5DGUFLHdxdbCBFZdtUdrNlY/N3luzd5m4Tq
         V0sPvbmlBN7JkzZxqWxS87MAS7AdQ1bLZ/C+uESXWvpw7Rcq06pCNrABaZOJ4hgkvxFa
         x2Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        fh=RZdg4YvmX7mG07esrSUzJSeI2O7Wr6MgP36kp9o/5uA=;
        b=QEgRhJfTpoQ/qVPDaEX1NT2y5qZS8lnBDHDFelwf/ADEPP7HgSUr7FKKfHwxer30PQ
         7/T2lAF/cvEznv/WvQF+oa4WOm69qiduk6oYNiVKF+Mqa4dszopM2pw0brnyDaE1SeXv
         FtUI+Zl5CapZ/XmWlw4XEohKySESe/0x/axmncbCxh+wlxiahOp6fQSTjOxzNWGMkjqx
         LS/MuEMeC1j7wG6jG/iNTNHfldj/JMeG9hvgpbGKVmQfF96Jrllmn40wnOnFbyRqAiAb
         dnmji0mvSi0M95sm5Q5pozWXXq9OvFgBcyDaoM30sTsAICzTQ0BELIzrGQjtVc7cTz5A
         FuVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558521; x=1799163321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=aNdRlXcdSmPhL+R31n2gFOdIXVp0MOAaj9+uWSU5zoybuADIYW1/WydoFyFC5W1909
         ZuFw4B6fZ4S0hDvAPX4Pf+4ct7cRqmzxTdkkINTmoYBI9QnPggdIbFISZPBxxTo1D9Qv
         lPJYXPwPsmblgovlikSn/OCBGeJ0+l04tBXw5nzahHEyu2EJJwTiZzu5d6MXBJlp64ji
         jDsCe8sz2ks045sEuJjvSTBQfqov/SKDUBBE2OhwvzWky9q4GyhbY9XB0tQ2ErU8iYFe
         5kdCeSX5eSiJAD+p3FnnTQ5N0IJm4Z5+kGrT9cbZrDbal3VslOZPrEDqonN24I/oz+qv
         j+Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558521; x=1799163321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=Z9kfGbvvdBxL9CU18E9Jd1Cv9P/3TYFE4IFSzFCBiQwiXMcUS5pa8zrUS81nvZrhGH
         9FeptFCydOzCfeTcFW+Y1k8U6XXmGwobXuYCA7Nu6c0DEhBFK64CVB4xMSiUB4pVi9VZ
         3Vgqsn2sh2iFSXkkCwjOHQv4F5/TQ1Vd/75zvTg2kOhZYOx3Duq4mVpm8y5XQvuNlWDM
         Tru6lwyVSS6k3jeJRFI5pzOu0hCzT7PskllS7B4sHnMnSRYxmz4bZpmNgodvMWBjXTNP
         Mhr1xa7gnI4QngGFroggiifHXDX0sRkQS7ItxALrv2+0+FXU55lz8P+Yt7OSC3S86F9v
         m41Q==
X-Forwarded-Encrypted: i=1; AL+hErHNs3amBZNiuZ8s3BFxeaD0JCkKgdWpkgHdB1Rf7K6evgsBP2OmqS1xA+f3qczz33Lt9dVWspincu7UzeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uESloy12KxwVH4gQ6dpx3yzNZm4yFnz5tZPKq9hNHf2mRTLAQiU
	DIKJeGM6idYi7MvUysbLjikMCi0K2M8pdhlWQG/P6LgTgKe8JQ7zylR+Qty73nIj9KTcE2KYfps
	wH/npqWEMvl2AyslOpltcbKWHKEO4687dgAAo6Bdosz10NLpbgh4RZ7O/wlEAuzJO11cnOY6sAC
	KcelcOekHWShpQGPWfe5gANfeoVTVqAWCN4+5IPzpUww==
X-Gm-Gg: AZFdTZeJrZ8xxS+cZQ/0/rvdtFjxJkVMFDyFAnGhFuemeXjCyqH3mbTOL8bxhpzEyWr
	keg3eGVm6vmKOM0ReMDbc965Jdb3xZEaXRhbply1zo9eIfugDLeNY+UkwA1lyTAZzE/0m5CxXBl
	848FQAELXcWOmrJZQE4Nrg5GYsJixsv6oTbGj9Nf60LsMmrORj7iguOI/UKpeoUNDIX7DI
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr19132145a91.43.1798558521474;
        Tue, 29 Dec 2026 07:35:21 -0800 (PST)
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id
 98e67ed59e1d1-3bbbb7b6ffdmr19132106a91.43.1798558520925; Tue, 29 Dec 2026
 07:35:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com> <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
In-Reply-To: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:35:07 +0100
X-Gm-Features: Aa3M54okDkDl-ZEX1SCyCBsQNKqPcCfh-BmU7Q5WgaDVOTNgtRlErihrtMPtliE
Message-ID: <CAPx+jO-G6qvHwVrmVpG59sUbQzPHd_94n-fG2EJCNwUXEa=HnA@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfXwYC7jsAOdpFp
 gYPGnMiPe38wx8QGY4gYkVpAKJPsNGYl/ZvY8bs6vqNVZ9YfRChYy0TJZKR4+AQBLvKS4e6ux0k
 H2yCp4caSmXqR20JEsc3vM7GOTaigTM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX0jNnxjtsMg0C
 NtbUuq/CME5wx6VodHo9rCQlEhCiTlpZKSH8oty1vj3cZ4tEV2JXqydFk3ZY37ibz5ZUlWu9DOw
 BEU9VKJxJjUpkExq91hmWULiDsrskXEsdlrrq+w4xmgV0Sm3u+EcX64F1dbVNrJPJq74R1SEARj
 Uo+puMig4CQQx7nRsx9VM0w5nsYUh74EDlEyZ1pM+J976qd3jNUCCGXq2PONT7YAaa6d3dI18YU
 y7SG0lBA37oUBLzBTVVUahETD1TwLoivVxFktJ5UHEVTgu8ea6efcXy0+/CSRzOW5I/b7U6jLnn
 f8wgOM1Tt4Z8+3Ye22L7QLrSYc+TIfStDhGi4LYhPQlER+AFZX4FKf58ujwN1ErFIjx+9DcTCVp
 9he50iMCDb8ZnU+RWfin3fB0unZsqeU53BslRFShLYc5AXHYAKvEw2ZfPG/ILsQbyVksCz4XLjz
 CnVXWfSTuYr/v2FOgOw==
X-Proofpoint-GUID: 72bD-Groh9Mm8kp-iGMqtFX8oHTqK1Cm
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b33d33a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=OGjWj8McAAAA:8 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8
 a=OXugWyjw8jQUkc8W5_0A:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-ORIG-GUID: 72bD-Groh9Mm8kp-iGMqtFX8oHTqK1Cm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290061

On Tue, Dec 29, 2026 at 4:29=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> =
wrote:
> >
> > A single device node can be a provider for several kinds of resources a=
t
> > once (clocks, interconnects, power domains, ...), but the driver core
> > only allows a single sync_state callback per device. At the 2026 Linux
> > Plumbers Conference in Prague, the discussion settled on rather than
> > having each framework install its own (mutually exclusive) callback,
> > the clk, icc and genpd subsystems all install this one shared callback.
> > Because they install the same function pointer, there is no collision,
> > and every relevant framework gets a chance to run its sync_state
> > handling once all consumers of dev have probed.
> >
> > Link: https://lpc.events/event/20/contributions/2504/
> > Signed-off-by: Brian Masney <bmasney@redhat.com>
> > ---
> >  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
> >  include/linux/device.h |  2 ++
> >  2 files changed, 32 insertions(+)
> >
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index cbe05197d4a0..3d35becbc076 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -11,12 +11,14 @@
> >  #include <linux/acpi.h>
> >  #include <linux/blkdev.h>
> >  #include <linux/cleanup.h>
> > +#include <linux/clk.h>
> >  #include <linux/cpufreq.h>
> >  #include <linux/device.h>
> >  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
> >  #include <linux/err.h>
> >  #include <linux/fwnode.h>
> >  #include <linux/init.h>
> > +#include <linux/interconnect-provider.h>
> >  #include <linux/kdev_t.h>
> >  #include <linux/kstrtox.h>
> >  #include <linux/module.h>
> > @@ -25,6 +27,7 @@
> >  #include <linux/notifier.h>
> >  #include <linux/of.h>
> >  #include <linux/of_device.h>
> > +#include <linux/pm_domain.h>
> >  #include <linux/pm_runtime.h>
> >  #include <linux/sched/mm.h>
> >  #include <linux/sched/signal.h>
> > @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
> >  }
> >  EXPORT_SYMBOL_GPL(device_initialize);
> >
> > +/**
> > + * dev_shared_sync_state - shared sync_state callback for multi-resour=
ce devices
> > + * @dev: device whose consumers have all probed
> > + *
> > + * A single device node can be a provider for several kinds of resourc=
es at
> > + * once (clocks, interconnects, power domains, ...), but the driver co=
re only
> > + * allows a single sync_state callback per device.  Rather than have e=
ach
> > + * framework install its own (mutually exclusive) callback, the clk, i=
cc and
> > + * genpd subsystems all install this one shared callback via
> > + * dev_set_drv_sync_state().  Because they install the same function p=
ointer,
> > + * there is no collision, and every relevant framework gets a chance t=
o run its
> > + * sync_state handling once all consumers of @dev have probed.
> > + */
> > +void dev_shared_sync_state(struct device *dev)
> > +{
> > +#if IS_ENABLED(CONFIG_COMMON_CLK)
> > +       clk_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_INTERCONNECT)
> > +       icc_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
>
> This should not be needed. We have stubs and
> CONFIG_PM_GENERIC_DOMAINS* are not tristate.
>
> > +       genpd_sync_state(dev);
> > +#endif
> > +}
> > +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> > +

Nitpick:

I am not that fond of the function name, but I have no strong opinions.

Would perhaps dev_generic_sync_state be a better description?

[...]

Kind regards
Uffe
