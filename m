Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796623755;
	b=vYBHrIO2f7P5/oSHCKkJdtk8AgqYdRTFNCq1LwyTN66kV5yA2F+yBeEb15JXBRnY65aB
	 S0tgzJpDeWikkLm3FK8EtXLB1l323ay9qt/R8td5IDbHRrfTq6u1USnyZmw2qOmyylAT+
	 83hB09IoLP+Ub+gdR5I5CZ7FtLK2VSRsNa+oa3fQI+G4G3/PRAdfflVLtMwfZ7ieRjYEA
	 22lhkIsBkVhCq+OIbEnn5H5eqzPHpbVuvmAY9te62GByQoZo0BF97pYXcDN21pg3I7/Pr
	 4x+C6L55TWwemkCMThD8hFP2u9ws1Y/qo4xwX4SXhh7zc1iEGN2f0Bxv20x825iN+eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+HMkd+/eJoNr1eGFUN8QMtF4NkrXYPxTKAUwokzFQqI=;
	b=sf4FVUBTDXOgXDw1w57+Q/FBed9iiJxysiz0++mAGZfj3SgJOa2A9jz2hrh0Qz4pYHNJ
	 uVnLRdYhqlpzpe2lIsQ+6f7dX7E9fmRYtcDODoTyp3sD61XMhdIsTimDSXIJtJK+WKUnn
	 PrISDJU9hHRlwHkSoKcCzkQYRC8EIXqdqrloNhJ4DIrw15IZOb/SkDXWBh+pwX503CYcb
	 OwYLgDnuiPoyJZs+/NcAPg1WrTO/k0MrF8U7EsL6VFBptjWMEhyBIPbRE8Wjhi7kCmUne
	 bNQszrSz3W8v+PxcWP1Y1mY2aesBmGjOzUxJ+U+Gwl9sRW16WrXjsvmJR2ieeh8nmIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GgYESpVg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G4I2Ikg5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383E1606A699
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383E1606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GgYESpVg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G4I2Ikg5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746EhC546184
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 06:09:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=+HMkd+/eJoNr1eGFUN8QMtF4NkrXYPxTKAUwokzFQqI=; b=Gg
	YESpVgxnmgPXW0wzvsPb1YF5FbWrSSn5/9qx/xaJm3wLsdrDxx5uGA8MnnrB/tUh
	8Xy2iTXvWjgkXLPhG5FybBZuBb+6UHBIy2b6wrZdgVdedIbwmvkwWsQKrxKRCQsU
	1xOKFGzon0Ou5q19tIvwxgdnyynR5/IfBn8QDgFsM6QqFJrMyPw79o1R/EHZKUJf
	D/zoZhaQEtUz78ADF6vdXSQAtte1TdvG5M5I9Tahhjtgv3g+bqj2wwtjfuUP/VcJ
	mzRoBs/TjGrUts6t1+NeT+qn7w8xypCffoPfM9MEmRpwshs7B1blHYt4weKpa/Gn
	8+ANqKCDbMpKBu+sqF1g==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvwu4p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:09:12 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67bec5d62ebso4898788d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 22:09:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796623752; cv=none;
        d=google.com; s=arc-20260327;
        b=ga96hDBql6Sa9CDQfiXaRybTpSL3ZAT+ih7FFNd/Toy3OpFlqrHJAenILnwtAj2vEW
         Y8sSBQJI8WtkW+/U1uyioMtWSwSnco/a0HD86dYBB5Mi2xKp2/u4j1eWbmnOkc0mUDnl
         9Zr27GFQOdyUYRRQPFaU7myaXH1RIr4elfLGZq6kEHbujg2xIkfzHh44vv1sbDY6stQS
         z7PnuVywoGRVLnbro9qjzZZijSaveYXa2GYchfIifpHSDjOvBo/5F2hLMY3FVbnWOJTo
         qf0g+ak3DVRs3yUYGrwHcERNx2T/Xv2jIuEgXJP+ablK76Rb/KBkwCIpcMzPmreKzjq0
         NHUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=+HMkd+/eJoNr1eGFUN8QMtF4NkrXYPxTKAUwokzFQqI=;
        fh=ZsM5KVlL7FiQH70c1mfsB8Vj9UFPO/LZQpoi/CbCFJQ=;
        b=OmUlge9V5vNRRmYnvKLwlKcG/QBkWUQHWn22nCkOB3M8g+aQoPl1LLzlUBLtvxAguy
         F3fUXD0sG6a1xsO7I+n+XYTzmQj/VsXemrh6AldBk34YcND1+EoUfgQD5t6HBt6al8LE
         BhBRSR29/v17D14kzQ4wlFtt5Z3vyM5HxPv58O9/jtnNKXhMkH0XBcic9PIm2i0lr4tM
         C0ElgUR2/x+DbH1NABILCIK/bzF7osjSL64+4HmrlmHUVTU2wtwa1PkNYlqJScz0BaXB
         v7/TTYnQWCkS2lLwG/XA1Y0TQydLmAR3bjO0eUzTV45U18yOHDKHReVw9BRVCBVdaYFa
         m2iQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796623752; x=1797228552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+HMkd+/eJoNr1eGFUN8QMtF4NkrXYPxTKAUwokzFQqI=;
        b=G4I2Ikg5da+5jC6tCzH1gwj1NBgL3CA+VPOxYhr6T25IcWunNeAEaKCwB/kLf+7euz
         sKUz8Fdz0fzXD161Y4nmxoWaCN2Oj7De9NkfPfG/tbP1aZ7eFUZu6RIPwWkvKUvMexUC
         VOAdrOlQnypvszu+bDP8rex4RM+JJGx8z6j+iGxcxqrIaIIlGUIrTdBz4hSYZS5KdYRK
         UBqUH/w6yAAJjmEeH98Gvnio+4SRJJijcoSSyaFHFAWZG5mXQ24F7yG+OYBWWm5rpKlP
         H2ZmuEZYYaoQl+TnAjX3MSJ4gzHvjToCKz5Nwi0+z4+ziqXacodrgjFus4ypH6tsrwqf
         MVew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623752; x=1797228552;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+HMkd+/eJoNr1eGFUN8QMtF4NkrXYPxTKAUwokzFQqI=;
        b=A/7UVBKmAdCpeD8fWeDYTypIXYajc1tqDkWyKkJpDuy0Z8JgIHypTorlgLCKL0v7NG
         tYT9zdleZIVPf0v0DWsJSMiUbWXPDpEwfSs0xhHKwaca0yWEyVvDvF5gQiU/nEOdJ/ZV
         USla9pJRD9fn/Zkjfp6Q2dqPOS1lJX/ubNn9w8LaA55gmRzy5JSKa2DMmgp0Cphlv56q
         paf2pvFP4CfJXQKkWOb4FJYm9EDwfow6ImPWnYlx3meWB3LUfpdT1wRIB6rHoXb1dJdP
         glc/u7j4ls3xJycSgZW5Y3rMSyMmBh4321V68ldoXaBuZ7Q2gI7zYaQVcgF161pT5hoj
         CiRg==
