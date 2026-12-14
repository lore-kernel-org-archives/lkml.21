Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265066;
	b=etyZ5qBlhZ7uoR85Tq2gfSbsx2ypzeBEH2l6W4W0hIgd7lFW6o9q28k0OfzfFN7VVT35
	 m9iXhTyeZFNcPdqOc+ZmnscaKfR72rYXdxnlXkHHmFEw77GDUbRI02p6gnjLpg0TBKZRT
	 +OSpZ1bnZEfiR2OCLqOEZ7CbqCWUq597cfHTdxAMw8vT35jwn4W9gALiVdEM/1HVwP1AH
	 hXSLpOP+BCd9TqBkXaIQvZ7HeLYiVOrEr4H3KZK3Izqp0jG6j2qT0yJr9hsbh5X9eS/y2
	 1t/LF5sMIp1vUVTuLduSby4qs0tXOALmBeLdn7V2s43P5mNjqh3LB5SGo7ynHfqs0kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HLZ/uKvJSRk5ekpNwUgPsFSB6fORRGCAA7PWyprIrgk=;
	b=kC/QkUAXPie5CY9QvpJf+dohMzVrBPUxzJYrEXlb7lMiOr5gf8pXd3ywDRB7Ck5CkyL8
	 NQUbljlgrmZElpO+PvCPQZ82yvnMP1R47tIHp3Waz4hHad4MF88v+Lxvxu6N11x9MOkAw
	 qRbNUFT2bpBqwH4Kq5+aKkLe2ps2X6o3c570cXCQNrhiNfLcqYTSxC/eSTFJjI9zCObdG
	 okMvAMXwijR394Cbvbry2PbzBGVDNfupnJ2iM2Ag7lAbJMJ2lHjPi7qNaLYxAR9MQteQX
	 mQ8TboFCPLQweXZZiDvrN9wLuxQA99utxMf/URFMkb/JADTZgj1nzN0LI8BFIWbUVRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mALNnqRo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RxhLLm53;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F20606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F20606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mALNnqRo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RxhLLm53
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBEAf1297847
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:17:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HLZ/uKvJSRk5ekpNwUgPsFSB6fORRGCAA7PWyprIrgk=; b=mALNnqRo2PsiSqsd
	0t5Hjbm49hz/8vs42dUNJlDkfTCp/XivuM3K+1JV0IlY7BTV7AxApdyH2FXb5aHs
	Nh0OkeNNU66WHTwzUKvfbyaMWZ0SP87E+6XKyI54t7pvv+MO9+sxkt4wktq6F2Xw
	URtCjgQHmESO/mYzqqmazK7rWQP7Psg7r2QyZMuZ56bOFw6Ga3Uk3PTgupM8qo2f
	Lj5+ysvcXee8qCkOX1vTMfQqxop0xRjjv/3BE2khejIvlOC18IvQRIqZ2mlMr7f0
	JDRdGb5M8DnA8vL8UocL6+ZGnp4MjJjRkc9pkkCZeM4Ze07FwE4XnwjwCGSRKWIK
	cTFOqA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsk5eq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:17:44 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8eeeab248d0so101937b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:17:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265064; cv=none;
        d=google.com; s=arc-20260327;
        b=MKv9pFymtriC6ZJx0ZwvePvx6sRC+AVaX+UNxWMoCJQcD5d0Oq1aRnULrUtzQuTDSW
         7SXD8Rp1N2zMCXeSou2jMSQLf+yQ/Z26pFvuECRyr/n7zcg0eVGFA0MsiNCJ5aF90ckQ
         7U/pgVVAUmYVjIiv7xocAb6xo5kPy3PT7ortErjQMDETpd2oTeV8TFu7vZ4ysubCnIpv
         5ILIu+Vk3G8qii0y/Wa3Q/eoW0tms1DqrAx0TQDFZvMjLkA/xqRZjBL3GcUd7M0FKdZB
         3si6E/w/+ahjcatSnjHirrolLmia3krgTZybtal6U7zaUBdWzLajryCkQlJlJrokDAn3
         hC2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HLZ/uKvJSRk5ekpNwUgPsFSB6fORRGCAA7PWyprIrgk=;
        fh=R33CMM0nwdWwxZRR+Um80VNnpg6tDGPa4mPTjFFXv4M=;
        b=MIN4st+kwShGLdbDWCPgoH9LMTQ6yeBm+953PLHdlL2EjXKrrlyJSBYJl76U/JLUcv
         6V8gVHAZEXIWYo2+uWK7Mz5WuRjCmZ0pFBTlkhRUcKoiJO/IFOv3mGO4/TpeghFYTunk
         Eomg39MMxzw6YT0gDgzNGjoOkTRQbAij0cywVAbdQv1hGxCC75EwirQU0f3UAnuIKfVJ
         FzBShT1wahmvRZtXgECpeCS6lk1FgnuA54QjqkYSP5jbKBKWcHZceeK8Qputp1D1/W8X
         ePzpAIyouLpgxnVjApoK0I0+Vj5+cm+3TSoNDx/PGk9I6MibQi+3qLoTBTb00W8ynk0P
         rZ8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265064; x=1797869864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HLZ/uKvJSRk5ekpNwUgPsFSB6fORRGCAA7PWyprIrgk=;
        b=RxhLLm53lRuOMpwpnQYUKTlMKgwFEDN+1/bJSDhVEwoIMGYwyRMQnPANTF/lc2mE0b
         TAGx724MlUxZgesCT5e1ovW7LSXhFAt9hKxx24rqqKVsYFgLiB+PjoEhn2CRfWIJVH9j
         t7P76wAr1xwV6lz89dy9HEf9N2y0ARK62W4m+vuC4Ozquk3Xue3HlAvOb9o8+Kkexf0d
         VvJPeC34ZKSfGWCNhulH0QURI5q1Kf5wGV0hdo/NgCZIPQ/Fz0yKizKJ4th7JOrWBja1
         XBW6T0aAj4GlOoj2SrO3dQI+3/F4ZPWJXc/n+moHj6XH53wCzlPDoqX3iLZHTn2xxVMs
         b+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265064; x=1797869864;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HLZ/uKvJSRk5ekpNwUgPsFSB6fORRGCAA7PWyprIrgk=;
        b=zHAARKB7wleSLYrvlnu2GIsQgpZsRVRhlllgYhkFMogXoosn6VDNpcaprMK8P5myCK
         l9x0CJ35r6riKGCr5soUGtOtKXeWv0zC8vU4ATYsx41NiHMCxVQnmwhFyxEGwJlFbE05
         x1+pIMGneuH8bA44ir5dYSMOrx0cK+kM+XF85q3Pi5qTLVJQti/sDKUuJdlukbg86HLF
         mNewATJlLg4qkS6wiJws6RzUKMwSRiZQklbHVbHJ2dQSg2iOP2Iw3SFMsr1/6/rqXYLY
         IH+qDhNcForn1cCwK8gD0Vx+576h4vCYw+wilnRp8EG2K3hyRsp8wWQxzZOIDc5T0REf
         A1hw==
