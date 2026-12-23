Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798028921;
	b=ygoHTpyzX7dy+7oXvcZS5GOgflICexUcJl4IZy0iaRMkqa48ZajcX1KbfdRnI09QSdzX
	 VSDq6km15CZLON6HbCGyBov+DbrGSJVc5yZ/DG7PBaYKv2N6MyFMtRqF9uLHcf+0LxA/x
	 bfOLfF31zkWzGDGWpeDO7FVTscW0If7vYLV/Gqn2Mmt7hwXlaUzlOvmSqAmJrrTAh7KVq
	 v9ApXVeFV83NsyZMLndKWIMGN+rXO/ikyY8Xw1MiV6FZs57A1llNAEkBuoXX9OX7JrUdw
	 O71ShAJ3QOgAYKvAF8eLtxn7vnhFd+BoKRM5lq+x9MtNY7HAzE+Z3eHAAar9mdSiKqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eB3M6CC4HdDJWIWiVF4gV+ShUBWIHcbV8c4c7yPhYv4=;
	b=wQ8fqX0MeLTbdSj4qcIOchzltA4fVF9YM7dbGImtObaaRCtkDm3Fx9NYrfbHJD/b08DP
	 rlVTPvdz2vD0O6VgTrLZue8HosohqlTqSP7xA6WEraBSj3IbOaN9RRaG7XDRAn4wipCOE
	 uxXe5V045X1PFbw0BsQi/fw+Kfr2f/3DXW2RhwGyj928NOsDxngzsKXD5yatE91zTQ8UT
	 TKI923MosZMIyDajENgnCpb1A0s8OI9ue49upY9TMZh7jTnJzvDpP1t4PQVUFUuZoP7MS
	 MgE8zc7KTwfmOW8sQ7m4mi5qIrSJpwozNuHR1bhwju8R0LzUO/7Qc+wj5jpnLcgGgig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P3IN+Xqs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vrt8Xhfa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FFA606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P3IN+Xqs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vrt8Xhfa
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC2gwQ1381837
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:28:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=eB3M6CC4HdDJWIWiVF4gV+ShUBWIHcbV8c4c7yPhYv4=; b=P3
	IN+XqsYWs65gnfhdgZFZhbbzfLUMf2F1AR4+RnlyiCtMiBzUsZzwijkbf+Mqrfw4
	TBP9R8DTd39OfOjQxjBC700d2Q62FSRpG8oDTs82yKVztpAgkcqr31a3LlaDmeRV
	yLIbci6NSOsbKQD8M43NXB/ullsHXM4iPfWdfNnMwKqfkzxYmEkncKh5mwo6OLXH
	xYlwnei49vPN4TnvgILXeqlDu6jKZTYrm7kMcdtsgixDT69azS3zveLhdG1/AcLX
	lGl4hRM3e9xtnJ9I4M1JhYomqbRWORKIjO1XoGfpNgxLd4iNDzhlUO03M3H9weiB
	d1nVlpZdclaWXqwZeayQ==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcegpwt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:28:39 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-681e767362dso3109734d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:28:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798028919; cv=none;
        d=google.com; s=arc-20260327;
        b=fj/GW+l6Jjf6nqqKrqLNnE+E3CVDDcW2z93l31Sn+qHV10xoFxt+jidDBNH9NA6Dv0
         hLklh8TDZgkfWLfr8ArpNoox8GiAy9CEDKtpzOKnQWelemoEunf383m7Y5YdRocNpxX8
         eF++0IFXHo3WAlofYmQETePZ4veg5k3l3+rEnM2SJf9Ts3UW9VDaQrN8yPjPXTH+LJdT
         mIFlgn/CK4Ma1sKTYij7sf04/ch2ehTGPnJFLwrUN0D3gFExTk+XHgipr30iYvuuiSMJ
         aFPNE7DuN8U5PiAEk3vD+EKO7bbYD2HVzQfAkF6bTvTDrY4mMhTaELKtpe0jEQN+EnUk
         G2Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=eB3M6CC4HdDJWIWiVF4gV+ShUBWIHcbV8c4c7yPhYv4=;
        fh=eXUPoBcfgKwpsXZLOyTVtCX2+Q6yeDA7Ij9gR6Dndaw=;
        b=HJDcChgwlAYfArxN+tCBJEfUq/DuP9wGxuaaAT1OGSrPrjrjDVeBQ+FePCJlU4W+wP
         LsADnwo6Xtd686G3+kHwH7jBBZsgOemOK2lY8kLN5M658Xiz2AqASsEdBQvmxlmydBim
         tSONY/KaMbT9VneT1/ON2jklvkU9HkL0tGdGcHGFXqCfZGdIBDQ3qQ8MBGBfEczbx2es
         9JqvX+Z9xsiZdNktzkYnyIp776wSbbc1ePifS9H3JvozDfMpCfcQDtTHSXEP5oin7R+p
         K8GSMsPteMsEMHIdD307ImV4sLTu7zO1m7+fRNlA47nPTyOr1o+mM1RQZoCaxO0uP6pf
         OVqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798028919; x=1798633719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eB3M6CC4HdDJWIWiVF4gV+ShUBWIHcbV8c4c7yPhYv4=;
        b=Vrt8Xhfa2K/VPyKlVtWHwyQkI1aQ84OR3LvppocSGnMUk/7lkqXHqUFBHZmISBlxJl
         oA9P8TbJRiJ5UgH70qok5rh1M5M0gYIjJOpLhn9lKKallGkvr+snuasN3l7HhJQVzbY2
         sr6WLD49D9y2yNMI5Ycq9QzFSkvKF+pahI0TUD5LWAa5VV4HPYNKGAsJZ6Xepc9WAFJ7
         Qv6O/+tYw4kj6QnYceRMtOtdziJZ6BQWatVPTu+IyESB1y4GkaNz6V38xISeaN/kpq/v
         9yVJoT0jVdDC3LowFOzdNvpCDrucl8yu39sjzKJEXKzXzB5Fvotz2IjLUVgCed1ycAJs
         yfzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028919; x=1798633719;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eB3M6CC4HdDJWIWiVF4gV+ShUBWIHcbV8c4c7yPhYv4=;
        b=1KBACeck1BRCnnUpKXQp9OA1OI87cUgYEnX/LSsnkDzw8KYpl0bjnQmNFPeydgAS69
         m1sNX09CUHQNggUOfYa6b5diR5XfNFwp89tYk1IolJ8kXwGJTSVIkR1KLnKwZdWvkuWy
         jxlnSJTHFJhn2OYdV9kNyj5GDsbb9VFe7xC8zO5gi31fSkKy3PJAjmtHY/SR/MiHyM1o
         +364xOC4szXP3TULIfgESx0Z2oKlj68BXzFccQ9PMirgvgvC8toQ6m7SMju+s7vu1OxL
         hm+opl7u4a0ovJjeW8JGNFHh+ycT0XLP9VwRf9uweIF+dcrLaziTUsumx2NVyUWojLki
         B6ig==
