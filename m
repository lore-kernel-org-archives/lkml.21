Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600800;
	b=b6sUxtb6ET+LMgEl0us6wnZowbsUsB9V/AhA/OwpsMlv/bTMHE0xK94CB46q23bW0qCo
	 XZTQ+L7DQ1+mV+9iJ+9q4rNJPv1Rh5kL+yWtFkXkZqLbdT75NsDuRH622Oerx9vt7R3Vd
	 LFFEXTvQQl85RkgDPoSpOI3A3IW5XC/4f1c81AOj2JssbvQGMr/cn/86/NSwCyU1yZCcB
	 aZudrDKoxVwBWzA/bKX/LPpRnW+h1i5oRuJQkzYMDd4UxGcWlxd0CuCPdge68w4ZN2eUX
	 1ZkevGBByd03KUXG2Ulib72z2TUFGDyLkigNVAtXBqXxgxHJDd2rw+OWky4P+FyEqfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BmJiPd83KrXflIMD7PnKl/0ZIpUuKMl9fIFQA/NBgbk=;
	b=ryEuLgSi9JFGaBYLANRKOC+zcWFOTYhRKfPnCdab0M3Hl1d4IYLl8FN+AOZTszaG2y5Q
	 s6zgsSJghq9DWi8GQHLTy3yIttJQdAjIo7fczXApLJUEr0Tiq20b/rIv6vkfvqaGhMRnh
	 9imHez8M1PQRgM6CyT8PNumvHFbXjy0dFDT+7HpaWe8rClL/KFhwVfXLhD1bCybhjofqG
	 U0stqOuwPZYgDv0gYuNJ8dpLGDy6Tl5W3OkSHjdo5PO30nfaGoa0tcfNFmMooW1V9PArF
	 fu3v9Tmxuz06ifMJNJcMfiORs5t9J//d0gOQfg/x35oBULS3MruD0mKf0sakDK2v4xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eZ9C5v5B;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V5s9Utw0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB02A606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB02A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eZ9C5v5B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V5s9Utw0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg36L2620336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:33:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BmJiPd83KrXflIMD7PnKl/0ZIpUuKMl9fIFQA/NBgbk=; b=eZ9C5v5BXzjdIcC3
	R/cFLhho5wQ2JUGSz8W12R8ilvqVLpdkiG4tUAcUMs+rIliSpbgpC419R6hMIcOb
	1UZLptPUt+LZ8XFv5PrcdnTI/CwBHbxCPJcP7P6cpVS1DWEBW1iavtF8ExJnZxKE
	SEdB2MMvxyIJWxsUvZoZsjzi8WT4D47BknJyUQpZ9e3C4y1TWR3laJrN4tZZo96P
	JQP9osKpwEm0VmtqDKk9ubVc9Slkwgg7UueE3W2CS9SzV6mx6fJpY3XDEFr1vsN0
	1y02fUKXg8U4uh5D09NaHPjdQfb5oeJbjyPTbqo2f/qRSKlPLgnOgXQOjR+eqN+d
	7ryb4Q==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abwhg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:33:18 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so1488575b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600798; x=1798205598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BmJiPd83KrXflIMD7PnKl/0ZIpUuKMl9fIFQA/NBgbk=;
        b=V5s9Utw0SLc/HI6qxRQP4CqNkzkb0M79mxKfM/7En/6sFT+VSi9s1k/W2qpWZgWApk
         kboo2VpU1Nh8u/DKtnFUcXQBr9CbuejghTAqkXpL8N12L4G7UuivNbOTjngOXV/iw496
         2k3+agcmtrmn8oCAYkGDdzZ9kQkdgxMHkP8VvBMIp55cbSWIhoaFkOuzQbBc6blT76Hl
         nFn/SyNPAcLJh2DgLrOGnnHKARpkjJBOdDbRAmOwMyLjoa4LfBKFBFUMs7zi0wvCXXJ1
         wyBvhcFtJ/ibXZHfUs9AG5jYbYGyW9feYbzfQOeMaesxFBkDl9Bkahz1VPejoLLJ88Tf
         4Y1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600798; x=1798205598;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BmJiPd83KrXflIMD7PnKl/0ZIpUuKMl9fIFQA/NBgbk=;
        b=0DdhcjGpYCfmtV/xir9Y8haR3Z1lTUAA/GM5pSP80bV2OUZAodSo+78n0Y/lJN/QIC
         UOf50SFOIpCkAF0gHdxZxU7pxTVMtfikEXrmAFkaz4Y8yPrlk1fihtrrEOc2JcFf1uUK
         Qg4ZdQUU2GYbXmJUda9CR9fYKht4nla49UDMLZXtzj4KCUo0djzleL9LNyUglr6y9xK9
         gdEEgg8ciXCHcp9cLpi5A8Hei0TcxBRtd3wjssw824VsRfi+aGO9U9VI+/ncNkO7Wkzw
         4IP4BYZ7eE/5LxglkRkG68GDHYBLMEG1njrSBi3SqRiWqKsGIGjrpLiMZssfJkyXFJB8
         eStA==