X-Forwarded-Encrypted: i=1; AL+hErELz7rQdUTy5JI5YZJlX3VuvyWei9yjOds+ZBtgbbUMRtNCXR0v9XcTaXOak6N+tCSl2qdAfcXysVtl1+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3JuXqDbnJ9K6MLXIJrfDaDDQxeubFbEbWRgew/zu/vrEHJEXB
	p42Cqh1eWbQxH8QeJq9Ivp8uHp8koacI4/sTz10DZXZONVtDqMzqoYjyijWou6wuhEg48qfZJiX
	qmmkw49LSwsVMv7jgjF4McFhCOCAdbpcdTbiTE5ur2qZ1qoVxn8PttkCh92/JqjetU6JtToLwGw
	+R8sXsXCch72Zb8KWKTXcUQ1aeigXHE3jYcIta8gFU4w==
X-Gm-Gg: AZFdTZdG6fQsu42+sY5ek+czZFccbBiHPTQxuULqRr4mQd43uo33vnDl3Ui42Cpj+oL
	brhCD8zjRER2wC7rtrMBNMyNhdLSRwWRrRc1cmsIK2DuaZ2PqJ8euKBoZ2kxGH6xRO8TgH/efpc
	Qu14Wdd2vKgZn8ZYwfGO1Sp4Pgudf8IMtn0K8AfgG6u2ozofTVj7WwPfOh77c=
