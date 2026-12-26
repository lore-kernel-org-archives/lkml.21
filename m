Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798257531;
	b=gWYAnF+ckls56CqvlyaiS3Ywfrd8SJDqwispYdOh6KZAUgnOMh5cEPrXKR14Et3mfnJe
	 IKSdI+VgobevhsowLyP+6WMJa1Bo2K+hUs4H72XjmGKaLh9csaIVBNG8v0uwPpqmHpvQm
	 26MzQhfwouOBEyQNQARiuD72UvfoOXUUwitdG7F5mdahf2mvc78r/YNajWei0Zw0BzW/m
	 mHhzaHtSJCzd3fsDFfOfKa11U3yqpwiBQ06JPcR134g9qkGNd9LnZjTRvZj92AR++2y8p
	 M34CkzLMBygyaEAI//jeSITSWK03nZa0QUDbCkOiefO92s8qa0B8fKvIp6c6mk/xNUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798257531;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=;
	b=ad3PLix2YE1l9tzlspihZaEZC8TnkTSEeI4GIB1RH6lHLKSGbHaVOxZms5dyYJQ9XOlI
	 R7WRm2r4zkQInJCYv74XgSviL0I8DYILfSC1Sd0lv84Apc90DeljyJTGAObuvEQzVUt/d
	 OUHH9IB5LvSWjJnXdWp9wUv4WiQOs4274qZC/OTpeZooNliUsmwxNKuhoOM6uSHm63vvZ
	 aXw589xfcXSLmF4hF8812YTNFyiUx1BlYlER98T8gWpgEovqsdvHvlS+qIYvvETF/GZoT
	 esDS0W/GGX8ePK2y6jWUl/OHw58w+zOs0mquBNtVQ4L4OwpxqeQP4nqD12SU+Zlk+zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LR+WSzhN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TcGQvZqg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F328606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F328606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LR+WSzhN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TcGQvZqg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ3appd1978010
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:58:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=; b=LR+WSzhNzaozk3c8
	pCuNUsG46OQH5Zus6n2NZMsvvrAT19ApWXS5fHEAWCqqVElGdJTQg/wMF41lj+Sw
	enSkpNG1iJ8Y5gzUT9dUnNQOzJ/y21N8mav3uQKv01L5LLyMUUnaToFRe8wdXLfl
	uT518jVEqikQctlrIaiVD1NP8fp45U7ooRLqkdvXs5YdIyDp8GvNOVP+NDoR5m/s
	Uhj8EmGWlbfT5glMJRkg2NjtMHOlibYlOs8FRz62sv2ksuLvcLOSeVYg0r8I9FJr
	jbxx4tvXiYaj+lpg3j5W+C4seWGt4vE2WAljfFddjp0oB+tuc5pm0Pbp5YNSQZFB
	Udbh9Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55yg2df-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:58:43 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso5233680eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:58:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798257523; cv=none;
        d=google.com; s=arc-20260327;
        b=hQ8ryVxVbLdkLDQA6zYskokFP5JDx/dc4XikMKrYWiycOJRSbXy+XoGITM4dPmINuu
         aceYrSfVb8jNFKMdzOTeASe0CB70iS1X9ZNMT+6+uMq68iD3DSi5kMpQgln8yE4mVdBX
         vg640HVq3ptrWp9FhywixlawmO+MF7LsnFvLTbcJNyq1jJvdG+G4H3KlGTJPlBExcVRs
         Bwf9I2FytFx8zhKPVn3n5wUsXxX8X+F1VJgUnraq7N4wkIeQuMsD28BU3HCGBID12bqO
         IxP0ZtDrp4liiUZbHr4O7K2bhBrQfreUPJBEnMnASstlX1TZaj6lC7U0Ea73KaC/xqyg
         g/uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=;
        fh=VcWNUa4gPeh1PjopFQnQ5DhbfETcNCd8ZzZS9oNalyo=;
        b=DdCggHyB/6v7CITaQ/VEkZq3WSOVPsYbjGD/c7S3537dCOQTv5A9kQq1xHWYH6MGjf
         nR0jXzWsj8gKepZbpbeaqVjny4e3N9nYvxvt/0cVZYCGNm9zbeTJx01M5MiJNFhH46bW
         Ml1WisA+d6d1+W1knWpcjLERfKiZbxhprbMT4ex3H27HfW7d/RL1gnp7rNwmXiMHZuZM
         l7eRLpBKN2VS9pREWUo+9F7QLsTr5nvJn1WNtudiqugljIJ3v+n3JncmqEhj9Y/6uZ8w
         tIkt+lsnYqdcH+0oekE05zHIer/9BylM2DtVIKrhyZxOYhyc+3wt9wwPB2fujkkrt/B4
         NL1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798257523; x=1798862323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=;
        b=TcGQvZqgrsxoMMzo44pjCaJd/Dip7mvi7t4yiJNa8Pc4srdk4HSWlU2jvBweVNnEzu
         kpFDq7zA7Y38rAwwU778tIwW7qjv9LA7zKqc2JINBIUz2LmLk4ZLtcr/Z2VUW7VyiarM
         m3PlrtR1OJNG5B9zs/nOIm6MCbOcqkZDxHHE5/Amn0h4GTrZC795g21o1gFcMVhdJ71r
         5bYsQQmjZcP18k6DUM17v4lOA/XPcGT5A++tAwiRfhcBF9+0PaL5h9QvdYh/GwyShH+T
         UQyLlUuM77ItUhZ5I2ruVwwBctlcAL4D9RqCWPzUd332yjyD2w0mu0XHT6U+Cz1hrISY
         d/eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798257523; x=1798862323;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=;
        b=Mg5skrml2Z3DitnmwVOL/PInB5ne0ufHAHr5ymHbdDdlbWbQlIQEPBK5BGUvF0bUO9
         EZ+MdqmUnPZT6Jh2+q9kuhx/PBeF29jMlVrszJ+swbsFO34mGyA3I/kI1jec+hjb/5tS
         EaLdl7LR2FFAc0ok+QzsER+HA1/5mmwPFbhiMaPGWfmLlUCJQOSGZ2wt5nTPhobXWg1x
         iqmTI2zqv1DrL0speALGscaHMk/R67PouEZxylNV6Ri1VmEFGTCVBDopcJAD3ISwCznV
         FFgM/NhMHXrh6QUTefhA52/11fM2/EYfnE0SDmi6kzCjYpDY5uGTsMlVOZC/e1eEPhIA
         +64w==