X-Forwarded-Encrypted: i=1; AL+hErFqUTyfLmNo8kLH2aLzPZVCXgjcbIC193qhnB70rjFCbQZ7/18JJuBACPrBLD/3xOXI5t0aVLxQrYgLWso=@vger.kernel.org
X-Gm-Message-State: AB4q+uHysvi4bWHKkdfG8+J5OU2iWTxDDYih8tR1EPnSmLS11wHlqgNI
	OAdeNJpk6z1Dp6jeod94+476cLBvHk6ebv8RKSqRRdFY5xV00I+KKFddZdLUgveIBDz8CA3aA1q
	Acv3kIzn5Ath//smWn4jkXd9xRT6IfkvjODezu5cVkBIo9x2X8o6P0o1JRKcFjeKtZPZuyYVuBA
	+ezVjODmxCU5yaVse+bavyQtyQ1Zm7fpvI5tGgYJ0w6w==
X-Gm-Gg: AZFdTZdhY0wGIcKAJGXALJSy3Tqnka0cC3wXuxHWN0jqooFCln3WOfBPOsNpgQxogmD
	r32DBZfSL420T8Tlc01mw88XS47mcP6EfDWgnTV4b0OyLGc+CugqQHcLPopWRmxOpL0iS+ngD5L
	eE/wmovfz4c4I/7ewxj13sI7V9g7RrOhCVt2qQy7FhOv7H4oxGfZGHs9Qg/lCQmCkjC8Zlpg==