X-Received: by 2002:a05:690e:1699:b0:67d:b262:92fc with SMTP id 956f58d0204a3-67f6ec64506mr5226438d50.44.1796623752078;
        Sun, 06 Dec 2026 22:09:12 -0800 (PST)
X-Received: by 2002:a05:690e:1699:b0:67d:b262:92fc with SMTP id
 956f58d0204a3-67f6ec64506mr5226423d50.44.1796623751640; Sun, 06 Dec 2026
 22:09:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260813153851.47947-1-pengpeng@iscas.ac.cn> <20260813154303.53923-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20260813154303.53923-1-pengpeng@iscas.ac.cn>
Reply-To: sunilvl@oss.qualcomm.com
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:39:00 +0530
X-Gm-Features: Aa3M54qUaan6iZh163IrxvEGNJFpxfvkooSaZTfjTLgy8eie8fczWyyt5pWNxaA
Message-ID: <CAB19ukENj6HBPN5hueheS0CJt6X_ADBwzrgxXrWkdUvF+Q2B7A@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] ACPI: RIMT: validate node payload and array extents
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Sunil V L <sunilvl@ventanamicro.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: SoSu8keXbhZDWH_zAtecsgIKDm0GDOGU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNCBTYWx0ZWRfX0mlr4BOQjnp3
 STgo/8w3moV8Wb0WSkxhrlxhK56RSMghtjL2x9C2KJ8jCrvhYlYhs8PFimAWpH9TA3TjGfrpHIc
 GKduGJETDPCg3cNCB4v1r+9Uw2GjtFy+57FxL0coea5d7NLB3GVb9AvivVVqp+09kbRWF9mP4SO
 hjuxXuvx3xxPP19n4XHStOiZktsK7p/XLiii+vKm0MvEkiZ8DWvGvTfMrZxQYfIa971l2ynQI/L
 QBEEXYEGJgWMfY6Ch5OTJThirRN/mqmfQWrYYzZRNPab/1V0PKncCDXprz8/Gf0MKpg7qvBOseZ
 AcMOAe2C2OufKEZkXx6zYKTg1U8lKpr+suLRgakJ7uYbvw6VqefvUlge+orVyPgZp//InXtpS7o
 SE+AsMYygfvfN8/CiNXD7QVx7RLCAwysfqq5pZotqz24Cv9dDQEjkCICxcowShgYp3NvlAypGAZ
 Bq0B6apuBxko7tFFVZQ==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b164d88 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=mgKlAT3nnOpl4Pz3Gq8A:9
 a=QEXdDO2ut3YA:10 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-ORIG-GUID: SoSu8keXbhZDWH_zAtecsgIKDm0GDOGU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNCBTYWx0ZWRfXyrD+bYlpVddq
 K3DLMWJ17UT2WN1Rjy4uuYbjTWvXcKOU+puxEz3k4b11md3xXJg+Sm/leNxfg97vmZJiEtNctTW
 RiY1Wus1SDb45yMIipEIQOlAhMOjGug=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070014

On Thu, Aug 13, 2026 at 9:22=E2=80=AFPM Pengpeng Hou <pengpeng@iscas.ac.cn>=
 wrote:
