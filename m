Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798448179;
	b=Vq4OcHTsYEQP5Owwmia+1BG3sQNdWtQQxhKwjjJ/xu0bsKvc72BMOxgp/a+puXC/TY4N
	 UCrSD6o1j39p6e1u78Yv1uhQYaEnXxpXAwRelzkvv/5q+nnwD96EgmUWhczSwrftbEHfd
	 gsDhPqj5z8zRVoun69W2Y3zjAxCqguba6se2zG7kazQQ7PER5XK5Jy1GUNZwoW3ls+bKJ
	 UtA4h1CDpFmPWFgGMw+0yeYFf1EO0ZA5joUtqg9PPlpbAnCypQLK8UCH4k6xO/zksH0ac
	 LmrVGvd1PXJhv6prasah91dYwmlQA7shasTt90pC46mU+O6HWt9KLXsZniVfDxcxvsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
	b=RcuzJPBHJ/gnZWOYD+bz1YhPn4fCUbCpcjaI+Pc2vj9Ulvgt8NZySqJGyTmzExYzwBXb
	 M69z0ZsJ02QrwmQylqK1DvOoO2OwFDod7Y+mAKOYQcIhczvAMrAsrRFW78Y8ZgtJoDh/e
	 JuT3O3z6YGOitCZoKaQjJfhdqoWs1v9Cqo6c/eZUSuuSOgQz/JvdoN6qQS/20fqLUbG37
	 kvx8bn5XwtVKcD17sf9vKOPDi33OnOxm+WNaS+tCt6cWaRt7OHbOd9rL4vq+rQu8ZdTUj
	 pcr1ynBo5FsvryIIpOCdRzKjc0k6c3xjTKhWRo7FshkoVepZrIWbntqN7yrbnCnBStw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZMJiE3i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCaYOgmj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E91606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06E91606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZMJiE3i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCaYOgmj
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oxfi3241533
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:56:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=; b=EZMJiE3iEO1Z8QWT
	RaLUcr0S+Kv+qLGmnckar5lai7bq8KPq0rqFnqhMB28RLk0DskTKnJN6qbjJeeiP
	nFMbsIIZjXpbF8FDvDp3Oa45AhilkGnAmPPIIWxZSXEvdegG00qGi8sSO6Odbmin
	pOqkyz6ljks1YZAefFcGmNuOZcmI1zFkvXLvDWqouVbpZeFu+7iikVGfCnfElH/t
	QEPCFI2nTmRIoklwuUd6HbRb74OiffpMyyAd0ffVO99ltU9pHRwfEzC7JNQgqnyQ
	cAWTNzy+9HC1BtFGYioSdSwaTf3t5s+Tel9QcTJKNYwWaU2Phzkwy4WY9n8mTcem
	N1R9IA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrmqjc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:56:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so4998065a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:56:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448178; cv=none;
        d=google.com; s=arc-20260327;
        b=PxLZvrCcwIcWxIQfP5Xo80H6/Gh9MeuObugn2r7+P6uOI5qGtjcVxSZ/YqG2ZVm89U
         5hAZ9RT+FV3nV/sFLJRZJtUtZVGG/yvdN29Yprr3y7xCe0W0Yu6gTnrJVNY7eq5DqBKd
         4iellO173ZgJ0IfmzGDt5EO/s34NuNCE4GJgFY0PTYKcxH5DO+oA9fQDwZ42b5TJqY5e
         OWeWPo9hNGjwLZEOnHF4kGAiMQKCyNfd4KUumI0hJeuDxTgnTOzrMbT2KmZdymi6Oz68
         S7o1JfOscDZBoFUHkhRMtShifzkmRrBFqs8iOpsOD21qdSdLkr+ttxrzh2fXiN1t28Vb
         kUyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        fh=AbKMmDpg2WUdDBPEo7rfUbQdthpzobFpSAAM/kIuuVk=;
        b=gei9EKyBb8uqJdIZBVpjsp9byGw6pu1fwpyphD0lmUtCbIx7oAIpkBzfoS8a7/3U4Y
         E1uS7K++u/U5s0DhIeHgBNzQj3yItiHGmCKEwkDZ7tyRwNZxYlZwczF7YXgpNYU/HbIV
         fdZxuTSQjZnKBj32qjDCoFhq4gKKDJ2cY0oKguBn5kpR67ZiE5FMcqShnlf4LOhuhCMk
         3n3uE06Ha7vj0lPBgiKRpO7K/qWVF0LpY2KRhBl4agA//BWxojcqVKA2/ePgOVBt7gv2
         yz2Vi/M3epEsU2C23z2PaDtdgXkfiT7P12vMh3AfosQfV8W4yEnmL4MVkNaELPTlNKCu
         Xjog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798448178; x=1799052978; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        b=XCaYOgmjzTnI7RtJqhOqzVN8PyLJJdxgt1bdJoStVvL6Uw2u8aMszqW2fQjYYwgRLr
         CtDKpmjFdECtnm1gXdWlgxTW8DDM62qulWF5gBsbNhDoUtPfrMHgJ+YSprq4dHnzs4BU
         AnV9GBKK9wJR5FhbEKx8deAuoPPvouFVuSQgmxXr+cs+zoGfKauujY6NJtnIOhzj8Xow
         6MGFwIqdWQDmTbzcW0NVzWoAX7O+vnRFNAvw7vtLqmkHscvck50O5icLvli0KQ/Ur6S6
         SWiTn9+cVnGexG8JudSb+hk0G0PP1rE0PHe9UFonUyp5haAHkHJcspN2W+U58M3rRX6s
         q4ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448178; x=1799052978;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FjIXAqzjMkL4fRni3IHi6c4PDolELWyeLIhum/FxFAE=;
        b=enO8N58m7PNA47mr/FR1Hp+Zk4ul8dS0BX6b8VuX1wsgSoIgtZSJt6B8wMH4/ANcnt
         BeNU9J5uoWwChAd0uI8coswuumBPjluWQ/cKi20LnB9PKomXwQi2tO5m7sbiHq1Y/8Ow
         CRd8PPFdk/T4KLzqXo1TiSxI9MHuWe0CwBXfgTYfI636DA+HOAXqA2rVYVfSOMPSj+fp
         7ug3ChaL8rTjb+cp7LH6CYRROC6uMPUR3ubjGnXso9xcpWzGorzYrbtdaAuJx/Nu3GRm
         s03hz0HZi/dDgsHpbf6QKI6lSPK8eDWqkPRcPfvm8LuC7fk7baZVHS6zGxvfu72seG6U
         eKYw==