X-Forwarded-Encrypted: i=1; AL+hErGfhP9JzVVahbcB7d4Q4814rMT5OR3OuqrWErcDbLxQPj963ViNQieleOLquY2DpPSNcezGMKLw3PuiIMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8wRDok8/xrRRUjRSMwqCK7xxJfxcA6xiafwkfwgcdbtNeX129
	I9RLcq+ydahjNQJbJucnPIccQ40wbZYZdlPRvfuzC4OpcdTKtx8wvUJU6AUQzBUBkkD+5u1LT+g
	c2cRGGFz/kSDyMb0Gr02EVlUuGYXKBVnScX3CgRmuWm+LD+isagUrCGULN6hJkX0+zJU83FNFwE
	8U0jE2xv98cQruj6CvAB16GYh2M35vI1IXHGW8L+aLKg==
X-Gm-Gg: AZFdTZcdSh6w0RT0DeecV884FIRd8w/LbAdfWNLcxEmsup6QHIm578hn3r7Cio1g/7m
	X2P/jltUdlz/GkHBb2tlt0AL/0bA0UNli43Je204iOUHHlDDAX0Wrubc/klsmA/d0TBovw2pydR
	hYc7Arjw4Cy9BDSC7iBnUnEeW/5ihZblfBFmr3G2b1exkQ4Wa6zYowsQNHCQkSh9SL/w==
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38b278334a5mr20044306eec.20.1798257522757;
        Fri, 25 Dec 2026 19:58:42 -0800 (PST)
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id
 5a478bee46e88-38b278334a5mr20044269eec.20.1798257522213; Fri, 25 Dec 2026
 19:58:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-qca6595-pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com>
 <sashiko-outbox-286952@kernel.org> <CABEgwVPGGnPW6AEaX2XaDZc7uFOA4HuANYg=wF7OxR050hbhJA@mail.gmail.com>