>
> RIMT node lengths bound type-specific payloads, but the parser casts
> node_data and follows interrupt-wire and ID-mapping offsets without provi=
ng
> their extents.  Platform-device matching also treats the firmware name as
> an unbounded C string.
>
> Require each supported fixed payload and non-empty array to fit in its
> node, and require a platform device name to terminate before the mapping
> array or node end.
>
> Fixes: 8f7729552582 ("ACPI: RISC-V: Add support for RIMT")
> Assisted-by: Codex:gpt-5
> Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
> ---
>  drivers/acpi/riscv/rimt.c | 107 ++++++++++++++++++++++++++++++++++++++
>  1 file changed, 107 insertions(+)
>
> diff --git a/drivers/acpi/riscv/rimt.c b/drivers/acpi/riscv/rimt.c
> index 533e9aba6e97..e8075f79b552 100644
> --- a/drivers/acpi/riscv/rimt.c
> +++ b/drivers/acpi/riscv/rimt.c
> @@ -12,8 +12,10 @@
>  #include <linux/device/driver.h>
>  #include <linux/iommu.h>
>  #include <linux/list.h>
> +#include <linux/overflow.h>
>  #include <linux/pci.h>
>  #include <linux/platform_device.h>
> +#include <linux/string.h>
>  #include "init.h"
>
>  struct rimt_fwnode {
> @@ -70,6 +72,99 @@ static bool rimt_node_valid(struct acpi_rimt_node *nod=
e,
>         return true;
>  }
>
> +static bool rimt_node_has_data(struct acpi_rimt_node *node, size_t data_=
size)
> +{
> +       if (node->length < sizeof(*node) ||
> +           data_size > node->length - sizeof(*node)) {
> +               pr_err(FW_BUG "Truncated RIMT node type %u\n", node->type=
);
> +               return false;
> +       }
> +
> +       return true;
> +}
> +
> +static bool rimt_node_array_valid(struct acpi_rimt_node *node, u32 offse=
t,
> +                                 u32 count, size_t elem_size,
> +                                 size_t min_offset, const char *name)
> +{
> +       size_t bytes;
> +
> +       if (!count)
> +               return true;
> +
> +       if (offset < min_offset || offset > node->length ||
> +           check_mul_overflow(count, elem_size, &bytes) ||
> +           bytes > node->length - offset) {
> +               pr_err(FW_BUG "Invalid %s in RIMT node type %u\n", name,
> +                      node->type);
> +               return false;
> +       }
> +
> +       return true;
> +}
> +
> +static bool rimt_node_data_valid(struct acpi_rimt_node *node)
> +{
> +       size_t data_offset =3D sizeof(*node);
> +
> +       switch (node->type) {
> +       case ACPI_RIMT_NODE_TYPE_IOMMU: {
> +               struct acpi_rimt_iommu *iommu;
> +
> +               if (!rimt_node_has_data(node, sizeof(*iommu)))
> +                       return false;
> +
> +               iommu =3D (struct acpi_rimt_iommu *)node->node_data;
> +               return rimt_node_array_valid(node, iommu->interrupt_wire_=
offset,
> +                                            iommu->num_interrupt_wires,
> +                                            sizeof(struct acpi_rimt_iomm=
u_wire_gsi),
> +                                            data_offset + sizeof(*iommu)=
,
> +                                            "interrupt wire array");
> +       }
> +       case ACPI_RIMT_NODE_TYPE_PCIE_ROOT_COMPLEX: {
> +               struct acpi_rimt_pcie_rc *pci_rc;
> +
> +               if (!rimt_node_has_data(node, sizeof(*pci_rc)))
> +                       return false;
> +
> +               pci_rc =3D (struct acpi_rimt_pcie_rc *)node->node_data;
> +               return rimt_node_array_valid(node, pci_rc->id_mapping_off=
set,
> +                                            pci_rc->num_id_mappings,
> +                                            sizeof(struct acpi_rimt_id_m=
apping),
> +                                            data_offset + sizeof(*pci_rc=
),
> +                                            "ID mapping array");
> +       }
> +       case ACPI_RIMT_NODE_TYPE_PLAT_DEVICE: {
> +               struct acpi_rimt_platform_device *plat;
> +               size_t name_end;
> +
> +               if (!rimt_node_has_data(node, sizeof(*plat)))
> +                       return false;
> +
> +               plat =3D (struct acpi_rimt_platform_device *)node->node_d=
ata;
> +               if (!rimt_node_array_valid(node, plat->id_mapping_offset,
> +                                          plat->num_id_mappings,
> +                                          sizeof(struct acpi_rimt_id_map=
ping),
> +                                          data_offset + sizeof(*plat),
> +                                          "ID mapping array"))
> +                       return false;
> +
> +               name_end =3D plat->num_id_mappings ? plat->id_mapping_off=
set :
> +                                                    node->length;
> +               if (name_end <=3D data_offset + sizeof(*plat) ||
> +                   !memchr(plat->device_name, '\0',
> +                           name_end - data_offset - sizeof(*plat))) {
> +                       pr_err(FW_BUG "Invalid device name in RIMT node\n=
");
> +                       return false;
> +               }
> +
> +               return true;
> +       }
> +       default:
> +               return false;
> +       }
> +}
> +
>  /**
>   * rimt_set_fwnode() - Create rimt_fwnode and use it to register
>   *                    iommu data in the rimt_fwnode_list
> @@ -107,6 +202,9 @@ static acpi_status rimt_match_node_callback(struct ac=
pi_rimt_node *node,
>         acpi_status status =3D AE_NOT_FOUND;
>         struct device *dev =3D context;
>
> +       if (!rimt_node_data_valid(node))
> +               return status;
> +
>         if (node->type =3D=3D ACPI_RIMT_NODE_TYPE_IOMMU) {
>                 struct acpi_rimt_iommu *iommu_node =3D (struct acpi_rimt_=
iommu *)&node->node_data;
>
> @@ -285,6 +383,9 @@ static bool rimt_pcie_rc_supports_ats(struct acpi_rim=
t_node *node)
>  {
>         struct acpi_rimt_pcie_rc *pci_rc;
>
> +       if (!rimt_node_data_valid(node))
> +               return false;
> +
>         pci_rc =3D (struct acpi_rimt_pcie_rc *)node->node_data;
>         return pci_rc->flags & ACPI_RIMT_PCIE_ATS_SUPPORTED;
>  }
> @@ -340,6 +441,9 @@ static struct acpi_rimt_node *rimt_node_get_id(struct=
 acpi_rimt_node *node,
>         struct acpi_rimt_id_mapping *map;
>         struct acpi_rimt_node *parent;
>
> +       if (index < 0 || !rimt_node_data_valid(node))
> +               return NULL;
> +
>         if (node->type =3D=3D ACPI_RIMT_NODE_TYPE_PCIE_ROOT_COMPLEX) {
>                 pci_node =3D (struct acpi_rimt_pcie_rc *)&node->node_data=
;
>                 id_mapping_offset =3D pci_node->id_mapping_offset;
> @@ -391,6 +495,9 @@ static struct acpi_rimt_node *rimt_node_map_id(struct=
 acpi_rimt_node *node,
>                 int i, rc =3D 0;
>                 u32 map_id =3D id;
>
> +               if (!rimt_node_data_valid(node))
> +                       goto fail_map;
> +
>                 if (RIMT_TYPE_MASK(node->type) & type_mask) {
>                         if (id_out)
>                                 *id_out =3D id;
> --
>

LTGM,

Thanks!
Reviewed-by: Sunil V L <sunilvl@oss.qualcomm.com>