X-Forwarded-Encrypted: i=1; AL+hErEfjg17P02Z8NPE6xUtQiAmyDIap1Y4HyKHEYCk7S3aIfSN6gz6H104EIZJkDPn6D4EtJ5iBZeiOmNL3D0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWyBMIGNJbfLn+rdQVZm3xNGlwrVke1eSf3fdWMABSU984FMPc
	9XWXkc9b0RltJufSclJFAm0aRci7pyTX8vuFWEDDVQ9DEUe3z4gJVg1t2OUA/aJ0F7Nl4Mh2nfH
	/MxJREO/Pm5aztVDrq8fSeC6QFEC/5f0qoNjy5ze6+P4J2x8ME7VIpbiPCQmuxxJPpiFSQrfDxX
	SJptq3VDEdECe6HAN+Yd5vNY9v2x6DyZOhMYwI3cF+LA==
X-Gm-Gg: AZFdTZfkjJhwoNAB/5+gOV7QnNXXPZCF3dIFphg4IVTyOPkVyy8NKVtDEZNStGo4Jhp
	+1H9T2mPzpf9lueoiQaTS7xSjhuHLGX0pIrSL1XbnhLP4zWZxPFAzVDVWH9qRLyT1ViZEwV/jlR
	h7LajzYdN1OumT5s4sxKlZsf/lYpZfU1ZJgeN5PPm+qppoVsoVqOiXVgR1oxdXA6Sj9TOh
X-Received: by 2002:a05:6a00:4205:b0:8e0:c5fa:cd1 with SMTP id d2e1a72fcca58-8e9848e7187mr5327223b3a.57.1797265063563;
        Mon, 14 Dec 2026 08:17:43 -0800 (PST)
X-Received: by 2002:a05:6a00:4205:b0:8e0:c5fa:cd1 with SMTP id
 d2e1a72fcca58-8e9848e7187mr5327198b3a.57.1797265063052; Mon, 14 Dec 2026
 08:17:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125014043.258-1-laixiangwu@cmss.chinamobile.com>
