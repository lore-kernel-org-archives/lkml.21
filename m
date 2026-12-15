Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345717;
	b=QrDXuEzCjgTuY4ks4ECRwKDrVC+of5VYcbovdyUupd4GrFJmu+FTW3Zth/rbSIAX7w9E
	 qUweQEqhI6a5w2y4xbTXAnG+ZtIB8nCGPx8dGFlxU0N8nX2L4l5jUkmTXfvJaFL5Vmx27
	 zciyJH86O5hHAasZFf/pcpyFxV01bk47RNvahp+Q1frOgt400Wn706ao0yr9v8ioWVFp+
	 gPZPKLe1iNukq9Wr6sSufltB1CA/l7Um3GP9P430BS3lPfqrQVXPwGJAV8L2MJ1phfdJi
	 7KgIyeJ2E8YzyxJzyOCAK8/VdKBRvnaz8/jBc+zfGYY7vHHN4WHZwXRBUaGMj51p2qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=;
	b=HfIsX+rspIH9vNElDP2+hF2qAazY5sNJRqjIJ6IkXrwFyrLpso6+WhAR5hPmu4D+P40h
	 iw28THfXsh4dtcU4ywhaiDMVN/iile9THWDPXLpSms0dcuvZBAHjPUWgc31B5H73Pjklg
	 wRuM0l3wtd9cmH5fAkKJNhTa48u+nUjOa4+rs4pryPHEM7MTAYeXqmKT0Csi3fsDdZpl+
	 WpQJb/lM/O7SIY7VJ4OsbBTYz2xG5oFRmvGxmBAlA2Ohy6GvUWzmNY+JkIqD76fo6wnB0
	 ROzUqwuzMG6GOC7i2nl2hWAOfXytop25LgI+mwIjvAsEdCLn2DHiJzDR4tHMVYhhpCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BnJAjSzs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kAIy2iNh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C1A606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BnJAjSzs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kAIy2iNh
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1r5i3493746
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:41:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=; b=BnJAjSzsBSGNe2ws
	RE+M5ox+5hPNqyosUquBLpPipE4wkq6rdcahrtXR0VZijAzBleCRJnd9UP2pqi0k
	c7fZXIS0jY7QfzjRB4bJCCob2s/HewyD6TNiM7CyHoBYx981SAh6wb3KGmGYMM40
	fU7KAXvn9waYgOWRxsG1BBJNuXBcW4wKIGXSZwvWGtotiep7LkOtPDCvKNGZ8EFB
	Ze7huiPyFNmiWSzWBQvZjM1bLI09hbQ89dxlYMl1wv+BwZRi/cCvuIfc4B38w95c
	e8dxY5dU0bQUuE2NG6Rlu/y5ccbNqNE75bVKlnjeWZtFQclfxmPuKxg/7EPi/8hx
	6nAi7w==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaax18-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:41:56 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso505676a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:41:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797345715; cv=none;
        d=google.com; s=arc-20260327;
        b=M1Y8dKMCk7LDdxDoVMiWOTQ/zgOV0vj0XPPyB6cNe++fjm9CacZotrgqP5TFjEVz6f
         4x/ehOPK22VDmA7sxk4bahTfE14aeOCpIpNXj7HSuk9+Vtwfc3wa7HyvVlKhhVk6kO97
         BNbTa60EjE0zu8VwX3QJT0/z9ey7wPUkONwViRKKOJBY+l3YKg0hApn2vmPFEWFlprJt
         qpQuuj5cD9rev3PLf3q9BlLFMqD5GlRGRh/4OuippY/979oMOaQfdQ/x1dejNwjbU7uo
         Dz7AXTsCldRzScS6rRD5swNeArMDxQC82fXW3CBQYrIN08BQRZLy0d3GSe/tVsLCd3og
         QB2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=;
        fh=95caKBH1pI3T5ZfEro39eJuEwDWVpDX9E2m9QBrs9/g=;
        b=F5bGxl9jpEniBng+gVSUenGGKud+5NfEOM556e9phRAp3FaHDwJuWxgER2vTi46mWD
         rdi9fIvIDY0vUk4gURNmwR/WoL1VppYjBy5ZTOrBej4F09PLFQ/A4RrkwDLAnvM8PaFw
         R9CJXpvV6sWeAmY/bb+a6gtz4r3grfQj3p+SChr6zHekXBVZGdXr/FOUFYuRMObljr8y
         V7DDZQWfym+xyTFjqeR+shy4jb9xed05uQ0qXnss23f1uN5B6fvIsP7CwtuCjY2vwpYb
         XVdJQIuktAX1YWZVixo7LOZTo3EJa4/rF+jRmKnpMnIA+chJaxLQvtQGzUlIk8mWNWF1
         VjsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345715; x=1797950515; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=;
        b=kAIy2iNhHtJxnseh3OUc7LoaTMUDmfz20CkzDLcoFdZXIWLmxTB0y9IuonJyqRVMpN
         j/jeg232Ru1KhcvmMq4VZKXAZOfn5TVWRGQRlxCTYylNGmVQH0jMVtmeJhIK3dpsV2ER
         thy5jeOJg+SWVjehOLs954o9jYu2dMgvqxqsZTlML6rtdNvdEE2XQ3Z458c4to4QBnuz
         ryrm6rwPfPzk7n7XLvWlzAtOsDMs1AkUi05LGHXPg8LuOcgtF8uZl0ItmnkYVRtST44E
         2HUTmhsFSIhGEOm8EIrFdBrVuadZ226M6oQhe8LH8wrRVQhV48kJSvsU9gKXFNFEDJ/W
         lBMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345715; x=1797950515;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=;
        b=K977kwGZ9wDZoPV4njnBygrIo+yXKcYMcXJJFGn8vto+IiR4kAhe+JUYTDXbmgubvu
         NlJsEJO9YJICw5afmOdHorDS277Fe70ffQ2DjeBpP6l4wa0eTFYcBSlZ4NohPftfIhht
         GadWvlfJkZO3Ij7k+s8NA9+lBkV3PYGqMZeWCc7RDI8rszE/of2juv4b6p6T0xwGo5+W
         kQlc42Hj0YSVO4IMd+kOw5IOD8zcnbBaTFMDpfNYvT1TgJ9Hox+JC6LvAIqqucaAHuRp
         yUyYSxXeIyolsdHNrbMDgVdwqBU+/HnCWaQbxcD7r82ot1lZ3NDtBQ0enaVL+YXXZ8NI
         SCPg==
