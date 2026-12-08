Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739708;
	b=kCI4ajDUBS7OBZdOL9ysbrxU8+KOfKLK9Ftdxg5pr9e3/kR0R/jjNRnVfMZBdWMqVjpY
	 h9PijJoYlDf/zCkfSwydCwUwQ0Rpu344ooQUce0TPhBTEwtcwXlBWug48k50dRlh8GXHs
	 cmWlZoeDBOx5KvKrQukJVs5RDSEiv/z6IElwjP8LNGuj8elbbH6dYYSuu2bUSxE0OZhzQ
	 GuvjjNSfn/JzTXVr+hg/syigTDkHzIQBad16WsuaBG4mOAcb8bXm9h4by4xBvMSQZc/45
	 +/byhGyKDJoJvls7SMxyzy7dFDozJqNuKjzfktbVrZ6GSInpImOUMc6OinCNxVWrzsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bhnElJ81xH3FEEqLEdkxIZhWKuKOKUKMX8jMiv+wgc0=;
	b=2NSvbKqalvxyZ2VmkuCoeTNoGByaBb6rVYnR4GO0eI+XMoNM5Xn+ggBazaOZA7LD9Je+
	 yGwSKHP2xq6MQD/OBiksPS33xw4u/zj/hcWBISYfAE6gNSyL6jkQ41eFZIjGk6H4f2QrY
	 wu95yEp0tmZLRasckScfuPjiDnLs873bpMo76o2sF4WnlN+UNzZyhgvmj4rxZwAAt5CzW
	 aJpHZzcCEHz30j8YEJtCU/mzU/H3Oj5V27P2Ik9kUeR1OJHCmbqar/1mp6tohYmUGfxiA
	 DIchmcGDr6W9xYaDkQ76rECwys2Jfr9PJ2uykwdnCxa96YV4mCmDfTRXMR8JBdWMSJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYBtcL58;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fKtXSnUo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271A5606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 271A5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYBtcL58;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fKtXSnUo
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBFsc2219483
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 14:21:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bhnElJ81xH3FEEqLEdkxIZhW
	KuKOKUKMX8jMiv+wgc0=; b=BYBtcL58xD4c3cw5/Macjd9CFsP+O9Vo81ULQSD9
	Dq9hXPwExWj1gfeyMvIUBBKmahH36eMG/tPjmSSOQsVdij73YzoG9j+WNhT+5iVZ
	8s1/6LQuGBafqZARlTXAlz9xwgydeycd9gk7SQw8rubPivHw0tzVX37lAZfsz8HW
	b5dzbwwAZNIRiF0iIqIawixHfyPO8xIEAl3/yPL4eVVUotf/KySeVXGc0t4Fkz23
	0qsFScxa/hmAtGTskdsH1XUN9UVRP/AmiOTk8iuecPZAbQg+KCVeJ7IMsxRfw27O
	jg8PZy8IWQIdSrDV3bjNTbEed+UMIUO1+la8ToYo209z2w==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp9dx2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 14:21:47 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce13e2bc8efso614228a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796739706; x=1797344506; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bhnElJ81xH3FEEqLEdkxIZhWKuKOKUKMX8jMiv+wgc0=;
        b=fKtXSnUoWiKfi9vVxeUoZis2YIPnDPtAifIc+1Vg2rFTeqLwqefEDsj6I7FWtUAKl+
         7fhJRzeEaD1pSCxyLnTqQVYIZtl/GVOtIuZE0jF1vm3C06gRWJSRi4B4iNH3vsfwhRum
         QfIgKEViQVYTawphe4AK8bW6oswqketHZcK2/BhAdiTieAPHyR7FIWMUBSj6RXI7/sg9
         R2EfQ+wB0tKV5K1gDYoue3auQRq5TbFOybjVjD5qvOFCStvPynbJ1swQ2mrCIkJQykI7
         YC3TMEv4xmYQSBduC089pM8hJiIARxpRcet/F7qNJrFa3l1XnaupFb+lw9cDxpkz4WjX
         iiNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739706; x=1797344506;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhnElJ81xH3FEEqLEdkxIZhWKuKOKUKMX8jMiv+wgc0=;
        b=F2F4idwu7TnNIZOqEZwPDgNZz9NeFOPI+aXjhsixnN2zJ04qxnTJGICHJLeigdTGs8
         Ec+pnatcZRZ9rmkUN+E9oV96vGYY4Ep4sO79iHWJZMK/su0au6JA+fZm26dqZDTPTIrx
         avjxZ6AIvGuwQ1W4AjUslelv2q/+m4oLMzEWoHLrfFqUvuV5aG9XOltgNZAMhZh1vLjO
         NYzYdAyNcrI9+9R9cRaxlUP9eeAY41lSpihVPtLQbQXAavz5eirPjfpwy/5hT6hL+aTn
         CwYZwgEhbeyLWEjDALQaI+uBHONtrm5Yz+6e4C4TDBYdVsnNsbf17C+HwevRcR07Ee6L
         fJyg==