X-Gm-Message-State: AB4q+uEshRKbiPpTPkhi5jLGCWFss9jkVHdx6X2RCv/byXc6wVPJ2l8a
	kl65UjwU8ZLHzDzSeIuEFz8dUwXXyOKUODjCjYsjRN+zJXjhvci59SNW9NCDwkpASZHRqPvx07f
	QGA+5KCHeAh07i30bYuN5Ud9ub/JHsp2j3Ar5aTdzGXKN3Ak7xDhV5OAQhFT25FDyGvQ=
X-Gm-Gg: AZFdTZc1UmjpgNrda6YgwN1W5tT1e+GEpDsxJ5pE8UzApL3+DNQ+pI394OGYW0BgvSQ
	smHzdsJP0Sgfta7XiJlJw8dBhDRD+KvGS3JitxFz/1l2pJxAw9sXamuWrOWDz2bMee53CLMxKZA
	9f8LsXSqdYlbbP41TKxJIXscPTR92VVRzc/2hUTORgcR6OH+ff0L9Z6L0Y93B45b6KZXA8qkr+/
	Z72zhtmgRJhh3P9d+c7C1z2TS43SdIVyw//wyie0MOv3nywQffP/hL29bBKE2Pe5tDYo9h0P5Gl
	qJdBY37rF7WNxF1vxS6A8cWWNzRMvWXSBBaQcE0lwpthNc4RUJUKS6plKM7UwymExdKSA77pn1D
	GD88jMZFXlsX5Ru9CWgYfi9tVMKPhtEwUyGc2GpXawlNgjKvEYSLuoG2XdNyNYEIkeLvf4BoS7A
	GmooUWFcxpapIAc7I3
X-Received: by 2002:a17:903:1b2b:b0:2ed:2475:e413 with SMTP id d9443c01a7336-2f548fe98admr47116415ad.74.1797600797444;
        Fri, 18 Dec 2026 05:33:17 -0800 (PST)
X-Received: by 2002:a17:903:1b2b:b0:2ed:2475:e413 with SMTP id d9443c01a7336-2f548fe98admr47115835ad.74.1797600796640;
        Fri, 18 Dec 2026 05:33:16 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm97587775ad.26.2026.12.18.05.33.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:33:16 -0800 (PST)
Message-ID: <84a7c06c-843b-4912-9ca7-71d1b47553c2@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 19:03:11 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] PCI: dwc: Do not treat all-ones read as enabled iATU
To: jiangtianyou189@gmail.com, jingoohan1@gmail.com, lpieralisi@kernel.org,
        kwilczynski@kernel.org, bhelgaas@google.com, mani@kernel.org
Cc: linux-kernel@vger.kernel.org, robh@kernel.org, rathodpriyank@google.com,
        linux-pci@vger.kernel.org
References: <20261218-pci-dwc-iatu-all-ones-v3-1-25fb839144da@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261218-pci-dwc-iatu-all-ones-v3-1-25fb839144da@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25361e cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=1XWaLZrsAAAA:8 a=u7ov4vX-P6fp6o6VYvgA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfXzB5+K8RVEqD4
 s91xDnMXSxqh+4a/fsFT0OsDXrotsQn/VDYrVIAG8jKVGo44VerveWF0SN3qQSVmUfo0UhdmtO5
 eff7SId6MbXZrgH1YYowfNkw957wct8=
X-Proofpoint-GUID: 0S5Y-Ns7Ecuy3KwPvDIz16m2Q5G0X0Oc
X-Proofpoint-ORIG-GUID: 0S5Y-Ns7Ecuy3KwPvDIz16m2Q5G0X0Oc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX5FnFEBIVJj2n
 /4DRFDwAAHFzJjYkp+Z+cRjKTzvO/TkogMdLECizwAnQCGwF1S65JT3iQXEOCUcMCS55H+bOej0
 qCUXFkZg7HaQPrG2Mp3xDuuFW8rustJH0qjcvWWkBjUgKR3KjamRpQSH0MD71ZtEiLZEf42Kgpx
 fQBOt2ZPCxQVmAyXgiQAMTvDM98NOJMToqDovZIOB6VvyD6KD5gEUakH2hOwowr7n2wz1xdaJ3v
 ge5tgD118bDzhwazaDmXNviLK3AA3n5Y+dcr70o6+2B+/r1uCV25wfB0qOwKwpGIPkF1jANAz1W
 krss7GGV9Id5n9ujPO+TDR8KbeOdCAQltspK0zbiUd7zRkAWT07W4R4n3JA6l8pnmAv2g7vIHuC
 IuGNniO7/10E9sFd6OZqFQPq1vRKVBs0waV64aCmLiZ3smBJAznMSruWZ/J6e4t4XDbdRKwAWd3
 XyqdmCtJXStT9SY396w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180053