X-Forwarded-Encrypted: i=1; AL+hErHiFv0xEh4nZNs5thRTbppFQBWI0Ci+yjTmxvz7Wq+Dt/5AZ/JY6pvmF3ay78Tsy704rlNZN/kM2vCMACg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+JWLHG9dScnRVyBzqKy14TXqIBUtcLdZs44KAUoA/3gU9vMi6
	Y0e5scz1d6akr4W908Ybjup8APRN2j0bN41TEI4R5w3pBOOO5u6J8Y8ZPYLP2ohoRTjSd7cS53X
	+n7/4nbPZLmaurg0DXaJYMVqdE1tEzlc/G1uCtbZbgyNzt14tlthOPJcvk/2baSlGfMHB3LA5n/
	llgbMmkyv5sqiyy7/R8qCWdw30hTeRdgSbK6va2oT5Eg==
X-Gm-Gg: AZFdTZd0k3pCIEiJZhYivdzVNKQLuwTuWfrCaljQhQQpvTHOmeMqY8KD2N6kQV90sSP
	u6Di6aBAzKupUWjgKoPABDmMPRcF4IP+0xruYXSM4CLAbk6uqku/8HWBNpDOWjvp5CsNJLRkPly
	OrNyCSCuZKszYe9IrcU8zaHIlsLGwYqXz0z7ehNyJtkMNDSmPaLUwKCVjU7BiqU8G5ao+g
X-Received: by 2002:a17:902:d508:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f4a92d8bcdmr78073455ad.43.1797345715301;
        Tue, 15 Dec 2026 06:41:55 -0800 (PST)
X-Received: by 2002:a17:902:d508:b0:2df:9057:8bf4 with SMTP id
 d9443c01a7336-2f4a92d8bcdmr78073135ad.43.1797345714800; Tue, 15 Dec 2026
 06:41:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204093013.1769384-1-zihengw03@163.com>
In-Reply-To: <20261204093013.1769384-1-zihengw03@163.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:41:43 +0100
X-Gm-Features: Aa3M54pt1KRtsKfgUtD9v6FCqLMISgrlAe4CjT-uIzRxU9Qja_HT_ijp0ykWcVg
Message-ID: <CAPx+jO-Cy4U-SRSEBfdz5S+r197+Vd45saYfadwKUtiGcPqLng@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-dove: handle optional clock errors from devm_clk_get_optional_enabled()
To: Ziheng Wei <zihengw03@163.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        stable@vger.kernel.org, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX2hMgodQkzxtU
 +paauMQKM1VYNrZpFCe5fcR5+IGojgUGZxe+eYXyHGWQszeuqK2ZyluDGqeHQNjvVfG83YhxA9j
 uGVLgsPnILuW+cheZ11ztr7XRm923aM=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2151b4 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8
 a=AT_PEDYTuQ3QSWNNinYA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: dFUqiTsdj8UebczMR9vRtnj5zMW66nMD