X-Received: by 2002:a05:690e:13c6:b0:680:bde5:cf7f with SMTP id 956f58d0204a3-6820eb887c4mr2200979d50.78.1798028918676;
        Wed, 23 Dec 2026 04:28:38 -0800 (PST)
X-Received: by 2002:a05:690e:13c6:b0:680:bde5:cf7f with SMTP id
 956f58d0204a3-6820eb887c4mr2200963d50.78.1798028918233; Wed, 23 Dec 2026
 04:28:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202015303.5695-1-jianjun.wang@linux.alibaba.com>
In-Reply-To: <20261202015303.5695-1-jianjun.wang@linux.alibaba.com>
Reply-To: sunilvl@oss.qualcomm.com
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 17:58:26 +0530
X-Gm-Features: Aa3M54p45EBv7JSAH3Cg0K0rLPmmgDSSOFSm3KkQIsWnC3Lb_AUSQvVbE-AiAtY
Message-ID: <CAB19ukF42FOo1kPQFKb+cSqnxvs-rejGBhx0foWrHW-nVnKHPw@mail.gmail.com>
Subject: Re: [PATCH] ACPI: RISC-V: Set up DMA ranges from _DMA
To: Jianjun Wang <jianjun.wang@linux.alibaba.com>
Cc: Sunil V L <sunilvl@ventanamicro.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, yanhui.wjj@alibaba-inc.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2bbe77 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=SRrdq9N9AAAA:8 a=EUspDBNiAAAA:8
 a=OBHa_zr32svia9q3AhcA:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-ORIG-GUID: Hn14_Cr_Oe01VkBvCbH5AmLS6X80Qeis
X-Proofpoint-GUID: Hn14_Cr_Oe01VkBvCbH5AmLS6X80Qeis
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NyBTYWx0ZWRfX7sJ+0vIMzNtT
 ex8Xt1vMgEafXaoKNO+Li0X7Bx/hxU+/xdQMLJFx4F4pCHEwk9CcynUCx/vEAU+rP5ncc/pqYXZ
 z8le57dW+DEyoraCXlacOJg1/JG8RQg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NyBTYWx0ZWRfXz+hyuoePQYV8
 GaFqIzNPUvlRJwSS3uVcd4yndEG8EA1TvvYFoGPymO9Fp2WXTekZ3hGG7vlXjCGz5ALre74VQlJ
 eCd5s1B8ZnCl7Wj8KYqCXFtVFiATGqe2qp9w4rndkP5+ZnzhiYmg0R4e0tVgWwPVDV/NDdwpNrJ
 wT/cQFSnL40VkXnPwrdL3lIG5wcHVemdUBhI9YZTswdu6hR3JlYBc9GY9ELCKQfDyMb8DKTsFEH
 TmkLcfIPnefv89IyKvfxoZMaQEVVODcBrLS3Nf8EDcy7VrjH7t1TtmGnhgy/SU20WX6YrKL4dyf
 pxdpiUTVsYOnE4pJJWOGNMzSg+89lP7qCRiEOkoSlw6ipMTRyG3LpTanlKo187IGC6sc7CXvA84
 uiYXKtXzAkfHCe2PbsRukZsZhi5np0bjjry0tXbD37VY7xlUfK0xrkVb+kArDNxhi0pMIsPkfC7
 eJrVzIDWIbDorcplguw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230047

