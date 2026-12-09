Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796785475;
	b=zsskatz+Sk8oQ5WxkyJNk2ryKsstXjSMKB3Ge5cMsOg0e7VE9l0hmWMxVaAzolHpOtXn
	 OKrNvZd1cYA+OI39hmtOG1jvxUAepGwi3o2upQikSbT+ktD2PtPn56wbtaTyL4Sb5pIBi
	 72UCE/d4dnJ9Wdt7vrC0OmLyEA0JJ1IFF0ViQadNI9ap4Gh9uHhbK6OXLL6Lu0mMiIIZ/
	 a7AIDu5SCgPw5H2sz63NYmlZ7Q+cZApsasxxyQAmX83sD0VJYRARJ3o+YEXm/+0b/YjvP
	 mviefWsv7CMuUenl00D6TBLoUGJZ5Z5Nu670U/AfVwE8x+irrNmMUsvADMHogXKmbfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=;
	b=N4RBAi32xS7pxd348jVqx32DaLw3InkAhMBLFhRnlIjdpqenG24/RWoKvOIfXqzBg1oB
	 140qKWnkAkIf8i0TQ0PwQWW/L4dd19xGzmXTeXq9gJCf/MQVno1cDqqvNQk2EbF38mUC2
	 ZKByokPjJtSwfs6dlj9lq+xrC1fkTLqo/yThdBkLNr+/BezR2xaQmgsgKAbgcslspzK1v
	 jej5zr7GW6ps8PKVb0R+hGtZtTYo+QxPNnWP2fZNW+VxBr59dRUb0xQv8PopDVP4H53VH
	 mnOsLVuWD3HlI02eUrE8DCO4abWlFl2nH9274T5ghvZaWlGGiHMVe3C7AmreqTCi0VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYnHlFoW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I2V4MbAy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D25606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYnHlFoW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I2V4MbAy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkEd03325700
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 03:04:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=; b=mYnHlFoWYJMAFEpM
	lvtivqHx4gXA/Im0JFjPoRKq4APvkt/FLocsWPCbOboyUmU1MY47NvSn4k9/5hdY
	/U4ESkU7glRQu9t5K6lFOa20BgBfBgqSPDng0o1BO2TwXmr/hUxSfqbD6yG5aVwU
	TrdbsEd6t2cANBI5xpQ3Ej+reKTILEhGTZHF6DDrod6hALqL9U1jtgF8ujcZg6J1
	e/yXqguW/t3OZK1Lh95AoztuYOOvGoMJKUkzVpXsBLiUE8feQXnaWQlTcoVXaAIM
	PhepVTRgPadLvapRvkCZ1zZzKqb+M4DRVxyetdC0O8x9xhMC4l0Len1Bqb8ePH4r
	57LVrA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh1ctu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:04:33 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b5f6a28d54so10064437b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:04:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796785473; cv=none;
        d=google.com; s=arc-20260327;
        b=NTWaoGRTASLfH67xui2UHlEcwvIiKG0pG2TtJ5mzqUg4aj2mv6ZuDiFumkpGMcNjW1
         4Igni6RaTKX4i+Ff0HcJZ8sCDuHj3usaCQ0+i/btp97IcJKDGHgcqCI56xHddd+npTez
         YS1gobEo8qxyWQujdKsIWkDDZeVds3uyIq9MPvyFtcQt9lafNWYgNbGxyguC0RdbjDq+
         GzwL2McSt8qr3+kkvjSSelHYoPXswOhnSagE/G6fNquLH7A9tBhbztsIda7Hg7JPxg62
         fWK1vsDzJ+cu34c9n23rpwtWVYVPg9O986EgcqwBzSoQA6783odixA7kCVX8CJUs8lvE
         r+Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=;
        fh=xb45kAlEiHzXMfx4jgrdaljjyuTlj2w1htJKn8mOhlw=;
        b=I0M2jnvPTZ9p5p69YsVR5hQCOdNdI0BaW5ZxUJzPdl225csdlqF9D0EJnjSK2qcB9e
         Y6neW3PIHmlffrwCpeiHbCUsB7Xt65GGwnpMVoDpQfValk/5w7BNqTpfsMFNnyzNkHX5
         eC9hQq3ZBNgJROHrb7HZzLrxoE+pMiHXDgniHLxHsjdAl3gWfdJd2AAV0m3gO02t+XlT
         4CYMlrDAVaCeF6Lpw/R47V2D3yc4ulB8rdlXItk3ychZa29SujVVwztl2U4jWkQf2N3i
         v28BBsoFFmWIIdyfGh5L+D4Okwcg28EJaauNNKHSh6Uqc8R/GSq4xC0/7Zw6CDFmh/Cl
         SEmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796785473; x=1797390273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=;
        b=I2V4MbAySVm7e65R0XGHZ1f/QGd4CuuuaxbPRXecda5n4WqHr32pP5EXgCz7ydUxzd
         2mUk0MOvxvU3OKeSSmydS6mAk8UC3LwVxx8KS4eKNdAwHZVdUdnFMHVMDB2J4jr4bEK3
         i6zVsK3CaB981X0ePYIjg4ah9oBp9za3nURHbxCvPASdzpahq814hNtvkzs2I2p9+ZpY
         t41EGcR/i2vSz7CEdqlSy+dVe9bJZb7n7YiL3uEudtWP8s03IRVhDwg6F65vRSrdwuF6
         Xb/lIpqt/MzH+lhHSjPjDupNxF525d7hf69LbhVvuTfvZ7sfgtEpfeprlku3wVVq3JfN
         APig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785473; x=1797390273;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=syFnbw+d2swug1fwk3XFVBCYyzWfg7H7weJWIA3atvQ=;
        b=M4FTQMaylSzkwqqWpt+oKkZH5HEbLpM2xm3legCwa/a3+8iPSkHIBc1OR3WMIXjupR
         9NQg+ZFnpAeh9ZI6BmdgOCiZ91mqaCLlEPU3mJAy/dlcoSMS9gKbwumxTN+z0hJs/5T9
         CFP2urMrHXREn8ZhpCIO4HbmeAUyVIXcpnjQBhaQq/QeQN/QaIg/TwFUiM1cJrVC4t5O
         Em6xfyoER1BKO1TxnC81FXtO8KYOdM1mtO4ypMF6+HbzJQnimk0LwA8bgTNOkffeE49S
         Rm8XvhLEktjGGcB+PGwoCqXeOrnlLC5NlAPTDqPqy+vF6ngmHexC/GMxOSQqyxOOckm4
         wjWw==