X-Proofpoint-GUID: dFUqiTsdj8UebczMR9vRtnj5zMW66nMD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX26U97xN08nNB
 qniEM0FMI7OEj4pBvUe9yRj46CYfEji/QWOcKChsWYOGp+jdzndi8FMgJXE7WtnbFyyLuRo/yek
 Ebvoj0/Eo70vmCv2rmZdF8A4q+L8ivvjHqAZQvJ/X/0FTQ2AnN/AHaWjhSXlCVLsZBjp3829epC
 wuaIIkXis8DS9LtQ/p856CIxiZ75EDdZZpugtfHG5qX8ExgI1vbqqFZrRwedEA4/vIXnj1vXY+1
 kNxASeVuLJ01RO84EHXwyPgI2DloWbJxUEUjaL8nd04MGUph2yt9AndSKEZ8E2zKvD3hqYS9vO+
 Xh9WO+blC5J0BG6gThshPfofrCfSsz1UmYuE9oHYNiHucbwC1y1k8ncbttIhuL2MuhWfPjsJd/I
 sESzH/riwQdQv5iTRZzEreA8CAcMOzD54G8SEM/A6G8J/ZDsxhcnA9vz65Qy/kf+uXx7lMlBFR5
 Jyx6t+cqBQ0IqUDkKfw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150058

On Fri, Dec 4, 2026 at 10:30=E2=80=AFAM Ziheng Wei <zihengw03@163.com> wrot=
e:
>
> sdhci_dove_probe() assigns the return value of devm_clk_get_enabled()
> to pltfm_host->clk without checking IS_ERR(). If the clock is missing or
> fails to acquire, an ERR_PTR is stored in pltfm_host->clk while probe
> still returns 0.
>
> Because sdhci_dove_driver uses sdhci_pltfm_pmops, sdhci_pltfm_resume()
> later passes pltfm_host->clk directly to clk_prepare_enable(). Unlike
> clk_disable_unprepare(), clk_prepare() and clk_enable() only guard
> against NULL and dereference clk->core on an ERR_PTR.
>
> Use devm_clk_get_optional_enabled() so an absent clock resolves to NULL
> (safely ignored by clk helpers) and return PTR_ERR() on genuine errors.
>
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
>
> Fixes: 1ab0d2d79b9a ("mmc: sdhci: enable/disable the clock in sdhci_pltfm=
_suspend/resume")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
> Changes in v2:
> - Point Fixes: to 1ab0d2d79b9a ("mmc: sdhci: enable/disable the clock in
>   sdhci_pltfm_suspend/resume") and clarify that clk_prepare_enable() in
>   sdhci_pltfm_resume() (not clk_disable_unprepare() in suspend)
>   dereferences an ERR_PTR (reported by Sashiko AI review).
> - No code changes.
>
> v1: https://lore.kernel.org/r/20261204091221.1768503-1-zihengw03@163.com
>
>  drivers/mmc/host/sdhci-dove.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/sdhci-dove.c b/drivers/mmc/host/sdhci-dove.=
c
> index dbfaee4a5..76fb2b5a3 100644
> --- a/drivers/mmc/host/sdhci-dove.c
> +++ b/drivers/mmc/host/sdhci-dove.c
> @@ -75,7 +75,9 @@ static int sdhci_dove_probe(struct platform_device *pde=
v)
>                 return PTR_ERR(host);
>
>         pltfm_host =3D sdhci_priv(host);
> -       pltfm_host->clk =3D devm_clk_get_enabled(&pdev->dev, NULL);
> +       pltfm_host->clk =3D devm_clk_get_optional_enabled(&pdev->dev, NUL=
L);

I would argue that this clock isn't really optional, at least it's
been there since 2012. See commit 5b03df9ace68.

> +       if (IS_ERR(pltfm_host->clk))
> +               return PTR_ERR(pltfm_host->clk);
>
>         ret =3D mmc_of_parse(host->mmc);
>         if (ret)
>
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> --
> 2.43.0
>

That said, unless someone objects I suggest you update the DT doc to
make the clock required and fix the driver accordingly.

Kind regards
Uffe
