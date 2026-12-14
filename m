Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797261003;
	b=XCUnqWbYMHIr4pvlYfdT/Bsuwz1R9V3s+z4SSj32hsFkbQDNWzLOMXTW/HBbTN3LrFnm
	 BJoiqkgdIrssduOuZL4jcDSglSZoIZkq9cdcGsxvbma+nbEcfbP/sgXnRx2OAqsbWHeG4
	 GxtCJHGjOl3M0r9aPisfb+y18G+ApstyeKdfOS1UKHxYjvRoO4ZC5CWsn1wfb1ajaLprX
	 2Mk7hYkT+zjQCipyFSAlnouFHly4tOJf5Hpvs1CHorraeYPr86McoyGE0t/2I+KmwPB6J
	 u74cj2dehspIlbFSG1ebwWDrfeMMZH6Pjs45BfgXOg8El/paFOISZqyUE07WWrZTtbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
	b=JYAN6K31abfIZZGvZ3sMd5qfvJmJDR/o9OLTS4ftTCd9UC0doglv6Ds4PxPmg08349Q5
	 KtDa5dKCZw9JHT30VNmC3FaF6teDO6J6z7mwlCfKV5OZBY6SGAlDHYBqC8IFYuRw9O/+T
	 c/FoYmmsaYqlQtjdATOKGIOpXS08aItSYpBOkG36pagXBglcydA3LYA5lefXJP5hSvcCc
	 wckbUTuwUZSOxMO5MO0Dywaw9ioVRJRHDDdm5fAFq2i/XEcNYr6tBDxJ7SPTNzzK+KdNM
	 UIeuJ8NuFMTI8o9WtjNg7MM6t06BB6ccGn/HCGztprW1XaO7XZEybbbc846rpNjISig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EGALJn/R";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvffTsEN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E941606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E941606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGALJn/R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvffTsEN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjukm2297328
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:10:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=; b=EGALJn/RxC2cT+hA
	K3Twd22NYdYGvI5nBexkC+k9ZHQJpVXybscm2h8kE+TlqytD34jD2jh+p5nw5+sz
	rGSmaYvdxFaadd1/YXGxDSBY3HcpCExGCaXFCYb0PEW4dTOCOlXwAcutx5Z5Vl1+
	OJNv2mdCCVbv4IWRxwpKmfgP9DfYsBNNACnaaV2V330uEbU4XGjTkNnqs2FPJvT0
	xoYkk3x7AhXZt8lsEmzeD8gXq2YS9xJl2tH+iJjLf0+eYm/ngbLxC56V3/NL6NED
	SjoBl8+HAt3C9CPrjRQcyq+tOBLQtiT5S9L95Ymyk8MZN4VNl+yGvSMuoDLuc1ma
	SvEwrw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9amc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:10:01 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e052d513b9so2352889b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797261000; cv=none;
        d=google.com; s=arc-20260327;
        b=S7HH66CNnA7PMUWhLEmRGSgdh00Lv2G3PR2+DjTrLuxgp8VxzKeRlMoIcgGU/bYz6/
         n/u5HkjryMfiLhBShVOtNIAve0epwTywcO+fvpJstg8PVioRkBYn58f+xsq/HANC+K38
         PAMjLmaYcLGEo6PMTaq7QbdSGTFMmWd/0HYbApqyXVkja8ZVzNrTSaWWfGex12M7UdQu
         cm8qbA9FBVjR6NfsLFUSF2Ygd2srq0AxrfA/Ylm6oSBE86HHgmlKNxgwFtGrIqOVCTWl
         Uf93Bik62/495m8bdv/WY1e4TCPkgiIcsgb0Cm6Z7z/hNr9/nKWg3RYAv7e8CEjm1eqy
         Speg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        fh=Vwx9f+I9tahjsm1qIwPlMLX+4Gzjlvno90d3BwjzDGM=;
        b=iqQihnra7dbHw/BQV7fmZSdaGwqxIWUMTO2/DYrSvQ8PRgc/H/Ad0TRm5lUslpPoG7
         bGvH1n5/QV3BlFc0BX8dzIyQnP6IoFKk0SaKFms6q6GO+ZEk4PpRbyAdQCCpuBYBvX0K
         JDZAaYEu46sLkzERgHIsNXu5TaAwGNIzZIgJlXI50N4wIFAQ6Waqn3YbMlTrEe+Yd0vs
         n+xrEeQ6vUKn8XQimKwiF0HQYF1LnYQoDcR+qaDChjCTyh9jW1d+Ya2HZZcz3js6+YII
         YeZ40CslZRaIsWHBJik8HM7xW7g0WBDkvDTkg4DxISr69edl2IalRJnsl+XxTbGetCBR
         iLYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261000; x=1797865800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        b=dvffTsENvWbvu2/ii/G+CXnZdsTqUXoWZvFnF09bAJyUny/AHYQe2OfR3K3BWHtCij
         oUXfIZXXOWIgo1Bya4BRMhwEe0nv6okrJbmEruzZUe+piKxQgDZrP7szZpI+O1d6AU8f
         Ovpw4gUqu67Gmk7PzCos+J3fqtJU1TVbBZrjmrLZ77DhAuFtgv9Rh+7vjB/Ntlp96HL4
         syJZB5VpGNENpEc/ht1ptLDsRmmfWj4wDPRv1mSk0sy0LeVSYQfZVd5Nb7tnT6rTSOjM
         nr6QuJBB/qUEdIeGKwEXDoNfKdy8buV967QKK8SSQt7zvNP6/4lt17q4/FQI8gff6vSG
         kE8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261000; x=1797865800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        b=1RDchiesnVT91bDmSQeBBa/6cE6V2AdkIUAt/9moFux635dFXlORz5owV8OnZL9hhj
         VMpX646hvEUuov8a/jAAQnBhWY0bvUzRdMgsy0eaxMraTYAfivWWbdQTfOQrQbAc0btr
         16mNAAepsvjNbNL08bKOBlYdpf7FKW584u4qLBPDNtHJyrlW4Q+3fcS5sGhxA17Y+SXE
         HkCb00uv32xXY3ZZ24mnxkxw9YbE+Q8fmPzm1kalJfX06H/hYfHzXcPKhsj+YkrXYi77
         Ddmxp6Mw7N6qh3mhPBVz73qnTAotwY47wrtbqoHWkZkL2njj4GQrVj6oSAVKeQmj3DY3
         H2DA==