X-Forwarded-Encrypted: i=1; AL+hErElH7qgErNiBacwOVi3aOPUldd/8dQbvJNKyCHrRfPr+obEBnzkzWuGr2tJhbTKu/90igbk8ZWoBB3qfxc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2OxZtBrugH43hNzUPVAML6lCmJHzJBCoVcqUU4cRogWCZjVLU
	+SrbMzxkYyZ5snWcaXuoZn//HoH0cUZXRyWwmWLGtSlg7Fev3fuK5YN9o8oq3SZphaM7XMW2tVs
	e82nwyUgxSOYmGMz3aGgKvCOSJ8IqVVtfRl1gvprxoGTKfofDN+O4uLq11GZvHUCPd8s=
X-Gm-Gg: AZFdTZccybJWVuwCfM3s605rtKCt32WZ3M86Xqfl0ztKFzW0auwq1z/vxo4nLoF1wQQ
	UtOM+J5F+wfQ5xkxCTdyHmpEVGtHcmWWXuMHR2um94VuqTk2YzYJSFLtqwvpNCTTQepxfaq3hGb
	+0SG79T502FLlUTMFsAN6B7gn8bgbVASe0ffW/9rKEIuIT4Jcu0eWth5bZwwn0as/GWw/v+8cUo
	d28ARy9rBEVxw2GCbokIn/8OmORaW7u+ZrGOwXumiBBlwYZ5FXR3q6DATVbc4h1n0u33WvD4BjB
	YYQ+2qbnS4Vxi2RLq7tTAXwqbLfZ3mQ7mAE48j97Jsh73QLLCqRNNBwxDzV3sbZI3WrPq0jiGx4
	Wb3ZYnmZ95zthTNsZImEunTLO8CPLd/C/ESx0N42QngCYng8HergmkP0H+kcv1N7UFelgeS1ZzZ
	O5mS6/cEKV0Jtm8po=
X-Received: by 2002:a05:6a21:8903:b0:414:4a54:a4d1 with SMTP id adf61e73a8af0-41561f2f55emr12742272637.49.1796739706407;
        Tue, 08 Dec 2026 06:21:46 -0800 (PST)
X-Received: by 2002:a05:6a21:8903:b0:414:4a54:a4d1 with SMTP id adf61e73a8af0-41561f2f55emr12742222637.49.1796739705892;
        Tue, 08 Dec 2026 06:21:45 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235643e6sm7429238a12.5.2026.12.08.06.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:21:45 -0800 (PST)
Date: Tue, 8 Dec 2026 22:21:37 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
Message-ID: <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MCBTYWx0ZWRfX1aku069xJgWl
 HF5CaaOW3Il8AeAkFJvBikc+XlzgvkrGJwBtVgLxtFAWUwoW2UoQsXTIJ+Rur9Qa4e5z/4Ejpw/
 vbvlFjKjQCLgZQtkijZa/4OMxlEY8gk=
X-Proofpoint-GUID: CeszkUHrHaoM8ijVafo8UZ8ukp2G8hNZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MCBTYWx0ZWRfXw1sBBrvBnozA
 pLvCF0CGbjtx+VrbIC3qs680gIMJcDrWRVj5oTkz6VCrsVkOFKadSPyXSKceypW9gbzqrQnxXul
 Dd1E9tHldXQIHuKOlDdDExOgRmv99uRnZng/W/hyQ709myqrx6kREXhSH3hGPeLLAhvNR/ztTXk
 j4CKsMpfd/FRM3e00ZEHarM+3hu58Vctz0Mjc3jZt4qytSzTHYt9HL76JQsu4+XjFCN+pg+LlGU
 3ZnIV6bpbNEXsoaGlqqwTiN818EXEDqqyBRGDecRGZUvCI+6yaSDB0MXIYapSDd7hMBFqMzINcJ
 DxqHfYxNb7tD5lh6Q5vVpOpPgXJBWXPYNu7vwgtJJ7Srujutq341hRhhqHI4rRtKaCmlUL/BCpq
 a092nxNsWaM1radvuTt6ZXOnMH/nPNzf3I6E6y35GLl6l0Y4+X5FT8WNeq+1/c3Tpg2W7bbOC5E
 ArN2BzCQQZMli6FPKJQ==
X-Proofpoint-ORIG-GUID: CeszkUHrHaoM8ijVafo8UZ8ukp2G8hNZ
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b18127b cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gSzoxJbKySaM8ekYqmAA:9 a=CjuIK1q_8ugA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080050