On Wed, Dec 2, 2026 at 7:23=E2=80=AFAM Jianjun Wang
<jianjun.wang@linux.alibaba.com> wrote:
>
> RISC-V uses the empty acpi_arch_dma_setup() stub and does not install
> DMA range maps from _DMA. On systems where a host bridge translates
> DMA addresses, dma-direct therefore lacks the translation between
> CPU physical addresses and device-visible DMA addresses.
>
> Implement the RISC-V hook using acpi_dma_get_range(). Install the
> returned map, set bus_dma_limit to the highest DMA address covered
> by the windows, and constrain the existing streaming and coherent
> DMA masks without widening them.
>
> Preserve an existing map across repeated DMA configuration calls.
> Leave the addressing configuration unchanged when no map is returned.
>
> Signed-off-by: Jianjun Wang <jianjun.wang@linux.alibaba.com>
> ---
>  drivers/acpi/riscv/Makefile |  2 +-
>  drivers/acpi/riscv/dma.c    | 32 ++++++++++++++++++++++++++++++++
>  include/linux/acpi.h        |  2 +-
>  3 files changed, 34 insertions(+), 2 deletions(-)
>  create mode 100644 drivers/acpi/riscv/dma.c
>
> diff --git a/drivers/acpi/riscv/Makefile b/drivers/acpi/riscv/Makefile
> index 1284a076fa88..779d654bb0ee 100644
> --- a/drivers/acpi/riscv/Makefile
> +++ b/drivers/acpi/riscv/Makefile
> @@ -1,5 +1,5 @@
>  # SPDX-License-Identifier: GPL-2.0-only
> -obj-y                                  +=3D rhct.o init.o irq.o
> +obj-y                                  +=3D rhct.o init.o irq.o dma.o
>  obj-$(CONFIG_ACPI_PROCESSOR_IDLE)      +=3D cpuidle.o
>  obj-$(CONFIG_ACPI_CPPC_LIB)            +=3D cppc.o
>  obj-$(CONFIG_ACPI_RIMT)                        +=3D rimt.o
> diff --git a/drivers/acpi/riscv/dma.c b/drivers/acpi/riscv/dma.c
> new file mode 100644
> index 000000000000..7caac6f56fe4
> --- /dev/null
> +++ b/drivers/acpi/riscv/dma.c
> @@ -0,0 +1,32 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +#include <linux/acpi.h>
> +#include <linux/device.h>
> +#include <linux/dma-direct.h>
> +
> +void acpi_arch_dma_setup(struct device *dev)
> +{
> +       const struct bus_dma_region *map =3D NULL;
> +       u64 end, mask;
> +       int ret;
> +
> +       if (dev->dma_range_map) {
> +               dev_dbg(dev, "dma_range_map already set\n");
> +               return;
> +       }
> +
> +       ret =3D acpi_dma_get_range(dev, &map);
> +       if (ret || !map)
> +               return;
> +
> +       if (!dev->dma_mask) {
> +               dev_warn(dev, "DMA mask not set\n");
> +               dev->dma_mask =3D &dev->coherent_dma_mask;
> +       }
> +
> +       end =3D dma_range_map_max(map);
> +       mask =3D DMA_BIT_MASK(ilog2(end) + 1);
> +       dev->bus_dma_limit =3D end;
> +       dev->dma_range_map =3D map;
> +       dev->coherent_dma_mask =3D min(dev->coherent_dma_mask, mask);
> +       *dev->dma_mask =3D min(*dev->dma_mask, mask);
> +}
> diff --git a/include/linux/acpi.h b/include/linux/acpi.h
> index 9d3f039ebd94..ecca64f2cdd4 100644
> --- a/include/linux/acpi.h
> +++ b/include/linux/acpi.h
> @@ -266,7 +266,7 @@ acpi_numa_processor_affinity_init(struct acpi_srat_cp=
u_affinity *pa) { }
>
>  void acpi_numa_x2apic_affinity_init(struct acpi_srat_x2apic_cpu_affinity=
 *pa);
>
> -#if defined(CONFIG_ARM64) || defined(CONFIG_LOONGARCH)
> +#if defined(CONFIG_ARM64) || defined(CONFIG_LOONGARCH) || defined(CONFIG=
_RISCV)
>  void acpi_arch_dma_setup(struct device *dev);
>  #else
>  static inline void acpi_arch_dma_setup(struct device *dev) { }
>
LGTM. Thanks!

Reviewed-by: Sunil V L <sunilvl@oss.qualcomm.com>