X-Forwarded-Encrypted: i=1; AL+hErFt1+X8EPXCM5ZzrffwOEB5MAp4J9+Wfn8keYtnHe4/U7bK3cL1P8lF2G8+PWgwiUgR5kSc0U1akJDHARc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhg4ygmnApxtr9jNvhyqyYatS62Lequf9cdeDH80xZ1WmiqS0l
	Q3IA+CUuUJ7sFNGbfUieLJNzksHaFSpYZn+ZetOOGKFMAWrQOxFqdlCAOmjiSwmQfsDxYsGODbw
	N+yFMGXzXvjkQkUPpsvreZvIHFV5QkJUVk4tvuCB5z3OI1CT28MX6LTsmA/6s871HM22rhkXqGN
	cmKpHyUs4zkenBamHld65W612UE15rOUawaD1OOUfXHg==
X-Gm-Gg: AZFdTZel8zkgL1Dx4L+sEwRiJM3jkH/1XXgljy5krJouP6ADe8VXa/cItNCi+QBVTBw
	nniOeKt1lh4vAYRZ65mOu91mDn8fWZinz36eZL/3x2rD7eniKcJ/SGs5biVKPfH0jNcIsJu8FCa
	m5tjEMxTau8tBT7GiMKJv5ign94bf3XAKbooeaEKdFwWdSX/zmoBXppp49RdIIIA869wcu
X-Received: by 2002:a05:6a00:909e:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8e9ea8c54a8mr4548045b3a.38.1797261000286;
        Mon, 14 Dec 2026 07:10:00 -0800 (PST)
X-Received: by 2002:a05:6a00:909e:b0:8e4:bdfa:20ef with SMTP id
 d2e1a72fcca58-8e9ea8c54a8mr4547976b3a.38.1797260999688; Mon, 14 Dec 2026
 07:09:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127122236.4976-1-andrea.porta@suse.com> <20261127122236.4976-17-andrea.porta@suse.com>