In-Reply-To: <CABEgwVPGGnPW6AEaX2XaDZc7uFOA4HuANYg=wF7OxR050hbhJA@mail.gmail.com>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 11:58:30 +0800
X-Gm-Features: Aa3M54orsV8A6sHUVw8aVZ2Jc6BJLLuJDw15ZhVtLEHIKoRP74P6NYISK4bSNr0
Message-ID: <CABEgwVPtw_zP-KPMCnXxo6m7QCxEewnyhaQZMfzk+qk48-QhiA@mail.gmail.com>
Subject: Re: [PATCH] pwrseq: pcie-m2: add QCA6595 support
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAxNSBTYWx0ZWRfXwForcaAFCORS
 mT0jY++BGtzCG1NGTV1Y10e/nvc0DSmDgskszeiWbLgidToW+ogiUzG8tsGGC4Td5gfT5CgJ188
 3G26rbZXx5kxHuNnlCO7AAGge/e2L1g=
X-Proofpoint-ORIG-GUID: _JOoiOP6ykw5NCqPJp23eDdyLbTQOpQU
X-Proofpoint-GUID: _JOoiOP6ykw5NCqPJp23eDdyLbTQOpQU
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b2f3b74 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=c92rfblmAAAA:8
 a=yvfvfArHe2Dfeo_Y_7wA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAxNSBTYWx0ZWRfX49mUWQsBnW+B
 0egRVBT17/hJ9QDimlWIwSZlNU2lLclhDgbkUlaE6bok18o2gUumHfF6pLfiNIx38TjkM76jer8
 P0VT5bVPsQEXakJqR7txvMjJ8/BS0LqX8FtpDXmx80LaQEehdveolseWM4iz4zrNM7NoEsYu4KC
 3xhgWRCSPLkeEELXKZpev1I1EIDSuL67oEky7KIZJUHA5Zz9GKBXSWf0WiT0K9NkfA4ZBGdDqKa
 /n6VkxmywBy3k20zlzayIMsGONVovplqV+3NffuuKUxLiHvhe3uSZcc0o88bkvPR3pNb+4uTCVx
 d4Y2UZ9N0yAaxF0YZZHg+Z6KjWpgHsiPjQHIm8psijXhZjjJCNqsE9v5mfECLBQbwZNdhRIkggO
 BXnt09QpHyNWohjVjaLjgE2xH6JfBZKWRI5/On3fRMwnv9oGWj4ecBlmWyeBnQL9N5RDFhWTUfO
 VZ8/xC1lnxT9MIThRIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260015

- [High] pwrseq: pcie-m2: qcom,qca6595-bt has no hci_qca match or DT
  binding
=3D> comment:
"qcom,qca6595-bt" is defined in a companion bt-series submitted
separately to bluetooth-next:

    - patch 1/2 Bluetooth: dt-bindings: add qcom,qca6595-bt
    - patch 2/2 Bluetooth: qca: add QCA6595 support

    https://lore.kernel.org/r/20261225-qca6595-bt-support-v6-0-873611105267=
@oss.qualcomm.com

This pwrseq patch targets brgl/linux.git; the bt-series targets
bluetooth-next. Both will be merged via linux-next.


- [Medium] pwrseq: pcie-m2: wildcard PCI_DEVICE() match for Qualcomm
  0x1102
=3D> comment:
A search of in-tree drivers confirms that 17cb:1102 is not used by any
Wi-Fi, MHI, or other driver.
PCI_DEVICE() without subsystem matching follows the same pattern
already used for Marvell 0x2b43 and Philips 0x3003 entries in this
table, where the device ID uniquely identifies the chip.
No change needed.