On Fri, Nov 20, 2026 at 04:14:19PM +0530, Taniya Das wrote:
> The Nord SE GCC provides clocks and reset controls for its I2C slave and
> TSC subsystem. The clock IDs for those resources are not currently
> exported, preventing device-tree consumers from referencing them.
> 
> Add the binding IDs, then describe the I2C slave and TSC clocks, resets,
> and TSC parent PLL in the Nord SE GCC driver.
> 
> Changes in v3:
> - Collect review tags; no functional changes. Picked up the Reviewed-by
>   from Abel Vesa and Jagadeesh Kona on the driver patch, and the Acked-by
>   from Krzysztof Kozlowski on the dt-bindings patch.
> - Link to v2: https://lore.kernel.org/r/20261119-gcc_i2c_tsc_support-v2-0-dcb91a0b0013@oss.qualcomm.com
> 
> Changes in v2:
> - Drop the se_gcc_cnoc_i2c_slave_clk_src and se_gcc_i2c_slave_xo_clk_src
>   RCGs; the se_gcc_i2c_slave_ahb_clk and se_gcc_i2c_slave_xo_clk branches
>   are now leaf clocks with no RCG parent.
> - Drop the corresponding SE_GCC_CNOC_I2C_SLAVE_CLK_SRC and
>   SE_GCC_I2C_SLAVE_XO_CLK_SRC binding IDs and renumber the remaining IDs.
> - Link to v1: https://lore.kernel.org/r/20261107-gcc_i2c_tsc_support-v1-0-433d02972d7e@oss.qualcomm.com
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
> Taniya Das (2):
>       dt-bindings: clock: qcom: Add I2C and TSC clocks for Nord
>       clk: qcom: segcc-nord: Add I2C and TSC clock support

This change landed on linux-next as commit 2c2061b3ca5e, and seems cause
a boot regression on Nord with QLI boot stack.

[    2.312778] Internal error: synchronous external abort: 0000000096000010 [#1]  SMP
[    2.320560] Modules linked in:
[    2.323729] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Tainted: G   M                7.4.0-rc6-next-20261207 #481 PREEMPT(full)
[    2.335066] Tainted: [M]=MACHINE_CHECK
[    2.338929] Hardware name: Qualcomm Technologies, Inc. SA8797P Ride (DT)
[    2.345817] pstate: 214000c5 (nzCv daIF +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[    2.352971] pc : regmap_mmio_read32le+0xc/0x24
[    2.357560] lr : regmap_mmio_read+0x44/0x70
[    2.361872] sp : ffff8000800ab9a0
[    2.365294] x29: ffff8000800ab9a0 x28: 0000000000000000 x27: ffff000886678fa0
[    2.372631] x26: 0000000000000000 x25: 0000000000000004 x24: ffff000886072a00
[    2.379964] x23: ffffacd026fe0058 x22: ffff000886e99800 x21: ffffacd027ff759c
[    2.387299] x20: 000000000002a014 x19: ffff000881d6d8c0 x18: 0000000000000000
[    2.394633] x17: ffffacd0281cb798 x16: ffffacd0281cb808 x15: 0000000000000001
[    2.401968] x14: 0000000000000006 x13: 0000000000000002 x12: 0000000000000000
[    2.409302] x11: ffff53bf861c2000 x10: 0000000000000228 x9 : 000000000000003b
[    2.416636] x8 : 0101010101010101 x7 : 7f7f7f7f7f7f7f7f x6 : 0000000000000011
[    2.423969] x5 : ffffacd0267b2ca8 x4 : 000000000002a014 x3 : 000000000002a014
[    2.431304] x2 : ffffacd0267b33bc x1 : 000000000002a014 x0 : ffff800081c2a014
[    2.438640] Call trace:
[    2.441165]  regmap_mmio_read32le+0xc/0x24 (P)
[    2.445745]  _regmap_bus_reg_read+0x70/0xb0
[    2.450056]  _regmap_read+0x60/0xd8
[    2.453659]  regmap_read+0x4c/0x78
[    2.457170]  clk_rcg2_shared_disable+0x2c/0x84
[    2.461755]  clk_rcg2_shared_init+0x10/0x20
[    2.466068]  __clk_register+0x1c0/0x970
[    2.470033]  devm_clk_hw_register+0x5c/0xd4
[    2.474344]  devm_clk_register_regmap+0x44/0x84
[    2.479015]  qcom_cc_really_probe+0x448/0x628
[    2.483502]  qcom_cc_probe+0x5c/0x80
[    2.487187]  se_gcc_nord_probe+0x18/0x24
[    2.491229]  platform_probe+0x5c/0x9c
[    2.495009]  really_probe+0xbc/0x29c
[    2.498694]  __driver_probe_device+0x16c/0x19c
[    2.503272]  driver_probe_device+0x3c/0x114
[    2.507586]  __driver_attach+0x94/0x19c
[    2.511534]  bus_for_each_dev+0x7c/0xdc
[    2.515481]  driver_attach+0x24/0x30
[    2.519164]  bus_add_driver+0x168/0x204
[    2.523112]  driver_register+0x5c/0x124
[    2.527060]  __platform_driver_register+0x28/0x34
[    2.531903]  se_gcc_nord_driver_init+0x24/0x30
[    2.536488]  do_one_initcall+0x58/0x180
[    2.540438]  kernel_init_freeable+0x218/0x300
[    2.544927]  kernel_init+0x2c/0x1e8
[    2.548537]  ret_from_fork+0x10/0x20
[    2.552221] Code: d65f03c0 f9400000 8b214000 d503201f (b9400000)
[    2.558495] ---[ end trace 0000000000000000 ]---

Shawn