In-Reply-To: <20261127122236.4976-17-andrea.porta@suse.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:09:48 +0100
X-Gm-Features: Aa3M54ppNqfii3BqY7tflIh9YkUkYPtV62Ys2TpTSQ9zJ8EOFb95XSqhn2FK1hY
Message-ID: <CAPx+jO-DTB3bjdwOHx2VcmhcS_2TP_EDhqsm9ojAiYoH-zgnDA@mail.gmail.com>
Subject: Re: [PATCH v4 16/28] mmc: bcm2835: Pass the CPU physical address of
 SDDATA to the DMA engine
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Saenz Julienne <nsaenz@kernel.org>, Stefan Wahren <wahrenst@gmx.net>,
        Dave Stevenson <dave.stevenson@raspberrypi.com>,
        Phil Elwell <phil@raspberrypi.com>, Dom Cobley <popcornmix@gmail.com>,
        Maxime Ripard <mripard@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX9omUf/djDIrA
 OSPaRxXi/govLDOvpmOFJYG1UXhvAsrgX6gUgfvaoVfmhTN4ARTfAPInYxnQwhKggteZRa7Lg6r
 8M/h1YAdStR7B9QzvMtTWpiLtCndcDocg3Cy7BKUxrqEiN9XMz307M9jbInLvrwXWimmAD76nM4
 uuIA6O3Kf40px/Nmgtwpn92NbgadoDaT8I3aj3lrP3aECu3qlIt49p1k0T9PpP8EE6FfZMW+G7H
 FQpvA9hoJnXxcc16XuNBB6vXFsyQV3Sv52v2BW0zu90NFnz0RTJb1zmPbsx8XXFDdFoWEs6Oav6
 jFw987WtPB/UPEL1ijJX+A9HtEdNBZrURQf2+WP06Gt/8b752PiYj3OwTVULrhS5P+TgKsB4qgD
 Yh9EwVdCGHo/1QDO6JR9hGC4nxy4qvJspvLzf0Y0/TlmDvy+HWU+xPZWYQvp/PKbgjKSkzLn34f
 WIDsjKbanYeqaT75JUw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2006c9 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=iox4zFpeAAAA:8 a=VwQbUJbxAAAA:8
 a=ZXzQLZOou8d7StLpO7QA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: l_N527vakhnCopFCt7Xq_kbY0shy-TPw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX0d59Y1AkeTfG
 Tjto2A6t/86yQPc1UIb8/gytwVcHSWAI9UH385hoq6xyYsz++G0sPYMT2VB+qvGsNJ2BIxBBEWD
 k/Zp/1AFe+gLVvEbimiRyHkQVSUXWJ4=
X-Proofpoint-GUID: l_N527vakhnCopFCt7Xq_kbY0shy-TPw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060

On Fri, Nov 27, 2026 at 1:20=E2=80=AFPM Andrea della Porta
<andrea.porta@suse.com> wrote:
>
> The addresses in struct dma_slave_config are CPU physical addresses, and
> the DMA controller driver is responsible for translating them into its
> own view of the bus. The driver instead reads the untranslated address
> out of its reg property, which only happens to be what the BCM2835 DMA
> controller expects because the DMA engine driver used the address
> verbatim.
>
> Now that the DMA engine driver translates slave addresses itself, use the
> CPU physical address of the register resource, which also gets rid of
> the open coded parsing of the DT node.
>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>

Assuming this needs to go along with the other patches in the series,
then please add:

Acked-by: Ulf Hansson <ulfh@kernel.org>

> ---
>  drivers/mmc/host/bcm2835.c | 20 +++++---------------
>  1 file changed, 5 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/mmc/host/bcm2835.c b/drivers/mmc/host/bcm2835.c
> index efd1903c3ccd..cea7b2b6d2f0 100644
> --- a/drivers/mmc/host/bcm2835.c
> +++ b/drivers/mmc/host/bcm2835.c
> @@ -38,7 +38,6 @@
>  #include <linux/io.h>
>  #include <linux/iopoll.h>
>  #include <linux/module.h>
> -#include <linux/of_address.h>
>  #include <linux/of_irq.h>
>  #include <linux/platform_device.h>
>  #include <linux/scatterlist.h>
> @@ -147,7 +146,7 @@ struct bcm2835_host {
>         struct mutex            mutex;
>
>         void __iomem            *ioaddr;
> -       u32                     phys_addr;
> +       phys_addr_t             phys_addr;
>
>         struct clk              *clk;
>         struct platform_device  *pdev;
> @@ -1369,7 +1368,7 @@ static int bcm2835_probe(struct platform_device *pd=
ev)
>         struct device *dev =3D &pdev->dev;
>         struct bcm2835_host *host;
>         struct mmc_host *mmc;
> -       const __be32 *regaddr_p;
> +       struct resource *res;
>         int ret;
>
>         dev_dbg(dev, "%s\n", __func__);
> @@ -1382,23 +1381,14 @@ static int bcm2835_probe(struct platform_device *=
pdev)
>         host->pdev =3D pdev;
>         spin_lock_init(&host->lock);
>
> -       host->ioaddr =3D devm_platform_ioremap_resource(pdev, 0);
> +       host->ioaddr =3D devm_platform_get_and_ioremap_resource(pdev, 0, =
&res);
>         if (IS_ERR(host->ioaddr)) {
>                 ret =3D PTR_ERR(host->ioaddr);
>                 goto err;
>         }
>
> -       /* Parse OF address directly to get the physical address for
> -        * DMA to our registers.
> -        */
> -       regaddr_p =3D of_get_address(pdev->dev.of_node, 0, NULL, NULL);
> -       if (!regaddr_p) {
> -               dev_err(dev, "Can't get phys address\n");
> -               ret =3D -EINVAL;
> -               goto err;
> -       }
> -
> -       host->phys_addr =3D be32_to_cpup(regaddr_p);
> +       /* the DMA engine translates the address into its own view of the=
 bus */
> +       host->phys_addr =3D res->start;
>
>         host->dma_chan =3D NULL;
>         host->dma_desc =3D NULL;
> --
> 2.51.0
>