X-Forwarded-Encrypted: i=1; AL+hErFcVZv39DnXpioa5MHVOMSizYC4ojg/ewMY3rpqlb2y3awN/0wDoq1XzUWIwh9znlQ8p1VGpg3cAYuXt+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQVEUeBqqJbu68n3k7EBRsUsV8Hk8Jx7AOsP6QJl5qj676iK56
	DvCaOFZgc5/IffywWPOcOru6aaj5touDxEwx8p04MnWjqt841KKfZcb09Ue1xfSJTxh1U5RAVxl
	s1P/ZLq6lK3uUS0IcR68+grStKJF5P3JrGCzFMbai/0V8/HdbKPYaLLLlbE7Xzhxahr0cmZlysz
	/WnCg6IKprL0ztFWL4Sw3UPr+YnSFXilb/tDOTNEUtaOPjC6Mjot19
X-Gm-Gg: AZFdTZdXBVZPZj4znNMFDuKsdZk6LJUuQtmxI9jWV/EzM/puVgxFcEmRDCqEH9XN1Ei
	+IBrJGrSU8xwKLpXVh1lMyWywvxjFE3ax6V0o+pEd2HsqRwI/bbn5t5/n1vx4DSAms+KmhmqIHW
	GIsL0spSDzUw/kHqLsBJAxi6Pst8T2nezeDmLS+bkZ+cIerB2YIi+lO0CwLw==
X-Received: by 2002:a05:690e:4891:10b0:67d:f3b7:4af1 with SMTP id 956f58d0204a3-6802daded0bmr238891d50.87.1796785472989;
        Tue, 08 Dec 2026 19:04:32 -0800 (PST)
X-Received: by 2002:a05:690e:4891:10b0:67d:f3b7:4af1 with SMTP id
 956f58d0204a3-6802daded0bmr238884d50.87.1796785472522; Tue, 08 Dec 2026
 19:04:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com> <sashiko-outbox-256423@kernel.org>
