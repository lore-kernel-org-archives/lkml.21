Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797337268;
	b=MS90lJWkv+jzYsTYFwBdpqgGqRIOcQ8myZJHDo9F3TbLhbCnGRxjnnG2NIJHGpb0c349
	 km0A3+6yPX4LUaRB/OpPiEX5Zb9yL49SdA/smyH7og/cKvLMhngQ4dORgOdGFSYpbHPWx
	 CM0qy6mrpISkgvmZKaF3Tl+LPCymrO9I0nxvBZOHg1Xz4h9SxCqJLbfgO2WmSCVtzsw7C
	 HOoiTlEaraJNMnHDn9hWM3PfDFw4UI3SozEt5bYfJCJV/vteIDDJez5l29Nn5fF+JdFlk
	 PkdiLxUDJap26y12/Vp0Jql3aeK8Sstvrk3nGX617uyOIN2LqEitvG3/eegLSo/EBAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7C0snfDUxiksxWPQkW3ITmq/nDgY4KkkrZ1n1QRmpg0=;
	b=VGTI5hpl7bXN6CaNVnhzxr+RjDPCjJ27xlB06ncfZuSujurrXa+eyNblFB43/eLWbVwy
	 zRDtZ0iMDi7wab+b4XEOFve35bcd59s5FTeSCVJT4dWaU/iAo2ma5LKyL2/VPkKJgU8Yq
	 wiV69BjSL5ERaLNyZ3HDYMCHqBFHu3YKGJg+/BcHIjnKox/cYKcWOIZ0U9i3J/1TqtkFb
	 T5bPbXsRGeGIx+lsjCIEilzWv2EYfuIakTGsHTPTQx9As42I4v4ZH/9kv45Ih/vj/TP8N
	 fuV7x4fhAHCFAHY4cXPrN8jsnuvC4fQ+e0tTKEO/xCBWL5KFcY2Y6GWPzJ4bmYIF4cA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdKYxvfw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aalsjdbS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477AD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 477AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdKYxvfw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aalsjdbS
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA2Xwd145010
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:21:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7C0snfDUxiksxWPQkW3ITmq/nDgY4KkkrZ1n1QRmpg0=; b=WdKYxvfw0ETazvKT
	h3OKOqRHlHlNPIUOJllWaDT1sACCu/Txm1f+6g+gcedzunfDy211Qot3n/f5pE5E
	KDIS6Cim89V2rOfxck0M3HC0h6ibc2nVTrmaFZJbEJqO4BiAc7Sl/I3626gYzKBi
	FdKVIpTM0Hn55X4J/6VwjbsZf5WXfjyND6BGXkqmlyOVfQ+3kCcbwz9EMPzZq0Ud
	HcukFTUaRxOsNtiUXxsF9+nXM1usARsOfdIPgFLeV0+hZVjrwLSkfoaWidBIpQ36
	Oh2dMZsNWPliLKYubXGrUYlMOra1730AyFjiqYvLw/nVw118slxirJJWCsZq/Nto
	hXEnMg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhvbf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:21:05 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-948d83322f6so124122785a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797337265; cv=none;
        d=google.com; s=arc-20260327;
        b=I5pYvWoC67SbnjlcGBrV4RZdhnj16Qs5J+rrFDEao3DgfCjbIorU+lcfOfJqYLltLO
         HpuQPFGvW5cVEOymc1coTSlI3xa7Gh0YJ26PAL+PnIKj4yGpMYl+1Tv+/Ndz5wSkLqQd
         PYqsDvBucoBeHnUcopsNiuvNn4CxLfRUBSfzOIryGOgpmXZMgEGFPVjS7GRhLo7xhoU3
         DVCsLBtixlyYWWAOlvpBtuf+Iaj2zZKTcNvFqtiuCaMwSW1mog7wyqTsSz8o8+Bzsu6w
         Wnn2ky+l7fHvlk/10EiiP7AFWeo9E86UJcuT0MTXcQbRm0sgC+eNuROV7hykhLon47nT
         xJfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7C0snfDUxiksxWPQkW3ITmq/nDgY4KkkrZ1n1QRmpg0=;
        fh=3sDw7UBy5Mmgri1Ke4dSX2FzI5PVykPvifD5Ig0Te1Y=;
        b=MEp5nd8BkmgGwQ1YBFpZkTFnwa/fSa2Yi59l6Xub8wZg/UVE6U4QtDGc/RnsuzPEts
         kuY1GW/mQWFc2EjQ/fG56F6CRK0vxPNA9WlYCOq9G/vyxZUGysPOhewSPS7lTjlmwZTw
         udgA3KPxyG/XPz8NanfkNj+OBRXMBSeGRpgchdaqAENZOoCQxozm8YRtDdvB2d91BoUH
         zbFZUqBYRnVc+2+x5Hl4G3C71iwbETYUB6nicq3tHDtpsIloSkkOUrTjQlstqEmLQ7S7
         YH31m+YL444QBi/1ZvuENYDxNIve/foTPBuDiPWNWipjrI6bMcfubUpbPHITyUk+iwMN
         hbTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337265; x=1797942065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7C0snfDUxiksxWPQkW3ITmq/nDgY4KkkrZ1n1QRmpg0=;
        b=aalsjdbS64peUK64KfE4zZadxflG1qZ/09byo/F2gY4tOQQJwmN7dmPPCn/loScAns
         iWahRw4cJtrQ4UNgxblWX8e2gisJG7B0xu8lhOsxVxjbaeBFyrmQBjFSHEAeIQ5vhoKY
         D/FqEFTBcfOCoAjowMLX29TgziaSKgUBqMmHb1LpLVBtsdZVyK4oF+0Jypp+9Nw1eK9Q
         E9bKxDgiLTgxPKTCJsfwgr2oQJGCfkD2j3BZ2BzYd/szEIqkCMZY9Xycp+iUnUHnyzof
         UqRCqHMwlxYY+bHFa/Uwgtbv8tjvh0dgkey1F2W3wAasNqd+z0KkFuOwfTFTaYzqBq6P
         14Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337265; x=1797942065;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7C0snfDUxiksxWPQkW3ITmq/nDgY4KkkrZ1n1QRmpg0=;
        b=wzdDXA5pCjWkL5I/Y77X2rVHHp/pUbX+mfCCHdxaZGaQNgaEwrSGlr2cWUX91j9Fif
         QKWI7/2tVWiKvS2wts1b3K2HVBiGvwGWLTwekHgiBMsTUdMZm6H9Qj4qUZJOGKvyH8h8
         X4UZNJKrK2IS/XA7qZHo+TQQRtu7guKNswci752AKxFkPI71vYZ9Zwcm4LLWK70k+vwA
         4ffg2wDFeLQoXq5C0/9/K6LyKgJICuD7ijRo5hEYDP6sToMPZFyG7t8J0zy+/HOymAbu
         DmfSNoXqvhpc+Ni3AWv3/m4E1/Pcrw/l8gFtxB0NPG9nfvNmY4mKKg9m+CEO0a/Bf5KD
         j5SQ==
X-Forwarded-Encrypted: i=1; AL+hErGiBp5qseSIMWpUr2vJiMu14mQ5w2PuEGzxW/s2vu7k3tWnaGqJL7irmq1xZ/k70Wt0y2Th8d8+kNtWvyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8odpOw7O87X2XvlNhJRE37QtWC0axTrUBqrO6BoB1c6Td0nhe
	Hd7iPVvxnSXXb3qvD4rzZWv3Pp2ND0Lt/BiDW1SCkWSF8cDRe3Op2kyAbpn3Q5RB2ch9Lsb6R8m
	LC/5XBgFUI3c+ivwkzAy4ZnQ99ImiUrxzpmEV6ke7QQgNPa8mFlPKIUKfyafLujDYHPmSdrYvur
	j1R5AaPEnT5r+y+RVISOcCSTXzSHKSLSiCANFAx+RsYw==
X-Gm-Gg: AZFdTZdLCc71hvsbvwdFWBWoG4tOriFbHGW1oVpy1/pJAY7tQvl3Wj0UQjS7L5jrxb+
	wvm8xB7zlFLHr0p0Fvu0XzsPa3rvSaOE4tDxJ44oogvLS0wavoN6qPAHalaEC+PkHQCLGjmqnxI
	1JH1xHy9iHzh2s+ryKgcooXGKJzzO9ob5pgjOvb9oTClJ/WdhF3aQpVpeSlFKIgFSoo3Ug+nJKI
	qLRYAJQCONtsWR9GzCl7YSQp02RmtIxh8v0Ox+uHlngYj31j48xPjfD/Y5TsACm0ajY38Vt+J5r
	tDmzjj+wLZI4ummlTXOV4ILuzwKMqvvqhrY9Q80=
X-Received: by 2002:a05:620a:2681:b0:94c:913a:4584 with SMTP id af79cd13be357-94c913a656amr1351581685a.67.1797337264052;
        Tue, 15 Dec 2026 04:21:04 -0800 (PST)
X-Received: by 2002:a05:620a:2681:b0:94c:913a:4584 with SMTP id
 af79cd13be357-94c913a656amr1351570785a.67.1797337262762; Tue, 15 Dec 2026
 04:21:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com> <20261209-t9xx_driver_v1-v15-3-14d1ca382e75@compal.com>
In-Reply-To: <20261209-t9xx_driver_v1-v15-3-14d1ca382e75@compal.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:50 +0100
X-Gm-Features: Aa3M54qoGKRJ9xOUTagluMjxD2I8HbLUHWm3XzHLdP0LBNr6XcmBs7IbUITTT8o
Message-ID: <CAFEp6-0_k21HmvWbGbLCGh6+RfyHb-MuzHf=2P7Ns_X-v-dA6g@mail.gmail.com>
Subject: Re: [PATCH net-next v15 3/6] net: wwan: t9xx: Add control DMA interface
To: jackbb_wu@compal.com
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Wen-Zhi Huang <wen-zhi.huang@mediatek.com>,
        Shi-Wei Yeh <shi-wei.yeh@mediatek.com>,
        Minano Tseng <Minano.tseng@mediatek.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Robert Yu <robert_yu@compal.com>, Jeff Chang <Jeff_Chang@compal.com>,
        Eric Dumazet <edumazet@kernel.org>, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: BTrxoFHR_G8WUIBpcRaFydCl_PL5Dcp8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX7yRV8rEDLrcu
 UkWy1Q/sZm4qPHM2pXy5hnDi6K+vflthQpsi2XMCEcZUTRP2ITvRYi7QcjgGuHsoKFijHCj7v5A
 l/ZI89yKDcvEfj8va3PbsgYpOmO0X6vZC+U66INCA5uG1oez/n+Lx7MyLaNvtBCYMQ+N61iwZy3
 f5+bGXCpyuO+JAd1VPWvJdztVf1IkKsBebCMYGIkvDoSoBSfmEtnmAg5+4I6MPWHK6SAYqvR4/Y
 Xy2L8OS0kaMUN9DTnmUX/E4wWgl3RloAvuYxddcohqnFWyzqMrraIh0WxO3EP6iRsR4qWiBDkKE
 OcUa8ifZghxGeibMoEIYDZDL37Cd9/MWFP5Jj5mSPUFzscHGYw2vhbeyCFLg4c/Xjjfbqf8FbiK
 YkeQ+QApU9nRR5iA72/pQ5xSgEo5quYzG+gBfeV0pLEEGpEjSvTei6XN47Cq84WNUWroXno7U05
 fLtCvWPkiH8N4Lh5O7A==
X-Proofpoint-ORIG-GUID: BTrxoFHR_G8WUIBpcRaFydCl_PL5Dcp8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX0vELtjIIi376
 dFAc9sV2WJ5PUI9pO1J9uz97YJCHVc+hk7oFhcB95CqhC9FFIsLlrlvDumOVdVrrn4sEw7ef8Co
 DUV5ZOr1L1ZIwC+xrczrz70PbwT3x1w=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2130b2 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=3D83DlupAAAA:8 a=EUspDBNiAAAA:8
 a=XpQXPxWgESKuRe6cpBsA:9 a=KN7_0SghLtHqQbBD:21 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=LLo2LcjZcqwTTUQ_I4Ao:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On Wed, Dec 9, 2026 at 11:05=E2=80=AFAM Jack Wu via B4 Relay
<devnull+jackbb_wu.compal.com@kernel.org> wrote:
>
> From: Jack Wu <jackbb_wu@compal.com>
>
> Cross Layer Direct Memory Access(CLDMA) is the hardware
> interface used by the control plane and designated to
> translate data between the host and the device. It supports
> 8 hardware queues for the device AP and modem respectively.
>
> CLDMA driver uses General Purpose Descriptor (GPD) to
> describe transaction information that can be recognized by
> CLDMA hardware. Once CLDMA hardware transaction is started,
> it would fetch and parse GPD to transfer data correctly.
> To facilitate the CLDMA transaction, a GPD ring for each
> queue is used. Once the transaction is started, CLDMA
> hardware will traverse the GPD ring to transfer data between
> the host and the device until no GPD is available.
>
> CLDMA TX flow:
> Once a TX service receives the TX data from the port layer,
> it uses APIs exported by the CLDMA driver to configure GPD
> with the DMA address of TX data. After that, the service
> triggers CLDMA to fetch the first available GPD to transfer
> data.
>
> CLDMA RX flow:
> When there is RX data from the MD, CLDMA hardware asserts an
> interrupt to notify the host to fetch data and dispatch it
> to FSM (for handshake messages) or the port layer.
> After CLDMA opening is finished, All RX GPDs are fulfilled
> and ready to receive data from the device.
>
> A queue that does not stop within the poll when it is freed escalates
> to a reset of its CLDMA instance, which also cuts the instance's other
> queues.  The re-arm restarts each of them from the first descriptor the
> device still owns, so a cut transfer is sent again in full.
>
> mtk_cldma_drv_init() writes 1 to UL_DUMMY_0 and SO_DUMMY_0, which turns
> the engine's illegal memory check off for TX and for RX.  The check
> only flags a zero GPD, BD or data pointer.
>
> A TX submission that reads a zero start address for its queue takes the
> same re-arm as the reset above: the configuration is written again,
> every open TX queue of the instance gets its start address back and
> every open RX queue is restarted from its worker.
>
> With this commit, probe registers the transport plane through
> new mtk_pci_dev_init()/mtk_pci_dev_exit() hooks: the
> transaction context, which points at the static queue info
> table for the AP and modem control channels, is attached to
> the control plane. Nothing is brought up yet - the FSM
> listener that calls mtk_pcie_hif_init(), which builds the
> per-channel queue table, the CLDMA device context and the TRB
> service thread, arrives with the later
> "Add FSM thread" patch, together with the per-instance
> CLDMA setup (DMA pools, workqueue, IRQ) the queue code here
> runs on; the userspace-visible port interfaces arrive with
> "Add control port".
>
> Signed-off-by: Jack Wu <jackbb_wu@compal.com>