On 12/18/2026 6:05 PM, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
>
> dw_pcie_prog_outbound_atu(), dw_pcie_prog_inbound_atu(), and
> dw_pcie_prog_ep_inbound_atu() all poll ATU_REGION_CTRL2 and return success
> as soon as (val & ATU_ENABLE) is non-zero.
>
> If the DBI or iATU register space is inaccessible (for example when the
> controller clock/power is gated or an aborted read returns 0xffffffff),
> U32_MAX has BIT(31) set, so (val & ATU_ENABLE) evaluates to true and
> callers proceed with accesses through an unconfigured ATU. Without this
> check, downstream config accesses may not fail immediately and instead
> stall until a controller completion timeout occurs (microseconds to
> milliseconds depending on the controller).
>
> Factor out a shared dw_pcie_wait_atu_enable() helper for the outbound and
> inbound polling loops, detect an all-ones readback, and fail with -EIO
> using ratelimited error logging so callers such as
> dw_pcie_other_conf_map_bus() do not flood the log on repeated config
> cycles.
>
> Fixes: e9be4d78618a ("PCI: dwc: designware: Test PCIE_ATU_ENABLE bit specifically")
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
> ---
> Changes in v3:
> - Clarify in the commit message that unconfigured ATU config accesses
>   stall until the controller completion timeout (us to ms).
> - Keep dev_err_ratelimited(): some DWC glue drivers (e.g. pci-exynos)
>   implement link_up() via vendor ELBI registers rather than DBI, and as
>   dw_pcie_other_conf_map_bus() notes, the dw_pcie_link_up() check is
>   racy by definition. Since an all-ones readback returns -EIO
Still there is no explanation why you will log floods, you might see atmost
one or two logs only, lets for current config access you will see all F's, but
for next transaction you will see link not up and atu setup itself will not be
called.

dw_pcie_link_up() is indeed racy that is why we are having this patch to address it, but I don't see why we will see flood of logs.

Let me know if I miss something here.

- Krishna Chaitanya.