X-Forwarded-Encrypted: i=1; AL+hErEFpm1kuqNI9+YJ0tXj7WNWvUuvblxWNE+HEM0fMM7/oGOcuhW/bDG3yMRAJ8xrPF/rIQQ6oPRDBMmWou8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE0Gh0+bPcZH7cQWAiPg2aUNpUno+zD6d38G9spQtCIiqpU6z7
	ZpbUHkZgPXvkwq1YtlkaK13f2DYFl9wFGPp0KStFfHItRprolAUO8g2bBBW3LtU5ua397uckywg
	rR8kW6Uj4axYKES1mmveiitbOgovIzF1zUmoKP84njVX18zp6/z6JDDUCow9LzPn6KPXEjpIzxm
	9bBdLtb5vUPYWeLixOx1mJiw5ETCtg+kqLcDl59KrPXA==
X-Gm-Gg: AZFdTZd8bhNfmDMCmRZ9Bk7eGYT2mB5eDj1q6MNvpsoUoKRL9qpUxF5yafCybagEIQ0
	aIEdnSme2EyyGRmCHonJrY9CK1Vlx1Ih/ZyKYNQkmzvx42XW97EfzwbmXr8g9aS90NQAgZhFrrF
	/ggfuoD4vVK116hxgx0F2f0B/iwuRAobcWkX6TZ5Ma0ASfiYlSQ2qQEnspbaKUe0oP+blS
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id 98e67ed59e1d1-3bbbb7c3c37mr14626660a91.38.1798448177516;
        Mon, 28 Dec 2026 00:56:17 -0800 (PST)
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id
 98e67ed59e1d1-3bbbb7c3c37mr14626624a91.38.1798448177030; Mon, 28 Dec 2026
 00:56:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com> <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:56:05 +0800