Took me some time to review this, and overall it looks good. One thing
I'm not entirely sure about is the need for the intermediate
cldma_hw_regs table to store the register offsets, but maybe you
expect some hw variation at some point.

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> v15:
>   - Reading the RX cursor gives up after three reads with an unstable
>     high word and returns 0, which the caller handles as -ENXIO, instead
>     of re-reading without a bound (Sashiko)
>   - The CLDMA code uses QUEUE_CHL_MASK, now in mtk_trans_ctrl.h, instead
>     of a literal 0xFFFF
>   - mtk_cldma_open() stores trb->status with a plain store: no reader
>     loads it with acquire
>
> v14:
>   - req_budget is a u32 under ring_lock instead of an atomic_t; the one
>     reader outside the lock takes it (Loic Poulain)
>   - Comments on a zero TX start address reworded; mtk_pci_dev_exit()
>     loses its early return, remove() has it now (Sashiko)
>   - Commit message: the illegal memory check is off for TX and RX, and a
>     TX submission that reads a zero start address re-arms the instance
>     (Sashiko)
>   - Comments on a zero TX start address state only what it means
>   - need_exit is a bool set under rearm_lock, which the worker holds
>     across its need_exit test and the RX start or resume; the second
>     RX stop in mtk_cldma_rxq_free() is gone
>   - The two errors on a failed TX kick are rate-limited
>   - Comment and commit message on the illegal memory check no longer
>     say the driver does not service its L3 interrupt
>   - Commit message: the reset after a stop timeout applies when a queue
>     is freed
>   - Opening a channel reports the error of a failed queue setup instead
>     of -ENOMEM
>   - The RX cursor is read again until its high word is stable
> ---
>  drivers/net/wwan/t9xx/Makefile              |    5 +-
>  drivers/net/wwan/t9xx/mtk_ctrl_plane.h      |   49 ++
>  drivers/net/wwan/t9xx/pcie/mtk_cldma.c      | 1203 +++++++++++++++++++++=
++++++
>  drivers/net/wwan/t9xx/pcie/mtk_cldma.h      |  116 +++
>  drivers/net/wwan/t9xx/pcie/mtk_cldma_drv.c  |  501 +++++++++++
>  drivers/net/wwan/t9xx/pcie/mtk_cldma_drv.h  |  109 +++
>  drivers/net/wwan/t9xx/pcie/mtk_pci.c        |   31 +-
>  drivers/net/wwan/t9xx/pcie/mtk_pci_reg.h    |    1 +
>  drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.c |  608 ++++++++++++++
>  drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.h |   70 ++
>  10 files changed, 2690 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/wwan/t9xx/Makefile b/drivers/net/wwan/t9xx/Makef=
ile
> index 65b3c1f70c36..3a1f7d46e8ba 100644
> --- a/drivers/net/wwan/t9xx/Makefile
> +++ b/drivers/net/wwan/t9xx/Makefile
> @@ -4,4 +4,7 @@ obj-$(CONFIG_MTK_T9XX) +=3D mtk_t9xx.o
>
>  mtk_t9xx-y :=3D \
>         mtk_ctrl_plane.o \
> -       pcie/mtk_pci.o
> +       pcie/mtk_pci.o \
> +       pcie/mtk_trans_ctrl.o \
> +       pcie/mtk_cldma.o \
> +       pcie/mtk_cldma_drv.o
> diff --git a/drivers/net/wwan/t9xx/mtk_ctrl_plane.h b/drivers/net/wwan/t9=
xx/mtk_ctrl_plane.h
> index 16b60eeb0aaf..a2e60fbe32d4 100644
> --- a/drivers/net/wwan/t9xx/mtk_ctrl_plane.h
> +++ b/drivers/net/wwan/t9xx/mtk_ctrl_plane.h
> @@ -6,8 +6,57 @@
>  #ifndef __MTK_CTRL_PLANE_H__
>  #define __MTK_CTRL_PLANE_H__
>
> +#include <linux/skbuff.h>
> +
>  #include "mtk_dev.h"
>
> +#define Q_MTU_3_5K     (0xE00)
> +
> +enum mtk_ccci_ch {
> +       /* to sAP */
> +       CCCI_SAP_CONTROL_RX =3D 0x1000,
> +       CCCI_SAP_CONTROL_TX =3D 0x1001,
> +       /* to MD */
> +       CCCI_CONTROL_RX =3D 0x2000,
> +       CCCI_CONTROL_TX =3D 0x2001,
> +};
> +
> +enum mtk_trb_cmd_type {
> +       TRB_CMD_MIN,
> +       TRB_CMD_ENABLE,
> +       TRB_CMD_TX,
> +       TRB_CMD_DISABLE,
> +       TRB_CMD_MAX,
> +};
> +
> +enum mtk_hif_dev_ctrl_cmd {
> +       HIF_CTRL_CMD_CHECK_TX_FULL,
> +};
> +
> +/* Parameters of a TRB_CMD_ENABLE, carried in its skb so that the open i=
s
> + * ordered with the queue's other TRBs.  The skb is never mapped for the=
 device.
> + */
> +struct trb_open_priv {
> +       u8 log_rg_offset;
> +       u32 tx_mtu;
> +       /* consumes the skb; the return value is informational */
> +       int (*rx_done)(struct sk_buff *skb, void *priv);
> +};
> +
> +struct trb {
> +       u32 channel_id;
> +       enum mtk_trb_cmd_type cmd;
> +       int status;
> +       void *priv;
> +       int (*trb_complete)(struct sk_buff *skb);
> +};
> +
> +static_assert(sizeof(struct trb) <=3D sizeof_field(struct sk_buff, cb));
> +
> +union ctrl_hif_cmd_data {
> +       u32 rx_ch;
> +};
> +
>  struct mtk_ctrl_blk {
>         struct mtk_md_dev *mdev;
>         void *ctrl_hw_priv;
> diff --git a/drivers/net/wwan/t9xx/pcie/mtk_cldma.c b/drivers/net/wwan/t9=
xx/pcie/mtk_cldma.c
> new file mode 100644
> index 000000000000..9843c9776a0e
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/pcie/mtk_cldma.c
> @@ -0,0 +1,1203 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2022, MediaTek Inc.
> + */
> +
> +#include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/dmapool.h>
> +#include <linux/interrupt.h>
> +#include <linux/kernel.h>
> +#include <linux/mutex.h>
> +#include <linux/netdevice.h>
> +#include <linux/sched.h>
> +#include <linux/skbuff.h>
> +#include <linux/slab.h>
> +#include <linux/wait.h>
> +#include <linux/workqueue.h>
> +#include "mtk_pci.h"
> +#include "mtk_cldma.h"
> +#include "mtk_cldma_drv.h"
> +#include "../mtk_dev.h"
> +
> +#define WAIT_HWO_ROUND         (10)
> +#define WAIT_HWO_TIME          (5)
> +#define NO_BUDGET              (0)
> +
> +static const int mtk_cldma_hw_id_tbl[NR_CLDMA] =3D {
> +       [CLDMA0] =3D CLDMA0_HW_ID,
> +       [CLDMA1] =3D CLDMA1_HW_ID,
> +};
> +
> +static void mtk_cldma_tx_done_work(struct work_struct *work)
> +{
> +       struct txq *txq =3D container_of(work, struct txq, tx_done_work);
> +       struct cldma_drv_info *drv_info;
> +       struct mtk_ctrl_trans *trans;
> +       struct mtk_md_dev *mdev;
> +       struct sk_buff *skb;
> +       struct trb_srv *srv;
> +       struct tx_req *req;
> +       unsigned int state;
> +       bool was_starved;
> +       struct trb *trb;
> +       int i;
> +       u32 txqno;
> +
> +       drv_info =3D txq->drv_info;
> +       txqno =3D txq->txqno;
> +       mdev =3D drv_info->mdev;
> +       trans =3D drv_info->cd->trans;
> +
> +again:
> +       for (i =3D 0; i < txq->nr_gpds; i++) {
> +               spin_lock(&txq->ring_lock);
> +
> +               req =3D txq->req_pool + txq->free_idx;
> +
> +               /* Ownership is decided by the slot alone: an empty slot =
has no
> +                * skb, and one the hardware still owns has HWO set. The
> +                * producer publishes both under ring_lock, so a slot can=
 never
> +                * be observed half-filled and there is no need to bound =
the
> +                * walk by wr_idx.
> +                */
> +               if (!req->skb || (req->gpd->tx_gpd.gpd_flags & CLDMA_GPD_=
FLAG_HWO)) {
> +                       spin_unlock(&txq->ring_lock);
> +                       break;
> +               }
> +
> +               dma_rmb(); /* read descriptor fields after HWO check */
> +
> +               dma_unmap_single(mdev->dev, req->data_dma_addr,
> +                                req->data_len, DMA_TO_DEVICE);
> +
> +               skb =3D req->skb;
> +               req->data_dma_addr =3D 0;
> +               req->data_len =3D 0;
> +               req->skb =3D NULL;
> +
> +               txq->free_idx =3D (txq->free_idx + 1) % txq->nr_gpds;
> +               was_starved =3D txq->req_budget++ =3D=3D NO_BUDGET;
> +
> +               spin_unlock(&txq->ring_lock);
> +
> +               trb =3D (struct trb *)skb->cb;
> +               trb->status =3D 0;
> +               trb->trb_complete(skb);
> +
> +               /* The service may already have been torn down; completin=
g the
> +                * TRB is still correct, there is just nobody left to wak=
e.
> +                */
> +               srv =3D trans->trb_srv[0];
> +               if (was_starved && srv)
> +                       wake_up(&srv->trb_waitq);
> +       }
> +
> +       state =3D mtk_cldma_check_intr_status(drv_info, DIR_TX, txqno, QU=
EUE_XFER_DONE);
> +       if (state) {
> +               if (unlikely(state =3D=3D LINK_ERROR_VAL))
> +                       goto out;
> +
> +               mtk_cldma_clr_intr_status(drv_info, DIR_TX, txqno, QUEUE_=
XFER_DONE);
> +
> +               cond_resched();
> +
> +               goto again;
> +       }
> +
> +out:
> +       mtk_cldma_unmask_intr(drv_info, DIR_TX, txqno, QUEUE_XFER_DONE);
> +}
> +
> +/* data_recv_len is read back from a buffer the device writes, so it is
> + * clamped against req->mtu before it reaches skb_put().
> + *
> + * Returns -EPROTO when the device over-reports so the caller drops the =
packet
> + * instead of delivering a malformed skb.
> + */
> +static int mtk_cldma_rx_skb_adjust(struct mtk_md_dev *mdev, struct rx_re=
q *req)
> +{
> +       u32 recv_len;
> +       int ret =3D 0;
> +
> +       dma_unmap_single(mdev->dev, req->data_dma_addr, req->mtu, DMA_FRO=
M_DEVICE);
> +       recv_len =3D le16_to_cpu(req->gpd->rx_gpd.data_recv_len);
> +       if (recv_len > req->mtu) {
> +               ret =3D -EPROTO;
> +               recv_len =3D req->mtu;
> +       }
> +       req->skb->len =3D 0;
> +       skb_reset_tail_pointer(req->skb);
> +       skb_put(req->skb, recv_len);
> +
> +       req->gpd->rx_gpd.data_recv_len =3D 0;
> +
> +       return ret;
> +}
> +
> +static int mtk_cldma_reload_rx_skb(struct mtk_md_dev *mdev, struct rx_re=
q *req)
> +{
> +       int ret;
> +
> +       req->skb =3D __dev_alloc_skb(req->mtu, GFP_KERNEL);
> +       if (!req->skb)
> +               return -ENOMEM;
> +
> +       req->data_dma_addr =3D dma_map_single(mdev->dev, req->skb->data,
> +                                           req->mtu, DMA_FROM_DEVICE);
> +       ret =3D dma_mapping_error(mdev->dev, req->data_dma_addr);
> +       if (unlikely(ret)) {
> +               dev_warn_ratelimited(mdev->dev, "Failed to map SKB data\n=
");
> +               req->data_dma_addr =3D 0;
> +               dev_kfree_skb_any(req->skb);
> +               req->skb =3D NULL;
> +               return -EFAULT;
> +       }
> +       req->gpd->rx_gpd.data_buff_ptr_h =3D cpu_to_le32((u64)req->data_d=
ma_addr >> 32);
> +       req->gpd->rx_gpd.data_buff_ptr_l =3D cpu_to_le32(req->data_dma_ad=
dr);
> +
> +       return 0;
> +}
> +
> +static int mtk_cldma_check_rx_req(struct cldma_drv_info *drv_info, struc=
t rxq *rxq)
> +{
> +       struct rx_req *req =3D rxq->req_pool + rxq->free_idx;
> +       u64 curr_addr;
> +       int i;
> +
> +       curr_addr =3D mtk_cldma_get_rx_curr_addr(drv_info, rxq->rxqno);
> +       if (unlikely(!curr_addr))
> +               return -ENXIO;
> +
> +       if (req->gpd_dma_addr =3D=3D curr_addr)
> +               return -EAGAIN;
> +       for (i =3D 0; i < WAIT_HWO_ROUND; i++) {
> +               udelay(WAIT_HWO_TIME);
> +               if (!(READ_ONCE(req->gpd->rx_gpd.gpd_flags) & CLDMA_GPD_F=
LAG_HWO))
> +                       break;
> +       }
> +       if (i =3D=3D WAIT_HWO_ROUND) {
> +               dev_err_ratelimited(drv_info->mdev->dev, "Failed to check=
 HWO=3D0\n");
> +               return -EAGAIN;
> +       }
> +
> +       return 0;
> +}
> +
> +static bool mtk_cldma_rx_check_again(struct rxq *rxq)
> +{
> +       struct cldma_drv_info *drv_info;
> +       u32 state;
> +       int rxqno;
> +
> +       drv_info =3D rxq->drv_info;
> +       rxqno =3D rxq->rxqno;
> +
> +       state =3D mtk_cldma_check_intr_status(drv_info, DIR_RX,
> +                                           rxqno, QUEUE_XFER_DONE);
> +       if (!state || unlikely(state =3D=3D LINK_ERROR_VAL))
> +               return false;
> +
> +       mtk_cldma_clr_intr_status(drv_info, DIR_RX, rxqno, QUEUE_XFER_DON=
E);
> +       cond_resched();
> +       return true;
> +}
> +
> +/* Point the device at the GPD it should fill next and start the queue.
> + * free_idx is owned by mtk_cldma_rx_done_work(), so this may only run
> + * from that worker, at a point where every consumed GPD is re-armed.
> + * Returns false, starting nothing, if that GPD completed after the work=
er
> + * last looked: a START on it would park the engine there.
> + */
> +static bool mtk_cldma_rxq_restart(struct cldma_drv_info *drv_info, struc=
t rxq *rxq)
> +{
> +       struct rx_req *req =3D rxq->req_pool + rxq->free_idx;
> +
> +       if (!(req->gpd->rx_gpd.gpd_flags & CLDMA_GPD_FLAG_HWO))
> +               return false;
> +
> +       mtk_cldma_setup_start_addr(drv_info, DIR_RX, rxq->rxqno, req->gpd=
_dma_addr);
> +       mtk_cldma_start_queue(drv_info, DIR_RX, rxq->rxqno);
> +       return true;
> +}
> +
> +static void mtk_cldma_rx_done_work(struct work_struct *work)
> +{
> +       struct rx_req *req =3D NULL, *pre_req =3D NULL;
> +       struct rxq *rxq =3D container_of(work, struct rxq, rx_done_work);
> +       struct cldma_drv_info *drv_info;
> +       struct mtk_md_dev *mdev;
> +       struct sk_buff *rx_skb;
> +       int i, ret, idx, len_err;
> +
> +       drv_info =3D rxq->drv_info;
> +       mdev =3D drv_info->mdev;
> +
> +again:
> +       cond_resched();
> +       for (i =3D 0; i < rxq->nr_gpds; i++) {
> +               req =3D rxq->req_pool + rxq->free_idx;
> +               if (!req->skb) {
> +                       /* An empty slot means an earlier pass could not =
refill
> +                        * it and re-queued this work to retry it.
> +                        */
> +                       if (mtk_cldma_reload_rx_skb(mdev, req))
> +                               goto out_retry;
> +                       goto arm_slot;
> +               }
> +
> +               if (req->gpd->rx_gpd.gpd_flags & CLDMA_GPD_FLAG_HWO)
> +                       break;
> +
> +               dma_rmb(); /* read descriptor fields after HWO check */
> +
> +               len_err =3D mtk_cldma_rx_skb_adjust(mdev, req);
> +               rx_skb =3D req->skb;
> +               req->skb =3D NULL;
> +
> +               ret =3D mtk_cldma_reload_rx_skb(mdev, req);
> +               if (ret) {
> +                       /* Alloc failed =E2=80=94 recycle old buffer, dro=
p packet. */
> +                       skb_trim(rx_skb, 0);
> +                       req->skb =3D rx_skb;
> +                       req->data_dma_addr =3D dma_map_single(mdev->dev,
> +                                                           rx_skb->data,
> +                                                           req->mtu,
> +                                                           DMA_FROM_DEVI=
CE);
> +                       if (dma_mapping_error(mdev->dev, req->data_dma_ad=
dr)) {
> +                               /* An unmapped skb left in the slot would=
 be
> +                                * read back as a completed descriptor.
> +                                */
> +                               dev_kfree_skb_any(rx_skb);
> +                               req->skb =3D NULL;
> +                               req->data_dma_addr =3D 0;
> +                               goto out_retry;
> +                       } else {
> +                               req->gpd->rx_gpd.data_buff_ptr_h =3D
> +                                       cpu_to_le32((u64)req->data_dma_ad=
dr >> 32);
> +                               req->gpd->rx_gpd.data_buff_ptr_l =3D
> +                                       cpu_to_le32(req->data_dma_addr);
> +                       }
> +               } else if (len_err) {
> +                       dev_err_ratelimited(mdev->dev,
> +                                           "Drop oversized packet on cld=
ma%d rxq%u\n",
> +                                           drv_info->hw_id, rxq->rxqno);
> +                       dev_kfree_skb_any(rx_skb);
> +               } else {
> +                       rxq->rx_done(rx_skb, rxq->arg);
> +               }
> +
> +arm_slot:
> +               wmb(); /* ensure addr set done before HWO setup done  */
> +
> +               idx =3D rxq->free_idx =3D=3D 0 ? rxq->nr_gpds - 1 : rxq->=
free_idx - 1;
> +               pre_req =3D rxq->req_pool + idx;
> +               pre_req->gpd->rx_gpd.gpd_flags |=3D CLDMA_GPD_FLAG_HWO;
> +               rxq->free_idx =3D (rxq->free_idx + 1) % rxq->nr_gpds;
> +       }
> +
> +       ret =3D mtk_cldma_check_rx_req(drv_info, rxq);
> +       if (!ret)
> +               goto again;
> +
> +       /* -ENXIO means the queue has no start address programmed, which =
is
> +        * exactly what a restart installs, so consume need_restart first=
.
> +        * Only the resume below is skipped in that case.
> +        */
> +       mutex_lock(&drv_info->rearm_lock);
> +       if (!rxq->need_exit) {
> +               if (atomic_xchg(&rxq->need_restart, 0)) {
> +                       if (!mtk_cldma_rxq_restart(drv_info, rxq)) {
> +                               atomic_set(&rxq->need_restart, 1);
> +                               mutex_unlock(&drv_info->rearm_lock);
> +                               goto again;
> +                       }
> +               } else if (ret !=3D -ENXIO) {
> +                       mtk_cldma_resume_queue(drv_info, DIR_RX, rxq->rxq=
no);
> +               }
> +       }
> +       mutex_unlock(&drv_info->rearm_lock);
> +
> +       if (ret =3D=3D -ENXIO)
> +               goto out;
> +
> +       if (mtk_cldma_rx_check_again(rxq))
> +               goto again;
> +       goto out;
> +
> +out_retry:
> +       /* The empty slot keeps the GPD before it unarmed: once the devic=
e
> +        * has used up the armed ones, no XFER_DONE comes to run this wor=
k
> +        * again, so retry from here.  The sleep paces a failure that doe=
s
> +        * not wait, such as a DMA mapping one.
> +        */
> +       usleep_range(1000, 2000);
> +       if (!READ_ONCE(rxq->need_exit))
> +               queue_work(drv_info->wq, &rxq->rx_done_work);
> +out:
> +       mtk_cldma_unmask_intr(drv_info, DIR_RX, rxq->rxqno, QUEUE_XFER_DO=
NE);
> +       mtk_cldma_clear_ip_busy(drv_info);
> +}
> +
> +static struct txq *mtk_cldma_txq_alloc(struct cldma_drv_info *drv_info, =
struct queue_info *que)
> +{
> +       struct mtk_md_dev *mdev;
> +       struct tx_req *next;
> +       struct tx_req *req;
> +       struct txq *txq;
> +       int i, ret =3D -ENOMEM;
> +
> +       mdev =3D drv_info->mdev;
> +
> +       txq =3D kzalloc_obj(*txq);
> +       if (!txq)
> +               return ERR_PTR(-ENOMEM);
> +
> +       txq->que =3D que;
> +       txq->drv_info =3D drv_info;
> +       txq->txqno =3D txq->que->txqno;
> +       txq->nr_gpds =3D txq->que->tx_nr_gpds;
> +       txq->req_budget =3D txq->que->tx_nr_gpds;
> +       spin_lock_init(&txq->ring_lock);
> +
> +       txq->req_pool =3D kzalloc_objs(*txq->req_pool, txq->nr_gpds);
> +       if (!txq->req_pool)
> +               goto err_free_txq;
> +
> +       for (i =3D 0; i < txq->nr_gpds; i++) {
> +               req =3D txq->req_pool + i;
> +               req->mtu =3D txq->que->tx_mtu;
> +               req->gpd =3D dma_pool_zalloc(drv_info->gpd_dma_pool, GFP_=
KERNEL, &req->gpd_dma_addr);
> +               if (!req->gpd)
> +                       goto err_free_req;
> +       }
> +
> +       for (i =3D 0; i < txq->nr_gpds; i++) {
> +               req =3D txq->req_pool + i;
> +               next =3D txq->req_pool + ((i + 1) % txq->nr_gpds);
> +               req->gpd->tx_gpd.gpd_flags |=3D CLDMA_GPD_FLAG_IOC;
> +               req->gpd->tx_gpd.next_gpd_ptr_h =3D cpu_to_le32((u64)(nex=
t->gpd_dma_addr) >> 32);
> +               req->gpd->tx_gpd.next_gpd_ptr_l =3D cpu_to_le32(next->gpd=
_dma_addr);
> +       }
> +
> +       INIT_WORK(&txq->tx_done_work, mtk_cldma_tx_done_work);
> +
> +       ret =3D mtk_cldma_stop_queue(drv_info, DIR_TX, txq->txqno);
> +       if (ret) {
> +               dev_warn(mdev->dev, "Failed to stop TX queue %u before al=
loc\n", txq->txqno);
> +               goto err_free_req;
> +       }
> +       /* Publish the queue before unmasking its interrupts: an interrup=
t
> +        * that fires in between must find a valid txq, or the sources it
> +        * masks are never unmasked again.  Not before the stop: the erro=
r
> +        * path above frees the queue, so it must never have been visible=
.
> +        */
> +       smp_store_release(&drv_info->txq[txq->txqno], txq);
> +       txq->tx_started =3D false;
> +       mtk_cldma_setup_start_addr(drv_info, DIR_TX, txq->txqno,
> +                                  txq->req_pool[0].gpd_dma_addr);
> +       mtk_cldma_unmask_intr(drv_info, DIR_TX, txq->txqno, QUEUE_ERROR);
> +       mtk_cldma_unmask_intr(drv_info, DIR_TX, txq->txqno, QUEUE_XFER_DO=
NE);
> +
> +       return txq;
> +
> +err_free_req:
> +       for (i =3D 0; i < txq->nr_gpds; i++) {
> +               req =3D txq->req_pool + i;
> +               if (!req->gpd)
> +                       break;
> +               dma_pool_free(drv_info->gpd_dma_pool, req->gpd, req->gpd_=
dma_addr);
> +       }
> +       kfree(txq->req_pool);
> +err_free_txq:
> +       kfree(txq);
> +       return ERR_PTR(ret);
> +}
> +
> +/* The slot at free_idx may hold a descriptor the device completed but
> + * tx_done_work has not reaped yet; a START there parks the engine on HW=
O=3D0
> + * and RESUME never moves it past that.  Start at the first slot the dev=
ice
> + * still owns.
> + */
> +static u32 mtk_cldma_tx_start_idx(struct txq *txq)
> +{
> +       u32 idx =3D txq->free_idx;
> +       struct tx_req *req;
> +       int i;
> +
> +       for (i =3D 0; i < txq->nr_gpds; i++) {
> +               req =3D txq->req_pool + idx;
> +               if (!req->skb || (req->gpd->tx_gpd.gpd_flags & CLDMA_GPD_=
FLAG_HWO))
> +                       return idx;
> +               idx =3D (idx + 1) % txq->nr_gpds;
> +       }
> +
> +       return txq->free_idx;
> +}
> +
> +/* mtk_cldma_drv_init() rewrites IP-global configuration (including the =
interrupt
> + * mask) and mtk_cldma_drv_reset() wipes every queue of the instance, so=
 all
> + * queues still published in drv_info have to be re-armed, not only the =
one
> + * that triggered the reset.  A queue already unpublished (NULL slot) is=
 being
> + * torn down and is deliberately left stopped.
> + */
> +static void mtk_cldma_rearm_queues(struct cldma_drv_info *drv_info)
> +{
> +       struct tx_req *req;
> +       struct txq *txq;
> +       struct rxq *rxq;
> +       int i;
> +
> +       /* The caller holds rearm_lock from the reset to the end of the r=
e-arm:
> +        * no queue is kicked or resumed while the instance has no addres=
ses.
> +        */
> +       lockdep_assert_held(&drv_info->rearm_lock);
> +
> +       mtk_cldma_drv_init(drv_info);
> +
> +       for (i =3D 0; i < HW_QUE_NUM; i++) {
> +               txq =3D drv_info->txq[i];
> +               if (txq) {
> +                       spin_lock(&txq->ring_lock);
> +                       req =3D txq->req_pool + mtk_cldma_tx_start_idx(tx=
q);
> +                       mtk_cldma_setup_start_addr(drv_info, DIR_TX, i,
> +                                                  req->gpd_dma_addr);
> +                       if (READ_ONCE(txq->tx_started)) {
> +                               /* An XFER_DONE may have been lost in the=
 reset;
> +                                * without this free_idx never advances.
> +                                */
> +                               queue_work(drv_info->wq, &txq->tx_done_wo=
rk);
> +                               /* nothing left to send: start_xfer() STA=
RTs */
> +                               if (!(req->gpd->tx_gpd.gpd_flags & CLDMA_=
GPD_FLAG_HWO))
> +                                       WRITE_ONCE(txq->tx_started, false=
);
> +                       }
> +                       mtk_cldma_unmask_intr(drv_info, DIR_TX, i, QUEUE_=
ERROR);
> +                       mtk_cldma_unmask_intr(drv_info, DIR_TX, i, QUEUE_=
XFER_DONE);
> +                       if (READ_ONCE(txq->tx_started))
> +                               mtk_cldma_start_queue(drv_info, DIR_TX, i=
);
> +                       spin_unlock(&txq->ring_lock);
> +               }
> +
> +               rxq =3D drv_info->rxq[i];
> +               if (rxq) {
> +                       mtk_cldma_unmask_intr(drv_info, DIR_RX, i, QUEUE_=
ERROR);
> +                       mtk_cldma_unmask_intr(drv_info, DIR_RX, i, QUEUE_=
XFER_DONE);
> +                       /* free_idx belongs to rx_done_work, which may be=
 halfway
> +                        * through a packet: let it program the start add=
ress
> +                        * once it reaches a consistent point.
> +                        */
> +                       atomic_set(&rxq->need_restart, 1);
> +                       queue_work(drv_info->wq, &rxq->rx_done_work);
> +               }
> +       }
> +}
> +
> +static void mtk_cldma_txq_free(struct cldma_drv_info *drv_info, u32 txqn=
o)
> +{
> +       struct mtk_md_dev *mdev;
> +       struct tx_req *req;
> +       struct txq *txq;
> +       struct trb *trb;
> +       int irq_id;
> +       int i, ret;
> +
> +       mdev =3D drv_info->mdev;
> +
> +       txq =3D drv_info->txq[txqno];
> +       /* Unpublish before teardown. No release is needed, there is no
> +        * prior store to expose.
> +        */
> +       WRITE_ONCE(drv_info->txq[txqno], NULL);
> +       /* stop HW tx transaction; -ENODEV means the link is dead, so the
> +        * device cannot be walking the ring and the free may proceed.
> +        */
> +       ret =3D mtk_cldma_stop_queue(drv_info, DIR_TX, txqno);
> +       if (ret =3D=3D -ETIMEDOUT) {
> +               dev_err(mdev->dev, "TX queue %u stop timed out, resetting=
 CLDMA%d\n",
> +                       txqno, drv_info->hw_id);
> +               /* One rearm_lock section from the reset to the re-arm: n=
o queue
> +                * may be resumed or started in between, while it has no =
address.
> +                */
> +               mutex_lock(&drv_info->rearm_lock);
> +               mtk_cldma_drv_reset(drv_info);
> +               ret =3D mtk_cldma_stop_queue(drv_info, DIR_TX, txqno);
> +               /* the reset took the whole instance down with this queue=
 */
> +               mtk_cldma_rearm_queues(drv_info);
> +               mutex_unlock(&drv_info->rearm_lock);
> +       }
> +       txq->tx_started =3D false;
> +
> +       irq_id =3D mtk_pci_get_virq_id(mdev, drv_info->pci_ext_irq_id);
> +       synchronize_irq(irq_id);
> +       /* flush on-going work */
> +       flush_work(&txq->tx_done_work);
> +       mtk_cldma_mask_intr(drv_info, DIR_TX, txqno, QUEUE_XFER_DONE);
> +       mtk_cldma_mask_intr(drv_info, DIR_TX, txqno, QUEUE_ERROR);
> +
> +       if (ret =3D=3D -ETIMEDOUT) {
> +               /* Still a live DMA target: leak the ring rather than han=
d it
> +                * back to the allocator.
> +                */
> +               dev_err(mdev->dev, "TX queue %u cannot be stopped, leakin=
g its ring\n",
> +                       txqno);
> +               return;
> +       }
> +
> +       /* Free tx req resource. No ring_lock is taken here: txq was alre=
ady
> +        * unpublished from drv_info->txq[] above, so no new producer can=
 enter,
> +        * and synchronize_irq() plus flush_work() have retired the consu=
mer.
> +        */
> +       for (i =3D 0; i < txq->nr_gpds; i++) {
> +               req =3D txq->req_pool + txq->free_idx;
> +               if (req->skb) {
> +                       dma_unmap_single(mdev->dev, req->data_dma_addr,
> +                                        req->data_len, DMA_TO_DEVICE);
> +                       trb =3D (struct trb *)req->skb->cb;
> +                       trb->status =3D -EPIPE;
> +                       trb->trb_complete(req->skb);
> +               }
> +               dma_pool_free(drv_info->gpd_dma_pool, req->gpd, req->gpd_=
dma_addr);
> +               txq->free_idx =3D (txq->free_idx + 1) % txq->nr_gpds;
> +       }
> +
> +       kfree(txq->req_pool);
> +       kfree(txq);
> +}
> +
> +static void mtk_cldma_rxq_alloc_cancel(struct cldma_drv_info *drv_info, =
struct rx_req *req)
> +{
> +       struct mtk_md_dev *mdev =3D drv_info->mdev;
> +
> +       if (req->skb) {
> +               if (!dma_mapping_error(mdev->dev, req->data_dma_addr))
> +                       dma_unmap_single(mdev->dev, req->data_dma_addr,
> +                                        req->mtu, DMA_FROM_DEVICE);
> +               req->data_dma_addr =3D 0;
> +               dev_kfree_skb_any(req->skb);
> +       }
> +       dma_pool_free(drv_info->gpd_dma_pool, req->gpd, req->gpd_dma_addr=
);
> +}
> +
> +static struct rxq *mtk_cldma_rxq_alloc(struct cldma_drv_info *drv_info, =
struct queue_info *que,
> +                                      struct sk_buff *skb)
> +{
> +       struct trb_open_priv *trb_open_priv =3D (struct trb_open_priv *)s=
kb->data;
> +       struct trb *trb =3D (struct trb *)skb->cb;
> +       struct mtk_md_dev *mdev;
> +       struct rx_req *next;
> +       struct rx_req *req;
> +       struct rxq *rxq;
> +       int ret =3D -ENOMEM;
> +       int i;
> +
> +       mdev =3D drv_info->mdev;
> +
> +       rxq =3D kzalloc_obj(*rxq);
> +       if (!rxq)
> +               return ERR_PTR(-ENOMEM);
> +
> +       rxq->que =3D que;
> +       rxq->drv_info =3D drv_info;
> +       rxq->rxqno =3D rxq->que->rxqno;
> +       if (rxq->que->rx_nr_gpds < MIN_GPD_NUM) {
> +               dev_err(mdev->dev,
> +                       "Failed to alloc cldma%d rxq%u due to gpd number =
< 2\n",
> +                       drv_info->hw_id, rxq->rxqno);
> +               ret =3D -EINVAL;
> +               goto err_free_rxq;
> +       }
> +       rxq->nr_gpds =3D rxq->que->rx_nr_gpds;
> +       rxq->arg =3D trb->priv;
> +       rxq->rx_done =3D trb_open_priv->rx_done;
> +       rxq->need_exit =3D false;
> +       atomic_set(&rxq->need_restart, 0);
> +
> +       rxq->req_pool =3D kzalloc_objs(*rxq->req_pool, rxq->nr_gpds);
> +       if (!rxq->req_pool)
> +               goto err_free_rxq;
> +
> +       /* setup rx request */
> +       for (i =3D 0; i < rxq->nr_gpds; i++) {
> +               req =3D rxq->req_pool + i;
> +               req->mtu =3D rxq->que->rx_mtu;
> +               req->gpd =3D dma_pool_zalloc(drv_info->gpd_dma_pool, GFP_=
KERNEL, &req->gpd_dma_addr);
> +               if (!req->gpd)
> +                       goto err_free_req;
> +               req->skb =3D __dev_alloc_skb(req->mtu, GFP_KERNEL);
> +               if (!req->skb)
> +                       goto err_free_req;
> +               req->data_dma_addr =3D dma_map_single(mdev->dev, req->skb=
->data,
> +                                                   req->mtu, DMA_FROM_DE=
VICE);
> +               if (unlikely(dma_mapping_error(mdev->dev, req->data_dma_a=
ddr)))
> +                       goto err_free_req;
> +       }
> +
> +       for (i =3D 0; i < rxq->nr_gpds; i++) {
> +               req =3D rxq->req_pool + i;
> +               next =3D rxq->req_pool + ((i + 1) % rxq->nr_gpds);
> +               req->gpd->rx_gpd.gpd_flags |=3D CLDMA_GPD_FLAG_IOC;
> +               req->gpd->rx_gpd.data_allow_len =3D cpu_to_le16(req->mtu)=
;
> +               req->gpd->rx_gpd.next_gpd_ptr_h =3D cpu_to_le32((u64)(nex=
t->gpd_dma_addr) >> 32);
> +               req->gpd->rx_gpd.next_gpd_ptr_l =3D cpu_to_le32(next->gpd=
_dma_addr);
> +               req->gpd->rx_gpd.data_buff_ptr_h =3D cpu_to_le32((u64)(re=
q->data_dma_addr) >> 32);
> +               req->gpd->rx_gpd.data_buff_ptr_l =3D cpu_to_le32(req->dat=
a_dma_addr);
> +               if (i !=3D rxq->nr_gpds - 1)
> +                       req->gpd->rx_gpd.gpd_flags |=3D CLDMA_GPD_FLAG_HW=
O;
> +       }
> +
> +       INIT_WORK(&rxq->rx_done_work, mtk_cldma_rx_done_work);
> +
> +       ret =3D mtk_cldma_stop_queue(drv_info, DIR_RX, rxq->rxqno);
> +       if (ret) {
> +               dev_warn(mdev->dev, "Failed to stop RX queue %u before al=
loc\n", rxq->rxqno);
> +               goto err_free_req;
> +       }
> +       /* Publish before unmasking, as for txq above. */
> +       smp_store_release(&drv_info->rxq[rxq->rxqno], rxq);
> +       mtk_cldma_setup_start_addr(drv_info, DIR_RX,
> +                                  rxq->rxqno, rxq->req_pool[0].gpd_dma_a=
ddr);
> +       mtk_cldma_start_queue(drv_info, DIR_RX, rxq->rxqno);
> +       mtk_cldma_unmask_intr(drv_info, DIR_RX, rxq->rxqno, QUEUE_ERROR);
> +       mtk_cldma_unmask_intr(drv_info, DIR_RX, rxq->rxqno, QUEUE_XFER_DO=
NE);
> +
> +       return rxq;
> +
> +err_free_req:
> +       for (i =3D 0; i < rxq->nr_gpds; i++) {
> +               req =3D rxq->req_pool + i;
> +               if (!req->gpd)
> +                       break;
> +               mtk_cldma_rxq_alloc_cancel(drv_info, req);
> +       }
> +
> +       kfree(rxq->req_pool);
> +err_free_rxq:
> +       kfree(rxq);
> +       return ERR_PTR(ret);
> +}
> +
> +static void mtk_cldma_rxq_free(struct cldma_drv_info *drv_info, u32 rxqn=
o)
> +{
> +       struct mtk_md_dev *mdev;
> +       struct rx_req *req;
> +       struct rxq *rxq;
> +       int irq_id;
> +       int i, ret;
> +
> +       mdev =3D drv_info->mdev;
> +
> +       rxq =3D drv_info->rxq[rxqno];
> +       /* Unpublish before teardown. No release is needed, there is no
> +        * prior store to expose.
> +        */
> +       WRITE_ONCE(drv_info->rxq[rxqno], NULL);
> +
> +       /* The worker tests need_exit under rearm_lock before it starts o=
r
> +        * resumes the queue, so neither can follow the stop below.
> +        */
> +       mutex_lock(&drv_info->rearm_lock);
> +       WRITE_ONCE(rxq->need_exit, true);
> +       mutex_unlock(&drv_info->rearm_lock);
> +       /* stop HW rx transaction; -ENODEV means the link is dead, so the
> +        * device cannot be walking the ring and the free may proceed.
> +        */
> +       ret =3D mtk_cldma_stop_queue(drv_info, DIR_RX, rxqno);
> +       if (ret =3D=3D -ETIMEDOUT) {
> +               dev_err(mdev->dev, "RX queue %u stop timed out, resetting=
 CLDMA%d\n",
> +                       rxqno, drv_info->hw_id);
> +               /* One rearm_lock section from the reset to the re-arm: n=
o queue
> +                * may be resumed or started in between, while it has no =
address.
> +                */
> +               mutex_lock(&drv_info->rearm_lock);
> +               mtk_cldma_drv_reset(drv_info);
> +               ret =3D mtk_cldma_stop_queue(drv_info, DIR_RX, rxqno);
> +               /* the reset took the whole instance down with this queue=
 */
> +               mtk_cldma_rearm_queues(drv_info);
> +               mutex_unlock(&drv_info->rearm_lock);
> +       }
> +
> +       irq_id =3D mtk_pci_get_virq_id(mdev, drv_info->pci_ext_irq_id);
> +       synchronize_irq(irq_id);
> +       /* not flush_work(): the worker re-queues itself on a refill fail=
ure */
> +       cancel_work_sync(&rxq->rx_done_work);
> +       /* a cancelled pass would have cleared it on its way out */
> +       mtk_cldma_clear_ip_busy(drv_info);
> +       /* only now: a worker retired by the cancel unmasks XFER_DONE on =
its
> +        * way out
> +        */
> +       mtk_cldma_mask_intr(drv_info, DIR_RX, rxqno, QUEUE_XFER_DONE);
> +       mtk_cldma_mask_intr(drv_info, DIR_RX, rxqno, QUEUE_ERROR);
> +
> +       if (ret =3D=3D -ETIMEDOUT) {
> +               /* Still a live DMA target: leak the ring rather than han=
d it
> +                * back to the allocator.
> +                */
> +               dev_err(mdev->dev, "RX queue %u cannot be stopped, leakin=
g its ring\n",
> +                       rxqno);
> +               return;
> +       }
> +
> +       /* free rx req resource */
> +       for (i =3D 0; i < rxq->nr_gpds; i++) {
> +               req =3D rxq->req_pool + rxq->free_idx;
> +               if (req->skb &&
> +                   !(req->gpd->rx_gpd.gpd_flags & CLDMA_GPD_FLAG_HWO) &&
> +                   le16_to_cpu(req->gpd->rx_gpd.data_recv_len)) {
> +                       if (!mtk_cldma_rx_skb_adjust(mdev, req))
> +                               rxq->rx_done(req->skb, rxq->arg);
> +                       else
> +                               dev_kfree_skb_any(req->skb);
> +                       req->skb =3D NULL;
> +               }
> +               if (req->skb) {
> +                       dma_unmap_single(mdev->dev, req->data_dma_addr,
> +                                        req->mtu, DMA_FROM_DEVICE);
> +                       dev_kfree_skb_any(req->skb);
> +                       req->skb =3D NULL;
> +               }
> +               dma_pool_free(drv_info->gpd_dma_pool, req->gpd, req->gpd_=
dma_addr);
> +               rxq->free_idx =3D (rxq->free_idx + 1) % rxq->nr_gpds;
> +       }
> +
> +       kfree(rxq->req_pool);
> +       kfree(rxq);
> +}
> +
> +/* A zero TX start address means the block lost its configuration and th=
e
> + * start addresses of all its queues; every queue is re-armed, as after =
a
> + * reset.
> + */
> +static int mtk_cldma_hw_recovery(struct cldma_drv_info *drv_info, u32 qn=
o)
> +{
> +       u64 val;
> +
> +       dev_err_ratelimited(drv_info->mdev->dev,
> +                           "CLDMA%d lost its queue state, re-initializin=
g\n",
> +                           drv_info->hw_id);
> +
> +       mtk_cldma_rearm_queues(drv_info);
> +
> +       val =3D mtk_cldma_get_tx_start_addr(drv_info, qno);
> +       if (!val || val =3D=3D U64_MAX)
> +               return -EIO;
> +
> +       return 0;
> +}
> +
> +static int mtk_cldma_start_xfer(struct cldma_drv_info *drv_info, u32 qno=
)
> +{
> +       struct txq *txq;
> +       int ret =3D 0;
> +       u64 val;
> +
> +       txq =3D drv_info->txq[qno];
> +
> +       /* a reset in another queue's teardown must not land between the
> +        * address check and the kick
> +        */
> +       mutex_lock(&drv_info->rearm_lock);
> +       val =3D mtk_cldma_get_tx_start_addr(drv_info, qno);
> +       if (unlikely(val =3D=3D U64_MAX)) {
> +               ret =3D -EIO;
> +               goto out;
> +       }
> +
> +       if (unlikely(!val)) {
> +               ret =3D mtk_cldma_hw_recovery(drv_info, qno);
> +               if (ret)
> +                       goto out;
> +       }
> +
> +       /* Hold ring_lock across programming and kicking the queue so the
> +        * start address given to the device is the one free_idx still
> +        * names; tx_done_work advances free_idx under the same lock.
> +        */
> +       spin_lock(&txq->ring_lock);
> +       if (unlikely(!READ_ONCE(txq->tx_started))) {
> +               mtk_cldma_setup_start_addr(drv_info, DIR_TX, qno,
> +                                          txq->req_pool[mtk_cldma_tx_sta=
rt_idx(txq)].gpd_dma_addr);
> +               mtk_cldma_start_queue(drv_info, DIR_TX, qno);
> +               WRITE_ONCE(txq->tx_started, true);
> +       } else {
> +               mtk_cldma_resume_queue(drv_info, DIR_TX, qno);
> +       }
> +       spin_unlock(&txq->ring_lock);
> +out:
> +       mutex_unlock(&drv_info->rearm_lock);
> +       return ret;
> +}
> +
> +int mtk_cldma_init(struct mtk_ctrl_trans *trans)
> +{
> +       struct cldma_dev *cd;
> +
> +       cd =3D kzalloc_obj(*cd);
> +       if (!cd)
> +               return -ENOMEM;
> +
> +       cd->trans =3D trans;
> +       trans->dev =3D cd;
> +
> +       return 0;
> +}
> +
> +void mtk_cldma_exit(struct mtk_ctrl_trans *trans)
> +{
> +       if (!trans->dev)
> +               return;
> +
> +       kfree(trans->dev);
> +       trans->dev =3D NULL;
> +}
> +
> +static int mtk_cldma_open(struct cldma_dev *cd, struct sk_buff *skb)
> +{
> +       struct trb_open_priv *trb_open_priv =3D (struct trb_open_priv *)s=
kb->data;
> +       struct trb *trb =3D (struct trb *)skb->cb;
> +       struct cldma_drv_info *drv_info;
> +       struct queue_info *que;
> +       struct txq *txq;
> +       struct rxq *rxq;
> +       int ret =3D 0;
> +
> +       que =3D xa_load(&cd->trans->queue_tbl, trb->channel_id & QUEUE_CH=
L_MASK);
> +       if (unlikely(!que)) {
> +               trb->status =3D -EINVAL;
> +               trb->trb_complete(skb);
> +               return -EINVAL;
> +       }
> +       drv_info =3D cd->cldma_drv_info[que->hif_id];
> +       if (!drv_info) {
> +               ret =3D -EIO;
> +               goto out;
> +       }
> +
> +       if (que->tx_mtu =3D=3D 0 || que->rx_mtu =3D=3D 0) {
> +               dev_err((cd->trans->mdev)->dev,
> +                       "Failed to enable cldma%d txq%u rxq%u due to wron=
g mtu\n",
> +                       drv_info->hw_id, que->txqno, que->rxqno);
> +               ret =3D -EINVAL;
> +               goto out;
> +       }
> +
> +       trb_open_priv->tx_mtu =3D que->tx_mtu;
> +
> +       if (drv_info->txq[que->txqno] || drv_info->rxq[que->rxqno]) {
> +               ret =3D -EBUSY;
> +               goto out;
> +       }
> +
> +       txq =3D mtk_cldma_txq_alloc(drv_info, que);
> +       if (IS_ERR(txq)) {
> +               ret =3D PTR_ERR(txq);
> +               goto out;
> +       }
> +
> +       rxq =3D mtk_cldma_rxq_alloc(drv_info, que, skb);
> +       if (IS_ERR(rxq)) {
> +               ret =3D PTR_ERR(rxq);
> +               mtk_cldma_txq_free(drv_info, txq->txqno);
> +               goto out;
> +       }
> +
> +out:
> +       /* -EBUSY leaves the channel open to the submitter, so the count =
this
> +        * ENABLE added is released by its eventual DISABLE instead.
> +        */
> +       if (ret && ret !=3D -EBUSY)
> +               cd->trans->usr_cnt[que->hif_id][que->txqno]--;
> +
> +       trb->status =3D ret;
> +       trb->trb_complete(skb);
> +
> +       return ret;
> +}
> +
> +/* Complete every request left in the ring, with an error unless the dev=
ice
> + * already sent it, so no TRB is stranded when the doorbell cannot be ru=
ng.
> + */
> +static void mtk_cldma_txq_flush(struct cldma_drv_info *drv_info,
> +                               struct txq *txq, int err)
> +{
> +       struct mtk_ctrl_trans *trans =3D drv_info->cd->trans;
> +       struct sk_buff *skb;
> +       struct trb_srv *srv;
> +       struct tx_req *req;
> +       bool was_starved;
> +       struct trb *trb;
> +       int i, status;
> +
> +       for (i =3D 0; i < txq->nr_gpds; i++) {
> +               spin_lock(&txq->ring_lock);
> +
> +               req =3D txq->req_pool + txq->free_idx;
> +               if (!req->skb) {
> +                       spin_unlock(&txq->ring_lock);
> +                       break;
> +               }
> +
> +               status =3D (req->gpd->tx_gpd.gpd_flags & CLDMA_GPD_FLAG_H=
WO) ? err : 0;
> +               req->gpd->tx_gpd.gpd_flags &=3D ~CLDMA_GPD_FLAG_HWO;
> +
> +               dma_unmap_single(drv_info->mdev->dev, req->data_dma_addr,
> +                                req->data_len, DMA_TO_DEVICE);
> +
> +               skb =3D req->skb;
> +               req->data_dma_addr =3D 0;
> +               req->data_len =3D 0;
> +               req->skb =3D NULL;
> +
> +               txq->free_idx =3D (txq->free_idx + 1) % txq->nr_gpds;
> +               was_starved =3D txq->req_budget++ =3D=3D NO_BUDGET;
> +
> +               spin_unlock(&txq->ring_lock);
> +
> +               trb =3D (struct trb *)skb->cb;
> +               trb->status =3D status;
> +               trb->trb_complete(skb);
> +
> +               /* The service may already have been torn down; completin=
g the
> +                * TRB is still correct, there is just nobody left to wak=
e.
> +                */
> +               srv =3D trans->trb_srv[0];
> +               if (was_starved && srv)
> +                       wake_up(&srv->trb_waitq);
> +       }
> +}
> +
> +static int mtk_cldma_tx(struct cldma_dev *cd, struct sk_buff *skb)
> +{
> +       struct trb *trb =3D (struct trb *)skb->cb;
> +       struct cldma_drv_info *drv_info;
> +       struct mtk_md_dev *mdev;
> +       struct queue_info *que;
> +       struct txq *txq;
> +       int ret, err;
> +
> +       que =3D xa_load(&cd->trans->queue_tbl, trb->channel_id & QUEUE_CH=
L_MASK);
> +       if (unlikely(!que))
> +               return -EPIPE;
> +       drv_info =3D cd->cldma_drv_info[que->hif_id];
> +       if (unlikely(!drv_info))
> +               return -EPIPE;
> +       txq =3D drv_info->txq[que->txqno];
> +       if (unlikely(!txq))
> +               return -EPIPE;
> +
> +       mdev =3D drv_info->mdev;
> +
> +       ret =3D mtk_cldma_start_xfer(drv_info, que->txqno);
> +       if (unlikely(ret)) {
> +               dev_err_ratelimited(mdev->dev, "Failed to trigger cldma t=
x\n");
> +               /* A failed start does not mean the engine is idle - reco=
very
> +                * may already have issued UL_START - and the flush below
> +                * unmaps the buffers. If the queue cannot be stopped, le=
ak the
> +                * requests rather than unmap memory the device still own=
s.
> +                */
> +               err =3D mtk_cldma_stop_queue(drv_info, DIR_TX, que->txqno=
);
> +               /* -ENODEV: the link is dead, nothing is walking the ring=
 */
> +               if (err && err !=3D -ENODEV) {
> +                       dev_err(mdev->dev,
> +                               "TX queue %u stop failed, keeping its req=
uests\n",
> +                               que->txqno);
> +                       return ret;
> +               }
> +
> +               spin_lock(&txq->ring_lock);
> +               WRITE_ONCE(txq->tx_started, false);
> +               spin_unlock(&txq->ring_lock);
> +               mtk_cldma_txq_flush(drv_info, txq, ret);
> +       }
> +
> +       return ret;
> +}
> +
> +static int mtk_cldma_close(struct cldma_dev *cd, struct sk_buff *skb)
> +{
> +       struct trb *trb =3D (struct trb *)skb->cb;
> +       struct cldma_drv_info *drv_info;
> +       struct queue_info *que;
> +
> +       que =3D xa_load(&cd->trans->queue_tbl, trb->channel_id & QUEUE_CH=
L_MASK);
> +       if (unlikely(!que)) {
> +               trb->status =3D -EPIPE;
> +               trb->trb_complete(skb);
> +               return -EPIPE;
> +       }
> +       drv_info =3D cd->cldma_drv_info[que->hif_id];
> +       if (unlikely(!drv_info)) {
> +               trb->status =3D -EPIPE;
> +               trb->trb_complete(skb);
> +               return -EPIPE;
> +       }
> +
> +       if (drv_info->txq[que->txqno])
> +               mtk_cldma_txq_free(drv_info, que->txqno);
> +       if (drv_info->rxq[que->rxqno])
> +               mtk_cldma_rxq_free(drv_info, que->rxqno);
> +
> +       trb->status =3D 0;
> +       trb->trb_complete(skb);
> +
> +       return 0;
> +}
> +
> +static int mtk_cldma_txbuf_set(struct cldma_drv_info *drv_info, struct s=
k_buff *skb,
> +                              struct tx_req *req)
> +{
> +       struct mtk_md_dev *mdev =3D drv_info->mdev;
> +       int ret;
> +
> +       /* Only the linear area is mapped; a nonlinear SKB here would be
> +        * silently truncated to skb_headlen().
> +        */
> +       if (WARN_ON_ONCE(skb_is_nonlinear(skb)))
> +               return -EINVAL;
> +
> +       req->data_dma_addr =3D dma_map_single(mdev->dev, skb->data,
> +                                           skb_headlen(skb), DMA_TO_DEVI=
CE);
> +       ret =3D dma_mapping_error(mdev->dev, req->data_dma_addr);
> +       if (unlikely(ret)) {
> +               req->data_dma_addr =3D 0;
> +               dev_err_ratelimited(mdev->dev, "Failed to map dma! error:=
%d\n", ret);
> +               return -ENOMEM;
> +       }
> +
> +       req->gpd->tx_gpd.data_buff_ptr_h =3D cpu_to_le32((u64)(req->data_=
dma_addr) >> 32);
> +       req->gpd->tx_gpd.data_buff_ptr_l =3D cpu_to_le32(req->data_dma_ad=
dr);
> +
> +       return 0;
> +}
> +
> +int mtk_cldma_submit_tx(void *dev, struct sk_buff *skb)
> +{
> +       struct trb *trb =3D (struct trb *)skb->cb;
> +       struct cldma_drv_info *drv_info;
> +       struct cldma_dev *cd =3D dev;
> +       struct queue_info *que;
> +       struct tx_req *req;
> +       struct txq *txq;
> +       int ret;
> +
> +       if (unlikely(!cd))
> +               return -EINVAL;
> +
> +       que =3D xa_load(&cd->trans->queue_tbl, trb->channel_id & QUEUE_CH=
L_MASK);
> +       if (unlikely(!que))
> +               return -EINVAL;
> +       drv_info =3D cd->cldma_drv_info[que->hif_id];
> +       if (unlikely(!drv_info))
> +               return -EINVAL;
> +
> +       txq =3D drv_info->txq[que->txqno];
> +       if (unlikely(!txq))
> +               return -EINVAL;
> +
> +       spin_lock(&txq->ring_lock);
> +
> +       if (!txq->req_budget) {
> +               spin_unlock(&txq->ring_lock);
> +               return -EAGAIN;
> +       }
> +
> +       req =3D txq->req_pool + txq->wr_idx;
> +       req->gpd->tx_gpd.debug_id =3D 0x01;
> +       ret =3D mtk_cldma_txbuf_set(drv_info, skb, req);
> +       if (ret) {
> +               spin_unlock(&txq->ring_lock);
> +               return ret;
> +       }
> +
> +       req->gpd->tx_gpd.data_buff_len =3D cpu_to_le16(skb->len);
> +
> +       req->data_len =3D skb->len;
> +       req->skb =3D skb;
> +
> +       dma_wmb(); /* ensure req and data msg set done before HWO setup *=
/
> +
> +       req->gpd->tx_gpd.gpd_flags |=3D CLDMA_GPD_FLAG_HWO;
> +
> +       txq->wr_idx =3D (txq->wr_idx + 1) % txq->nr_gpds;
> +       txq->req_budget--;
> +
> +       spin_unlock(&txq->ring_lock);
> +
> +       return 0;
> +}
> +
> +int mtk_cldma_get_tx_budget(void *dev, enum mtk_hif_id hif_id, u32 qno)
> +{
> +       struct cldma_drv_info *drv_info;
> +       struct cldma_dev *cd =3D dev;
> +       struct txq *txq;
> +       u32 budget;
> +
> +       if (unlikely(hif_id >=3D NR_CLDMA || qno >=3D HW_QUE_NUM || !cd))
> +               return -EINVAL;
> +
> +       drv_info =3D cd->cldma_drv_info[hif_id];
> +       if (!drv_info)
> +               return -EINVAL;
> +       txq =3D drv_info->txq[qno];
> +       if (!txq)
> +               return -EINVAL;
> +
> +       spin_lock(&txq->ring_lock);
> +       budget =3D txq->req_budget;
> +       spin_unlock(&txq->ring_lock);
> +
> +       return budget;
> +}
> +
> +static int (*trb_act_tbl[TRB_CMD_MAX])(struct cldma_dev *cd, struct sk_b=
uff *skb) =3D {
> +       [TRB_CMD_ENABLE] =3D mtk_cldma_open,
> +       [TRB_CMD_TX] =3D mtk_cldma_tx,
> +       [TRB_CMD_DISABLE] =3D mtk_cldma_close,
> +};
> +
> +int mtk_cldma_trb_process(void *dev, struct sk_buff *skb)
> +{
> +       struct cldma_dev *cd;
> +       struct trb *trb;
> +
> +       if (!dev || !skb)
> +               return -EINVAL;
> +
> +       cd =3D (struct cldma_dev *)dev;
> +       trb =3D (struct trb *)skb->cb;
> +
> +       if (!(trb->cmd > TRB_CMD_MIN && trb->cmd < TRB_CMD_MAX))
> +               return -EINVAL;
> +
> +       return trb_act_tbl[trb->cmd](cd, skb);
> +}
> +
> +int mtk_cldma_check_ch_cfg(void *dev, struct queue_info *que)
> +{
> +       struct cldma_drv_info *drv_info;
> +       struct cldma_dev *cd =3D dev;
> +       struct mtk_md_dev *mdev;
> +       struct txq *txq;
> +       struct rxq *rxq;
> +
> +       mdev =3D cd->trans->mdev;
> +       drv_info =3D cd->cldma_drv_info[que->hif_id];
> +
> +       if (!drv_info) {
> +               dev_err(mdev->dev, "CLDMA%d has not been initialized\n",
> +                       mtk_cldma_hw_id_tbl[que->hif_id]);
> +               return -EINVAL;
> +       }
> +
> +       txq =3D drv_info->txq[que->txqno];
> +       rxq =3D drv_info->rxq[que->rxqno];
> +       if (!txq || !rxq) {
> +               dev_err(mdev->dev,
> +                       "CLDMA%d txq%u rxq%u has not been enabled\n",
> +                       mtk_cldma_hw_id_tbl[que->hif_id], que->txqno, que=
->rxqno);
> +               return -EINVAL;
> +       }
> +
> +       return 0;
> +}
> diff --git a/drivers/net/wwan/t9xx/pcie/mtk_cldma.h b/drivers/net/wwan/t9=
xx/pcie/mtk_cldma.h
> new file mode 100644
> index 000000000000..9dbf7acf9c90
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/pcie/mtk_cldma.h
> @@ -0,0 +1,116 @@
> +/* SPDX-License-Identifier: GPL-2.0-only
> + *
> + * Copyright (c) 2022, MediaTek Inc.
> + */
> +
> +#ifndef __MTK_CLDMA_H__
> +#define __MTK_CLDMA_H__
> +
> +#include <linux/spinlock.h>
> +#include <linux/types.h>
> +#include <linux/workqueue.h>
> +
> +#include "../mtk_ctrl_plane.h"
> +#include "mtk_trans_ctrl.h"
> +
> +#define TXQ(N)                                 (N)
> +#define RXQ(N)                                 (N)
> +
> +#define CLDMA_GPD_FLAG_HWO                     BIT(0)
> +#define CLDMA_GPD_FLAG_IOC                     BIT(7)
> +
> +union gpd {
> +       struct {
> +               u8 gpd_flags;
> +               u8 non_used1;
> +               __le16 data_allow_len;
> +               __le32 next_gpd_ptr_h;
> +               __le32 next_gpd_ptr_l;
> +               __le32 data_buff_ptr_h;
> +               __le32 data_buff_ptr_l;
> +               __le16 data_recv_len;
> +               u8 non_used2;
> +               u8 debug_id;
> +       } rx_gpd;
> +
> +       struct {
> +               u8 gpd_flags;
> +               u8 non_used1;
> +               u8 non_used2;
> +               u8 debug_id;
> +               __le32 next_gpd_ptr_h;
> +               __le32 next_gpd_ptr_l;
> +               __le32 data_buff_ptr_h;
> +               __le32 data_buff_ptr_l;
> +               __le16 data_buff_len;
> +               __le16 non_used3;
> +       } tx_gpd;
> +} __packed;
> +
> +struct rx_req {
> +       union gpd *gpd;
> +       u32 mtu;
> +       struct sk_buff *skb;
> +       dma_addr_t gpd_dma_addr;
> +       dma_addr_t data_dma_addr;
> +};
> +
> +struct rxq {
> +       struct cldma_drv_info *drv_info;
> +       u32 rxqno;
> +       struct queue_info *que;
> +       struct work_struct rx_done_work;
> +       struct rx_req *req_pool;
> +       u32 nr_gpds;
> +       u32 free_idx;
> +       void *arg;
> +       /* consumes the skb; the return value is informational */
> +       int (*rx_done)(struct sk_buff *skb, void *priv);
> +       /* set under rearm_lock; read without it only by the retry path *=
/
> +       bool need_exit;
> +       /* set when the queue must be programmed and started again after =
an IP
> +        * reset; consumed by mtk_cldma_rx_done_work(), the owner of free=
_idx
> +        */
> +       atomic_t need_restart;
> +};
> +
> +struct tx_req {
> +       union gpd *gpd;
> +       u32 mtu;
> +       size_t data_len;
> +       dma_addr_t data_dma_addr;
> +       dma_addr_t gpd_dma_addr;
> +       struct sk_buff *skb;
> +};
> +
> +struct txq {
> +       struct cldma_drv_info *drv_info;
> +       u32 txqno;
> +       struct queue_info *que;
> +       struct work_struct tx_done_work;
> +       struct tx_req *req_pool;
> +       u32 nr_gpds;
> +       u32 req_budget;
> +       /* ring_lock: serializes the producer (TRB service thread) agains=
t the
> +        * consumer (tx_done_work) over req_budget, wr_idx, free_idx and =
the
> +        * tx_req/GPD slots they index.
> +        */
> +       spinlock_t ring_lock;
> +       u32 wr_idx;
> +       u32 free_idx;
> +       bool tx_started;
> +};
> +
> +struct cldma_dev {
> +       struct cldma_drv_info *cldma_drv_info[NR_CLDMA];
> +       struct mtk_ctrl_trans *trans;
> +};
> +
> +int mtk_cldma_init(struct mtk_ctrl_trans *trans);
> +void mtk_cldma_exit(struct mtk_ctrl_trans *trans);
> +int mtk_cldma_submit_tx(void *dev, struct sk_buff *skb);
> +int mtk_cldma_get_tx_budget(void *dev, enum mtk_hif_id hif_id, u32 qno);
> +int mtk_cldma_trb_process(void *dev, struct sk_buff *skb);
> +int mtk_cldma_check_ch_cfg(void *dev, struct queue_info *que);
> +
> +#endif
> diff --git a/drivers/net/wwan/t9xx/pcie/mtk_cldma_drv.c b/drivers/net/wwa=
n/t9xx/pcie/mtk_cldma_drv.c
> new file mode 100644
> index 000000000000..3e9803a57bae
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/pcie/mtk_cldma_drv.c
> @@ -0,0 +1,501 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2023, MediaTek Inc.
> + */
> +
> +#include <linux/bits.h>
> +#include <linux/delay.h>
> +#include <linux/iopoll.h>
> +#include <linux/limits.h>
> +#include <linux/types.h>
> +
> +#include "mtk_cldma_drv.h"
> +#include "../mtk_dev.h"
> +#include "mtk_pci.h"
> +#include "mtk_pci_reg.h"
> +
> +#define WAIT_QUEUE_STOP                (70)
> +/* per-queue stride of the L/H start and current address registers */
> +#define ADDR_STRIDE            (8)
> +#define RX_CURSOR_READS                (3)
> +
> +#define CLDMA0_BASE_ADDR                               (0x1021C000)
> +#define CLDMA1_BASE_ADDR                               (0x1021E000)
> +
> +/* CLDMA IN(Tx) */
> +#define REG_CLDMA_UL_START_ADDRL_0                     (0x0004)
> +#define REG_CLDMA_UL_START_ADDRH_0                     (0x0008)
> +#define REG_CLDMA_UL_STATUS                            (0x0084)
> +#define REG_CLDMA_UL_START_CMD                         (0x0088)
> +#define REG_CLDMA_UL_RESUME_CMD                                (0x008C)
> +#define REG_CLDMA_UL_STOP_CMD                          (0x0090)
> +#define REG_CLDMA_UL_CFG                               (0x0098)
> +#define REG_CLDMA_UL_DUMMY_0                           (0x009C)
> +
> +/* CLDMA OUT(Rx) */
> +#define REG_CLDMA_SO_START_CMD                         (0x0400 + 0x01BC)
> +#define REG_CLDMA_SO_RESUME_CMD                                (0x0400 +=
 0x01C0)
> +#define REG_CLDMA_SO_STOP_CMD                          (0x0400 + 0x01C4)
> +#define REG_CLDMA_SO_DUMMY_0                           (0x0400 + 0x0108)
> +#define REG_CLDMA_SO_CFG                               (0x0400 + 0x0004)
> +#define REG_CLDMA_SO_START_ADDRL_0                     (0x0400 + 0x0078)
> +#define REG_CLDMA_SO_START_ADDRH_0                     (0x0400 + 0x007C)
> +#define REG_CLDMA_SO_CUR_ADDRL_0                       (0x0400 + 0x00B8)
> +#define REG_CLDMA_SO_CUR_ADDRH_0                       (0x0400 + 0x00BC)
> +#define REG_CLDMA_SO_STATUS                            (0x0400 + 0x00F8)
> +
> +/* CLDMA MISC */
> +#define REG_CLDMA_L2TISAR0                             (0x0800 + 0x0010)
> +#define REG_CLDMA_L2TIMR0                              (0x0800 + 0x0018)
> +#define REG_CLDMA_L2TIMCR0                             (0x0800 + 0x0020)
> +#define REG_CLDMA_L2TIMSR0                             (0x0800 + 0x0028)
> +#define REG_CLDMA_L3TISAR0                             (0x0800 + 0x0030)
> +#define REG_CLDMA_L3TISAR1                             (0x0800 + 0x0034)
> +#define REG_CLDMA_L2RISAR0                             (0x0800 + 0x0050)
> +#define REG_CLDMA_L3RISAR0                             (0x0800 + 0x0070)
> +#define REG_CLDMA_L3RISAR1                             (0x0800 + 0x0074)
> +#define REG_CLDMA_IP_BUSY                              (0x0800 + 0x00B4)
> +#define REG_CLDMA_L3TISAR2                             (0x0800 + 0x00C0)
> +
> +#define REG_CLDMA_L2RIMR0                              (0x0800 + 0x00E8)
> +#define REG_CLDMA_L2RIMCR0                             (0x0800 + 0x00F0)
> +#define REG_CLDMA_L2RIMSR0                             (0x0800 + 0x00F8)
> +
> +#define REG_CLDMA_INT_EAP_USIP_MASK                    (0x0800 + 0x011C)
> +
> +#define REG_CLDMA_IP_BUSY_TO_PCIE_MASK_SET             (0x0800 + 0x0198)
> +#define REG_CLDMA_IP_BUSY_TO_PCIE_MASK_CLR             (0x0800 + 0x019C)
> +
> +#define REG_CLDMA_RX_WORK_TO_REG_MASK_SET              (0x0800 + 0x021C)
> +
> +/* CLDMA RESET */
> +#define REG_INFRA_RST0_SET                             (0x120)
> +#define REG_INFRA_RST0_CLR                             (0x124)
> +#define REG_CLDMA0_RST_SET_BIT                         (8)
> +#define REG_CLDMA0_RST_CLR_BIT                         (8)
> +
> +const struct cldma_hw_regs mtk_cldma_regs_m9xx =3D {
> +       .cldma0_base_addr =3D CLDMA0_BASE_ADDR,
> +       .cldma1_base_addr =3D CLDMA1_BASE_ADDR,
> +       .reg_cldma_ul_start_addrl_0 =3D REG_CLDMA_UL_START_ADDRL_0,
> +       .reg_cldma_ul_start_addrh_0 =3D REG_CLDMA_UL_START_ADDRH_0,
> +       .reg_cldma_ul_status =3D REG_CLDMA_UL_STATUS,
> +       .reg_cldma_ul_start_cmd =3D REG_CLDMA_UL_START_CMD,
> +       .reg_cldma_ul_resume_cmd =3D REG_CLDMA_UL_RESUME_CMD,
> +       .reg_cldma_ul_stop_cmd =3D REG_CLDMA_UL_STOP_CMD,
> +       .reg_cldma_ul_cfg =3D REG_CLDMA_UL_CFG,
> +       .reg_cldma_ul_dummy_0 =3D REG_CLDMA_UL_DUMMY_0,
> +       .reg_cldma_so_start_cmd =3D REG_CLDMA_SO_START_CMD,
> +       .reg_cldma_so_resume_cmd =3D REG_CLDMA_SO_RESUME_CMD,
> +       .reg_cldma_so_stop_cmd =3D REG_CLDMA_SO_STOP_CMD,
> +       .reg_cldma_so_dummy_0 =3D REG_CLDMA_SO_DUMMY_0,
> +       .reg_cldma_so_cfg =3D REG_CLDMA_SO_CFG,
> +       .reg_cldma_so_start_addrl_0 =3D REG_CLDMA_SO_START_ADDRL_0,
> +       .reg_cldma_so_start_addrh_0 =3D REG_CLDMA_SO_START_ADDRH_0,
> +       .reg_cldma_so_current_addrl_0 =3D REG_CLDMA_SO_CUR_ADDRL_0,
> +       .reg_cldma_so_current_addrh_0 =3D REG_CLDMA_SO_CUR_ADDRH_0,
> +       .reg_cldma_so_status =3D REG_CLDMA_SO_STATUS,
> +       .reg_cldma_l2tisar0 =3D REG_CLDMA_L2TISAR0,
> +       .reg_cldma_l2timr0 =3D REG_CLDMA_L2TIMR0,
> +       .reg_cldma_l2timcr0 =3D REG_CLDMA_L2TIMCR0,
> +       .reg_cldma_l2timsr0 =3D REG_CLDMA_L2TIMSR0,
> +       .reg_cldma_l3tisar0 =3D REG_CLDMA_L3TISAR0,
> +       .reg_cldma_l3tisar1 =3D REG_CLDMA_L3TISAR1,
> +       .reg_cldma_l3tisar2 =3D REG_CLDMA_L3TISAR2,
> +       .reg_cldma_l2risar0 =3D REG_CLDMA_L2RISAR0,
> +       .reg_cldma_l2rimr0 =3D REG_CLDMA_L2RIMR0,
> +       .reg_cldma_l2rimcr0 =3D REG_CLDMA_L2RIMCR0,
> +       .reg_cldma_l2rimsr0 =3D REG_CLDMA_L2RIMSR0,
> +       .reg_cldma_l3risar0 =3D REG_CLDMA_L3RISAR0,
> +       .reg_cldma_l3risar1 =3D REG_CLDMA_L3RISAR1,
> +       .reg_cldma_ip_busy =3D REG_CLDMA_IP_BUSY,
> +       .reg_cldma_int_mask =3D REG_CLDMA_INT_EAP_USIP_MASK,
> +       .reg_cldma_ip_busy_to_pcie_mask_set =3D REG_CLDMA_IP_BUSY_TO_PCIE=
_MASK_SET,
> +       .reg_cldma_ip_busy_to_pcie_mask_clr =3D REG_CLDMA_IP_BUSY_TO_PCIE=
_MASK_CLR,
> +       .reg_cldma_rx_work_to_reg_mask_set =3D REG_CLDMA_RX_WORK_TO_REG_M=
ASK_SET,
> +       .reg_infra_rst0_set =3D REG_INFRA_RST0_SET,
> +       .reg_infra_rst0_clr =3D REG_INFRA_RST0_CLR,
> +};
> +
> +void mtk_cldma_drv_reset(struct cldma_drv_info *drv_info)
> +{
> +       const struct cldma_hw_regs *hw_regs;
> +       struct mtk_md_dev *mdev;
> +       u32 val;
> +
> +       mdev =3D drv_info->mdev;
> +       hw_regs =3D drv_info->hw_regs;
> +
> +       val =3D 1 << (REG_CLDMA0_RST_SET_BIT + drv_info->hw_id);
> +       mtk_pci_write32(mdev, REG_DEV_INFRA_BASE + hw_regs->reg_infra_rst=
0_set, val);
> +
> +       /* Read back to flush the posted write, so the reset is in effect=
 at
> +        * the device before the pulse is timed and before it is released=
.
> +        */
> +       mtk_pci_read32(mdev, REG_DEV_INFRA_BASE + hw_regs->reg_infra_rst0=
_set);
> +       udelay(1);
> +
> +       val =3D 1 << (REG_CLDMA0_RST_CLR_BIT + drv_info->hw_id);
> +       mtk_pci_write32(mdev, REG_DEV_INFRA_BASE + hw_regs->reg_infra_rst=
0_clr, val);
> +       mtk_pci_read32(mdev, REG_DEV_INFRA_BASE + hw_regs->reg_infra_rst0=
_clr);
> +
> +       /* Let the IP leave reset before the callers access its registers=
. */
> +       usleep_range(1000, 2000);
> +}
> +
> +void mtk_cldma_drv_init(struct cldma_drv_info *drv_info)
> +{
> +       const struct cldma_hw_regs *hw_regs;
> +       struct mtk_md_dev *mdev;
> +       int base;
> +       u32 val;
> +
> +       mdev =3D drv_info->mdev;
> +       base =3D drv_info->base_addr;
> +       hw_regs =3D drv_info->hw_regs;
> +
> +       /* set CLDMA to 64 bit mode GPD */
> +       val =3D mtk_pci_read32(mdev, base + hw_regs->reg_cldma_ul_cfg);
> +       val =3D (val & (~(0x7 << 5))) | ((0x4) << 5);
> +       mtk_pci_write32(mdev, base + hw_regs->reg_cldma_ul_cfg, val);
> +
> +       val =3D mtk_pci_read32(mdev, base + hw_regs->reg_cldma_so_cfg);
> +       val =3D (val & (~(0x7 << 10))) | ((0x4) << 10) | (1 << 2);
> +       mtk_pci_write32(mdev, base + hw_regs->reg_cldma_so_cfg, val);
> +
> +       mtk_pci_write32(mdev, base + hw_regs->reg_cldma_rx_work_to_reg_ma=
sk_set, ALLQ);
> +       mtk_pci_write32(mdev, base + hw_regs->reg_cldma_ip_busy_to_pcie_m=
ask_set,
> +                       ALLQ << 16);
> +       mtk_pci_write32(mdev, base + hw_regs->reg_cldma_ip_busy_to_pcie_m=
ask_clr,
> +                       ALLQ << 24);
> +
> +       /* enable interrupt to PCIe */
> +       mtk_pci_write32(mdev, base + hw_regs->reg_cldma_int_mask, 0);
> +
> +       /* Bit 0 is ILLEGAL_MEMORY_CHECK_DISABLE.  The check only flags a=
 zero
> +        * GPD/BD/data pointer; a stale non-zero address is not covered. =
 A zero
> +        * TX start address is caught when a submission reads it, which
> +        * re-initializes the block (mtk_cldma_hw_recovery()).
> +        */
> +       mtk_pci_write32(mdev, base + hw_regs->reg_cldma_ul_dummy_0, 1);
> +       mtk_pci_write32(mdev, base + hw_regs->reg_cldma_so_dummy_0, 1);
> +}
> +
> +void mtk_cldma_setup_start_addr(struct cldma_drv_info *drv_info, enum mt=
k_tx_rx dir,
> +                               u32 qno, dma_addr_t addr)
> +{
> +       const struct cldma_hw_regs *hw_regs;
> +       unsigned int addr_l;
> +       unsigned int addr_h;
> +       int base;
> +
> +       hw_regs =3D drv_info->hw_regs;
> +       base =3D drv_info->base_addr;
> +
> +       if (dir =3D=3D DIR_TX) {
> +               addr_l =3D base + hw_regs->reg_cldma_ul_start_addrl_0 + q=
no * ADDR_STRIDE;
> +               addr_h =3D base + hw_regs->reg_cldma_ul_start_addrh_0 + q=
no * ADDR_STRIDE;
> +       } else {
> +               addr_l =3D base + hw_regs->reg_cldma_so_start_addrl_0 + q=
no * ADDR_STRIDE;
> +               addr_h =3D base + hw_regs->reg_cldma_so_start_addrh_0 + q=
no * ADDR_STRIDE;
> +       }
> +
> +       mtk_pci_write32(drv_info->mdev, addr_l, (u32)addr);
> +       mtk_pci_write32(drv_info->mdev, addr_h, (u32)((u64)addr >> 32));
> +}
> +
> +void mtk_cldma_mask_intr(struct cldma_drv_info *drv_info, enum mtk_tx_rx=
 dir,
> +                        u32 qno, enum mtk_intr_type type)
> +{
> +       const struct cldma_hw_regs *hw_regs;
> +       int base;
> +       u32 addr;
> +       u32 val;
> +
> +       hw_regs =3D drv_info->hw_regs;
> +       base =3D drv_info->base_addr;
> +
> +       if (dir =3D=3D DIR_TX)
> +               addr =3D base + hw_regs->reg_cldma_l2timsr0;
> +       else
> +               addr =3D base + hw_regs->reg_cldma_l2rimsr0;
> +
> +       if (qno =3D=3D ALLQ)
> +               val =3D qno << type;
> +       else
> +               val =3D BIT(qno) << type;
> +
> +       mtk_pci_write32(drv_info->mdev, addr, val);
> +}
> +
> +void mtk_cldma_unmask_intr(struct cldma_drv_info *drv_info, enum mtk_tx_=
rx dir,
> +                          u32 qno, enum mtk_intr_type type)
> +{
> +       const struct cldma_hw_regs *hw_regs;
> +       int base;
> +       u32 addr;
> +       u32 val;
> +
> +       hw_regs =3D drv_info->hw_regs;
> +       base =3D drv_info->base_addr;
> +
> +       if (dir =3D=3D DIR_TX)
> +               addr =3D base + hw_regs->reg_cldma_l2timcr0;
> +       else
> +               addr =3D base + hw_regs->reg_cldma_l2rimcr0;
> +
> +       if (qno =3D=3D ALLQ)
> +               val =3D qno << type;
> +       else
> +               val =3D BIT(qno) << type;
> +
> +       mtk_pci_write32(drv_info->mdev, addr, val);
> +}
> +
> +void mtk_cldma_clr_intr_status(struct cldma_drv_info *drv_info, enum mtk=
_tx_rx dir,
> +                              u32 qno, enum mtk_intr_type type)
> +{
> +       const struct cldma_hw_regs *hw_regs;
> +       struct mtk_md_dev *mdev;
> +       int base;
> +       u32 addr;
> +       u32 val;
> +
> +       hw_regs =3D drv_info->hw_regs;
> +       base =3D drv_info->base_addr;
> +       mdev =3D drv_info->mdev;
> +
> +       if (type =3D=3D QUEUE_ERROR) {
> +               if (dir =3D=3D DIR_TX) {
> +                       val =3D mtk_pci_read32(mdev, base + hw_regs->reg_=
cldma_l3tisar0);
> +                       mtk_pci_write32(mdev, base + hw_regs->reg_cldma_l=
3tisar0, val);
> +                       val =3D mtk_pci_read32(mdev, base + hw_regs->reg_=
cldma_l3tisar1);
> +                       mtk_pci_write32(mdev, base + hw_regs->reg_cldma_l=
3tisar1, val);
> +                       val =3D mtk_pci_read32(mdev, base + hw_regs->reg_=
cldma_l3tisar2);
> +                       mtk_pci_write32(mdev, base + hw_regs->reg_cldma_l=
3tisar2, val);
> +               } else {
> +                       val =3D mtk_pci_read32(mdev, base + hw_regs->reg_=
cldma_l3risar0);
> +                       mtk_pci_write32(mdev, base + hw_regs->reg_cldma_l=
3risar0, val);
> +                       val =3D mtk_pci_read32(mdev, base + hw_regs->reg_=
cldma_l3risar1);
> +                       mtk_pci_write32(mdev, base + hw_regs->reg_cldma_l=
3risar1, val);
> +               }
> +       }
> +
> +       if (dir =3D=3D DIR_TX)
> +               addr =3D base + hw_regs->reg_cldma_l2tisar0;
> +       else
> +               addr =3D base + hw_regs->reg_cldma_l2risar0;
> +
> +       if (qno =3D=3D ALLQ)
> +               val =3D qno << type;
> +       else
> +               val =3D BIT(qno) << type;
> +
> +       mtk_pci_write32(mdev, addr, val);
> +       val =3D mtk_pci_read32(mdev, addr);
> +}
> +
> +u32 mtk_cldma_check_intr_status(struct cldma_drv_info *drv_info, enum mt=
k_tx_rx dir,
> +                               u32 qno, enum mtk_intr_type type)
> +{
> +       const struct cldma_hw_regs *hw_regs;
> +       u32 addr, val, sta;
> +       int base;
> +
> +       hw_regs =3D drv_info->hw_regs;
> +       base =3D drv_info->base_addr;
> +
> +       if (dir =3D=3D DIR_TX)
> +               addr =3D base + hw_regs->reg_cldma_l2tisar0;
> +       else
> +               addr =3D base + hw_regs->reg_cldma_l2risar0;
> +
> +       val =3D mtk_pci_read32(drv_info->mdev, addr);
> +       if (val =3D=3D LINK_ERROR_VAL)
> +               sta =3D val;
> +       else if (qno =3D=3D ALLQ)
> +               sta =3D (val >> type) & 0xFF;
> +       else
> +               sta =3D (val >> type) & BIT(qno);
> +
> +       return sta;
> +}
> +
> +void mtk_cldma_start_queue(struct cldma_drv_info *drv_info, enum mtk_tx_=
rx dir, u32 qno)
> +{
> +       const struct cldma_hw_regs *hw_regs;
> +       u32 val =3D BIT(qno);
> +       int base;
> +       u32 addr;
> +
> +       hw_regs =3D drv_info->hw_regs;
> +       base =3D drv_info->base_addr;
> +
> +       if (dir =3D=3D DIR_TX)
> +               addr =3D base + hw_regs->reg_cldma_ul_start_cmd;
> +       else
> +               addr =3D base + hw_regs->reg_cldma_so_start_cmd;
> +
> +       mtk_pci_write32(drv_info->mdev, addr, val);
> +}
> +
> +void mtk_cldma_resume_queue(struct cldma_drv_info *drv_info, enum mtk_tx=
_rx dir, u32 qno)
> +{
> +       const struct cldma_hw_regs *hw_regs;
> +       u32 val =3D BIT(qno);
> +       int base;
> +       u32 addr;
> +
> +       hw_regs =3D drv_info->hw_regs;
> +       base =3D drv_info->base_addr;
> +
> +       if (dir =3D=3D DIR_TX)
> +               addr =3D base + hw_regs->reg_cldma_ul_resume_cmd;
> +       else
> +               addr =3D base + hw_regs->reg_cldma_so_resume_cmd;
> +
> +       mtk_pci_write32(drv_info->mdev, addr, val);
> +}
> +
> +static u32 mtk_cldma_queue_status(struct cldma_drv_info *drv_info, enum =
mtk_tx_rx dir, u32 qno)
> +{
> +       const struct cldma_hw_regs *hw_regs;
> +       int base;
> +       u32 addr;
> +       u32 val;
> +
> +       hw_regs =3D drv_info->hw_regs;
> +       base =3D drv_info->base_addr;
> +
> +       if (dir =3D=3D DIR_TX)
> +               addr =3D base + hw_regs->reg_cldma_ul_status;
> +       else
> +               addr =3D base + hw_regs->reg_cldma_so_status;
> +
> +       val =3D mtk_pci_read32(drv_info->mdev, addr);
> +
> +       if (qno =3D=3D ALLQ || val =3D=3D LINK_ERROR_VAL)
> +               return val;
> +
> +       return val & BIT(qno);
> +}
> +
> +int mtk_cldma_stop_queue(struct cldma_drv_info *drv_info, enum mtk_tx_rx=
 dir, u32 qno)
> +{
> +       u32 val =3D (qno =3D=3D ALLQ) ? qno : BIT(qno);
> +       const struct cldma_hw_regs *hw_regs;
> +       unsigned int active;
> +       int base;
> +       u32 addr;
> +
> +       hw_regs =3D drv_info->hw_regs;
> +       base =3D drv_info->base_addr;
> +
> +       if (dir =3D=3D DIR_TX)
> +               addr =3D base + hw_regs->reg_cldma_ul_stop_cmd;
> +       else
> +               addr =3D base + hw_regs->reg_cldma_so_stop_cmd;
> +
> +       mtk_pci_write32(drv_info->mdev, addr, val);
> +
> +       if (read_poll_timeout(mtk_cldma_queue_status, active,
> +                             active =3D=3D LINK_ERROR_VAL || !active,
> +                             WAIT_QUEUE_STOP, WAIT_QUEUE_STOP * 10, fals=
e,
> +                             drv_info, dir, qno))
> +               return -ETIMEDOUT;
> +
> +       /* An all-ones read means the link is dead, not that the queue
> +        * stopped; let the caller tell the two apart.
> +        */
> +       if (active =3D=3D LINK_ERROR_VAL)
> +               return -ENODEV;
> +
> +       return 0;
> +}
> +
> +void mtk_cldma_clear_ip_busy(struct cldma_drv_info *drv_info)
> +{
> +       mtk_pci_write32(drv_info->mdev, drv_info->base_addr +
> +                       drv_info->hw_regs->reg_cldma_ip_busy, 0x01);
> +}
> +
> +void mtk_cldma_get_intr_status(struct cldma_drv_info *drv_info, u32 *tx_=
sta, u32 *rx_sta)
> +{
> +       const struct cldma_hw_regs *hw_regs;
> +       struct mtk_md_dev *mdev;
> +       u32 tx_mask, rx_mask;
> +       int base;
> +
> +       mdev =3D drv_info->mdev;
> +       base =3D drv_info->base_addr;
> +       hw_regs =3D drv_info->hw_regs;
> +
> +       *tx_sta =3D mtk_pci_read32(mdev, base + hw_regs->reg_cldma_l2tisa=
r0);
> +       tx_mask =3D mtk_pci_read32(mdev, base + hw_regs->reg_cldma_l2timr=
0);
> +       *rx_sta =3D mtk_pci_read32(mdev, base + hw_regs->reg_cldma_l2risa=
r0);
> +       rx_mask =3D mtk_pci_read32(mdev, base + hw_regs->reg_cldma_l2rimr=
0);
> +
> +       *tx_sta =3D (*tx_sta) & (~tx_mask);
> +       *rx_sta =3D (*rx_sta) & (~rx_mask);
> +
> +       if (*tx_sta) {
> +               /* TX XFER_DONE and QUEUE_ERROR mask */
> +               mtk_pci_write32(mdev, base + hw_regs->reg_cldma_l2timsr0,=
 *tx_sta);
> +               /* TX XFER_DONE clear */
> +               mtk_pci_write32(mdev, base + hw_regs->reg_cldma_l2tisar0,
> +                               (*tx_sta) & (0xFF << QUEUE_XFER_DONE));
> +       }
> +
> +       if (*rx_sta) {
> +               /* RX XFER_DONE and QUEUE_ERROR mask */
> +               mtk_pci_write32(mdev, base + hw_regs->reg_cldma_l2rimsr0,=
 *rx_sta);
> +               /* RX XFER_DONE clear */
> +               mtk_pci_write32(mdev, base + hw_regs->reg_cldma_l2risar0,
> +                               (*rx_sta) & (0xFF << QUEUE_XFER_DONE));
> +       }
> +}
> +
> +u64 mtk_cldma_get_tx_start_addr(struct cldma_drv_info *drv_info, u32 qno=
)
> +{
> +       const struct cldma_hw_regs *hw_regs =3D drv_info->hw_regs;
> +       struct mtk_md_dev *mdev =3D drv_info->mdev;
> +       int base =3D drv_info->base_addr;
> +       u32 addr_h, addr_l;
> +
> +       addr_l =3D mtk_pci_read32(mdev,
> +                               base + hw_regs->reg_cldma_ul_start_addrl_=
0 + qno * ADDR_STRIDE);
> +       addr_h =3D mtk_pci_read32(mdev,
> +                               base + hw_regs->reg_cldma_ul_start_addrh_=
0 + qno * ADDR_STRIDE);
> +       /* as for the RX cursor: either all-ones half means link loss */
> +       if (addr_h =3D=3D LINK_ERROR_VAL || addr_l =3D=3D LINK_ERROR_VAL)
> +               return U64_MAX;
> +
> +       return ((u64)addr_h << 32) | addr_l;
> +}
> +
> +u64 mtk_cldma_get_rx_curr_addr(struct cldma_drv_info *drv_info, u32 qno)
> +{
> +       const struct cldma_hw_regs *hw_regs;
> +       u32 curr_addr_h, curr_addr_l;
> +       struct mtk_md_dev *mdev;
> +       u64 addr_h, addr_l;
> +       int base, i =3D 0;
> +
> +       hw_regs =3D drv_info->hw_regs;
> +       base =3D drv_info->base_addr;
> +       mdev =3D drv_info->mdev;
> +
> +       addr_h =3D base + hw_regs->reg_cldma_so_current_addrh_0 + (u64)qn=
o * ADDR_STRIDE;
> +       addr_l =3D base + hw_regs->reg_cldma_so_current_addrl_0 + (u64)qn=
o * ADDR_STRIDE;
> +       /* the cursor may have moved to a GPD with another high word in b=
etween */
> +       do {
> +               if (i++ =3D=3D RX_CURSOR_READS)
> +                       return 0;
> +               curr_addr_h =3D mtk_pci_read32(mdev, addr_h);
> +               curr_addr_l =3D mtk_pci_read32(mdev, addr_l);
> +       } while (mtk_pci_read32(mdev, addr_h) !=3D curr_addr_h);
> +       /* no GPD address has an all-ones half, so either one means link =
loss */
> +       if (curr_addr_h =3D=3D LINK_ERROR_VAL || curr_addr_l =3D=3D LINK_=
ERROR_VAL)
> +               return 0;
> +       return ((u64)curr_addr_h << 32) | curr_addr_l;
> +}
> diff --git a/drivers/net/wwan/t9xx/pcie/mtk_cldma_drv.h b/drivers/net/wwa=
n/t9xx/pcie/mtk_cldma_drv.h
> new file mode 100644
> index 000000000000..f7b5018d3a73
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/pcie/mtk_cldma_drv.h
> @@ -0,0 +1,109 @@
> +/* SPDX-License-Identifier: GPL-2.0-only
> + *
> + * Copyright (c) 2023, MediaTek Inc.
> + */
> +
> +#ifndef __MTK_CLDMA_DRV_H__
> +#define __MTK_CLDMA_DRV_H__
> +
> +#include "mtk_trans_ctrl.h"
> +
> +#define ALLQ                   (0xFF)
> +#define LINK_ERROR_VAL         (0xFFFFFFFF)
> +#define CLDMA0_HW_ID           (0)
> +#define CLDMA1_HW_ID           (1)
> +
> +struct cldma_hw_regs {
> +       u16 reg_cldma_so_cfg;
> +       u16 reg_cldma_so_start_addrl_0;
> +       u16 reg_cldma_so_start_addrh_0;
> +       u16 reg_cldma_so_current_addrl_0;
> +       u16 reg_cldma_so_current_addrh_0;
> +       u16 reg_cldma_so_status;
> +       u16 reg_cldma_l2rimr0;
> +       u16 reg_cldma_l2rimcr0;
> +       u16 reg_cldma_l2rimsr0;
> +       u16 reg_cldma_int_mask;
> +       u16 reg_cldma_ip_busy_to_pcie_mask_set;
> +       u16 reg_cldma_ip_busy_to_pcie_mask_clr;
> +       u16 reg_cldma_rx_work_to_reg_mask_set;
> +       u16 reg_infra_rst0_set;
> +       u16 reg_infra_rst0_clr;
> +       u32 cldma0_base_addr;
> +       u32 cldma1_base_addr;
> +       u32 reg_cldma_ul_start_addrl_0;
> +       u32 reg_cldma_ul_start_addrh_0;
> +       u32 reg_cldma_ul_status;
> +       u32 reg_cldma_ul_start_cmd;
> +       u32 reg_cldma_ul_resume_cmd;
> +       u32 reg_cldma_ul_stop_cmd;
> +       u32 reg_cldma_ul_cfg;
> +       u32 reg_cldma_ul_dummy_0;
> +       u32 reg_cldma_so_start_cmd;
> +       u32 reg_cldma_so_resume_cmd;
> +       u32 reg_cldma_so_stop_cmd;
> +       u32 reg_cldma_so_dummy_0;
> +       u32 reg_cldma_l2tisar0;
> +       u32 reg_cldma_l2timr0;
> +       u32 reg_cldma_l2timcr0;
> +       u32 reg_cldma_l2timsr0;
> +       u32 reg_cldma_l2risar0;
> +       u32 reg_cldma_l3tisar0;
> +       u32 reg_cldma_l3tisar1;
> +       u32 reg_cldma_l3tisar2;
> +       u32 reg_cldma_l3risar0;
> +       u32 reg_cldma_l3risar1;
> +       u32 reg_cldma_ip_busy;
> +};
> +
> +enum mtk_intr_type {
> +       QUEUE_XFER_DONE =3D 0,
> +       QUEUE_ERROR =3D 16,
> +};
> +
> +enum mtk_tx_rx {
> +       DIR_TX,
> +       DIR_RX,
> +};
> +
> +struct cldma_drv_info {
> +       int hif_id;
> +       int hw_id;
> +       int base_addr;
> +       int pci_ext_irq_id;
> +       struct mtk_md_dev *mdev;
> +       struct cldma_dev *cd;
> +       struct txq *txq[HW_QUE_NUM];
> +       struct rxq *rxq[HW_QUE_NUM];
> +       struct dma_pool *gpd_dma_pool;
> +       struct workqueue_struct *wq;
> +       const struct cldma_hw_regs *hw_regs;
> +       /* serialises the instance reset and re-arm against queue kicks a=
nd
> +        * RX resume/restart: no queue is kicked while it has no address
> +        */
> +       struct mutex rearm_lock;
> +};
> +
> +extern const struct cldma_hw_regs mtk_cldma_regs_m9xx;
> +
> +void mtk_cldma_drv_init(struct cldma_drv_info *drv_info);
> +void mtk_cldma_drv_reset(struct cldma_drv_info *drv_info);
> +void mtk_cldma_setup_start_addr(struct cldma_drv_info *drv_info, enum mt=
k_tx_rx dir,
> +                               u32 qno, dma_addr_t addr);
> +void mtk_cldma_mask_intr(struct cldma_drv_info *drv_info, enum mtk_tx_rx=
 dir,
> +                        u32 qno, enum mtk_intr_type type);
> +void mtk_cldma_unmask_intr(struct cldma_drv_info *drv_info, enum mtk_tx_=
rx dir,
> +                          u32 qno, enum mtk_intr_type type);
> +void mtk_cldma_clr_intr_status(struct cldma_drv_info *drv_info, enum mtk=
_tx_rx dir,
> +                              u32 qno, enum mtk_intr_type type);
> +u32 mtk_cldma_check_intr_status(struct cldma_drv_info *drv_info, enum mt=
k_tx_rx dir,
> +                               u32 qno, enum mtk_intr_type type);
> +void mtk_cldma_start_queue(struct cldma_drv_info *drv_info, enum mtk_tx_=
rx dir, u32 qno);
> +void mtk_cldma_resume_queue(struct cldma_drv_info *drv_info, enum mtk_tx=
_rx dir, u32 qno);
> +int mtk_cldma_stop_queue(struct cldma_drv_info *drv_info, enum mtk_tx_rx=
 dir, u32 qno);
> +void mtk_cldma_clear_ip_busy(struct cldma_drv_info *drv_info);
> +void mtk_cldma_get_intr_status(struct cldma_drv_info *drv_info, u32 *tx_=
sta, u32 *rx_sta);
> +u64 mtk_cldma_get_tx_start_addr(struct cldma_drv_info *drv_info, u32 qno=
);
> +u64 mtk_cldma_get_rx_curr_addr(struct cldma_drv_info *drv_info, u32 qno)=
;
> +
> +#endif
> diff --git a/drivers/net/wwan/t9xx/pcie/mtk_pci.c b/drivers/net/wwan/t9xx=
/pcie/mtk_pci.c
> index 84f81630b819..105f947cf88b 100644
> --- a/drivers/net/wwan/t9xx/pcie/mtk_pci.c
> +++ b/drivers/net/wwan/t9xx/pcie/mtk_pci.c
> @@ -16,6 +16,7 @@
>  #include <linux/pci.h>
>
>  #include "../mtk_dev.h"
> +#include "mtk_trans_ctrl.h"
>  #include "mtk_pci.h"
>  #include "mtk_pci_reg.h"
>
> @@ -865,6 +866,24 @@ static void mtk_pci_free_irq(struct mtk_md_dev *mdev=
)
>                 pci_free_irq(pdev, i, &priv->irq_desc[i]);
>  }
>
> +static int mtk_pci_dev_init(struct mtk_md_dev *mdev)
> +{
> +       int ret;
> +
> +       ret =3D mtk_trans_ctrl_init(mdev);
> +       if (ret) {
> +               dev_err(mdev->dev, "Failed to initialize control plane: %=
d\n", ret);
> +               return ret;
> +       }
> +
> +       return 0;
> +}
> +
> +static void mtk_pci_dev_exit(struct mtk_md_dev *mdev)
> +{
> +       mtk_trans_ctrl_exit(mdev);
> +}
> +
>  static int mtk_pci_probe(struct pci_dev *pdev, const struct pci_device_i=
d *id)
>  {
>         struct device *dev =3D &pdev->dev;
> @@ -928,9 +947,13 @@ static int mtk_pci_probe(struct pci_dev *pdev, const=
 struct pci_device_id *id)
>         if (ret)
>                 goto free_mhccif;
>
> +       ret =3D mtk_pci_dev_init(mdev);
> +       if (ret)
> +               goto free_irq;
> +
>         if (!mtk_pci_link_check(mdev)) {
>                 ret =3D -ENOLINK;
> -               goto free_irq;
> +               goto dev_exit;
>         }
>
>         pci_set_master(pdev);
> @@ -938,6 +961,8 @@ static int mtk_pci_probe(struct pci_dev *pdev, const =
struct pci_device_id *id)
>
>         return 0;
>
> +dev_exit:
> +       mtk_pci_dev_exit(mdev);
>  free_irq:
>         mtk_pci_free_irq(mdev);
>  free_mhccif:
> @@ -999,7 +1024,9 @@ static void mtk_pci_remove(struct pci_dev *pdev)
>         if (!priv->irq_cnt)
>                 return;
>
> -       /* Silence every source before tearing anything down. */
> +       mtk_pci_dev_exit(mdev);
> +
> +       /* Silence every source before the IRQ and MHCCIF teardown below.=
 */
>         mtk_pci_mac_write32(priv, REG_IMASK_HOST_MSIX_CLR_GRP0_0, U32_MAX=
);
>
>         /* Free the handlers before mtk_mhccif_exit() and the vectors aft=
er
> diff --git a/drivers/net/wwan/t9xx/pcie/mtk_pci_reg.h b/drivers/net/wwan/=
t9xx/pcie/mtk_pci_reg.h
> index 894ea2d1994c..dfa02ca0fb5e 100644
> --- a/drivers/net/wwan/t9xx/pcie/mtk_pci_reg.h
> +++ b/drivers/net/wwan/t9xx/pcie/mtk_pci_reg.h
> @@ -20,6 +20,7 @@
>  #define REG_IMASK_HOST_MSIX_SET_GRP0_0         0x3000
>  #define REG_IMASK_HOST_MSIX_CLR_GRP0_0         0x3080
>  #define REG_IMASK_HOST_MSIX_GRP0_0             0x3100
> +#define REG_DEV_INFRA_BASE                     0x10001000
>
>  /* mhccif registers */
>  #define MHCCIF_RC2EP_SW_BSY                    0x4
> diff --git a/drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.c b/drivers/net/ww=
an/t9xx/pcie/mtk_trans_ctrl.c
> new file mode 100644
> index 000000000000..877417907bd2
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.c
> @@ -0,0 +1,608 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2022, MediaTek Inc.
> + */
> +
> +#include <linux/device.h>
> +#include <linux/kthread.h>
> +#include <linux/list.h>
> +#include <linux/sched.h>
> +#include <linux/wait.h>
> +
> +#include "mtk_cldma.h"
> +#include "../mtk_ctrl_plane.h"
> +#include "../mtk_dev.h"
> +#include "mtk_pci.h"
> +#include "mtk_trans_ctrl.h"
> +
> +#define TRB_SRV_NUM    (1)
> +
> +/* the number of RX GPDs should be at least two */
> +static const struct queue_info mtk_queue_info[] =3D {
> +       {CCCI_CONTROL_TX, CCCI_CONTROL_RX, CLDMA1, TXQ(0), RXQ(0),
> +        Q_MTU_3_5K, Q_MTU_3_5K, TX_GPD_NUM, RX_GPD_NUM, 0},
> +       {CCCI_SAP_CONTROL_TX, CCCI_SAP_CONTROL_RX, CLDMA0, TXQ(0), RXQ(0)=
,
> +        Q_MTU_3_5K, Q_MTU_3_5K, TX_GPD_NUM, RX_GPD_NUM, 0},
> +};
> +
> +static bool mtk_queue_list_is_full(struct mtk_ctrl_trans *trans, struct =
queue_info *que)
> +{
> +       return skb_queue_len_lockless(&trans->trans_list[que->hif_id].skb=
_list[que->txqno]) >=3D
> +              SKB_LIST_MAX_LEN;
> +}
> +
> +static bool mtk_ctrl_chs_is_busy_or_empty(struct trb_srv *srv)
> +{
> +       struct srv_que *srv_que;
> +       int i;
> +
> +       for (i =3D 0; i < NR_CLDMA; i++) {
> +               list_for_each_entry(srv_que, &srv->srv_q_list[i], list) {
> +                       struct sk_buff_head *skb_list;
> +                       struct sk_buff *skb;
> +                       unsigned long flags;
> +                       bool is_tx;
> +
> +                       skb_list =3D &srv->trans->trans_list[i].skb_list[=
srv_que->qno];
> +                       spin_lock_irqsave(&skb_list->lock, flags);
> +                       skb =3D skb_peek(skb_list);
> +                       is_tx =3D skb && ((struct trb *)skb->cb)->cmd =3D=
=3D TRB_CMD_TX;
> +                       spin_unlock_irqrestore(&skb_list->lock, flags);
> +                       if (!skb)
> +                               continue;
> +
> +                       /* ENABLE and DISABLE use no TX descriptor; gatin=
g them on
> +                        * TX budget would make a queue that cannot drain
> +                        * impossible to close.
> +                        */
> +                       if (!is_tx ||
> +                           mtk_cldma_get_tx_budget(srv->trans->dev, i, s=
rv_que->qno))
> +                               return false;
> +               }
> +       }
> +
> +       return true;
> +}
> +
> +/* With @to_enable, stop at an ENABLE: it and what follows belong to the
> + * next user of the queue.
> + */
> +static void mtk_ctrl_ch_flush(struct sk_buff_head *skb_list, bool to_ena=
ble)
> +{
> +       struct sk_buff *skb;
> +       struct trb *trb;
> +
> +       while ((skb =3D skb_dequeue(skb_list))) {
> +               trb =3D (struct trb *)skb->cb;
> +               if (to_enable && trb->cmd =3D=3D TRB_CMD_ENABLE) {
> +                       skb_queue_head(skb_list, skb);
> +                       break;
> +               }
> +               trb->status =3D -EIO;
> +               trb->trb_complete(skb);
> +       }
> +}
> +
> +static void mtk_ctrl_chs_flush(struct trb_srv *srv)
> +{
> +       struct srv_que *srv_que;
> +       int i;
> +
> +       for (i =3D 0; i < NR_CLDMA; i++)
> +               list_for_each_entry(srv_que, &srv->srv_q_list[i], list)
> +                       mtk_ctrl_ch_flush(&srv->trans->trans_list[i].skb_=
list[srv_que->qno],
> +                                         false);
> +}
> +
> +static int mtk_ch_status_check(struct mtk_ctrl_trans *trans, struct sk_b=
uff *skb)
> +{
> +       struct trb *trb =3D (struct trb *)skb->cb;
> +       struct trb_open_priv *trb_open_priv;
> +       struct queue_info *que;
> +       int ret =3D 0;
> +
> +       que =3D xa_load(&trans->queue_tbl, trb->channel_id & QUEUE_CHL_MA=
SK);
> +
> +       switch (trb->cmd) {
> +       case TRB_CMD_ENABLE:
> +               trb_open_priv =3D (struct trb_open_priv *)skb->data;
> +               trb_open_priv->log_rg_offset =3D que->log_rg_offset;
> +               /* Not unwound here.  A rejection below is balanced by th=
e
> +                * DISABLE the user issues for every ENABLE failure excep=
t
> +                * -EBUSY; a failure inside mtk_cldma_open() is unwound t=
here,
> +                * and that DISABLE then finds the count at zero and is r=
efused.
> +                */
> +               trans->usr_cnt[que->hif_id][que->txqno]++;
> +               if (trans->usr_cnt[que->hif_id][que->txqno] =3D=3D 1)
> +                       break;
> +               trb_open_priv->tx_mtu =3D que->tx_mtu;
> +               if (mtk_cldma_check_ch_cfg(trans->dev, que)) {
> +                       trb->status =3D -EINVAL;
> +                       ret =3D -EINVAL;
> +               } else {
> +                       trb->status =3D -EBUSY;
> +                       ret =3D -EBUSY;
> +               }
> +               trb->trb_complete(skb);
> +               break;
> +       case TRB_CMD_DISABLE:
> +               if (trans->usr_cnt[que->hif_id][que->txqno] > 0) {
> +                       trans->usr_cnt[que->hif_id][que->txqno]--;
> +                       if (!trans->usr_cnt[que->hif_id][que->txqno])
> +                               break;
> +               }
> +               trb->status =3D -EBUSY;
> +               trb->trb_complete(skb);
> +               ret =3D -EBUSY;
> +               break;
> +       default:
> +               dev_err((trans->mdev)->dev, "Invalid trb command(%d)\n", =
trb->cmd);
> +               ret =3D -EINVAL;
> +               break;
> +       }
> +       return ret;
> +}
> +
> +/* Single consumer per srv_que =E2=80=94 only this kthread dequeues from=
 skb_list.
> + * This function holds the list lock around every list read (peek, is_la=
st,
> + * peek_next, unlink) so a producer inserting a DISABLE at the head cann=
ot race the
> + * traversal, but it is dropped across submit and dispatch: those paths
> + * may allocate with GFP_KERNEL and thus sleep. Dropping the lock there
> + * is safe because no other consumer can steal the peeked skb.
> + */
> +static void mtk_ctrl_trb_handler(struct trb_srv *srv, struct trans_list =
*trans_list, u32 qno)
> +{
> +       struct sk_buff_head *skb_list =3D &trans_list->skb_list[qno];
> +       struct mtk_ctrl_trans *trans =3D srv->trans;
> +       struct sk_buff *skb, *skb_next;
> +       struct trb *trb, *trb_next;
> +       unsigned long flags;
> +       bool kick =3D false;
> +       int loop =3D 0;
> +       int err;
> +
> +       do {
> +               spin_lock_irqsave(&skb_list->lock, flags);
> +               skb =3D skb_peek(skb_list);
> +               if (!skb) {
> +                       spin_unlock_irqrestore(&skb_list->lock, flags);
> +                       break;
> +               }
> +               trb =3D (struct trb *)skb->cb;
> +
> +               switch (trb->cmd) {
> +               case TRB_CMD_ENABLE:
> +               case TRB_CMD_DISABLE:
> +                       __skb_unlink(skb, skb_list);
> +                       spin_unlock_irqrestore(&skb_list->lock, flags);
> +                       err =3D mtk_ch_status_check(trans, skb);
> +                       if (!err) {
> +                               kick =3D true;
> +                               if (trb->cmd =3D=3D TRB_CMD_DISABLE)
> +                                       mtk_ctrl_ch_flush(skb_list, true)=
;
> +                       }
> +                       break;
> +               case TRB_CMD_TX:
> +                       spin_unlock_irqrestore(&skb_list->lock, flags);
> +                       err =3D mtk_cldma_submit_tx(trans->dev, skb);
> +                       if (err) {
> +                               if (trans_list->tx_burst_cnt[qno]) {
> +                                       kick =3D true;
> +                                       break;
> +                               }
> +                               if (err =3D=3D -EAGAIN)
> +                                       return;
> +
> +                               skb_unlink(skb, skb_list);
> +                               trb->status =3D err;
> +                               trb->trb_complete(skb);
> +                               break;
> +                       }
> +
> +                       trans_list->tx_burst_cnt[qno]++;
> +                       spin_lock_irqsave(&skb_list->lock, flags);
> +                       if (trans_list->tx_burst_cnt[qno] >=3D TX_BURST_M=
AX_CNT ||
> +                           skb_queue_is_last(skb_list, skb)) {
> +                               kick =3D true;
> +                       } else {
> +                               skb_next =3D skb_peek_next(skb, skb_list)=
;
> +                               trb_next =3D (struct trb *)skb_next->cb;
> +                               if (trb_next->cmd !=3D TRB_CMD_TX)
> +                                       kick =3D true;
> +                       }
> +
> +                       __skb_unlink(skb, skb_list);
> +                       spin_unlock_irqrestore(&skb_list->lock, flags);
> +                       break;
> +               default:
> +                       __skb_unlink(skb, skb_list);
> +                       spin_unlock_irqrestore(&skb_list->lock, flags);
> +                       trb->status =3D -EINVAL;
> +                       trb->trb_complete(skb);
> +                       break;
> +               }
> +
> +               if (kick) {
> +                       err =3D mtk_cldma_trb_process(trans->dev, skb);
> +                       if (err)
> +                               dev_err_ratelimited((trans->mdev)->dev,
> +                                                   "Failed to process tr=
b on queue %u: %d\n",
> +                                                   qno, err);
> +                       trans_list->tx_burst_cnt[qno] =3D 0;
> +                       kick =3D false;
> +               }
> +
> +               loop++;
> +       } while (loop < TRB_NUM_PER_ROUND);
> +}
> +
> +static void mtk_ctrl_trb_process(struct trb_srv *srv)
> +{
> +       struct mtk_ctrl_trans *trans =3D srv->trans;
> +       struct srv_que *srv_que;
> +       int i;
> +
> +       for (i =3D 0; i < NR_CLDMA; i++)
> +               list_for_each_entry(srv_que, &srv->srv_q_list[i], list)
> +                       mtk_ctrl_trb_handler(srv, &trans->trans_list[i], =
srv_que->qno);
> +}
> +
> +/* Sleeps until a TRB is submitted or a full ring regains budget. */
> +static int mtk_ctrl_trb_thread(void *args)
> +{
> +       struct trb_srv *srv =3D args;
> +
> +       for (;;) {
> +               wait_event_interruptible(srv->trb_waitq,
> +                                        !mtk_ctrl_chs_is_busy_or_empty(s=
rv) ||
> +                                        kthread_should_stop() || kthread=
_should_park());
> +               if (kthread_should_stop())
> +                       break;
> +
> +               if (kthread_should_park())
> +                       kthread_parkme();
> +
> +               do {
> +                       mtk_ctrl_trb_process(srv);
> +                       cond_resched();
> +               } while (!mtk_ctrl_chs_is_busy_or_empty(srv) && !kthread_=
should_stop() &&
> +                        !kthread_should_park());
> +       }
> +       return 0;
> +}
> +
> +static int mtk_ctrl_trb_srv_init(struct mtk_ctrl_trans *trans)
> +{
> +       struct srv_que *srv_que;
> +       struct trb_srv *srv;
> +       int i, j;
> +       int ret;
> +
> +       for (i =3D 0; i < trans->trb_srv_num; i++) {
> +               srv =3D kzalloc_obj(*srv);
> +               if (!srv) {
> +                       ret =3D -ENOMEM;
> +                       goto err_free_srv;
> +               }
> +
> +               srv->trans =3D trans;
> +               trans->trb_srv[i] =3D srv;
> +
> +               init_waitqueue_head(&srv->trb_waitq);
> +               for (j =3D 0; j < NR_CLDMA; j++)
> +                       INIT_LIST_HEAD(&srv->srv_q_list[j]);
> +       }
> +
> +       for (i =3D 0; i < NR_CLDMA; i++)
> +               for (j =3D 0; j < HW_QUE_NUM; j++) {
> +                       srv_que =3D kzalloc_obj(*srv_que);
> +                       if (!srv_que) {
> +                               ret =3D -ENOMEM;
> +                               goto err_free_srv_que;
> +                       }
> +                       srv_que->hif_id =3D i;
> +                       srv_que->qno =3D j;
> +                       list_add_tail(&srv_que->list, &trans->trb_srv[0]-=
>srv_q_list[i]);
> +               }
> +
> +       for (i =3D 0; i < trans->trb_srv_num; i++) {
> +               trans->trb_srv[i]->trb_thread =3D kthread_run(mtk_ctrl_tr=
b_thread, trans->trb_srv[i],
> +                                                           "mtk_trb_srv%=
d_%s", i,
> +                                                           dev_name(tran=
s->mdev->dev));
> +               if (IS_ERR(trans->trb_srv[i]->trb_thread)) {
> +                       ret =3D PTR_ERR(trans->trb_srv[i]->trb_thread);
> +                       trans->trb_srv[i]->trb_thread =3D NULL;
> +                       goto err_stop_kthread;
> +               }
> +       }
> +
> +       return 0;
> +err_stop_kthread:
> +       while (--i >=3D 0)
> +               kthread_stop(trans->trb_srv[i]->trb_thread);
> +err_free_srv_que:
> +       for (i =3D 0; i < trans->trb_srv_num; i++) {
> +               for (j =3D 0; j < NR_CLDMA; j++) {
> +                       struct srv_que *next_srv_que;
> +
> +                       list_for_each_entry_safe(srv_que, next_srv_que,
> +                                                &trans->trb_srv[i]->srv_=
q_list[j], list) {
> +                               list_del(&srv_que->list);
> +                               kfree(srv_que);
> +                       }
> +               }
> +       }
> +err_free_srv:
> +       for (i =3D 0; i < trans->trb_srv_num; i++) {
> +               if (!trans->trb_srv[i])
> +                       break;
> +               kfree(trans->trb_srv[i]);
> +               trans->trb_srv[i] =3D NULL;
> +       }
> +
> +       return ret;
> +}
> +
> +static void mtk_ctrl_trb_srv_exit(struct mtk_ctrl_trans *trans)
> +{
> +       struct srv_que *srv_que, *next_srv_que;
> +       struct trb_srv *srv;
> +       int i, j;
> +
> +       for (i =3D 0; i < trans->trb_srv_num; i++) {
> +               srv =3D trans->trb_srv[i];
> +               if (!srv)
> +                       continue;
> +               kthread_stop(srv->trb_thread);
> +               mtk_ctrl_chs_flush(srv);
> +               for (j =3D 0; j < NR_CLDMA; j++) {
> +                       list_for_each_entry_safe(srv_que, next_srv_que,
> +                                                &trans->trb_srv[i]->srv_=
q_list[j], list) {
> +                               list_del(&srv_que->list);
> +                               kfree(srv_que);
> +                       }
> +               }
> +               trans->trb_srv[i] =3D NULL;
> +               kfree(srv);
> +       }
> +}
> +
> +static void mtk_ctrl_remove_queue_tbl(struct mtk_ctrl_trans *trans)
> +{
> +       struct queue_info *queue;
> +       unsigned long index;
> +
> +       xa_for_each(&trans->queue_tbl, index, queue) {
> +               xa_erase(&trans->queue_tbl, index);
> +               kfree(queue);
> +       }
> +       xa_destroy(&trans->queue_tbl);
> +}
> +
> +int mtk_pcie_hif_init(struct mtk_md_dev *mdev)
> +{
> +       struct mtk_ctrl_blk *ctrl_blk =3D mdev->ctrl_blk;
> +       const struct queue_info *queue_info;
> +       struct queue_info *queue;
> +       struct mtk_ctrl_trans *trans;
> +       int i, j;
> +       int ret;
> +
> +       trans =3D ctrl_blk->ctrl_hw_priv;
> +       queue_info =3D trans->queue_info;
> +
> +       xa_init(&trans->queue_tbl);
> +       for (i =3D 0; i < trans->queue_info_num; i++) {
> +               queue =3D kmemdup(queue_info + i, sizeof(*queue), GFP_KER=
NEL);
> +               if (!queue) {
> +                       ret =3D -ENOMEM;
> +                       goto err_free_queue_tbl;
> +               }
> +               if (queue->txqno >=3D HW_QUE_NUM || queue->rxqno >=3D HW_=
QUE_NUM ||
> +                   queue->hif_id >=3D NR_CLDMA) {
> +                       dev_err(mdev->dev, "Failed to get correct queue i=
nfo %x\n",
> +                               queue->rx_chl);
> +                       kfree(queue);
> +                       ret =3D -EINVAL;
> +                       goto err_free_queue_tbl;
> +               }
> +               ret =3D xa_insert(&trans->queue_tbl, queue->rx_chl & QUEU=
E_CHL_MASK, queue,
> +                               GFP_KERNEL);
> +               if (ret) {
> +                       dev_err(mdev->dev, "Insert %x fail, ret: %d\n", q=
ueue->rx_chl, ret);
> +                       kfree(queue);
> +                       goto err_free_queue_tbl;
> +               }
> +       }
> +
> +       for (i =3D 0; i < NR_CLDMA; i++) {
> +               for (j =3D 0; j < HW_QUE_NUM; j++) {
> +                       skb_queue_head_init(&trans->trans_list[i].skb_lis=
t[j]);
> +                       trans->trans_list[i].tx_burst_cnt[j] =3D 0;
> +                       /* usr_cnt tracks the queues rebuilt by mtk_cldma=
_init()
> +                        * below, so it must be reset with them. Otherwis=
e a
> +                        * count left over from a torn-down cycle makes t=
he
> +                        * channel permanently unopenable.
> +                        */
> +                       trans->usr_cnt[i][j] =3D 0;
> +               }
> +       }
> +       ret =3D mtk_cldma_init(trans);
> +       if (ret)
> +               goto err_free_queue_tbl;
> +
> +       ret =3D mtk_ctrl_trb_srv_init(trans);
> +       if (ret)
> +               goto err_cldma_exit;
> +
> +       mutex_lock(&trans->submit_lock);
> +       trans->available =3D true;
> +       mutex_unlock(&trans->submit_lock);
> +
> +       return 0;
> +
> +err_cldma_exit:
> +       mtk_cldma_exit(trans);
> +err_free_queue_tbl:
> +       mtk_ctrl_remove_queue_tbl(trans);
> +
> +       return ret;
> +}
> +
> +int mtk_pcie_hif_exit(struct mtk_md_dev *mdev)
> +{
> +       struct mtk_ctrl_blk *ctrl_blk =3D mdev->ctrl_blk;
> +       struct mtk_ctrl_trans *trans;
> +
> +       trans =3D ctrl_blk->ctrl_hw_priv;
> +
> +       mutex_lock(&trans->submit_lock);
> +       trans->available =3D false;
> +       mutex_unlock(&trans->submit_lock);
> +
> +       /* Join the service threads before freeing what they dereference:=
 they
> +        * read trans->dev without a lock, so clearing it cannot stop a
> +        * consumer that has already loaded the pointer.
> +        */
> +       mtk_ctrl_trb_srv_exit(trans);
> +       mtk_cldma_exit(trans);
> +
> +       /* Late submitters may still hold the lock and walk the tree. */
> +       mutex_lock(&trans->submit_lock);
> +       mtk_ctrl_remove_queue_tbl(trans);
> +       mutex_unlock(&trans->submit_lock);
> +
> +       return 0;
> +}
> +
> +int mtk_pcie_hif_submit_skb(struct mtk_md_dev *mdev, struct sk_buff *skb=
, bool force_send)
> +{
> +       struct mtk_ctrl_blk *ctrl_blk =3D mdev->ctrl_blk;
> +       struct mtk_ctrl_trans *trans;
> +       struct queue_info *que;
> +       struct trb *trb;
> +       int ret;
> +
> +       trans =3D ctrl_blk->ctrl_hw_priv;
> +       trb =3D (struct trb *)skb->cb;
> +
> +       mutex_lock(&trans->submit_lock);
> +
> +       if (!trans->available) {
> +               ret =3D -EIO;
> +               goto unlock;
> +       }
> +
> +       que =3D xa_load(&trans->queue_tbl, trb->channel_id & QUEUE_CHL_MA=
SK);
> +       if (!que) {
> +               dev_warn(mdev->dev, "lookup que fail, ch_id: %x\n",
> +                        trb->channel_id);
> +               ret =3D -EINVAL;
> +               goto unlock;
> +       }
> +
> +       if (mtk_queue_list_is_full(trans, que) && !force_send) {
> +               ret =3D -EAGAIN;
> +               goto unlock;
> +       }
> +
> +       if (trb->cmd =3D=3D TRB_CMD_DISABLE) {
> +               struct sk_buff *last_enable =3D NULL;
> +               struct sk_buff_head *list;
> +               struct sk_buff *iter;
> +               unsigned long flags;
> +
> +               /* A disable may overtake queued data, so teardown does n=
ot
> +                * wait for a TX backlog, but it must never overtake a pe=
nding
> +                * ENABLE for the same queue: a DISABLE consumed before i=
ts
> +                * ENABLE closes nothing while the ENABLE then arms rings
> +                * nobody owns.
> +                */
> +               list =3D &trans->trans_list[que->hif_id].skb_list[que->tx=
qno];
> +               spin_lock_irqsave(&list->lock, flags);
> +               skb_queue_walk(list, iter) {
> +                       if (((struct trb *)iter->cb)->cmd =3D=3D TRB_CMD_=
ENABLE)
> +                               last_enable =3D iter;
> +               }
> +               if (last_enable)
> +                       __skb_queue_after(list, last_enable, skb);
> +               else
> +                       __skb_queue_head(list, skb);
> +               spin_unlock_irqrestore(&list->lock, flags);
> +       } else {
> +               skb_queue_tail(&trans->trans_list[que->hif_id].skb_list[q=
ue->txqno], skb);
> +       }
> +
> +       wake_up(&trans->trb_srv[0]->trb_waitq);
> +       ret =3D 0;
> +
> +unlock:
> +       mutex_unlock(&trans->submit_lock);
> +       return ret;
> +}
> +
> +int mtk_pcie_hif_cmd_func(struct mtk_md_dev *mdev, int cmd, void *data)
> +{
> +       struct mtk_ctrl_blk *ctrl_blk =3D mdev->ctrl_blk;
> +       struct mtk_ctrl_trans *trans;
> +       struct queue_info *que;
> +       int ret;
> +
> +       switch (cmd) {
> +       case HIF_CTRL_CMD_CHECK_TX_FULL:
> +               trans =3D ctrl_blk->ctrl_hw_priv;
> +               mutex_lock(&trans->submit_lock);
> +               if (!trans->available) {
> +                       ret =3D -EIO;
> +                       break;
> +               }
> +               que =3D xa_load(&trans->queue_tbl,
> +                             ((union ctrl_hif_cmd_data *)data)->rx_ch & =
QUEUE_CHL_MASK);
> +               if (!que) {
> +                       dev_warn(mdev->dev, "Failed to find que to check =
tx full\n");
> +                       ret =3D -EINVAL;
> +                       break;
> +               }
> +               ret =3D mtk_queue_list_is_full(trans, que);
> +               break;
> +       default:
> +               return -EINVAL;
> +       }
> +       mutex_unlock(&trans->submit_lock);
> +
> +       return ret;
> +}
> +
> +int mtk_trans_ctrl_init(struct mtk_md_dev *mdev)
> +{
> +       struct mtk_ctrl_trans *trans;
> +       struct mtk_ctrl_blk *ctrl_blk;
> +       int err;
> +
> +       trans =3D devm_kzalloc_obj(mdev->dev, *trans);
> +       if (!trans)
> +               return -ENOMEM;
> +       trans->mdev =3D mdev;
> +       mutex_init(&trans->submit_lock);
> +       trans->available =3D false;
> +
> +       trans->queue_info =3D mtk_queue_info;
> +       trans->queue_info_num =3D ARRAY_SIZE(mtk_queue_info);
> +       trans->trb_srv_num =3D TRB_SRV_NUM;
> +
> +       err =3D mtk_ctrl_init(mdev);
> +       if (err)
> +               return err;
> +
> +       ctrl_blk =3D mdev->ctrl_blk;
> +       ctrl_blk->ctrl_hw_priv =3D trans;
> +
> +       return 0;
> +}
> +
> +int mtk_trans_ctrl_exit(struct mtk_md_dev *mdev)
> +{
> +       mtk_ctrl_exit(mdev);
> +
> +       return 0;
> +}
> diff --git a/drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.h b/drivers/net/ww=
an/t9xx/pcie/mtk_trans_ctrl.h
> index 1827cb1d4959..a0b8b1a68c5f 100644
> --- a/drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.h
> +++ b/drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.h
> @@ -6,10 +6,80 @@
>  #ifndef __MTK_TRANS_CTRL_H__
>  #define __MTK_TRANS_CTRL_H__
>
> +#include <linux/list.h>
> +#include <linux/mutex.h>
> +#include <linux/skbuff.h>
> +#include <linux/types.h>
> +#include <linux/xarray.h>
> +
>  #include "../mtk_dev.h"
>
> +#define TRB_SRV_MAX_NUM                        (1)
> +#define HW_QUE_NUM                     (8)
> +#define TX_GPD_NUM                     (16)
> +#define RX_GPD_NUM                     (TX_GPD_NUM)
> +#define MIN_GPD_NUM                    (2)
> +#define SKB_LIST_MAX_LEN               (16)
> +#define TRB_NUM_PER_ROUND              (TX_GPD_NUM)
> +#define TX_BURST_MAX_CNT               (TX_GPD_NUM / 4 + 1)
> +#define QUEUE_CHL_MASK                 0xFFFF
> +
> +enum mtk_hif_id {
> +       CLDMA0,
> +       CLDMA1,
> +       NR_CLDMA
> +};
> +
> +struct queue_info {
> +       u32 tx_chl;
> +       u32 rx_chl;
> +       enum mtk_hif_id hif_id;
> +       u32 txqno;
> +       u32 rxqno;
> +       u32 tx_mtu;
> +       u32 rx_mtu;
> +       u32 tx_nr_gpds;
> +       u32 rx_nr_gpds;
> +       u8 log_rg_offset;
> +};
> +
> +struct trans_list {
> +       struct sk_buff_head skb_list[HW_QUE_NUM];
> +       u8 tx_burst_cnt[HW_QUE_NUM];
> +};
> +
>  struct mtk_ctrl_trans {
> +       struct trb_srv *trb_srv[TRB_SRV_MAX_NUM];
> +       struct trans_list trans_list[NR_CLDMA];
> +       void *dev;
> +       struct xarray queue_tbl;
>         struct mtk_md_dev *mdev;
> +       int usr_cnt[NR_CLDMA][HW_QUE_NUM];
> +       struct mutex submit_lock; /* protects available flag and submit/e=
xit paths */
> +       bool available;
> +       const struct queue_info *queue_info;
> +       int queue_info_num;
> +       int trb_srv_num;
> +};
> +
> +struct srv_que {
> +       u32 hif_id;
> +       u32 qno;
> +       struct list_head list;
>  };
>
> +struct trb_srv {
> +       struct list_head srv_q_list[NR_CLDMA];
> +       struct mtk_ctrl_trans *trans;
> +       wait_queue_head_t trb_waitq;
> +       struct task_struct *trb_thread;
> +};
> +
> +int mtk_pcie_hif_init(struct mtk_md_dev *mdev);
> +int mtk_pcie_hif_exit(struct mtk_md_dev *mdev);
> +int mtk_pcie_hif_submit_skb(struct mtk_md_dev *mdev, struct sk_buff *skb=
, bool force_send);
> +int mtk_pcie_hif_cmd_func(struct mtk_md_dev *mdev, int cmd, void *data);
> +int mtk_trans_ctrl_init(struct mtk_md_dev *mdev);
> +int mtk_trans_ctrl_exit(struct mtk_md_dev *mdev);
> +
>  #endif

>
> --
> 2.34.1
>
>
