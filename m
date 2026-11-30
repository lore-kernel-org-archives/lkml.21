Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037767;
	b=feOgT4k7GCuYg/HmvbrMHeGPQzUivJuh3ixtKKfMH7POXDPFAYFbZT9MPKj/TU11v827
	 Fl72TWMeu3qNLwRxcFn9JNdtIY2tOh8YS0LBOXeB62yADWj/7+1kPvsyUcCbr2wf2MroS
	 kh4GIMqd2N/kOz/3ozkrA4+qG/B5SIwY0yU192h5HPdG289NQWxBFgT+fcX0x9g6oF189
	 ZniCebxPWwdSOm/oXMSgMTO/3GCcgxhFRMKIkQ7OjBPmodvkxfU4nGB+1yfKwlQwS7sWW
	 TtsIXx4l1JHKhoq3KI6jEmkQxoFkTkPk5qmitJGC9a9laMR+NyVWR+/z/2bZCEtRoEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037767;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=;
	b=A4LSdLSxGxH/mWpxHhEzD0271eOC4xUJ0+rYYrx5jYz+1abWsXyGMosVOlgjIXvExpHx
	 lDhruKJVbVrTypNng3pKbyiybcegDbsmI8cr+Ps6VWIiNxfFSwezXsDEWYxYe3Em8swa6
	 42MDm1jbDiNCJALbC4LCm0av0PFalKKvwyEW32Qp4OMZgSj4NIGMY40Wq+O9UIoKoxMJM
	 0j6xN7cp/+z+Bm3UyvSLm40L6Sj8kh4Gwa2be9+L/8t7M4WpGl2WWj6nI+/tW98QyucI2
	 aZIAQFNn/ufaBxagdZpFmQayefeKDfP5H5bcm1K9RruBK4VR/OO5shR+ZaaTDYUEdRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pL9TtKUV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Nx/C+MLW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FB9606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60FB9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pL9TtKUV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nx/C+MLW
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHras1969781
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:22:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=; b=pL9TtKUVbn1uUR2H
	7zvtCT7Pe1Rgpk0JNmqyaRS+Tx3PHb8oteDrtiWKvIUJSNhkOPc7ims67cWogEBM
	oYQYgD9t3IE1pLgdMLKy9kFHU5bbCrXAj79m+ibmCFDcQ2cJ7MTks3StXeRbRuFA
	Jb7jR2YEaIdhRnBq02bwa3e+9pmJafnDBuBpC5mF8n+KE9VeZFPV8CNRwTmqBzYu
	LFKIO/iUdLlDB2OhZ8KqsIkTR2R1DNb2+x59LgNjH1UxnZThjpsMabAMZ+a6Z1Ki
	obqpeamKn/4JhYJ/PtfKcqHGQmU2EcYwhGTzsllQs7H/W4RJBfYecZmMtpserh9L
	3sLmMg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793g8bf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:22:45 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a064f294cbso7890125b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:22:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796037764; cv=none;
        d=google.com; s=arc-20260327;
        b=heXCu8dEcpMgBqFxEPk9A59erjH2jwiFqaZMlYXTsi7bsqD5EBU0wGYz/iqxOKP5UB
         sTrz7kKe0VDI6XlLRVIq3ArspE7nJoaoCZ+6Bk7LRXR0TQYZfissiNQy2a4xzKUm8xYz
         a0FLQxDusnUuSS9HOpNC4RVdiecn7Ezi7R4vrhnTg9fViaaIAiH/lj0PiBNtUT82Y97Z
         waXpxg1JurIm3om3GRSBNsEbzJPJLuyEGu6mqSqPlFRRds5odiQnrFsIpF1jEt1g3RLu
         2Cl5UyisP6PLcAivHV3Egaoz7ng43YX3CuufVVff9C0XqbgS9PT72QlAmQix6CBbo7xe
         sBRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=;
        fh=H22dBBfMy/kvHGtq6RSj5fSdI5CjeZPLmZ6m5guqWw4=;
        b=mNY+3KUa105/AkNV9KiCZmlw/nB7ct8eNVq27II4fMpFah600snOYegFN1ZMhfkEEN
         McWLQg47m5aUA7WmgCWeM09PU9VUwyYyqgmMc5jTDEuVUHy80VkSLgAW8Q7GDIIXWuoy
         HU7GLEeqzdtDmA4owil2CzVzn0UZLCtayUuY9OeMMSMfYxXfddtGNCbkX3A0Vq2nK42g
         sAMc/Vk0DT+32lxadp479wjZ7yG9hEaS4UDUfXdCZAjr2EJ9jH4wfKaRGS3r+dh8fXzv
         u2N1Ous7I1I7XCpkhrFVDBcDRPhAZRTzCshSOdsQ/DqiFPyVWLugAhPl+9qoltNJpq22
         TcXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796037764; x=1796642564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=;
        b=Nx/C+MLWXqB+xBkEKWs31gengBgJC6ECMmm5zvpBMhHY3Xc8ASF3zWYG+myLroDgpY
         ziL7Aa9FESSVs2q4e/5xBpk6XCiwjTLABQUZtQGyz1EWqbfBh9qbFfnSofn/DAs90z9U
         rYFvmqhWK8lDz1qGhFddRNEchPFnU5rqGASs5Y/euOEgAWKP83Ca7U8d9Ng6hn0yDM49
         x/7J7Kg1OBCOSfNv4p1HgIjBhZmeakAn4P80D41VXvdaeaOJX+ZTKlBwVQrf/JaENRQv
         /I2kjN8HEkN0WIRYa7LbSkgUZXGQ2ps4q+mEK3+SkmaAH8yt5O4yJpqvZXiDRdGN7cZ7
         /sAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037764; x=1796642564;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=;
        b=xIHvSu8wzMkriZzGHLmZql5CCE4PHaDB6B1ALMf+NwR+uw6w/7QjnAHvBLVoZC/xyW
         e5H3VYwi4Vs6uByun6bpfzeQO9TzA5Z/o0XCIRKeoR/Sr2+P2aZkRj4GKG4p1HdGlHAj
         SZnMhosvXSamIKR95reTmOwqFnudC0SQdOPtF/YM4ItH1SXLdeJgRprziBkXMl6By2Al
         nyFs9zPSw+OgmEr/mSc9S8GJ5M92T6A3yXYIxUKKB6foZbDK8MYpHbqRbIkhgS6Y1AwS
         jcO0nPJzGHhHTpEK73z/lKFSm33uiBF+mxfOG+vnfvX4kR0S/X5BYt2a9czcB7Ovee6c
         LMrg==