In-Reply-To: <20261125014043.258-1-laixiangwu@cmss.chinamobile.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:31 +0100
X-Gm-Features: Aa3M54pxkD_Q0hMMILOfaAk8_dGcGSkqyudauh1MtqKw5Mp-Umk99TCBZSrgCOg
Message-ID: <CAPx+jO9rRJ80gH+8CjE=K7HwnBWKJv+kQUsLQ=_vDODqOLYnXg@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-acpi: Fix free_irq() of a never requested IRQ
To: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Cc: adrian.hunter@intel.com, ulfh@kernel.org, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX0BhplZRxUwVz
 oST27BEEtzTKSZl43dAV0J9n+gN4LnK53W8Jw8nek4OhcUWtRWvOWElOo5NLk7Znz7iw2Izz2n3
 o19E5qSAYe8zsViUjug09xOsqvDy8XA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX/jw8kELD9JrF
 HiFJRSlSSLxwBTKj7dH6RaXVBDd/YAg0Yuc6TPJoD3aqSQRwBptlJrBM/ENsSaTqvNbykQ3WZWl
 pUEUNE2LyXaIvSqQpXABZEci85lkBL7kVagm0maFz6Qkc6ZUBnW+U3JEj7qHyZwTPxcpKeKISgA
 bFmN55DVsh+czO7TnMKXL6Z1O68F1XDYL89YC7SAawOCZFHR4tqWAc9OmdhqWGhy3VlllHj0nOS
 RXZhGWbjzGWnk7xAXyU0Ok4NTpSURC700YY971KxNCL+MLQpSwHjH/SVNkuLPqNLcjDL+V++BSf
 feSbl+mlWqM/0q4jv4wWVEEXG+i7FllZjwhBGkcWMeJu576qlKK40HKAYQqIDzGCy1bH9NDLwEv
 mEhcsfkYUwMoZtEWMEpqvnglMGqt4QDakr6QjQYeBB5udi7WwzTtbkn8qR9EHZYm57HSTGfk7up
 jRBavzUWzStvJ5UQPmw==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b2016a8 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=R5C9hjxsAAAA:8 a=QyXUC8HyAAAA:8
 a=w8S5LctCkZGcI-0AyP4A:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: lkNnrjZ1mmXZ9DIQaQrXOlTIlOWy1PTp
X-Proofpoint-GUID: lkNnrjZ1mmXZ9DIQaQrXOlTIlOWy1PTp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140064

On Wed, Nov 25, 2026 at 2:41=E2=80=AFAM Xiangwu Lai
<laixiangwu@cmss.chinamobile.com> wrote:
>
> qcom_probe_slot() stores the IRQ number from platform_get_irq() in
> *irq and requests it afterwards.  When request_threaded_irq() fails,
> sdhci_acpi_probe() already jumps to the error path that calls
> qcom_free_slot(), but *irq still holds the positive IRQ number, so
> the (*irq < 0) guard in qcom_free_slot() does not catch it and
> free_irq() is called for an IRQ that was never requested, resulting
> in a "Trying to free already-free IRQ" warning.
>
> Reset *irq to the -EINVAL sentinel when the request fails, so
> qcom_free_slot() skips the free_irq() as intended.
>
> Fixes: 96ccb858093d ("sdhci: acpi: add qcom sdhci host reset quirk fix")
> Acked-by: Adrian Hunter <adrian.hunter@intel.com>
> Signed-off-by: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
> Changes in v2:
>
> - Fix the Signed-off-by line to match the sender name. The SoB text
>   was left over from an older commit and was not regenerated when the
>   author name was updated. No functional change.
>
> Link: https://lore.kernel.org/r/20261110070032.1387-1-laixiangwu@cmss.chi=
namobile.com/
>
>  drivers/mmc/host/sdhci-acpi.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/sdhci-acpi.c b/drivers/mmc/host/sdhci-acpi.=
c
> index 84c705460..85705d2eb 100644
> --- a/drivers/mmc/host/sdhci-acpi.c
> +++ b/drivers/mmc/host/sdhci-acpi.c
> @@ -412,6 +412,7 @@ static int qcom_probe_slot(struct platform_device *pd=
ev, struct acpi_device *ade
>         struct sdhci_acpi_host *c =3D platform_get_drvdata(pdev);
>         struct sdhci_host *host =3D c->host;
>         int *irq =3D sdhci_acpi_priv(c);
> +       int ret;
>
>         *irq =3D -EINVAL;
>
> @@ -422,9 +423,13 @@ static int qcom_probe_slot(struct platform_device *p=
dev, struct acpi_device *ade
>         if (*irq < 0)
>                 return 0;
>
> -       return request_threaded_irq(*irq, NULL, sdhci_acpi_qcom_handler,
> +       ret =3D request_threaded_irq(*irq, NULL, sdhci_acpi_qcom_handler,
>                                     IRQF_ONESHOT | IRQF_TRIGGER_HIGH,
>                                     "sdhci_qcom", host);
> +       if (ret)
> +               *irq =3D -EINVAL;
> +
> +       return ret;
>  }
>
>  static int qcom_free_slot(struct platform_device *pdev)
> --
> 2.50.1.windows.1
>
>
>