In-Reply-To: <sashiko-outbox-256423@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:04:21 +0800
X-Gm-Features: Aa3M54pAiMD6iKKVJA5Ls4MCzI6j7flB27PQmLNRCPo0f2FBqHehLWaiC4AiM-o
Message-ID: <CAPTcHHS7adzbmHY5KZV5nn6UC29xseOoHniHHFf8vN1pHk_vng@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwOCBTYWx0ZWRfX9UwI5F/5QJlx
 esX/juSebI8LLPSd0hsDk+nDml5k8yZM9OZOCMKDIhCTxxEkEJbv/YmYITOTG7s2+ZqUAHXHW9y
 TDwSIaUEYsvpGd96xMM6eim5O7HkcEOPhMoP/1rDXE+k9NbWs3QpJDQ0c1qYFYA4cPwDxwX6MGB
 Yjkk/qekYjvQQbkYA1ajVQrJK+RNJ0FWydb6dNis4gtTpAgKWShHE5JeY+gLIZUg0X8OTegYVXE
 3ez+sDLxFr5vUAdbj3gp1At002bBcVwVOmUFxsOSVDfrzX22jJzwQUoSuH6HWPv5+vKuFgwxZoQ
 0YU+o3bwrI25L9xV8u/PnlEWtkyCz3ZOpjLLARw7q3uh1UL/AtCgfLcJr4UEvcfLc4mSfoyPbPT
 ZC8/9gYGaW/KPsHX/EXzqkQ7X7gBSX9+PHcl5r1QrIQjCkLcNEkXYVLK14zSAUJkMZD+uQ5MEhO
 1nV0SQfRg9ub3LtiSAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwOCBTYWx0ZWRfXxe9VwK/GO++p
 0APVirT1dZmxmmggCNB05f3CDH88hURUd8QuD3UxOsusTUTuA478A1sI+CPwFYtxQV9QQC3K7f2
 feQN5owERXZjWZyY16yoNqEzqyd4vvQ=
X-Proofpoint-GUID: e0xgkY2hvc53oxk_JCLFAAdYxprhsxHL
X-Proofpoint-ORIG-GUID: e0xgkY2hvc53oxk_JCLFAAdYxprhsxHL
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b18c541 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=M6qmq5F0La7KW_WvLhQA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090008

On Tue, Dec 8, 2026 at 8:14=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Low] net: stmmac: qcom-ethqos: Fixes tag cites wrong commit
>   5c2215167d12
> - [Low] net: stmmac: qcom-ethqos: commit message cites wrong loopback
>   clear path
> - [Low] net: stmmac: qcom-ethqos: redundant core_type check in
>   qcom_ethqos_probe()
> - [Low] net: stmmac: qcom-ethqos: use stmmac_do_callback() in
>   qcom_ethqos_dma_reset()
> --
>
> commit 41f78021eb0a32b97cfebfe0f7e09c485a4969d9
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> > net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety erro=
r
> >
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> > before each DMA reset, providing an internal clock reference independen=
t
> > of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> > on subsequent link-up.
>
> [Severity: Low]
> Is this description of how loopback is cleared still accurate?
>
> ethqos_fix_mac_speed() no longer exists, and neither
> ethqos_fix_mac_speed_rgmii() nor ethqos_fix_mac_speed_sgmii() touches SGM=
II
> loopback.  Since 834c72ca306c ("net: stmmac: qcom-ethqos: move loopback
> disable to .mac_finish()"), loopback is cleared in ethqos_mac_finish_serd=
es()
> via plat_dat->mac_finish rather than on link-up.
>
Agree, the description should be updated based on the latest upstream code.

> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> [Severity: Low]
> Does the Fixes tag cite the right commit?  5c2215167d12 ("net: stmmac: Ad=
d
> driver support for common safety IRQ") only added common safety IRQ handl=
ing
> without touching dwmac-qcom-ethqos.c, and qcom_ethqos_set_sgmii_loopback(=
)
> did not exist there, which would break automated stable backports.
>
> Should this cite 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII
> loopback during DMA reset on sa8775p-ride-r3") instead?
>
Correct, should update to 3c466d6537b9 to avoid backports failures.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..e1c8451d5371d 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
> > +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +
> > +     if (priv->hw->dma->reset)
> > +             return priv->hw->dma->reset(priv->ioaddr);
> > +
> > +     return -EINVAL;
> > +}
>
> [Severity: Low]
> Can this use stmmac_do_callback(priv, dma, reset, priv->ioaddr) instead o=
f
> dereferencing priv->hw->dma->reset directly?  That matches stmmac_reset()=
 in
> hwif.c and also checks priv->hw->dma for NULL.
>
Agree, this is more safe.

> [ ... ]
>
> > @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
> >               plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
> >               plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerd=
own;
> >       }
> > +     if (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)
> > +             plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
>
> [Severity: Low]
> Is this core_type check needed?  qcom_ethqos_probe() unconditionally sets
> plat_dat->core_type =3D DWMAC_CORE_GMAC4 earlier in the same function, so
> plat_dat->fix_soc_reset can be assigned unconditionally.
>
Actually this is based on the considration that later we will have
changes for XGMAC in dwmac-qcom-ethqos.c, that time the
plat_dat->core_type can have different value based on the
configuration, so this check(plat_dat->core_type =3D DWMAC_CORE_GMAC4)
will be needed.
But it's fine to remove this check from this patch and leave it to the
later patch.

pw-bot: cr

Best Regards,
Hongmei Xu