>   immediately without the 45 ms retry delay, ratelimiting avoids log
>   floods on repeated accesses while behaving identically on a single error.
> - Add Reviewed-by from Priyank Rathod (code unchanged from v2).
> - Link to v2: https://lore.kernel.org/r/20261217-pci-dwc-iatu-all-ones-v2-1-ad1fc5db1d0d@gmail.com
>
> Changes in v2:
> - Factor out a shared dw_pcie_wait_atu_enable() helper to cover
>   dw_pcie_prog_inbound_atu() and dw_pcie_prog_ep_inbound_atu() as well.
> - Use dev_err_ratelimited() for the all-ones readback error.
> - Add Fixes: tag.
> - Link to v1: https://lore.kernel.org/r/CANiBRxftkXbQUJaWbf2FA17rcFCAGX46ckiPqp_HKoNh+=wKBg@mail.gmail.com
> ---
>  drivers/pci/controller/dwc/pcie-designware.c | 84 ++++++++++++----------------
>  1 file changed, 35 insertions(+), 49 deletions(-)
>
> diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
> index 12f102f..5735723 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.c
> +++ b/drivers/pci/controller/dwc/pcie-designware.c
> @@ -15,6 +15,7 @@
>  #include <linux/dma/edma.h>
>  #include <linux/gpio/consumer.h>
>  #include <linux/ioport.h>
> +#include <linux/limits.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
>  #include <linux/pcie-dwc.h>
> @@ -530,12 +531,41 @@ static inline u32 dw_pcie_enable_ecrc(u32 val)
>  	return val | ATU_TD;
>  }
>  
> +static int dw_pcie_wait_atu_enable(struct dw_pcie *pci, u32 dir, int index)
> +{
> +	bool is_ob = dir == ATU_REGION_DIR_OB;
> +	u32 retries, val;
> +
> +	/*
> +	 * Make sure ATU enable takes effect before any subsequent config
> +	 * and I/O accesses.
> +	 */
> +	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
> +		val = dw_pcie_readl_atu(pci, dir, index, ATU_REGION_CTRL2);
> +		if (val == U32_MAX) {
> +			dev_err_ratelimited(pci->dev,
> +					    "Failed to read %s iATU control\n",
> +					    is_ob ? "outbound" : "inbound");
> +			return -EIO;
> +		}
> +		if (val & ATU_ENABLE)
> +			return 0;
> +
> +		mdelay(LINK_WAIT_IATU);
> +	}
> +
> +	dev_err(pci->dev, "%s iATU is not being enabled\n",
> +		is_ob ? "Outbound" : "Inbound");
> +
> +	return -ETIMEDOUT;
> +}
> +
>  int dw_pcie_prog_outbound_atu(struct dw_pcie *pci,
>  			      const struct dw_pcie_ob_atu_cfg *atu)
>  {
>  	u64 parent_bus_addr = atu->parent_bus_addr;
> -	u32 retries, val;
>  	u64 limit_addr;
> +	u32 val;
>  
>  	if (atu->index >= pci->num_ob_windows)
>  		return -ENOSPC;
> @@ -581,21 +611,7 @@ int dw_pcie_prog_outbound_atu(struct dw_pcie *pci,
>  		val |= ATU_DMA_BYPASS;
>  	dw_pcie_writel_atu_ob(pci, atu->index, ATU_REGION_CTRL2, val);
>  
> -	/*
> -	 * Make sure ATU enable takes effect before any subsequent config
> -	 * and I/O accesses.
> -	 */
> -	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
> -		val = dw_pcie_readl_atu_ob(pci, atu->index, ATU_REGION_CTRL2);
> -		if (val & ATU_ENABLE)
> -			return 0;
> -
> -		mdelay(LINK_WAIT_IATU);
> -	}
> -
> -	dev_err(pci->dev, "Outbound iATU is not being enabled\n");
> -
> -	return -ETIMEDOUT;
> +	return dw_pcie_wait_atu_enable(pci, ATU_REGION_DIR_OB, atu->index);
>  }
>  
>  static inline u32 dw_pcie_readl_atu_ib(struct dw_pcie *pci, u32 index, u32 reg)
> @@ -613,7 +629,7 @@ int dw_pcie_prog_inbound_atu(struct dw_pcie *pci, int index, int type,
>  			     u64 parent_bus_addr, u64 pci_addr, u64 size)
>  {
>  	u64 limit_addr = pci_addr + size - 1;
> -	u32 retries, val;
> +	u32 val;
>  
>  	if (index >= pci->num_ib_windows)
>  		return -ENOSPC;
> @@ -647,28 +663,12 @@ int dw_pcie_prog_inbound_atu(struct dw_pcie *pci, int index, int type,
>  	dw_pcie_writel_atu_ib(pci, index, ATU_REGION_CTRL1, val);
>  	dw_pcie_writel_atu_ib(pci, index, ATU_REGION_CTRL2, ATU_ENABLE);
>  
> -	/*
> -	 * Make sure ATU enable takes effect before any subsequent config
> -	 * and I/O accesses.
> -	 */
> -	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
> -		val = dw_pcie_readl_atu_ib(pci, index, ATU_REGION_CTRL2);
> -		if (val & ATU_ENABLE)
> -			return 0;
> -
> -		mdelay(LINK_WAIT_IATU);
> -	}
> -
> -	dev_err(pci->dev, "Inbound iATU is not being enabled\n");
> -
> -	return -ETIMEDOUT;
> +	return dw_pcie_wait_atu_enable(pci, ATU_REGION_DIR_IB, index);
>  }
>  
>  int dw_pcie_prog_ep_inbound_atu(struct dw_pcie *pci, u8 func_no, int index,
>  				int type, u64 parent_bus_addr, u8 bar, size_t size)
>  {
> -	u32 retries, val;
> -
>  	if (!IS_ALIGNED(parent_bus_addr, pci->region_align) ||
>  	    !IS_ALIGNED(parent_bus_addr, size))
>  		return -EINVAL;
> @@ -684,21 +684,7 @@ int dw_pcie_prog_ep_inbound_atu(struct dw_pcie *pci, u8 func_no, int index,
>  			      ATU_ENABLE | ATU_FUNC_NUM_MATCH_EN |
>  			      ATU_BAR_MODE_ENABLE | (bar << 8));
>  
> -	/*
> -	 * Make sure ATU enable takes effect before any subsequent config
> -	 * and I/O accesses.
> -	 */
> -	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
> -		val = dw_pcie_readl_atu_ib(pci, index, ATU_REGION_CTRL2);
> -		if (val & ATU_ENABLE)
> -			return 0;
> -
> -		mdelay(LINK_WAIT_IATU);
> -	}
> -
> -	dev_err(pci->dev, "Inbound iATU is not being enabled\n");
> -
> -	return -ETIMEDOUT;
> +	return dw_pcie_wait_atu_enable(pci, ATU_REGION_DIR_IB, index);
>  }
>  
>  void dw_pcie_disable_atu(struct dw_pcie *pci, u32 dir, int index)
>
> ---
> base-commit: 63d15e87560da6705417879843fda784582891ab
> change-id: 20261217-pci-dwc-iatu-all-ones-9aca76bd12f2
>
> Best regards,
> --  
> Jiang Tianyou <jiangtianyou189@gmail.com>
>
>