On Thu, Dec 24, 2026 at 6:19=E2=80=AFPM Junlin Zhang
<junlin.zhang@oss.qualcomm.com> wrote:
>
> - [High] pwrseq: pcie-m2: qcom,qca6595-bt has no hci_qca match or DT
>   binding
> =3D> comment:
> "qcom,qca6595-bt" is defined in a companion bt-series submitted
> separately to bluetooth-next:
>
>     - patch 1/2 adds
> Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
>     - patch 2/2 adds "qcom,qca6595-bt" to qca_bluetooth_of_match[] in hci=
_qca.c
>
>     https://lore.kernel.org/r/20261224-qca6595-bt-support-v4-0-a83e866203=
7d@oss.qualcomm.com
>
>   This pwrseq patch targets brgl/linux.git; the bt-series targets
> bluetooth-next. Both will be merged via linux-next.
>
>
> - [Medium] pwrseq: pcie-m2: wildcard PCI_DEVICE() match for Qualcomm
>   0x1102
> =3D> comment:
> A search of in-tree drivers confirms that 17cb:1102 is not used by any
> Wi-Fi, MHI, or other driver.
> PCI_DEVICE() without subsystem matching follows the same pattern
> already used for Marvell 0x2b43 and Philips 0x3003 entries in this
> table, where the device ID uniquely identifies the chip.
> No change needed.
>
> On Thu, Dec 24, 2026 at 2:53=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [High] pwrseq: pcie-m2: qcom,qca6595-bt has no hci_qca match or DT
> >   binding
> > - [Medium] pwrseq: pcie-m2: wildcard PCI_DEVICE() match for Qualcomm
> >   0x1102
> > --
> >
> > commit 454a8f80e6cc244501e9bdafa25fb3b3854e65fa
> > Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
> >
> > pwrseq: pcie-m2: add QCA6595 support
> >
> > This commit adds PCI device ID 0x17cb:0x1102 to pwrseq_m2_pci_ids[] so
> > pwrseq-pcie-m2 creates a dynamic bluetooth serdev node with compatible
> > "qcom,qca6595-bt" when the device enumerates.
> >
> > > diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/powe=
r/sequencing/pwrseq-pcie-m2.c
> > > index 56c5d51293c10..48f437c867950 100644
> > > --- a/drivers/power/sequencing/pwrseq-pcie-m2.c
> > > +++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
> > > @@ -215,6 +215,8 @@ static const struct pci_device_id pwrseq_m2_pci_i=
ds[] =3D {
> > >         .driver_data =3D (kernel_ulong_t)"nxp,88w8987-bt" },
> > >       { PCI_DEVICE(PCI_VENDOR_ID_PHILIPS, 0x3003),
> > >         .driver_data =3D (kernel_ulong_t)"nxp,88w8987-bt" },
> > > +     { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1102),
> > > +       .driver_data =3D (kernel_ulong_t)"qcom,qca6595-bt" },
> >
> > [Severity: High]
> > Can hci_qca bind to "qcom,qca6595-bt"?
> >
> > qca_bluetooth_of_match[] in drivers/bluetooth/hci_qca.c has no entry fo=
r
> > "qcom,qca6595-bt", and no binding under
> > Documentation/devicetree/bindings/net/bluetooth/ documents it.
> >
> > Because pwrseq_pcie_m2_create_bt_node() uses id->driver_data as the OF
> > compatible string, hci_qca never probes when 0x17cb:0x1102 enumerates.
> > serdev_device_add() still succeeds and leaves an unbound serdev device
> > occupying the UART controller.
> >
> > [Severity: Medium]
> > Should this entry use PCI_DEVICE_SUB() instead of PCI_DEVICE()?
> >
> > Commit a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and
> > WCN7851 UART BT variants by subdevice ID") switched the other Qualcomm
> > entries in pwrseq_m2_pci_ids[] to PCI_DEVICE_SUB() because Qualcomm M.2
> > combo cards share PCI device IDs across UART-BT and USB-BT variants.
> >
> > With wildcard PCI_ANY_ID matching, any 0x17cb:0x1102 card with USB
> > Bluetooth or a different SKU will still get a UART serdev node and hit
> > a failing or mismatched probe.  PCI ID 0x17cb:0x1102 is also absent
> > from in-tree Wi-Fi and MHI drivers.
> >
> > --
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca659=
5-pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com?part=3D1