X-Forwarded-Encrypted: i=1; AL+hErFOmDd08FhmZ9HpC27n/bx1spZ4M30yHjCvNs/qx8ME4PyBrdIpJyDjSzHzOc+u9Cr/2VyHfRnoOMC/C/w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BYTBP4vGUURkxL58C8ZqgAYXVOJW1/VWppR70XHmudRhYKUhu
	fgCYE+0hYi8e9pTlmfu5l/onnZ3BW2VuCVw/USc3Ve1vzrbxqm60y4OhXx+2BENeLyJwxN9pnk7
	kDfmuXFNUsiiR9xOvIv/KtDXOOQ9OW5IVmDTDOvtdLg2lHo3URdoTmrYWggT6OE+4iRLoRtXPYZ
	52Q2R7CKTpg3K+HOHSe7Rus8r4gyVJu9cZNgCKlsT8Ug==
X-Gm-Gg: AZFdTZe8YFh41okEuKnIXAaAVeG1BWhSXXy5QyhYpU3H+PQdXTfxxpfzcaa4mCCtQFF
	dSwvuTeYH40/xpuPtZnkR0IDFQaMwxJKETpOlf1tFk0yaaeJblzTkY1TCZSvbhzVccFmFKWgudP
	v9sTmwz/2UC6f8EsH5e7DaCIA8Nt4h1o+KUDqXuYwe1+u94KhAk1wyzxU85g==
X-Received: by 2002:a05:6a00:852:b0:89f:7ed5:865c with SMTP id d2e1a72fcca58-8c87bacc478mr30508766b3a.9.1796037763937;
        Mon, 30 Nov 2026 03:22:43 -0800 (PST)
X-Received: by 2002:a05:6a00:852:b0:89f:7ed5:865c with SMTP id
 d2e1a72fcca58-8c87bacc478mr30508742b3a.9.1796037763466; Mon, 30 Nov 2026
 03:22:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109210714.3862-1-ilpo.jarvinen@linux.intel.com> <20261109210714.3862-7-ilpo.jarvinen@linux.intel.com>