X-Gm-Features: Aa3M54olIrouEaMbNjVMhLWYArHHaqXT1E35apTXOl21XwxxkPjxqXOsbT_2p2E
Message-ID: <CAFkd8hssezaAwAaV8EpObRsPYKhL+Rs++WjZJOhc4b+T_Jqc5A@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v2 11/11] net: stmmac: qcom-ethqos: Add
 Qualcomm Nord support
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b322432 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=JN-hf5tXmoubMetvxQEA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: FkAurc7bkYv7JgmPyFfd0XUFJ-cM-Gvn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX7Z8xxpzEIiqS
 yHC7SIT7OFgpbgje0JQNnduYMySEJ+r9tS7c9aToqM5hAky/nq9WaRG1RZmzvmVRdLGFJU+yLmZ
 bx5ABN1LS7zimmpOyLzFP5/x3UejSY4=
X-Proofpoint-ORIG-GUID: FkAurc7bkYv7JgmPyFfd0XUFJ-cM-Gvn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX9AgoCDxltcoT
 MydbTSn48uts3HuXgMdk1UfbVUM4cy4MJRhChKgzJpRBzA96On1BX3S3pLaSQkvbl9beUK6BUrV
 NJkqVwQpeyNwqQvza5sq9IkraDAs6J3BVrQ5SSVLBzAksT+vHsyWpiD4PQyb588gpVUkR4p5A2g
 Py82cBMd953/xvRcSzkgfuOURCwglZBb+wBROGCxhV8cPfObKnFQWBvWj4USITLrF3Mx8VC5Y93
 lKlDAN4UP+y1ljCfM+ZpOxyg/vdMk0q+qZvYPpAD7HatryP9urN8tSkrFhtcHeGFHGFKjiAHPbY
 QItb119C9SWL1yXfkOaeheUhR/i/0FkygrkYdxS7biC9PL34u2/40lVYoOr46hmV0UrfaGDdhAK
 VIMPwo9dJJ5hFsbRuxDpxLAdh5RYtg49TeMV53AZXoCRN4aWAjlm3wVmZFKJQ60uNzwwAd7rLO8
 WuHZ45n7SWOTK8MIhtg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280034

On Wed, Dec 23, 2026 at 1:22=E2=80=AFAM Mohd Ayaan Anwar
<mohd.anwar@oss.qualcomm.com> wrote:
>
> Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> DesignWare 25GMAC IP.
>
> The Nord integration uses platform-specific MTL queue, DMA channel and
> timestamp register addresses. Add the Nord platform data, describe its
> register layout and configure the wrapper for the negotiated USXGMII
> speed.
>
> Add the platform-specific loopback control needed while the MAC is being
> initialized, and configure the Ethernet SerDes for USXGMII.
>
> Disable EEE since it results in an unstable datapath with the AQR113C
> PHY on the Nord RRD platform.
>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 182 +++++++++++++++=
+++++-
>  1 file changed, 177 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 8ae1fe3beffd..11fe754de03b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c

> @@ -947,6 +1111,10 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
>         case PHY_INTERFACE_MODE_SGMII:
>                 plat_dat->mac_finish =3D ethqos_mac_finish_serdes;
>                 break;
> +       case PHY_INTERFACE_MODE_USXGMII:


 USXGMII needs to default to phylink in-band mode on Qualcomm Nord.

  Without default_an_inband, phylink selects MLO_AN_PHY and disables
  USX_AN on the AQR113C. The PHY still reports link up, but ping does not
  work because no packets are received (RX remains zero).

  Setting default_an_inband makes phylink select MLO_AN_INBAND and keeps
  USX_AN enabled. RX and ping then work correctly.

so
          case PHY_INTERFACE_MODE_USXGMII:
                  plat_dat->default_an_inband =3D true;
                  fallthrough;
          case PHY_INTERFACE_MODE_10GBASER:
                  plat_dat->fix_mac_speed =3D
                          ethqos_fix_mac_speed_usxgmii;
                  plat_dat->mac_finish =3D ethqos_mac_finish_serdes;
                  break;

Thanks