In-Reply-To: <20261109210714.3862-7-ilpo.jarvinen@linux.intel.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:22:32 +0100
X-Gm-Features: Aa3M54qOMYDN1jpMstqGRUsDch8quc-VFKjnPxBmkcq1moQXVU-3OdgDx-gP900
Message-ID: <CAPx+jO8zsRQ4usGMQX4JSRopVmuDO4AA4hMNpeB96Gi8bJvhZg@mail.gmail.com>
Subject: Re: [PATCH 06/11] mmc: sdricoh_cs: Depend on CARDBUS
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
        "Maciej W. Rozycki" <macro@orcam.me.uk>, Ulf Hansson <ulfh@kernel.org>,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sascha Sommer <saschasommer@freenet.de>,
        Dominik Brodowski <linux@dominikbrodowski.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfXxCbTgUwe2gH8
 tp0h+yjMrJPqy6qr0x2FUU8F8ufZOnoelTlWcf1tDl1+f0L39R2Pj2KaybPO42NSH+QIvI776RH
 Do3/LkKZSscrBuB3lOEVLLLAk0PX5IQ=
X-Proofpoint-ORIG-GUID: cqSkTHtbA0NVNuzXLpdnWzApzNPj_xM4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfX1O+RQRVoGkss
 eZ9yDKBWoaTfdQBneWczYBJO4cgPiSuRG6xQxB/RRioMURr7SeZFCllmeqCv2K2XhrIr2p8Jbrz
 vLoyF5goWaEJRxOwX8SVcRlpqk3nn0UzZ3b1miPDLVttnGqwXdGxld29LDyoJgW9byk4WwaWRFx
 OPb2Hn/k/mm/FBLZS9prexmg4U4RYCypS8Dhf9mvg5qDZ8K2wRDSkI3zNWNKDtW0ydUihNHU3T4
 7TVZXRjlL1niRLeDx9UmZolwfqJQ5Zwn0E+swfV3bgmuHDS247QCUpoWFkUZsrCJ8whragvp2N0
 A2cDoQXnOKRVpuEw6TuMNSolpSLDfh5xp4uyDrAwWu6nrKpJNcarl6cbG9t3GDu60JmA+D14F0w
 sfVL9+MfxktyxnIAVt9QPWBjKCY+U/fDjE5k8hflv0qnWNSCtsHSaYyM7ShP9JjfYiz3GHewTxf
 HyZhBlGqN+M6UN9Ugaw==
X-Proofpoint-GUID: cqSkTHtbA0NVNuzXLpdnWzApzNPj_xM4
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d5c85 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=QyXUC8HyAAAA:8 a=VwQbUJbxAAAA:8 a=b3QJYkDzAAAA:8
 a=qERSdpVT5wi8nVa4vgcA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
 a=ZYrClHXAzI6hOjfCDBRe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300045

On Mon, Nov 9, 2026 at 10:08=E2=80=AFPM Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
>
> sdricoh_cs accesses the SD controller through the PCI device of the
> Ricoh RL5C476 CardBus bridge. An upcoming change makes the PCI core
> ignore CardBus bridges when CONFIG_CARDBUS is not set, so the driver
> would no longer find the controller.
>
> Make MMC_SDRICOH_CS depend on CARDBUS.
>
> Signed-off-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

Acked-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
> Cc: Ulf Hansson <ulfh@kernel.org>
> Cc: Sascha Sommer <saschasommer@freenet.de>
> Cc: Dominik Brodowski <linux@dominikbrodowski.net>
> Cc: linux-mmc@vger.kernel.org
>
>  drivers/mmc/host/Kconfig | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
> index 79bfc425e7c7..6b18b66c10b4 100644
> --- a/drivers/mmc/host/Kconfig
> +++ b/drivers/mmc/host/Kconfig
> @@ -692,7 +692,7 @@ config MMC_SPI
>
>  config MMC_SDRICOH_CS
>         tristate "MMC/SD driver for Ricoh Bay1Controllers"
> -       depends on PCI && PCMCIA
> +       depends on PCI && PCMCIA && CARDBUS
>         help
>           Say Y here if your Notebook reports a Ricoh Bay1Controller PCMC=
IA
>           card whenever you insert a MMC or SD card into the card slot.
> --
> 2.47.3
>
